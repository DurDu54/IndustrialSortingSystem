using System.Net;
using System.Text.Json.Serialization;
using IndustrialSortingSystem.Application;
using IndustrialSortingSystem.Domain;
using IndustrialSortingSystem.Infrastructure;
using IndustrialSortingSystem.Web;

var app = HmiHost.Build(args);
await app.RunAsync();

public static class HmiHost
{
    public static WebApplication Build(string[] args,Action<WebApplicationBuilder>? customize=null)
    {
        var builder=WebApplication.CreateBuilder(args);
        customize?.Invoke(builder);
        var options=builder.Configuration.GetSection("Plc").Get<PlcOptions>() ?? new();
        options.Validate();
        builder.Services.AddSingleton(options);
        builder.Services.AddSingleton(TimeProvider.System);
        builder.Services.ConfigureHttpJsonOptions(o=>o.SerializerOptions.Converters.Add(new JsonStringEnumConverter()));
        builder.Services.AddSignalR().AddJsonProtocol(o=>o.PayloadSerializerOptions.Converters.Add(new JsonStringEnumConverter()));
        builder.Services.AddSingleton<BenchTransport>();
        builder.Services.AddSingleton<IPlcGateway>(sp=>options.Mode switch
        {
            PlcMode.Offline=>new OfflineGateway(),
            PlcMode.Bench=>new SerializedPlcGateway(sp.GetRequiredService<BenchTransport>(),options,sp.GetRequiredService<TimeProvider>()),
            _=>new SerializedPlcGateway(new NModbusTransport(options),options,sp.GetRequiredService<TimeProvider>())
        });
        builder.Services.AddSingleton<SignalMonitor>();
        builder.Services.AddSingleton<MachineController>();
        builder.Services.AddHostedService<PlcWorker>();
        var app=builder.Build();
        app.Use(async (context,next)=>
        {
            // Local training workstation. Remote deployment requires a separate authentication design.
            var remote=context.Connection.RemoteIpAddress;
            if(remote is not null && !IPAddress.IsLoopback(remote))
            { context.Response.StatusCode=403;return; }
            var origin=context.Request.Headers.Origin.ToString();
            if(origin.Length>0 && (!Uri.TryCreate(origin,UriKind.Absolute,out var uri) ||
                !string.Equals(uri.Authority,context.Request.Host.Value,StringComparison.OrdinalIgnoreCase) ||
                uri.Scheme!=context.Request.Scheme))
            { context.Response.StatusCode=403;return; }
            if(context.Request.Method=="POST" && context.Request.Path.StartsWithSegments("/api") &&
                context.Request.Headers["X-HMI-Client"]!="local-hmi")
            { context.Response.StatusCode=403;return; }
            context.Response.Headers["X-Content-Type-Options"]="nosniff";
            context.Response.Headers["Content-Security-Policy"]="default-src 'self'; script-src 'self'; style-src 'self'; connect-src 'self'; img-src 'self' data:; frame-ancestors 'none'; base-uri 'self'";
            try { await next(); }
            catch(Exception ex) when (ex is ArgumentException or InvalidOperationException or IOException)
            {
                var status=ex is ArgumentException ? 400 : ex is IOException ? 503 : 409;
                await Results.Problem(title:ex.Message,statusCode:status).ExecuteAsync(context);
            }
        });
        app.UseDefaultFiles(); app.UseStaticFiles();
        app.MapGet("/api/state",(MachineController machine)=>machine.State);
        app.MapGet("/api/map",()=>new {inputs=PlcMap.Inputs,outputs=PlcMap.Outputs,signals=SignalCatalog.All,pollMs=options.PollMs});
        app.MapGet("/health",(MachineController machine)=>Results.Ok(new {application="ready",plcConnected=machine.State.Connected,source=machine.State.Source}));
        app.MapPost("/api/commands/{command}",async (string command,MachineController machine,CancellationToken ct)=>
            Results.Ok(await machine.CommandAsync(command,ct)));
        app.MapPost("/api/simulation",async (SimulationRequest request,MachineController machine,CancellationToken ct)=>
        {
            await machine.MutateSimulationAsync(request.Action,request.Name,request.Value,request.Size,ct);
            return Results.Ok(new {message="Sanal makine güncellendi."});
        });
        app.MapPost("/api/bench",(BenchRequest request,BenchTransport bench)=>
        {
            if(options.Mode!=PlcMode.Bench) return Results.NotFound();
            bench.SetOutput(request.Name,request.Value);return Results.Ok(new {message="Test çıkışı güncellendi; gerçek PLC bağlantısı yok."});
        });
        app.MapGet("/api/trace",(int? seconds,string? names,SignalMonitor monitor)=>monitor.Read(seconds??30,names));
        app.MapGet("/api/trace/csv",(int? seconds,string? names,SignalMonitor monitor)=>
            Results.File(System.Text.Encoding.UTF8.GetPreamble().Concat(System.Text.Encoding.UTF8.GetBytes(monitor.ExportCsv(seconds??30,names))).ToArray(),
                "text/csv; charset=utf-8","plc-signal-trace.csv"));
        app.MapPost("/api/trace/{action}",(string action,SignalMonitor monitor)=>
        {monitor.Control(action);return Results.Ok(new {message="Kayıt işlemi uygulandı; canlı PLC polling devam ediyor."});});
        app.MapPost("/api/bench/register",(BenchRegisterRequest request,BenchTransport bench)=>
        {
            if(options.Mode!=PlcMode.Bench)return Results.NotFound();
            bench.SetRegister(request.Name,request.Value);return Results.Ok(new {message="Test INT değeri güncellendi; PLC mantığı çalıştırılmadı."});
        });
        app.MapHub<MachineHub>("/hubs/machine");
        return app;
    }
}
public sealed record SimulationRequest(string Action,string? Name=null,bool? Value=null,ProductSize? Size=null);
public sealed record BenchRequest(string Name,bool Value);

public sealed record BenchRegisterRequest(string Name,short Value);
