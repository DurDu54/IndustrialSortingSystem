using System.Globalization;
using System.Text;
using IndustrialSortingSystem.Domain;
namespace IndustrialSortingSystem.Application;

public sealed record SignalValue(string Name,int? Value,int? PreviousValue,DateTimeOffset? LastObservedAt,
    DateTimeOffset? LastChangeObservedAt,bool Fresh,bool Continuous,string? Description);
public sealed record SignalEvent(long Id,DateTimeOffset Timestamp,string Name,int? PreviousValue,int? Value,
    string Kind,string Message);
public sealed record TraceSample(long Id,DateTimeOffset Timestamp,int Segment,int?[] Values,string Quality);
public sealed record TraceView(string Source,bool Recording,DateTimeOffset Start,DateTimeOffset End,
    int RetentionSeconds,long Revision,IReadOnlyList<SignalDefinition> Signals,IReadOnlyList<TraceSample> Samples,
    IReadOnlyList<SignalEvent> Events,long DroppedEvents);
public sealed record SignalAnalysis(IReadOnlyList<SignalValue> Variables,bool Recording,long TraceRevision,
    string? RegisterError,EducationView Education);
public sealed record SensorWriteReceipt(DateTimeOffset WrittenAt,IReadOnlyDictionary<string,bool> Values);

/// <summary>Consumes central poll results only. No transport, control writes or PLC inference.</summary>
public sealed class SignalMonitor(TimeProvider time,PlcOptions options)
{
    private readonly object _sync=new();
    private readonly Dictionary<string,SignalValue> _values=new();
    private readonly Queue<TraceSample> _samples=new();
    private readonly Queue<SignalEvent> _events=new();
    private readonly Dictionary<string,int> _indexes=SignalCatalog.All.Select((s,i)=>(s.Name,i)).ToDictionary(x=>x.Name,x=>x.i);
    private bool _recording=true, _connected, _continuous;
    private DateTimeOffset? _lastSample, _pausedAt;
    private PlcFrame? _frame;
    private long _sampleId, _eventId, _revision, _dropped;
    private int _segment;
    private string? _registerError;
    private static readonly HashSet<int> Windows=[10,30,60,300];
    private TimeSpan MaximumGap => TimeSpan.FromMilliseconds(Math.Max(options.PollMs*3,350));

