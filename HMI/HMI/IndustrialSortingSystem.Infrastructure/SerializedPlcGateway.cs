using IndustrialSortingSystem.Application;
using IndustrialSortingSystem.Domain;
namespace IndustrialSortingSystem.Infrastructure;

public sealed class SerializedPlcGateway(ICoilTransport transport,PlcOptions options,TimeProvider time) : IPlcGateway
{
    private readonly SemaphoreSlim _io = new(1,1);
    private bool _connected;
    private DateTimeOffset _retryAfter;
    private bool _disposed;
    private async Task<T> Transaction<T>(Func<Task<T>> action,CancellationToken ct)
    {
        await _io.WaitAsync(ct);
        try { ObjectDisposedException.ThrowIf(_disposed,this); return await action(); }
        catch(Exception ex) when (ex is not ArgumentException)
        {
            _connected=false; _retryAfter=time.GetUtcNow().AddMilliseconds(options.ReconnectMs);
            await transport.DisposeAsync();
            if (ct.IsCancellationRequested) throw new OperationCanceledException("Modbus işlemi iptal edildi.",ex,ct);
            throw new IOException("PLC haberleşmesi başarısız: "+ex.Message,ex);
        }
        finally { _io.Release(); }
    }
    public Task<PlcFrame> ReadAsync(CancellationToken ct) => Transaction(async ()=>
    {
        if (!_connected)
        {
            var wait = _retryAfter-time.GetUtcNow();
            if(wait > TimeSpan.Zero) await Task.Delay(wait,time,ct);
            await transport.ConnectAsync(ct);
            foreach(var coil in PlcMap.Momentary) await transport.WriteAsync(coil,false,ct);
            _connected=true;
        }
        var outputs=await transport.ReadAsync(0,35,ct);
        var inputs=await transport.ReadAsync(8192,20,ct);
        if(outputs.Length!=35 || inputs.Length!=20) throw new IOException("Eksik Modbus yanıtı.");
        IReadOnlyDictionary<string,short>? registers=null;
        string? registerError=null;
        try
        {
            var raw=await transport.ReadRegistersAsync(SignalCatalog.RegisterStart,8,ct);
            if(raw.Length!=8) throw new IOException("Eksik register yanıtı.");
            registers=SignalCatalog.Registers.ToDictionary(t=>t.Name,t=>unchecked((short)raw[t.Address-SignalCatalog.RegisterStart]));
        }
        catch(NModbus.SlaveException ex)
        {
            // A valid FC03 exception does not invalidate otherwise healthy coil reads.
            registerError=$"INT okunamadı: FC03 Modbus hata {ex.SlaveExceptionCode}. Adres eşlemesini kontrol edin.";
        }
        return new PlcFrame(time.GetUtcNow(),PlcMap.Inputs.ToDictionary(x=>x.Name,x=>inputs[x.Address-8192]),
            PlcMap.Outputs.ToDictionary(x=>x.Name,x=>outputs[x.Address]),registers,registerError);
    },ct);
    // Commands never open a connection or retry a write of uncertain outcome.
    public async Task WriteAsync(ushort address,bool value,CancellationToken ct)
    {
        if(!PlcMap.IsWritable(address)) throw new ArgumentException("Bu coil operatör/sensör yazma listesinde değil.");
        await Transaction(async ()=>
        {
            if(!_connected) throw new IOException("Komut reddedildi; PLC bağlı değil.");
            await transport.WriteAsync(address,value,ct); return true;
        },ct);
    }
    public async Task WriteSensorsAsync(IReadOnlyDictionary<string,bool> sensors,CancellationToken ct)
    {
        if (sensors.Count != PlcMap.Sensors.Length || PlcMap.Sensors.Any(t=>!sensors.ContainsKey(t.Name)))
            throw new ArgumentException("Sensör çerçevesi eksik veya geçersiz.");
        var values=PlcMap.Sensors.Select(t=>sensors[t.Name]).ToArray();
        await Transaction(async ()=>
        {
            if(!_connected) throw new IOException("Sensör yazımı reddedildi; PLC bağlı değil.");
            // FC15 commits the adjacent sensors in one request (prevents transient invalid height combinations).
            await transport.WriteManyAsync(PlcMap.SensorStart,values,ct);return true;
        },ct);
    }
    public async ValueTask DisposeAsync()
    {
        await _io.WaitAsync();
        try { _disposed=true; _connected=false; await transport.DisposeAsync(); }
        finally { _io.Release(); }
    }
}
