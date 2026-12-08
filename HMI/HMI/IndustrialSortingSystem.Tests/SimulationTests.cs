using IndustrialSortingSystem.Domain;
using Xunit;
namespace IndustrialSortingSystem.Tests;
public sealed class SimulationTests
{
    internal static PlcFrame Frame(params string[] outputs) => new(DateTimeOffset.UtcNow,
        PlcMap.Inputs.ToDictionary(t=>t.Name,_=>false),PlcMap.Outputs.ToDictionary(t=>t.Name,t=>outputs.Contains(t.Name)));
    private static MachineSimulation Machine(ProductSize size=ProductSize.Small)
    {var m=new MachineSimulation();m.Reset(true);m.Add(size);return m;}
    [Fact] public void VerifiedMappingIsUnchanged()
    {
        Assert.Equal((ushort)8192,PlcMap.Start);Assert.Equal((ushort)8193,PlcMap.Stop);
        Assert.Equal((ushort)8194,PlcMap.Auto);Assert.Equal((ushort)8195,PlcMap.Jog);
        Assert.Equal(0,PlcMap.Outputs.Single(t=>t.Name=="Motor").Address);
        Assert.Equal(10,PlcMap.Outputs.Single(t=>t.Name=="AutoRun").Address);
        Assert.Equal(6,PlcMap.Inputs.Concat(PlcMap.Outputs).Count(t=>t.Verified));
    }
    [Fact] public void MotorOffStopsProduct()
    {var m=Machine();m.Advance(Frame(),.1);Assert.Equal(0,m.View().Product!.Position);m.Advance(Frame("Motor"),.1);Assert.True(m.View().Product!.Position>0);var x=m.View().Product!.Position;m.Advance(Frame(),.1);Assert.Equal(x,m.View().Product!.Position);}
    [Fact] public void OnlyOneProductIsAllowed()
    {var m=Machine();Assert.Throws<InvalidOperationException>(()=>m.Add(ProductSize.Large));}
    [Theory][InlineData(ProductSize.Small,false,false)][InlineData(ProductSize.Medium,true,false)][InlineData(ProductSize.Large,true,true)]
    public void DimensionsCreateSensorLevels(ProductSize size,bool low,bool high)
    {var m=Machine(size);for(var i=0;i<16;i++)m.Advance(Frame("Motor"),.1);var s=m.Sensors();Assert.True(s["ProductPresent"]);Assert.Equal(low,s["HeightLow"]);Assert.Equal(high,s["HeightHigh"]);for(var i=0;i<15;i++)m.Advance(Frame("Motor"),.1);Assert.False(m.Sensors()["ProductPresent"]);}
    [Theory][InlineData(ProductSize.Small)][InlineData(ProductSize.Medium)][InlineData(ProductSize.Large)]
    public void SizeDoesNotDecideRoute(ProductSize size)
    {var m=Machine(size);for(var i=0;i<120;i++)m.Advance(Frame("Motor"),.1);Assert.Equal("End",m.View().LastRoute);Assert.Equal(1,m.View().Completed);}
    [Theory][InlineData(ProductSize.Small)][InlineData(ProductSize.Large)]
    public void PusherAOutputRoutesAnySize(ProductSize size)
    {var m=Machine(size);for(var i=0;i<44;i++)m.Advance(Frame("Motor"),.1);for(var i=0;i<20;i++)m.Advance(Frame("Motor","PusherAExtend"),.1);Assert.Equal("A",m.View().LastRoute);Assert.Equal(1,m.View().Completed);}
    [Fact] public void PusherBOutputRoutesProduct()
    {var m=Machine();for(var i=0;i<68;i++)m.Advance(Frame("Motor"),.1);for(var i=0;i<20;i++)m.Advance(Frame("Motor","PusherBExtend"),.1);Assert.Equal("B",m.View().LastRoute);}
    [Fact] public void DisconnectFreezesEverythingUntilRecovery()
    {var m=Machine();m.Advance(Frame("Motor","PusherAExtend"),.1);var before=m.View();m.ConnectionLost();m.Advance(Frame("Motor","PusherAExtend"),20);Assert.Equal(before.Product,m.View().Product);Assert.Equal(before.PusherA,m.View().PusherA);Assert.True(m.RequiresRecovery);}
    [Fact] public void LargeTimeStepCannotSkipMeasurementZone()
    {var m=Machine();m.Advance(Frame("Motor"),60);Assert.InRange(m.View().Product!.Position,0,.011);}
    [Fact] public void ContradictoryOutputsLatchRecovery()
    {var m=Machine();m.Advance(Frame("Motor","PusherAExtend","PusherARetract"),.1);Assert.True(m.RequiresRecovery);Assert.NotNull(m.View().Fault);Assert.Equal(0,m.View().PusherA);}
    [Fact] public void JamPreventsEndSwitchFeedback()
    {var m=Machine();m.SetJam(true,false);for(var i=0;i<20;i++)m.Advance(Frame("PusherAExtend"),.1);Assert.True(m.Sensors()["PusherAHome"]);Assert.False(m.Sensors()["PusherAExtended"]);}
    [Fact] public void OverrideWinsAndCanBeReleased()
    {var m=Machine();m.Override("HeightHigh",true);Assert.True(m.Sensors()["HeightHigh"]);m.Override("HeightHigh",null);Assert.False(m.Sensors()["HeightHigh"]);Assert.Throws<ArgumentException>(()=>m.Override("Motor",true));}
    [Fact] public void ResetClearsProductAndFaultInjection()
    {var m=Machine();m.Override("HeightHigh",true);m.SetJam(true,true);m.ConnectionLost();m.Reset(true);Assert.Null(m.View().Product);Assert.Empty(m.View().Overrides);Assert.False(m.RequiresRecovery);Assert.True(m.Sensors()["PusherAHome"]);}
}
