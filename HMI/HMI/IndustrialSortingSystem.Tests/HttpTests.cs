using System.Net;
using System.Net.Http.Json;
using System.Text.Json;
using IndustrialSortingSystem.Application;
using Microsoft.AspNetCore.Builder;
using Microsoft.AspNetCore.TestHost;
using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.DependencyInjection;
using Xunit;
namespace IndustrialSortingSystem.Tests;
public sealed class HttpTests
{
    private static async Task<WebApplication> Start(string mode="Offline")
    {
        var app=HmiHost.Build([],b=>{b.WebHost.UseTestServer();b.Configuration.AddInMemoryCollection(new Dictionary<string,string?>{{"Plc:Mode",mode},{"Plc:PollMs","50"}});});
        await app.StartAsync();return app;
    }
    [Fact] public async Task OfflineStateIsHonestAndCommandsConflict()
    {await using var app=await Start();var client=app.GetTestClient();var state=await client.GetFromJsonAsync<JsonElement>("/api/state");Assert.False(state.GetProperty("connected").GetBoolean());client.DefaultRequestHeaders.Add("X-HMI-Client","local-hmi");var response=await client.PostAsJsonAsync("/api/commands/start",new{});Assert.Equal(HttpStatusCode.Conflict,response.StatusCode);}
    [Fact] public async Task CrossOriginAndUnmarkedWritesAreRejected()
    {await using var app=await Start();var c=app.GetTestClient();Assert.Equal(HttpStatusCode.Forbidden,(await c.PostAsJsonAsync("/api/commands/start",new{})).StatusCode);c.DefaultRequestHeaders.Add("X-HMI-Client","local-hmi");c.DefaultRequestHeaders.Add("Origin","https://unrelated.example");Assert.Equal(HttpStatusCode.Forbidden,(await c.PostAsJsonAsync("/api/commands/start",new{})).StatusCode);}
    [Fact] public async Task SignalRNegotiatesAndBenchIsNotExposedInOfflineMode()
    {await using var app=await Start();var c=app.GetTestClient();var response=await c.PostAsync("/hubs/machine/negotiate?negotiateVersion=1",null);Assert.Equal(HttpStatusCode.OK,response.StatusCode);var data=await response.Content.ReadFromJsonAsync<JsonElement>();Assert.True(data.TryGetProperty("connectionToken",out _));c.DefaultRequestHeaders.Add("X-HMI-Client","local-hmi");Assert.Equal(HttpStatusCode.NotFound,(await c.PostAsJsonAsync("/api/bench",new{name="Motor",value=true})).StatusCode);}
    [Fact] public async Task BenchCanDrivePlantWithoutClaimingRealPlc()
    {await using var app=await Start("Bench");var m=app.Services.GetRequiredService<MachineController>();await m.TickAsync(default);var c=app.GetTestClient();c.DefaultRequestHeaders.Add("X-HMI-Client","local-hmi");Assert.Equal(HttpStatusCode.OK,(await c.PostAsJsonAsync("/api/simulation",new{action="enable"})).StatusCode);Assert.Equal(HttpStatusCode.OK,(await c.PostAsJsonAsync("/api/bench",new{name="AutoRun",value=true})).StatusCode);await m.TickAsync(default);Assert.Equal(HttpStatusCode.OK,(await c.PostAsJsonAsync("/api/simulation",new{action="add",size="Small"})).StatusCode);Assert.Equal(HttpStatusCode.Conflict,(await c.PostAsJsonAsync("/api/simulation",new{action="add",size="Large"})).StatusCode);Assert.Equal("Bench",m.State.Source);Assert.NotNull(m.State.Simulation.Product);}
    [Fact] public async Task InvalidProductSizeIsRejected()
    {await using var app=await Start("Bench");var m=app.Services.GetRequiredService<MachineController>();await m.TickAsync(default);var c=app.GetTestClient();c.DefaultRequestHeaders.Add("X-HMI-Client","local-hmi");await c.PostAsJsonAsync("/api/simulation",new{action="enable"});await c.PostAsJsonAsync("/api/bench",new{name="AutoRun",value=true});await m.TickAsync(default);Assert.Equal(HttpStatusCode.BadRequest,(await c.PostAsJsonAsync("/api/simulation",new{action="add",size=999})).StatusCode);}

    [Fact] public async Task TraceEndpointsSupportSelectionPauseClearAndCsv()
    {
        await using var app=await Start("Bench");var m=app.Services.GetRequiredService<MachineController>();await m.TickAsync(default);
        var c=app.GetTestClient();c.DefaultRequestHeaders.Add("X-HMI-Client","local-hmi");
        var trace=await c.GetFromJsonAsync<JsonElement>("/api/trace?seconds=30&names=Motor,TrackerState");
        Assert.Equal("Bench",trace.GetProperty("source").GetString());Assert.Equal(2,trace.GetProperty("signals").GetArrayLength());
        Assert.Equal(HttpStatusCode.OK,(await c.PostAsync("/api/trace/pause",null)).StatusCode);
        var paused=await c.GetFromJsonAsync<JsonElement>("/api/trace?seconds=30&names=Motor");Assert.False(paused.GetProperty("recording").GetBoolean());
        var csv=await c.GetAsync("/api/trace/csv?seconds=30&names=Motor");Assert.Equal("text/csv",csv.Content.Headers.ContentType!.MediaType);Assert.Contains("xConveyorMotor",await csv.Content.ReadAsStringAsync());
        Assert.Equal(HttpStatusCode.BadRequest,(await c.GetAsync("/api/trace?seconds=99")).StatusCode);
        Assert.Equal(HttpStatusCode.BadRequest,(await c.GetAsync("/api/trace?names=unknown")).StatusCode);
        await c.PostAsync("/api/trace/clear",null);
        var cleared=await c.GetFromJsonAsync<JsonElement>("/api/trace?seconds=30&names=Motor");Assert.Equal(0,cleared.GetProperty("samples").GetArrayLength());
        Assert.Equal(HttpStatusCode.OK,(await c.PostAsync("/api/trace/resume",null)).StatusCode);
    }
    [Fact] public async Task SignalRStreamIncludesAnalysisFromTheSameController()
    {
        await using var app=await Start("Bench");await app.Services.GetRequiredService<MachineController>().TickAsync(default);
        var wsClient=app.GetTestServer().CreateWebSocketClient();using var ct=new CancellationTokenSource(TimeSpan.FromSeconds(3));
        using var socket=await wsClient.ConnectAsync(new Uri("ws://localhost/hubs/machine"),ct.Token);
        var handshake=System.Text.Encoding.UTF8.GetBytes("{\"protocol\":\"json\",\"version\":1}\u001e");
        await socket.SendAsync(handshake,System.Net.WebSockets.WebSocketMessageType.Text,true,ct.Token);
        var received=new System.Text.StringBuilder();var buffer=new byte[65536];
        while(!received.ToString().Contains("lastChangeObservedAt"))
        {var chunk=await socket.ReceiveAsync(buffer,ct.Token);received.Append(System.Text.Encoding.UTF8.GetString(buffer,0,chunk.Count));}
        Assert.Contains("MachineState",received.ToString());Assert.Contains("TrackerState",received.ToString());Assert.Contains("Bench",received.ToString());
        socket.Abort();
    }
}