    public void Observe(PlcFrame frame)
    {
        lock(_sync)
        {
            if(_lastSample is {} seen && frame.SampledAt<=seen) return;
            if(_lastSample is {} previous && frame.SampledAt-previous>MaximumGap)
            {
                _continuous=false; _segment++;
                AddEvent(frame.SampledAt,"",null,null,"gap","Örnekleme aralığı aşıldı; aradaki sinyaller bilinmiyor.");
            }
            var vector=new int?[SignalCatalog.All.Length];
            for(var i=0;i<SignalCatalog.All.Length;i++)
            {
                var tag=SignalCatalog.All[i];
                int? value=tag.DataType=="INT"?
                    frame.Registers?.TryGetValue(tag.Name,out var integer)==true?integer:null:
                    frame.Inputs.TryGetValue(tag.Name,out var input)?input?1:0:
                    frame.Outputs.TryGetValue(tag.Name,out var output)?output?1:0:null;
                vector[i]=value;
                _values.TryGetValue(tag.Name,out var old);
                if(value is null)
                {
                    if(old is not null) _values[tag.Name]=old with { Fresh=false,Continuous=false };
                    continue;
                }
                var contiguous=_continuous && old?.Fresh==true;
                var changed=old?.Value is {} oldValue && oldValue!=value;
                var previousValue=changed?old!.Value:old?.PreviousValue;
                var changedAt=changed?frame.SampledAt:old?.LastChangeObservedAt;
                _values[tag.Name]=new(tag.Name,value,previousValue,frame.SampledAt,changedAt,true,contiguous,
                    SignalCatalog.Describe(tag.Name,value.Value));
                if(old is null || !contiguous || changed)
                {
                    var kind=old is null?"baseline":!contiguous?"reobserved":"change";
                    var message=kind=="baseline"?"İlk gözlem; önceki değer bilinmiyor.":kind=="reobserved"?
                        "Yeniden gözlendi; boşluk içindeki geçişler bilinmiyor.":"Değişiklik polling sırasında gözlendi.";
                    AddEvent(frame.SampledAt,tag.Name,old?.Value,value,kind,message);
                }
            }
            _frame=frame;_registerError=frame.RegisterError;_connected=true;_continuous=true;_lastSample=frame.SampledAt;
            if(_recording)
            {
                _samples.Enqueue(new(++_sampleId,frame.SampledAt,_segment,vector,frame.RegisterError is null?"sample":"partial"));
                Prune(frame.SampledAt);_revision++;
            }
        }
    }
    public void MarkDisconnected(string? error)
    {
        lock(_sync)
        {
            if(!_connected && !_continuous) return;
            _connected=false;_continuous=false;_segment++;
            var now=time.GetUtcNow();
            foreach(var key in _values.Keys.ToArray())_values[key]=_values[key] with {Fresh=false,Continuous=false};
            AddEvent(now,"",null,null,"gap",error??"PLC bağlantısı kesildi.");
            if(_recording){_samples.Enqueue(new(++_sampleId,now,_segment,new int?[SignalCatalog.All.Length],"gap"));Prune(now);_revision++;}
        }
    }
    private void AddEvent(DateTimeOffset at,string name,int? previous,int? value,string kind,string message)
    {
        if(!_recording)return;
        _events.Enqueue(new(++_eventId,at,name,previous,value,kind,message));
        // Worst-case oscillating inputs must not create unbounded memory usage.
        while(_events.Count>20000){_events.Dequeue();_dropped++;}
    }
    private void Prune(DateTimeOffset now)
    {
        var cutoff=now.AddSeconds(-300);
        while(_samples.TryPeek(out var sample) && (sample.Timestamp<cutoff || _samples.Count>6002))_samples.Dequeue();
        while(_events.TryPeek(out var evt) && evt.Timestamp<cutoff)_events.Dequeue();
    }
    public void Control(string action)
    {
        lock(_sync)
        {
            var now=time.GetUtcNow();
            switch(action)
            {
                case "pause":
                    if(!_recording)return;
                    AddEvent(now,"",null,null,"pause","Kayıt duraklatıldı; canlı izleme devam eder.");
                    _pausedAt=now;_recording=false;break;
                case "resume":
                    if(_recording)return;
                    _recording=true;_pausedAt=null;_segment++;Prune(now);
                    AddEvent(now,"",null,null,"resume","Kayıt devam ediyor; duraklama aralığı doldurulmaz.");break;
                case "clear":_samples.Clear();_events.Clear();_dropped=0;_segment++;if(!_recording)_pausedAt=now;break;
                default:throw new ArgumentException("Kayıt işlemi pause, resume veya clear olmalı.");
            }
            _revision++;
        }
    }
    public SignalAnalysis Snapshot()
    {
        lock(_sync)
        {
            var fresh=_connected && _lastSample is {} at && time.GetUtcNow()-at<=TimeSpan.FromSeconds(2);
            var values=SignalCatalog.All.Select(t=>_values.TryGetValue(t.Name,out var v)?v with {Fresh=fresh&&v.Fresh}:
                new SignalValue(t.Name,null,null,null,null,false,false,null)).ToArray();
            return new(values,_recording,_revision,_registerError,EducationView.From(_frame,fresh));
        }
    }
    public TraceView Read(int seconds,string? names)
    {
        if(!Windows.Contains(seconds))throw new ArgumentException("Pencere 10, 30, 60 veya 300 saniye olmalı.");
        var requested=string.IsNullOrWhiteSpace(names)?SignalCatalog.All.Select(t=>t.Name).ToArray():names.Split(',',StringSplitOptions.TrimEntries|StringSplitOptions.RemoveEmptyEntries).Distinct().ToArray();
        if(requested.Length==0 || requested.Any(n=>!_indexes.ContainsKey(n)))throw new ArgumentException("Bilinmeyen veya boş sinyal seçimi.");
        lock(_sync)
        {
            var end=_pausedAt??time.GetUtcNow();var start=end.AddSeconds(-seconds);
            var indexes=requested.Select(n=>_indexes[n]).ToArray();
            var selected=requested.ToHashSet();
            return new(options.Mode.ToString(),_recording,start,end,300,_revision,indexes.Select(i=>SignalCatalog.All[i]).ToArray(),
                _samples.Where(s=>s.Timestamp>=start&&s.Timestamp<=end).Select(s=>s with {Values=indexes.Select(i=>s.Values[i]).ToArray()}).ToArray(),
                _events.Where(e=>e.Timestamp>=start&&e.Timestamp<=end&&(e.Name.Length==0||selected.Contains(e.Name))).ToArray(),_dropped);
        }
    }
    public string ExportCsv(int seconds,string? names)
    {
        var trace=Read(seconds,names);
        static string Cell(string text)=>"\""+text.Replace("\"","\"\"")+"\"";
        var csv=new StringBuilder("timestamp_utc,source,segment,quality,signal,plc_variable,plc_address,modbus_area,modbus_address,type,value,description\r\n");
        foreach(var sample in trace.Samples)
        for(var i=0;i<trace.Signals.Count;i++)
        {
            var tag=trace.Signals[i];var value=sample.Values[i];
            csv.AppendLine(string.Join(',',new[]{sample.Timestamp.ToString("O"),trace.Source,sample.Segment.ToString(CultureInfo.InvariantCulture),
                value is null?"unavailable":sample.Quality,tag.Name,tag.PlcVariable,tag.Location,tag.Area,tag.Address.ToString(CultureInfo.InvariantCulture),tag.DataType,
                value?.ToString(CultureInfo.InvariantCulture)??"",value is {} v?SignalCatalog.Describe(tag.Name,v):"Bilinmiyor"}.Select(Cell)));
        }
        return csv.ToString();
    }
}
