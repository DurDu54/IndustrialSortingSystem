using IndustrialSortingSystem.Application;
using IndustrialSortingSystem.Domain;
using IndustrialSortingSystem.Infrastructure;
using Xunit;
namespace IndustrialSortingSystem.Tests;
public sealed class RecordingTransport : ICoilTransport
{
    private int _active;
    public int MaxConcurrent;
    public int Connections;
    public bool Fail;
    public bool RegisterException;
    public readonly bool[] Coils=new bool[8300];
    public readonly List<(ushort Address,bool Value)> Writes=[];
    public int BatchWrites;
    private async Task Enter(CancellationToken ct)
    {var current=Interlocked.Increment(ref _active);MaxConcurrent=Math.Max(current,MaxConcurrent);await Task.Delay(2,ct);if(Fail){Interlocked.Decrement(ref _active);throw new IOException("Fixture disconnected");}}
    public async Task ConnectAsync(CancellationToken ct){await Enter(ct);Connections++;Interlocked.Decrement(ref _active);}
    public async Task<bool[]> ReadAsync(ushort address,ushort count,CancellationToken ct){await Enter(ct);var result=Coils.Skip(address).Take(count).ToArray();Interlocked.Decrement(ref _active);return result;}
    public async Task<ushort[]> ReadRegistersAsync(ushort address,ushort count,CancellationToken ct){await Enter(ct);var result=new ushort[count];Interlocked.Decrement(ref _active);if(RegisterException)throw new NModbus.SlaveException("Register not configured");return result;}
    public async Task WriteAsync(ushort address,bool value,CancellationToken ct){await Enter(ct);Writes.Add((address,value));Coils[address]=value;Interlocked.Decrement(ref _active);}
    public async Task WriteManyAsync(ushort address,bool[] values,CancellationToken ct){await Enter(ct);BatchWrites++;values.CopyTo(Coils,address);Interlocked.Decrement(ref _active);}
    public ValueTask DisposeAsync()=>ValueTask.CompletedTask;
}
public sealed class GatewayTests
{
    private static SerializedPlcGateway Gateway(RecordingTransport transport)=>new(transport,new PlcOptions{ReconnectMs=100},TimeProvider.System);
    [Fact] public async Task ReadsAndWritesAreSerialized()
    {var t=new RecordingTransport();await using var g=Gateway(t);await g.ReadAsync(default);await Task.WhenAll(Enumerable.Range(0,40).Select(i=>i%2==0?(Task)g.ReadAsync(default):g.WriteAsync(PlcMap.Auto,true,default)));Assert.Equal(1,t.MaxConcurrent);}
    [Fact] public async Task OutputWritesAreRejectedBeforeTransport()
    {var t=new RecordingTransport();await using var g=Gateway(t);await Assert.ThrowsAsync<ArgumentException>(()=>g.WriteAsync(0,true,default));Assert.Empty(t.Writes);}
    [Fact] public async Task SensorFrameUsesOneBatch()
    {var t=new RecordingTransport();await using var g=Gateway(t);await g.ReadAsync(default);var s=new MachineSimulation();s.Reset(true);await g.WriteSensorsAsync(s.Sensors(),default);Assert.Equal(1,t.BatchWrites);Assert.True(t.Coils[8208]);Assert.True(t.Coils[8210]);}
    [Fact] public async Task ReconnectClearsUncertainMomentaryCoilsWithoutReplaying()
    {var t=new RecordingTransport();await using var g=Gateway(t);await g.ReadAsync(default);await g.WriteAsync(PlcMap.Start,true,default);t.Fail=true;await Assert.ThrowsAsync<IOException>(()=>g.ReadAsync(default));t.Fail=false;await g.ReadAsync(default);Assert.False(t.Coils[PlcMap.Start]);Assert.Equal(1,t.Writes.Count(x=>x==(PlcMap.Start,true)));Assert.Equal(2,t.Connections);}
    [Fact] public async Task DisconnectedWriteNeverConnects()
    {var t=new RecordingTransport();await using var g=Gateway(t);await Assert.ThrowsAsync<IOException>(()=>g.WriteAsync(PlcMap.Start,true,default));Assert.Equal(0,t.Connections);}
    [Fact] public async Task RegisterExceptionDoesNotBreakCoilMonitoring()
    {var t=new RecordingTransport{RegisterException=true};t.Coils[0]=true;await using var g=Gateway(t);var frame=await g.ReadAsync(default);Assert.True(frame.Output("Motor"));Assert.Null(frame.Registers);Assert.NotNull(frame.RegisterError);await g.WriteAsync(PlcMap.Auto,true,default);Assert.Equal(1,t.Connections);}
    [Fact] public async Task IncompleteSensorFrameIsRejected()
    {await using var g=Gateway(new());await Assert.ThrowsAsync<ArgumentException>(()=>g.WriteSensorsAsync(new Dictionary<string,bool>(),default));}
}
public sealed class ManualClock : TimeProvider
{
    private DateTimeOffset _now=DateTimeOffset.UtcNow;
    public override DateTimeOffset GetUtcNow()=>_now;
    public void Advance(int ms)=>_now=_now.AddMilliseconds(ms);
}
public sealed class ControllerTests
{
    [Fact] public async Task ServerReleasesStartPulseWithoutBrowser()
    {var t=new RecordingTransport();t.Coils[PlcMap.Auto]=true;var clock=new ManualClock();await using var g=new SerializedPlcGateway(t,new(),clock);var m=new MachineController(g,new(),clock);await m.TickAsync(default);await m.CommandAsync("start",default);Assert.True(t.Coils[PlcMap.Start]);clock.Advance(201);await m.TickAsync(default);Assert.False(t.Coils[PlcMap.Start]);}
    [Fact] public async Task StopClearsAnActiveJogImmediately()
    {var t=new RecordingTransport();var clock=new ManualClock();await using var g=new SerializedPlcGateway(t,new(),clock);var m=new MachineController(g,new(),clock);await m.TickAsync(default);await m.CommandAsync("jog",default);Assert.True(t.Coils[PlcMap.Jog]);await m.CommandAsync("stop",default);Assert.False(t.Coils[PlcMap.Jog]);Assert.True(t.Coils[PlcMap.Stop]);}
    [Fact] public async Task CannotResetMovingMachine()
    {var t=new RecordingTransport();t.Coils[0]=true;await using var g=new SerializedPlcGateway(t,new(),TimeProvider.System);var m=new MachineController(g,new(),TimeProvider.System);await m.TickAsync(default);await Assert.ThrowsAsync<InvalidOperationException>(()=>m.CommandAsync("reset",default));}
    [Fact] public async Task ProductRequiresAutoRun()
    {var t=new RecordingTransport();await using var g=new SerializedPlcGateway(t,new(),TimeProvider.System);var m=new MachineController(g,new(),TimeProvider.System);await m.TickAsync(default);await m.MutateSimulationAsync("enable",null,null,null,default);await Assert.ThrowsAsync<InvalidOperationException>(()=>m.MutateSimulationAsync("add",null,null,ProductSize.Small,default));t.Coils[10]=true;await m.TickAsync(default);await m.MutateSimulationAsync("add",null,null,ProductSize.Small,default);Assert.NotNull(m.State.Simulation.Product);}
    [Fact] public async Task ConnectionLossLatchesSimulatorRecovery()
    {var t=new RecordingTransport();await using var g=new SerializedPlcGateway(t,new(){ReconnectMs=100},TimeProvider.System);var m=new MachineController(g,new(),TimeProvider.System);await m.TickAsync(default);await m.MutateSimulationAsync("enable",null,null,null,default);t.Fail=true;await m.TickAsync(default);Assert.False(m.State.Connected);Assert.True(m.State.Simulation.RequiresRecovery);t.Fail=false;await m.TickAsync(default);await Assert.ThrowsAsync<InvalidOperationException>(()=>m.CommandAsync("start",default));await m.CommandAsync("reset",default);Assert.False(m.State.Simulation.RequiresRecovery);}
    [Fact] public async Task OfflineCommandsAreRejected()
    {var m=new MachineController(new OfflineGateway(),new(),TimeProvider.System);await m.TickAsync(default);await Assert.ThrowsAsync<InvalidOperationException>(()=>m.CommandAsync("start",default));}
}
