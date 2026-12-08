namespace IndustrialSortingSystem.Domain;

/// <summary>Physical plant only: dimensions produce sensor levels; PLC outputs cause motion.</summary>
public sealed class MachineSimulation
{
    private ProductView? _product;
    private double _a, _b;
    private int _completed;
    private string? _lastRoute, _fault;
    private readonly Dictionary<string,bool> _overrides = new();
    public bool Enabled { get; private set; }
    public bool RequiresRecovery { get; private set; }
    public bool JamA { get; private set; }
    public bool JamB { get; private set; }
    public bool HasProduct => _product is not null;

    public void Reset(bool enabled)
    {
        Enabled = enabled; RequiresRecovery = false; _product = null; _a = _b = 0;
        _fault = null; _overrides.Clear(); JamA = JamB = false;
    }
    public void ConnectionLost()
    {
        if (Enabled) RequiresRecovery = true;
    }
    public void Add(ProductSize size)
    {
        if (!Enum.IsDefined(size)) throw new ArgumentException("Geçersiz ürün boyutu.");
        if (!Enabled || RequiresRecovery) throw new InvalidOperationException("Önce sanal makineyi hazırlayın.");
        if (_product is not null || _a > .01 || _b > .01 || _overrides.Count > 0 || JamA || JamB)
            throw new InvalidOperationException("Hat boş, pistonlar evde ve arıza denemeleri kapalı olmalı.");
        _product = new(size, 0, null, 0);
    }
    public void Override(string sensor, bool? value)
    {
        if (!PlcMap.Sensors.Any(t => t.Name == sensor)) throw new ArgumentException("Bilinmeyen sensör.");
        if (value is null) _overrides.Remove(sensor); else _overrides[sensor] = value.Value;
    }
    public void SetJam(bool a, bool b) { JamA = a; JamB = b; }
    public void Advance(PlcFrame plc, double seconds)
    {
        if (!Enabled || RequiresRecovery) return;
        // Never catch up a long network outage in one jump or skip a sensor zone.
        var dt = Math.Clamp(seconds, 0, .1);
        if ((plc.Output("PusherAExtend") && plc.Output("PusherARetract")) ||
            (plc.Output("PusherBExtend") && plc.Output("PusherBRetract")))
        {
            _fault = "Çelişkili piston çıkışları"; RequiresRecovery = true; return;
        }
        _a = Move(_a, plc.Output("PusherAExtend"), plc.Output("PusherARetract"), JamA, dt);
        _b = Move(_b, plc.Output("PusherBExtend"), plc.Output("PusherBRetract"), JamB, dt);
        if (_product is not { } p) return;
        if (p.Route is not null)
        {
            // A fully extended actuator has transferred the product to a passive exit chute.
            var progress = p.ExitProgress + dt / .6;
            if (progress >= 1) { _completed++; _lastRoute = p.Route; _product = null; }
            else _product = p with { ExitProgress = progress };
            return;
        }
        // Route depends exclusively on actual actuator position, never product size/class.
        if (Near(p.Position, .48) && _a >= .95)
            _product = p with { Route = "A", ExitProgress = 0 };
        else if (Near(p.Position, .72) && _b >= .95)
            _product = p with { Route = "B", ExitProgress = 0 };
        else if (plc.Output("Motor"))
        {
            var next = p.Position + dt * .10;
            // Mechanical pusher station holds the part during actuator extension.
            if (Near(p.Position, .48) && (plc.Output("PusherAExtend") || _a > .01)) next = p.Position;
            if (Near(p.Position, .72) && (plc.Output("PusherBExtend") || _b > .01)) next = p.Position;
            _product = next >= 1 ? p with { Position = 1, Route = "End", ExitProgress = 0 }
                : p with { Position = next };
        }
    }
    private static double Move(double position, bool extend, bool retract, bool jam, double dt) =>
        jam ? position : Math.Clamp(position + (extend ? dt / .5 : retract ? -dt / .5 : 0),0,1);
    private static bool Near(double x,double station) => Math.Abs(x-station) <= .045;
    public Dictionary<string,bool> Sensors()
    {
        var result = PlcMap.Sensors.ToDictionary(x=>x.Name,_=>false);
        result["PusherAHome"] = _a <= .001; result["PusherAExtended"] = _a >= .999;
        result["PusherBHome"] = _b <= .001; result["PusherBExtended"] = _b >= .999;
        if (_product is { } p)
        {
            var measure = p.Route is null && p.Position >= .12 && p.Position <= .24;
            result["ProductPresent"] = measure;
            result["HeightLow"] = measure && p.Size != ProductSize.Small;
            result["HeightHigh"] = measure && p.Size == ProductSize.Large;
            result["AtPusherA"] = p.Route is null && Near(p.Position,.48);
            result["AtPusherB"] = p.Route is null && Near(p.Position,.72);
            result["ExitSmall"] = p.Route == "A";
            result["ExitMedium"] = p.Route == "B";
            result["ExitLarge"] = p.Route == "End";
        }
        foreach(var (name,value) in _overrides) result[name]=value;
        return result;
    }
    public SimulationView View() => new(Enabled,RequiresRecovery,_product,_a,_b,_completed,_lastRoute,_fault,
        Sensors(),new Dictionary<string,bool>(_overrides),JamA,JamB);
}
