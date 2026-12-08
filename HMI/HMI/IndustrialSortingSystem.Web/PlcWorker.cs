using IndustrialSortingSystem.Application;
using Microsoft.AspNetCore.SignalR;
namespace IndustrialSortingSystem.Web;
public sealed class MachineHub(MachineController machine) : Hub
{
    public override async Task OnConnectedAsync()
    {
        await Clients.Caller.SendAsync("MachineState",machine.State,Context.ConnectionAborted);
        await base.OnConnectedAsync();
    }
}
public sealed class PlcWorker(MachineController machine,PlcOptions options,IHubContext<MachineHub> hub,ILogger<PlcWorker> logger) : BackgroundService
{
    protected override async Task ExecuteAsync(CancellationToken stoppingToken)
    {
        using var timer=new PeriodicTimer(TimeSpan.FromMilliseconds(options.PollMs));
        bool? previous=null;
        try
        {
            do
            {
                await machine.TickAsync(stoppingToken);
                var state=machine.State;
                if(previous!=state.Connected)
                {
                    logger.LogInformation("PLC connection changed: {Connected}; Source={Source}; Detail={Detail}",state.Connected,state.Source,state.ConnectionError);
                    previous=state.Connected;
                }
                await hub.Clients.All.SendAsync("MachineState",state,stoppingToken);
            } while(await timer.WaitForNextTickAsync(stoppingToken));
        }
        catch(OperationCanceledException) when(stoppingToken.IsCancellationRequested) { }
        finally
        {
            if(options.Mode!=PlcMode.Offline)
            {
                using var cleanup=new CancellationTokenSource(TimeSpan.FromSeconds(2));
                try { await machine.ShutdownAsync(cleanup.Token); }
                catch(Exception ex) { logger.LogWarning(ex,"Momentary coil cleanup could not be confirmed on shutdown."); }
            }
        }
    }
}
