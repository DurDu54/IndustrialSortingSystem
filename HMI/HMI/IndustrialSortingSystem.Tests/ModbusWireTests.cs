using System.Buffers.Binary;
using System.Net;
using System.Net.Sockets;
using IndustrialSortingSystem.Application;
using IndustrialSortingSystem.Domain;
using IndustrialSortingSystem.Infrastructure;
using Xunit;
namespace IndustrialSortingSystem.Tests;

/// <summary>Independent minimal Modbus/TCP test peer, not an OpenPLC replacement.</summary>
public sealed class ModbusWireTests
{
    [Fact] public async Task NModbusUsesZeroBasedCoilsAndAtomicSensorBatchOverTcp()
    {
        var listener=new TcpListener(IPAddress.Loopback,0);listener.Start();
        using var stop=new CancellationTokenSource(TimeSpan.FromSeconds(10));
        var coils=new bool[8300];coils[0]=true;coils[10]=true;coils[8194]=true;
        var functions=new List<byte>();
        var peer=Task.Run(async ()=>
        {
            using var socket=await listener.AcceptTcpClientAsync(stop.Token);
            var stream=socket.GetStream();
            try
            {
                while(!stop.IsCancellationRequested)
                {
                    var header=new byte[7];await stream.ReadExactlyAsync(header,stop.Token);
                    var length=BinaryPrimitives.ReadUInt16BigEndian(header.AsSpan(4));
                    var pdu=new byte[length-1];await stream.ReadExactlyAsync(pdu,stop.Token);
                    functions.Add(pdu[0]);var address=BinaryPrimitives.ReadUInt16BigEndian(pdu.AsSpan(1));
                    byte[] reply;
                    if(pdu[0]==1)
                    {
                        var count=BinaryPrimitives.ReadUInt16BigEndian(pdu.AsSpan(3));reply=new byte[2+(count+7)/8];reply[0]=1;reply[1]=(byte)(reply.Length-2);
                        for(var i=0;i<count;i++)if(coils[address+i])reply[2+i/8]|=(byte)(1<<(i%8));
                    }
                    else if(pdu[0]==3)
                    {
                        Assert.Equal(1024,address);
                        reply=new byte[18];reply[0]=3;reply[1]=16;
                        short[] values=[2,30,2,1,0,10,-1,0];
                        for(var i=0;i<8;i++) BinaryPrimitives.WriteInt16BigEndian(reply.AsSpan(2+i*2),values[i]);
                    }
                    else if(pdu[0]==5){coils[address]=pdu[3]==255;reply=pdu;}
                    else if(pdu[0]==15)
                    {var count=BinaryPrimitives.ReadUInt16BigEndian(pdu.AsSpan(3));for(var i=0;i<count;i++)coils[address+i]=(pdu[6+i/8]&(1<<(i%8)))!=0;reply=pdu[..5];}
                    else throw new InvalidOperationException("Unexpected Modbus function");
                    BinaryPrimitives.WriteUInt16BigEndian(header.AsSpan(4),(ushort)(reply.Length+1));
                    await stream.WriteAsync(header,stop.Token);await stream.WriteAsync(reply,stop.Token);
                }
            }
            catch(EndOfStreamException) { }
            catch(OperationCanceledException) when(stop.IsCancellationRequested) { }
        });
        try
        {
            var options=new PlcOptions{Mode=PlcMode.Modbus,Port=((IPEndPoint)listener.LocalEndpoint).Port,TimeoutMs=500};
            await using(var gateway=new SerializedPlcGateway(new NModbusTransport(options),options,TimeProvider.System))
            {
                var frame=await gateway.ReadAsync(stop.Token);Assert.True(frame.Output("Motor"));Assert.True(frame.Output("AutoRun"));Assert.True(frame.Inputs["Auto"]);Assert.Equal(30,frame.Registers!["TrackerState"]);Assert.Equal(-1,frame.Registers["PusherAFaultCode"]);
                await gateway.WriteAsync(PlcMap.Start,true,stop.Token);
                var simulation=new MachineSimulation();simulation.Reset(true);simulation.Override("HeightHigh",true);
                await gateway.WriteSensorsAsync(simulation.Sensors(),stop.Token);
                var after=await gateway.ReadAsync(stop.Token);Assert.True(after.Inputs["Start"]);Assert.True(after.Inputs["HeightHigh"]);Assert.True(after.Inputs["PusherAHome"]);
            }
            await peer;Assert.Contains((byte)15,functions);Assert.Contains((byte)5,functions);Assert.Contains((byte)1,functions);Assert.Contains((byte)3,functions);
        }
        finally{stop.Cancel();listener.Stop();}
    }
    [Fact] public async Task SilentPeerTimesOutAndDoesNotHangPolling()
    {
        var listener=new TcpListener(IPAddress.Loopback,0);listener.Start();
        var options=new PlcOptions{Mode=PlcMode.Modbus,Port=((IPEndPoint)listener.LocalEndpoint).Port,TimeoutMs=150};
        await using var gateway=new SerializedPlcGateway(new NModbusTransport(options),options,TimeProvider.System);
        var read=gateway.ReadAsync(default);
        using var peer=await listener.AcceptTcpClientAsync();
        try{await Assert.ThrowsAsync<IOException>(()=>read.WaitAsync(TimeSpan.FromSeconds(3)));}
        finally{listener.Stop();}
    }
}
