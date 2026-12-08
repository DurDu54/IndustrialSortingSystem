using IndustrialSortingSystem.Domain;
namespace IndustrialSortingSystem.Application;

/// <summary>One owner for simulation state and pulses, independent of browser count/lifetime.</summary>
public sealed class MachineController(IPlcGateway plc, PlcOptions options, TimeProvider time, SignalMonitor? monitor = null)
{
    private readonly SignalMonitor _monitor = monitor ?? new SignalMonitor(time,options);
    private SensorWriteReceipt? _sensorWrite;
    private readonly SemaphoreSlim _gate = new(1,1);
    private readonly MachineSimulation _simulation = new();
    private readonly Dictionary<ushort,DateTimeOffset> _releaseAt = new();
    private PlcFrame? _frame;
    private bool _connected;
    private string? _error;
    private long _sequence;
    private DateTimeOffset? _lastTick;
    private MachineState _state = new(0,time.GetUtcNow(),options.Mode.ToString(),false,null,
        options.Mode == PlcMode.Offline ? "Çevrimdışı önizleme" : "Bağlantı bekleniyor",null,
        new MachineSimulation().View(),[]);
    public MachineState State => Volatile.Read(ref _state);

    public async Task TickAsync(CancellationToken ct)
    {
        await _gate.WaitAsync(ct);
        try
        {
            var now = time.GetUtcNow();
            foreach(var address in _releaseAt.Where(x=>x.Value <= now).Select(x=>x.Key).ToArray())
            { await plc.WriteAsync(address,false,ct); _releaseAt.Remove(address); }
            _frame = await plc.ReadAsync(ct); _connected = true; _error = null;
            _monitor.Observe(_frame);
            if (_simulation.Enabled && !_simulation.RequiresRecovery)
            {
                _simulation.Advance(_frame, _lastTick is {} last ? (now-last).TotalSeconds : 0);
                if (!_simulation.RequiresRecovery) await WriteSensorsAsync(ct);
            }
            _lastTick = now;
        }
        catch (Exception ex) when (ex is not OperationCanceledException || !ct.IsCancellationRequested)
        { Disconnect(ex); }
        finally { Publish(); _gate.Release(); }
    }
    private void Disconnect(Exception ex)
    {
        _monitor.MarkDisconnected(ex.Message);
        _connected=false; _error=ex.Message; _lastTick=null; _simulation.ConnectionLost();
        // Gateway clears momentary coils before accepting another connection; never replay commands.
        _releaseAt.Clear();
    }
    private void RequireOnline()
    {
        if (!_connected || _frame is null || (time.GetUtcNow()-_frame.SampledAt).TotalSeconds > 2)
            throw new InvalidOperationException("PLC verisi güncel değil; komut gönderilmedi.");
    }
    private async Task Pulse(ushort address,int milliseconds,CancellationToken ct)
    {
        if (_releaseAt.ContainsKey(address)) throw new InvalidOperationException("Bu komut hâlâ etkin.");
        await plc.WriteAsync(address,true,ct);
        _releaseAt[address] = time.GetUtcNow().AddMilliseconds(milliseconds);
    }
    public async Task<CommandResult> CommandAsync(string command,CancellationToken ct)
    {
        await _gate.WaitAsync(ct);
        try
        {
            RequireOnline();
            if (_simulation.RequiresRecovery && command is not ("stop" or "reset"))
                throw new InvalidOperationException("Bağlantı sonrası önce Durdur, sonra Hattı hazırla kullanın.");
            switch(command)
            {
                case "start":
                    if (_frame!.HasFault) throw new InvalidOperationException("Aktif PLC arızası var.");
                    if (!_frame.Inputs.GetValueOrDefault("Auto")) throw new InvalidOperationException("Önce otomatik modu seçin.");
                    await Pulse(PlcMap.Start,200,ct); break;
                case "stop":
                    await plc.WriteAsync(PlcMap.Start,false,ct); _releaseAt.Remove(PlcMap.Start);
                    await plc.WriteAsync(PlcMap.Jog,false,ct); _releaseAt.Remove(PlcMap.Jog);
                    await Pulse(PlcMap.Stop,200,ct); break;
                case "auto": case "manual":
                    if (_simulation.HasProduct || _frame!.Output("Motor")) throw new InvalidOperationException("Mod değişimi için hattı durdurup ürünü kaldırın.");
                    await plc.WriteAsync(PlcMap.Auto,command=="auto",ct); break;
                case "jog":
                    if (_frame!.Inputs.GetValueOrDefault("Auto") || _frame.HasFault)
                        throw new InvalidOperationException("Jog yalnızca arızasız manuel modda kullanılabilir.");
                    await Pulse(PlcMap.Jog,500,ct); break;
                case "reset":
                    EnsureStopped();
                    _simulation.Reset(true);
                    await WriteSensorsAsync(ct);
                    await Pulse(PlcMap.DetectionReset,200,ct);
                    await Pulse(PlcMap.PusherReset,200,ct); break;
                default: throw new ArgumentException("Bilinmeyen operatör komutu.");
            }
            return new("Komut yazıldı; sonucu canlı PLC durumundan izleyin.");
        }
        catch (IOException ex) { Disconnect(ex); throw; }
        finally { Publish(); _gate.Release(); }
    }
    private void EnsureStopped()
    {
        if (_frame!.Output("Motor") || _frame.Output("AutoRun"))
            throw new InvalidOperationException("Önce hattı durdurun ve PLC duruş bilgisini bekleyin.");
    }
    public async Task MutateSimulationAsync(string action,string? name,bool? value,ProductSize? size,CancellationToken ct)
    {
        await _gate.WaitAsync(ct);
        try
        {
            RequireOnline();
            switch(action)
            {
                case "enable":
                    if (_simulation.Enabled) throw new InvalidOperationException("Simülatör zaten bağlı; temizlemek için hattı hazırlayın.");
                    EnsureStopped();
                    if (_frame!.Output("TrackingBusy") || _frame.Output("ProductBusy"))
                        throw new InvalidOperationException("PLC meşgul; önce hattı hazırlayın.");
                    if (_simulation.RequiresRecovery) throw new InvalidOperationException("Önce hattı hazırlayın.");
                    _simulation.Reset(true); await WriteSensorsAsync(ct); break;
                case "disable":
                    EnsureStopped();
                    if (_simulation.HasProduct) throw new InvalidOperationException("Önce hattı hazırlayarak ürünü kaldırın.");
                    _simulation.Reset(false); await WriteSensorsAsync(ct); break;
                case "add":
                    if (_frame!.HasFault || !_frame.Output("AutoRun") || _frame.Output("TrackingBusy") || _releaseAt.Count>0)
                        throw new InvalidOperationException("Ürün için otomatik çalışma etkin, takip boş ve arızasız olmalı.");
                    _simulation.Add(size ?? throw new ArgumentException("Ürün boyutu gerekli.")); break;
                case "sensor":
                    if (!_simulation.Enabled || _simulation.RequiresRecovery) throw new InvalidOperationException("Önce sanal makineyi hazırlayın.");
                    _simulation.Override(name ?? "",value); await WriteSensorsAsync(ct); break;
                case "jamA": case "jamB":
                    if (!_simulation.Enabled || _simulation.RequiresRecovery) throw new InvalidOperationException("Önce sanal makineyi hazırlayın.");
                    _simulation.SetJam(action=="jamA" ? value==true : _simulation.JamA, action=="jamB" ? value==true : _simulation.JamB); break;
                default: throw new ArgumentException("Bilinmeyen simülasyon işlemi.");
            }
        }
        catch(IOException ex) { Disconnect(ex); throw; }
        finally { Publish(); _gate.Release(); }
    }
    private async Task WriteSensorsAsync(CancellationToken ct)
    {
        var values=_simulation.Sensors();
        await plc.WriteSensorsAsync(values,ct);
        _sensorWrite=new(time.GetUtcNow(),new Dictionary<string,bool>(values));
    }
    private void Publish()
    {
        var alarms = new List<string>();
        if (!_connected) alarms.Add(options.Mode==PlcMode.Offline ? "Çevrimdışı önizleme; PLC bağlantısı yok." : "PLC bağlantısı yok; son değerler eski olabilir.");
        if (_simulation.RequiresRecovery) alarms.Add("Simülasyon duraklatıldı. Durdur → Hattı hazırla sırasını uygulayın.");
        if (_frame is {} f) alarms.AddRange(f.Outputs.Where(x=>x.Value && x.Key.Contains("Fault",StringComparison.Ordinal)).Select(x=>"PLC: "+x.Key));
        if (_frame?.RegisterError is {} registerError) alarms.Add(registerError);
        if (_simulation.View().Fault is {} fault) alarms.Add(fault);
        Volatile.Write(ref _state,new(++_sequence,time.GetUtcNow(),options.Mode.ToString(),_connected,_frame?.SampledAt,_error,_frame,_simulation.View(),alarms,_monitor.Snapshot(),_sensorWrite));
    }
    public async Task ShutdownAsync(CancellationToken ct)
    {
        await _gate.WaitAsync(ct);
        try
        {
            foreach(var coil in PlcMap.Momentary) await plc.WriteAsync(coil,false,ct);
        }
        finally { _gate.Release(); }
    }
}
