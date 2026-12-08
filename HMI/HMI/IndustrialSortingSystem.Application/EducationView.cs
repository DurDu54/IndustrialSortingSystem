using IndustrialSortingSystem.Domain;
namespace IndustrialSortingSystem.Application;

public sealed record EducationView(string Stage,string WaitingFor,string Classification,string Tracker,
    string PusherA,string PusherB,IReadOnlyList<string> ActiveSensors,IReadOnlyList<string> Evidence)
{
    public static EducationView From(PlcFrame? frame,bool fresh)
    {
        if(!fresh || frame is null)return new("Güncel PLC verisi yok","Bağlantı ve yeni örnek bekleniyor; son değerlerden güncel karar çıkarılmaz.","—","—","—","—",[],[]);
        var sensors=SignalCatalog.All.Where(t=>t.Role=="Sensor"&&frame.Inputs.GetValueOrDefault(t.Name)).Select(t=>t.Label+" ("+t.PlcVariable+")").ToArray();
        string Describe(string name)=>frame.Registers?.TryGetValue(name,out var n)==true? $"{n} · {SignalCatalog.Describe(name,n)}":"INT verisi yok";
        var evidence=new List<string>{"Açıklama yalnızca okunan PLC değerleri ve mevcut ST state açıklamalarına dayanır."};
        string stage,waiting;
        if(frame.Registers is null || !frame.Registers.TryGetValue("TrackerState",out var state))
        {stage="Tracker state okunamıyor";waiting="Sayısal state olmadan PLC'nin beklediği koşul belirlenemez.";}
        else
        {
            stage=SignalCatalog.Describe("TrackerState",state);
            waiting=state switch
            {
                0=>"Yeni sınıflandırma olayı (xClassificationValid) beklenir.",
                10=>frame.Registers.GetValueOrDefault("TrackedClass") switch
                {1=>"xAtPusherA: ürünün A istasyonuna ulaşması.",2=>"xAtPusherB: ürünün B istasyonuna ulaşması.",3=>"Tracker kodunda düz geçiş aşamasına geçiş koşulu sağlanmış; sonraki örnek bekleniyor.",_=>"Takip edilen sınıf geçersiz veya henüz okunmadı; sonraki PLC örneğini inceleyin."},
                20=>"xExitSmall yükselen kenarı: A çıkışında ürün geçişi.",
                30=>"xExitMedium yükselen kenarı: B çıkışında ürün geçişi.",
                40=>"xExitLarge yükselen kenarı: düz çıkışta ürün geçişi.",
                50=>"PLC tamamlanma aşaması gözlendi; sonraki state örneği bekleniyor.",
                90=>"Takip arızası; mevcut PLC kodunda reset koşulu beklenir.",
                _=>"Bilinmeyen tracker değeri; geçiş veya karar tahmin edilmez."
            };
            evidence.Add($"iTrackerState={state}; iTrackedClass={frame.Registers.GetValueOrDefault("TrackedClass")}");
        }
        if(!frame.Output("AutoRun")) waiting="xAutoRunActive=FALSE: tracker etkin değil. Kayıtlı state: "+stage+". "+waiting;
        if(frame.Inputs.GetValueOrDefault("ProductPresent"))evidence.Add("xProductPresent=TRUE: ölçüm alanında ürün algılanıyor; sınıflandırma sonucu önceki ürüne ait olabilir.");
        if(frame.Output("SortARequest"))evidence.Add("xSortARequest=TRUE okundu: PLC A ayırma isteği veriyor.");
        if(frame.Output("SortBRequest"))evidence.Add("xSortBRequest=TRUE okundu: PLC B ayırma isteği veriyor.");
        evidence.Add("Tek scan sinyalleri ve state geçişleri polling arasında kaçabilir; gözlenmeyen adımlar doldurulmaz.");
        return new(stage,waiting,Describe("ProductClass"),Describe("TrackerState"),Describe("PusherAState"),Describe("PusherBState"),sensors,evidence);
    }
}
