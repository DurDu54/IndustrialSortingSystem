namespace IndustrialSortingSystem.Domain;

public sealed record SignalDefinition(string Name,string PlcVariable,string Label,string DataType,
    string Location,ushort Address,string Area,string Role,string Description,bool Verified,
    IReadOnlyDictionary<int,string>? States = null);

/// <summary>Read-only descriptions of the existing PLC program, not a second control algorithm.</summary>
public static class SignalCatalog
{
    public const ushort RegisterStart = 1024;
    private static readonly Dictionary<string,string> PlcNames = new()
    {
        ["%MX0.2"] = "xAutoModeSelector",
        ["%QX1.0"] = "xAutoActive",
        ["%QX1.1"] = "xManuelActive",
        ["%MX0.0"] = "xStartPB",
        ["%MX0.3"] = "xJogPB",
        ["%QX3.0"] = "xFaultAction",
        ["%QX0.0"] = "xConveyorMotor",
        ["%QX1.2"] = "xAutoRunActive",
        ["%MX0.1"] = "xStopRequest",
        ["%MX1.0"] = "xProductPresent",
        ["%MX1.1"] = "xHeighLow",
        ["%MX1.2"] = "xHeighHigh",
        ["%QX2.1"] = "xSmallProduct",
        ["%QX2.2"] = "xMediumProduct",
        ["%QX2.3"] = "xLargeProduct",
        ["%QX2.4"] = "xClassificationValid",
        ["%QX3.2"] = "xSensorCombinatedFault",
        ["%MX0.4"] = "xDetectionReset",
        ["%QX2.5"] = "xProductComplete",
        ["%QX2.6"] = "xMeasureLow",
        ["%QX2.7"] = "xMeasureHigh",
        ["%QX3.1"] = "xMeasurementFault",
        ["%QX1.4"] = "xProductBusy",
        ["%MX1.3"] = "xAtPusherA",
        ["%MX1.4"] = "xAtPusherB",
        ["%MX1.5"] = "xExitSmall",
        ["%MX1.6"] = "xExitMedium",
        ["%MX1.7"] = "xExitLarge",
        ["%QX1.3"] = "xTrackingBusy",
        ["%QX4.0"] = "xSortARequest",
        ["%QX4.1"] = "xSortBRequest",
        ["%QX4.2"] = "xProductSortedPulse",
        ["%QX3.3"] = "xTrackingFault",
        ["%MX0.5"] = "xPusherReset",
        ["%MX2.0"] = "xPusherAHome",
        ["%MX2.1"] = "xPusherAExtended",
        ["%QX0.1"] = "xPusherAExtend",
        ["%QX0.2"] = "xPusherARetract",
        ["%QX1.5"] = "xPusherABusy",
        ["%QX1.7"] = "xPusherAReady",
        ["%QX3.4"] = "xPusherAFault",
        ["%MX2.2"] = "xPusherBHome",
        ["%MX2.3"] = "xPusherBExtended",
        ["%QX0.3"] = "xPusherBExtend",
        ["%QX0.4"] = "xPusherBRetract",
        ["%QX2.0"] = "xPusherBReady",
        ["%QX1.6"] = "xPusherBBusy",
        ["%QX3.5"] = "xPusherBFAult"
    };
    private static readonly Dictionary<string,(string Label,string Description)> SensorLabels = new()
    {
        ["ProductPresent"]=("Ürün var","Ölçüm alanında ürün varlığını algılar. Ürün ayrılınca PLC ölçümü tamamlar."),
        ["HeightLow"]=("Alt yükseklik","Ürünün alt ölçüm ışınını kesip kesmediğini bildirir."),
        ["HeightHigh"]=("Üst yükseklik","Ürünün üst ölçüm ışınını kesip kesmediğini bildirir."),
        ["AtPusherA"]=("A istasyonu","Ürünün A pistonunun önünde olduğunu bildirir."),
        ["AtPusherB"]=("B istasyonu","Ürünün B pistonunun önünde olduğunu bildirir."),
        ["ExitSmall"]=("Küçük çıkış","A çıkışındaki ürün geçişini bildirir; PLC yükselen kenarı kullanır."),
        ["ExitMedium"]=("Orta çıkış","B çıkışındaki ürün geçişini bildirir; PLC yükselen kenarı kullanır."),
        ["ExitLarge"]=("Büyük çıkış","Düz hat çıkışındaki ürün geçişini bildirir; PLC yükselen kenarı kullanır."),
        ["PusherAHome"]=("A geri konum","A pistonunun geri / ev konumu geri bildirimi."),
        ["PusherAExtended"]=("A ileri konum","A pistonunun ileri son konumu geri bildirimi."),
        ["PusherBHome"]=("B geri konum","B pistonunun geri / ev konumu geri bildirimi."),
        ["PusherBExtended"]=("B ileri konum","B pistonunun ileri son konumu geri bildirimi.")
    };
    public static readonly IReadOnlyDictionary<int,string> Classes = new Dictionary<int,string>
        {[0]="Sınıf yok",[1]="Küçük",[2]="Orta",[3]="Büyük"};
    public static readonly IReadOnlyDictionary<int,string> TrackerStates = new Dictionary<int,string>
        {[0]="Boşta",[10]="Yönlendirme",[20]="A ile ayırma",[30]="B ile ayırma",[40]="Düz geçiş",[50]="Tamamlandı",[90]="Takip arızası"};
    public static readonly IReadOnlyDictionary<int,string> PusherStates = new Dictionary<int,string>
        {[0]="Boşta / ev konumu",[10]="İleri hareket",[20]="İleri konumda",[30]="Geri hareket",[90]="Piston arızası"};
    public static readonly IReadOnlyDictionary<int,string> FaultCodes = new Dictionary<int,string>
        {[0]="Arıza yok",[1]="İleri hareket zaman aşımı",[2]="Geri hareket zaman aşımı",[3]="İki konum sensörü aynı anda aktif",[4]="Konum geri bildirimi tutarsız",[5]="Hareket sırasında enable kesildi",[6]="Geçersiz piston state"};
    public static readonly SignalDefinition[] Registers = [
        Register("ProductClass","iProductClass","Ürün sınıfı",0,Classes),
        Register("TrackerState","iTrackerState","Tracker aşaması",1,TrackerStates),
        Register("TrackedClass","iTrackedClass","Takip edilen sınıf",2,Classes),
        Register("LastSortedClass","iLastSortedClass","Son ayrılan sınıf",3,Classes),
        Register("PusherAState","iPusherAState","Piston A aşaması",4,PusherStates),
        Register("PusherBState","iPusherBState","Piston B aşaması",5,PusherStates),
        Register("PusherAFaultCode","iPusherAFaultCode","Piston A hata kodu",6,FaultCodes),
        Register("PusherBFaultCode","iPusherBFaultCode","Piston B hata kodu",7,FaultCodes)
    ];
    private static SignalDefinition Register(string name,string variable,string label,int offset,IReadOnlyDictionary<int,string> states) =>
        new(name,variable,label,"INT","%MW"+offset,(ushort)(RegisterStart+offset),"HoldingRegister","State",
            "PLC'den FC03 ile okunan signed 16-bit değer. "+label+"; anlamlar mevcut ST kaynağından alınmıştır.",false,states);
    public static readonly SignalDefinition[] All = PlcMap.Inputs.Concat(PlcMap.Outputs).Select(t=>
    {
        var sensor=SensorLabels.GetValueOrDefault(t.Name);
        var role=SensorLabels.ContainsKey(t.Name)?"Sensor":t.Address>=8192?"OperatorCommand":
            t.Name is "Motor" or "PusherAExtend" or "PusherARetract" or "PusherBExtend" or "PusherBRetract"?"ActuatorCommand":"PlcStatus";
        return new SignalDefinition(t.Name,PlcNames[t.Location],sensor.Label??t.Name,"BOOL",t.Location,t.Address,"Coil",role,
            sensor.Description??(role=="ActuatorCommand"?"PLC çıkış komutu; mekanik konum geri bildirimi değildir.":"PLC coil alanından okunan değer."),t.Verified);
    }).Concat(Registers).ToArray();
    public static string Describe(string name,int value)
    {
        var definition=All.Single(t=>t.Name==name);
        return definition.DataType=="BOOL"?(value==1?"TRUE / 1":"FALSE / 0"):
            definition.States?.GetValueOrDefault(value)??"Bilinmeyen değer ("+value+")";
    }
}
