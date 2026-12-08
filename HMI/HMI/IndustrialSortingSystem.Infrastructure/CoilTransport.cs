using System.Net.Sockets;
using IndustrialSortingSystem.Application;
using IndustrialSortingSystem.Domain;
using NModbus;
namespace IndustrialSortingSystem.Infrastructure;

public interface ICoilTransport : IAsyncDisposable
{
    Task ConnectAsync(CancellationToken ct);
    Task<bool[]> ReadAsync(ushort address,ushort count,CancellationToken ct);
    Task<ushort[]> ReadRegistersAsync(ushort address,ushort count,CancellationToken ct);
    Task WriteAsync(ushort address,bool value,CancellationToken ct);
    Task WriteManyAsync(ushort address,bool[] values,CancellationToken ct);
}

public sealed class NModbusTransport(PlcOptions options) : ICoilTransport
{
    private TcpClient? _client;
    private IModbusMaster? _master;
    public async Task ConnectAsync(CancellationToken ct)
    {
        await DisposeAsync();
        var client = new TcpClient { NoDelay=true, ReceiveTimeout=options.TimeoutMs, SendTimeout=options.TimeoutMs };
        _client=client;
        using var timeout = CancellationTokenSource.CreateLinkedTokenSource(ct);
        timeout.CancelAfter(options.TimeoutMs);
        try
        {
            await client.ConnectAsync(options.Host,options.Port,timeout.Token);
            _master = new ModbusFactory().CreateMaster(client);
            _master.Transport.ReadTimeout = options.TimeoutMs;
            _master.Transport.WriteTimeout = options.TimeoutMs;
            _master.Transport.Retries = 0;
        }
        catch { await DisposeAsync(); throw; }
    }
    // Synchronous NModbus socket operations honor Read/WriteTimeout. Cancellation closes
    // this connection and we await the I/O worker before the gateway releases its lock.
    private async Task<T> Execute<T>(Func<IModbusMaster,T> operation,CancellationToken ct)
    {
        ct.ThrowIfCancellationRequested();
        var master = _master ?? throw new IOException("Modbus bağlantısı açık değil.");
        var client = _client;
        using var registration = ct.Register(() => client?.Dispose());
        var result = await Task.Run(()=>operation(master),CancellationToken.None);
        ct.ThrowIfCancellationRequested();
        return result;
    }
    public Task<bool[]> ReadAsync(ushort address,ushort count,CancellationToken ct) =>
        Execute(m=>m.ReadCoils(options.UnitId,address,count),ct);
    public Task<ushort[]> ReadRegistersAsync(ushort address,ushort count,CancellationToken ct) =>
        Execute(m=>m.ReadHoldingRegisters(options.UnitId,address,count),ct);
    public async Task WriteAsync(ushort address,bool value,CancellationToken ct) =>
        _ = await Execute(m=>{m.WriteSingleCoil(options.UnitId,address,value);return true;},ct);
    public async Task WriteManyAsync(ushort address,bool[] values,CancellationToken ct) =>
        _ = await Execute(m=>{m.WriteMultipleCoils(options.UnitId,address,values);return true;},ct);
    public ValueTask DisposeAsync()
    {
        _master?.Dispose(); _master=null; _client?.Dispose(); _client=null;
        return ValueTask.CompletedTask;
    }
}

/// <summary>Manual test fixture, deliberately contains no PLC classification/control logic.</summary>
public sealed class BenchTransport : ICoilTransport, IBenchControl
{
    private readonly bool[] _coils = new bool[8300];
    private readonly ushort[] _registers = new ushort[2048];
    private readonly object _sync = new();
    public BenchTransport() { _coils[PlcMap.Auto]=true; }
    public Task ConnectAsync(CancellationToken ct) { ct.ThrowIfCancellationRequested(); return Task.CompletedTask; }
    public Task<bool[]> ReadAsync(ushort address,ushort count,CancellationToken ct)
    { ct.ThrowIfCancellationRequested(); lock(_sync) return Task.FromResult(_coils.Skip(address).Take(count).ToArray()); }
    public Task<ushort[]> ReadRegistersAsync(ushort address,ushort count,CancellationToken ct)
    { ct.ThrowIfCancellationRequested(); lock(_sync) return Task.FromResult(_registers.Skip(address).Take(count).ToArray()); }
    public void SetRegister(string name,short value)
    { var tag=SignalCatalog.Registers.SingleOrDefault(t=>t.Name==name) ?? throw new ArgumentException("Bilinmeyen INT sinyali."); lock(_sync) _registers[tag.Address]=unchecked((ushort)value); }
    public Task WriteAsync(ushort address,bool value,CancellationToken ct)
    { ct.ThrowIfCancellationRequested(); lock(_sync) _coils[address]=value; return Task.CompletedTask; }
    public Task WriteManyAsync(ushort address,bool[] values,CancellationToken ct)
    { ct.ThrowIfCancellationRequested(); lock(_sync) values.CopyTo(_coils,address); return Task.CompletedTask; }
    public void SetOutput(string name,bool value)
    {
        var tag=PlcMap.Outputs.SingleOrDefault(x=>x.Name==name) ?? throw new ArgumentException("Bilinmeyen test çıkışı.");
        lock(_sync) _coils[tag.Address]=value;
    }
    public ValueTask DisposeAsync() => ValueTask.CompletedTask;
}
public sealed class OfflineGateway : IPlcGateway
{
    private static IOException Error() => new("Çevrimdışı önizleme. PLC modu yapılandırılmadı.");
    public Task<PlcFrame> ReadAsync(CancellationToken ct) => Task.FromException<PlcFrame>(Error());
    public Task WriteAsync(ushort address,bool value,CancellationToken ct) => Task.FromException(Error());
    public Task WriteSensorsAsync(IReadOnlyDictionary<string,bool> sensors,CancellationToken ct) => Task.FromException(Error());
    public ValueTask DisposeAsync()=>ValueTask.CompletedTask;
}
