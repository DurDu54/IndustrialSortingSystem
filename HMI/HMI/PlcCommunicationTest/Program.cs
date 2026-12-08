using System.Net.Sockets;
using NModbus;

const string ipAddress = "127.0.0.1";
const int port = 502;
const byte slaveId = 1;

const ushort startAddress = 8192;
const ushort stopAddress = 8193;
const ushort autoAddress = 8194;
const ushort jogAddress = 8195;

const ushort motorAddress = 0;
const ushort autoRunAddress = 10;

try
{
    using var client = new TcpClient();
    await client.ConnectAsync(ipAddress, port);

    var factory = new ModbusFactory();
    using var master = factory.CreateMaster(client);

    master.Transport.ReadTimeout = 3000;
    master.Transport.WriteTimeout = 3000;

    Console.WriteLine("PLC bağlantısı başarılı.");

    void WriteCoil(ushort address, bool value)
    {
        master.WriteSingleCoil(slaveId, address, value);
    }

    bool ReadCoil(ushort address)
    {
        return master.ReadCoils(slaveId, address, 1)[0];
    }

    async Task Pulse(ushort address)
    {
        WriteCoil(address, true);
        try
        {
            await Task.Delay(200);
        }
        finally
        {
            WriteCoil(address, false);
        }
    }

    void PrintStatus()
    {
        Console.WriteLine("------------------------");
        Console.WriteLine($"Auto Mode : {ReadCoil(autoAddress)}");
        Console.WriteLine($"Motor     : {ReadCoil(motorAddress)}");
        Console.WriteLine($"Auto Run  : {ReadCoil(autoRunAddress)}");
        Console.WriteLine("------------------------");
    }

    while (true)
    {
        Console.WriteLine();
        Console.WriteLine("1 - Auto Mode");
        Console.WriteLine("2 - Manual Mode");
        Console.WriteLine("3 - Start");
        Console.WriteLine("4 - Stop");
        Console.WriteLine("5 - Jog (1 saniye)");
        Console.WriteLine("6 - Durum Oku");
        Console.WriteLine("0 - Çıkış");
        Console.Write("Komut: ");

        switch (Console.ReadLine())
        {
            case "1":
                WriteCoil(autoAddress, true);
                break;

            case "2":
                WriteCoil(autoAddress, false);
                break;

            case "3":
                await Pulse(startAddress);
                break;

            case "4":
                await Pulse(stopAddress);
                break;

            case "5":
                WriteCoil(jogAddress, true);
                try
                {
                    await Task.Delay(500);
                    PrintStatus();
                    await Task.Delay(500);
                }
                finally
                {
                    WriteCoil(jogAddress, false);
                }
                break;

            case "6":
                break;

            case "0":
                WriteCoil(startAddress, false);
                WriteCoil(jogAddress, false);
                await Pulse(stopAddress);
                return;

            default:
                Console.WriteLine("Geçersiz komut.");
                continue;
        }

        await Task.Delay(200);
        PrintStatus();
    }
}
catch (Exception ex)
{
    Console.WriteLine($"HATA: {ex.Message}");
}
