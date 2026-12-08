using IndustrialSortingSystem.Application;
using IndustrialSortingSystem.Domain;
using IndustrialSortingSystem.Infrastructure;
using Xunit;
namespace IndustrialSortingSystem.Tests;

public sealed class SignalAnalysisTests
{
    private readonly ManualClock _time=new();
    private PlcFrame Frame(bool present=false,short tracker=0,short productClass=0,bool registers=true)=>new(_time.GetUtcNow(),
        PlcMap.Inputs.ToDictionary(t=>t.Name,t=>t.Name=="ProductPresent"&&present),
        PlcMap.Outputs.ToDictionary(t=>t.Name,t=>t.Name=="AutoRun"),
        registers?SignalCatalog.Registers.ToDictionary(t=>t.Name,t=>t.Name=="TrackerState"?tracker:t.Name is "ProductClass" or "TrackedClass"?productClass:(short)0):null,
        registers?null:"FC03 error");
    private SignalMonitor Monitor()=>new(_time,new PlcOptions{Mode=PlcMode.Modbus});
    [Fact] public void FirstObservationHasNoInventedPreviousValueOrChangeTime()
    {var m=Monitor();m.Observe(Frame());var value=m.Snapshot().Variables.Single(v=>v.Name=="ProductPresent");Assert.Equal(0,value.Value);Assert.Null(value.PreviousValue);Assert.Null(value.LastChangeObservedAt);Assert.All(m.Read(10,"ProductPresent").Events,e=>Assert.Equal("baseline",e.Kind));}
    [Fact] public void ChangesUseReadTimestampAndPreviousObservedValue()
    {var m=Monitor();m.Observe(Frame());_time.Advance(100);m.Observe(Frame(true));var value=m.Snapshot().Variables.Single(v=>v.Name=="ProductPresent");Assert.Equal(0,value.PreviousValue);Assert.Equal(1,value.Value);Assert.Equal(_time.GetUtcNow(),value.LastChangeObservedAt);Assert.Equal("change",m.Read(10,"ProductPresent").Events.Last().Kind);}
    [Fact] public void DuplicatePublicationDoesNotCreateAnotherSample()
    {var m=Monitor();var frame=Frame();m.Observe(frame);m.Observe(frame);Assert.Single(m.Read(10,"Motor").Samples);}
    [Fact] public void UnobservedPulseIsNeverReconstructed()
    {var m=Monitor();m.Observe(Frame());_time.Advance(100);m.Observe(Frame());var trace=m.Read(10,"ClassificationValid");Assert.All(trace.Samples,s=>Assert.Equal(0,s.Values[0]));Assert.DoesNotContain(trace.Events,e=>e.Kind=="change");}
    [Fact] public void DisconnectRetainsLastValueButMarksItStaleAndLeavesGap()
    {var m=Monitor();m.Observe(Frame(true));_time.Advance(100);m.MarkDisconnected("network");var value=m.Snapshot().Variables.Single(v=>v.Name=="ProductPresent");Assert.Equal(1,value.Value);Assert.False(value.Fresh);Assert.Null(m.Read(10,"ProductPresent").Samples.Last().Values[0]);Assert.Equal("Güncel PLC verisi yok",m.Snapshot().Education.Stage);}
    [Fact] public void ReconnectionRecordsReobservationNotInventedEdge()
    {var m=Monitor();m.Observe(Frame());m.MarkDisconnected("network");_time.Advance(100);m.Observe(Frame(true));Assert.Equal("reobserved",m.Read(10,"ProductPresent").Events.Last().Kind);Assert.False(m.Snapshot().Variables.Single(v=>v.Name=="ProductPresent").Continuous);}
    [Fact] public void LatePollSplitsTraceSegment()
    {var m=Monitor();m.Observe(Frame());_time.Advance(1000);m.Observe(Frame(true));var trace=m.Read(10,"ProductPresent");Assert.NotEqual(trace.Samples.First().Segment,trace.Samples.Last().Segment);Assert.Contains(trace.Events,e=>e.Kind=="gap");}
    [Fact] public void PausingStopsHistoryButNotLiveValuesAndFreezesWindow()
    {var m=Monitor();m.Observe(Frame());m.Control("pause");var end=m.Read(10,"ProductPresent").End;_time.Advance(15000);m.Observe(Frame(true));Assert.Equal(1,m.Snapshot().Variables.Single(v=>v.Name=="ProductPresent").Value);Assert.Single(m.Read(10,"ProductPresent").Samples);Assert.Equal(end,m.Read(10,"ProductPresent").End);m.Control("resume");_time.Advance(100);m.Observe(Frame());Assert.False(m.Read(30,"ProductPresent").Samples.First().Segment==m.Read(30,"ProductPresent").Samples.Last().Segment);}
    [Fact] public void ClearDoesNotResetMachineObservations()
    {var m=Monitor();m.Observe(Frame(true));m.Control("clear");Assert.Empty(m.Read(10,"ProductPresent").Samples);Assert.Empty(m.Read(10,"ProductPresent").Events);Assert.Equal(1,m.Snapshot().Variables.Single(v=>v.Name=="ProductPresent").Value);}
    [Fact] public void RetentionNeverExceedsFiveMinutes()
    {var m=Monitor();for(var i=0;i<6100;i++){m.Observe(Frame());_time.Advance(50);}var trace=m.Read(300,"Motor");Assert.InRange(trace.Samples.Count,5900,6002);Assert.All(trace.Samples,s=>Assert.True(s.Timestamp>=trace.Start));}
    [Theory][InlineData(10)][InlineData(30)][InlineData(60)][InlineData(300)]
    public void WindowAndSignalSelectionAreApplied(int seconds)
    {var m=Monitor();m.Observe(Frame(true));var trace=m.Read(seconds,"ProductPresent,TrackerState");Assert.Equal(TimeSpan.FromSeconds(seconds),trace.End-trace.Start);Assert.Equal(2,trace.Signals.Count);Assert.Equal(2,trace.Samples.Single().Values.Length);}
    [Fact] public void InvalidTraceQueriesFailExplicitly()
    {var m=Monitor();Assert.Throws<ArgumentException>(()=>m.Read(15,"Motor"));Assert.Throws<ArgumentException>(()=>m.Read(30,"MadeUp"));Assert.Throws<ArgumentException>(()=>m.Control("start"));}
    [Fact] public void CsvPreservesSourceSignedValuesAndMissingData()
    {var m=Monitor();m.Observe(Frame(productClass:-1));_time.Advance(100);m.MarkDisconnected("network");var csv=m.ExportCsv(10,"ProductClass");Assert.Contains("\"Modbus\"",csv);Assert.Contains("\"-1\"",csv);Assert.Contains("\"unavailable\"",csv);Assert.Contains("\"iProductClass\",\"%MW0\",\"HoldingRegister\",\"1024\",\"INT\"",csv);}
    [Fact] public void RegisterFailureDoesNotShowOldIntAsCurrentOrMakeUpZero()
    {var m=Monitor();m.Observe(Frame(tracker:20));_time.Advance(100);m.Observe(Frame(registers:false));var snapshot=m.Snapshot();var tracker=snapshot.Variables.Single(v=>v.Name=="TrackerState");Assert.Equal(20,tracker.Value);Assert.False(tracker.Fresh);Assert.True(snapshot.Variables.Single(v=>v.Name=="Motor").Fresh);Assert.Null(m.Read(10,"TrackerState").Samples.Last().Values[0]);Assert.Equal("Tracker state okunamıyor",snapshot.Education.Stage);}
    [Fact] public void PollStallMakesValuesStaleWithoutAnotherCallback()
    {var m=Monitor();m.Observe(Frame());_time.Advance(2001);Assert.All(m.Snapshot().Variables,v=>Assert.False(v.Fresh));}
    [Fact] public void EducationExplainsOnlyReadTrackerStateAndClass()
    {var m=Monitor();m.Observe(Frame(tracker:30,productClass:2));var education=m.Snapshot().Education;Assert.Equal("B ile ayırma",education.Stage);Assert.Contains("xExitMedium",education.WaitingFor);Assert.Equal("2 · Orta",education.Classification);}
    [Fact] public void UnknownStateRemainsUnknown()
    {var m=Monitor();m.Observe(Frame(tracker:123));Assert.Contains("Bilinmeyen",m.Snapshot().Education.Stage);Assert.Contains("tahmin edilmez",m.Snapshot().Education.WaitingFor);}
    [Fact] public void CatalogHasAllTwelveSensorsAndExactOriginalNames()
    {Assert.Equal(12,SignalCatalog.All.Count(t=>t.Role=="Sensor"));Assert.Equal("xHeighLow",SignalCatalog.All.Single(t=>t.Name=="HeightLow").PlcVariable);Assert.Equal("xPusherBFAult",SignalCatalog.All.Single(t=>t.Name=="PusherBFault").PlcVariable);Assert.Equal((ushort)1031,SignalCatalog.Registers.Last().Address);Assert.Equal("İleri hareket",SignalCatalog.Describe("PusherAState",10));}
    [Fact] public async Task PlcReadAndSimulatorWriteRemainSeparate()
    {
        var t=new RecordingTransport();await using var g=new SerializedPlcGateway(t,new(),_time);var m=new MachineController(g,new(),_time);
        await m.TickAsync(default);await m.MutateSimulationAsync("enable",null,null,null,default);
        Assert.True(m.State.SensorWrite!.Values["PusherAHome"]);Assert.False(m.State.Plc!.Inputs["PusherAHome"]);
        _time.Advance(100);await m.TickAsync(default);Assert.True(m.State.Plc!.Inputs["PusherAHome"]);
    }
}
