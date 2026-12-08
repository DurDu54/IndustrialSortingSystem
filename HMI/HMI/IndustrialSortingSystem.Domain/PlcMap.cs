namespace IndustrialSortingSystem.Domain;

public sealed record CoilTag(string Name, ushort Address, string Location, bool Verified = false);

/// <summary>Zero-based NModbus addresses. Preserve the six verified communication-test addresses.</summary>
public static class PlcMap
{
    public const ushort Start = 8192, Stop = 8193, Auto = 8194, Jog = 8195,
        DetectionReset = 8196, PusherReset = 8197, SensorStart = 8200;
    public static readonly ushort[] Momentary = [Start, Stop, Jog, DetectionReset, PusherReset];
    public static readonly CoilTag[] Inputs = [
        new("Start", Start, "%MX0.0", true), new("Stop", Stop, "%MX0.1", true),
        new("Auto", Auto, "%MX0.2", true), new("Jog", Jog, "%MX0.3", true),
        new("DetectionReset", DetectionReset, "%MX0.4"), new("PusherReset", PusherReset, "%MX0.5"),
        new("ProductPresent",8200,"%MX1.0"), new("HeightLow",8201,"%MX1.1"), new("HeightHigh",8202,"%MX1.2"),
        new("AtPusherA",8203,"%MX1.3"), new("AtPusherB",8204,"%MX1.4"),
        new("ExitSmall",8205,"%MX1.5"), new("ExitMedium",8206,"%MX1.6"), new("ExitLarge",8207,"%MX1.7"),
        new("PusherAHome",8208,"%MX2.0"), new("PusherAExtended",8209,"%MX2.1"),
        new("PusherBHome",8210,"%MX2.2"), new("PusherBExtended",8211,"%MX2.3")
    ];
    public static readonly CoilTag[] Outputs = [
        new("Motor",0,"%QX0.0",true), new("PusherAExtend",1,"%QX0.1"), new("PusherARetract",2,"%QX0.2"),
        new("PusherBExtend",3,"%QX0.3"), new("PusherBRetract",4,"%QX0.4"),
        new("AutoActive",8,"%QX1.0"), new("ManualActive",9,"%QX1.1"), new("AutoRun",10,"%QX1.2",true),
        new("TrackingBusy",11,"%QX1.3"), new("ProductBusy",12,"%QX1.4"),
        new("PusherABusy",13,"%QX1.5"), new("PusherBBusy",14,"%QX1.6"), new("PusherAReady",15,"%QX1.7"),
        new("PusherBReady",16,"%QX2.0"), new("SmallProduct",17,"%QX2.1"),new("MediumProduct",18,"%QX2.2"),
        new("LargeProduct",19,"%QX2.3"),new("ClassificationValid",20,"%QX2.4"),new("ProductComplete",21,"%QX2.5"),
        new("MeasureLow",22,"%QX2.6"),new("MeasureHigh",23,"%QX2.7"),
        new("FaultAction",24,"%QX3.0"),new("MeasurementFault",25,"%QX3.1"),new("SensorCombinationFault",26,"%QX3.2"),
        new("TrackingFault",27,"%QX3.3"),new("PusherAFault",28,"%QX3.4"),new("PusherBFault",29,"%QX3.5"),
        new("SortARequest",32,"%QX4.0"),new("SortBRequest",33,"%QX4.1"),new("ProductSortedPulse",34,"%QX4.2")
    ];
    public static readonly CoilTag[] Sensors = Inputs.Where(t => t.Address >= SensorStart).ToArray();
    public static bool IsWritable(ushort address) => Inputs.Any(x => x.Address == address);
}

public sealed record PlcFrame(DateTimeOffset SampledAt, IReadOnlyDictionary<string,bool> Inputs,
    IReadOnlyDictionary<string,bool> Outputs,
    IReadOnlyDictionary<string,short>? Registers = null, string? RegisterError = null)
{
    public bool Output(string name) => Outputs.GetValueOrDefault(name);
    public bool HasFault => Outputs.Any(x => x.Value && x.Key.Contains("Fault", StringComparison.Ordinal));
}
public enum ProductSize { Small, Medium, Large }
public sealed record ProductView(ProductSize Size, double Position, string? Route, double ExitProgress);
public sealed record SimulationView(bool Enabled, bool RequiresRecovery, ProductView? Product,
    double PusherA, double PusherB, int Completed, string? LastRoute, string? Fault,
    IReadOnlyDictionary<string,bool> Sensors, IReadOnlyDictionary<string,bool> Overrides,
    bool JamA, bool JamB);
