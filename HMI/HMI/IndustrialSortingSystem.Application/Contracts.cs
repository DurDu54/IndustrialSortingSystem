using IndustrialSortingSystem.Domain;
namespace IndustrialSortingSystem.Application;

public enum PlcMode { Offline, Modbus, Bench }
public sealed class PlcOptions
{
    public PlcMode Mode { get; set; } = PlcMode.Offline;
    public string Host { get; set; } = "127.0.0.1";
    public int Port { get; set; } = 502;
    public byte UnitId { get; set; } = 1;
    public int TimeoutMs { get; set; } = 1000;
    public int ReconnectMs { get; set; } = 2000;
    public int PollMs { get; set; } = 100;
    public void Validate()
    {
        if (!Enum.IsDefined(Mode) || string.IsNullOrWhiteSpace(Host) || Port is < 1 or > 65535 || UnitId == 0 ||
            TimeoutMs is < 100 or > 10000 || ReconnectMs is < 100 or > 30000 || PollMs is < 50 or > 250)
            throw new ArgumentException("PLC ayarları geçersiz: port 1–65535, unit 1–255, timeout 100–10000 ms, poll 50–250 ms.");
    }
}
public interface IPlcGateway : IAsyncDisposable
{
    Task<PlcFrame> ReadAsync(CancellationToken ct);
    Task WriteAsync(ushort address, bool value, CancellationToken ct);
    Task WriteSensorsAsync(IReadOnlyDictionary<string,bool> sensors,CancellationToken ct);
}
public interface IBenchControl { void SetOutput(string name, bool value); }
public sealed record MachineState(long Sequence, DateTimeOffset PublishedAt, string Source, bool Connected,
    DateTimeOffset? LastSuccessfulRead, string? ConnectionError, PlcFrame? Plc, SimulationView Simulation,
    IReadOnlyList<string> Alarms, SignalAnalysis? Analysis = null, SensorWriteReceipt? SensorWrite = null);
public sealed record CommandResult(string Message);
