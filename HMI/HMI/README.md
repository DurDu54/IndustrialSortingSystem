# IndustrialSortingSystem · Web HMI & Machine Simulator

Mevcut OpenPLC ayırma hattı için .NET 10, NModbus 3.0.83, SignalR, canlı sensör analizi ve SVG tabanlı yerel kontrol merkezi.

**Makineyi PLC yönetir. HMI komut verir. Simülatör fiziksel makineyi taklit eder.**

Bu solution, mevcut `PlcCommunicationTest` projesini korur. PLC'nin Ladder/ST programları, 20 ms task süresi, değişken isimleri ve buffer mapping ayarları değiştirilmez. Sınıflandırma ve piston sıralama algoritmaları .NET içinde tekrar yazılmaz.

## Çalıştırma

.NET 10 SDK gerekir. Rider / Visual Studio'da `HMI.sln` dosyasını aç ve başlangıç projesini **IndustrialSortingSystem.Web** seç.

Terminalde, bu README'nin bulunduğu solution klasöründen:

```sh
dotnet restore HMI.sln
dotnet build HMI.sln
dotnet test HMI.sln --no-build
dotnet run --project IndustrialSortingSystem.Web --launch-profile Offline
```

Ekran: **http://127.0.0.1:5080**. İlk mod çevrimdışı önizlemedir; PLC bağlantısı veya simüle edilmiş canlı PLC verisi iddia etmez. Tarayıcı internet bağlantısına ihtiyaç duymaz; resmi SignalR istemcisi projeye dahildir.

### Mevcut OpenPLC'ye bağlanma

```sh
dotnet run --project IndustrialSortingSystem.Web --launch-profile OpenPLC
```

`appsettings.json` varsayılanı `127.0.0.1:502`, unit ID `1`. Bu adres, **.NET uygulamasının çalıştığı makineyi** belirtir. Uygulama uzaktaki bir konteynerde veya bulutta çalışıyorsa kullanıcının Mac'indeki PLC anlamına gelmez. Docker port yönlendirmesini ve gerçek PLC konumunu ayrıca kontrol et.

Farklı endpoint için:

```sh
dotnet run --project IndustrialSortingSystem.Web --launch-profile OpenPLC -- --Plc:Host=192.168.1.50 --Plc:Port=502
```

1. `PlcCommunicationTest` veya başka bir HMI aynı anda komut yazmasın. OpenPLC'deki Force değerlerini kaldır.
2. **Operatör paneli**: PLC bağlantısını ve duruş durumunu kontrol et.
3. **Sanal makine**: hat durmuşken `Simülatörü bağla`. Bu işlem `%MX1.0..%MX2.3` sensörlerini uygulamanın kontrolüne verir.
4. **Operatör paneli**: `Otomatik`, ardından `Başlat`.
5. `AutoRun` etkinleşince **Sanal makine** sekmesinden tek bir küçük/orta/büyük ürün ekle.
6. PLC çıkışına göre konveyör hareket eder. Ürün ölçüm alanından ayrıldığında PLC sınıflandırır. Piston çıkışı varsa ilgili piston ilerler ve simülatör son konum/çıkış sensörlerini üretir.
7. Sonraki ürün için mevcut ürünün çıkmasını, PLC takibinin boşalmasını ve pistonların eve dönmesini bekle.
8. İşin sonunda `Durdur` komutunu ver; motorun ve AutoRun'ın kapandığını gör.

Bağlantı kurulurken/yenilenirken Start, Stop, Jog ve iki reset coil'i FALSE'a çekilir. Böylece belirsiz durumda kalmış darbe komutları yeniden oynatılmaz. **Modbus modunun ilk bağlantısı bu temizlik yazımlarını içerir.** Simülatör bağlanmadan döngüsel sensör yazımı başlamaz; operatör komutları yine kullanılabilir.

### PLC olmadan test tezgâhı

```sh
dotnet run --project IndustrialSortingSystem.Web --launch-profile Bench
```

Ekran açıkça **TEST TEZGÂHI — Gerçek PLC bağlı değil** der. Burada PLC programı çalışmaz, Start motoru otomatik çalıştırmaz. Hat durmuşken simülatörü bağla; test panelinde `AutoRun` ve `Motor` çıkışlarını aç, bir ürün ekle. A veya B istasyonunda `PusherAExtend` / `PusherBExtend` vererek fiziksel tepkiyi izle; sonra extend'i kapatıp retract'ı açarak eve getir. Çelişkili extend/retract çıkışları kurtarma gerektirir.

Ürün boyutundan bağımsız bir pistonla ürünü başka çıkışa itebilmek kasıtlıdır: simülatör karar vermiyor, fiziksel çıkışları takip ediyor. PLC doğruluğunun kabul testi gerçek OpenPLC ile ayrıca yapılır.

## Solution yapısı

| Proje | Görev |
| --- | --- |
| `PlcCommunicationTest` | Korunan ilk haberleşme konsolu |
| `IndustrialSortingSystem.Domain` | Coil haritası, ürün ve fizik modeli; dış bağımlılık yok |
| `IndustrialSortingSystem.Application` | Operatör komutları, tek makine durumu, darbeler ve simülasyon koordinasyonu |
| `IndustrialSortingSystem.Infrastructure` | NModbus TCP, seri erişim, yeniden bağlantı, çevrimdışı/test adaptörleri |
| `IndustrialSortingSystem.Web` | REST API, SignalR, arka plan izleme, Türkçe SVG HMI |
| `IndustrialSortingSystem.Tests` | Birim, HTTP, eşzamanlılık ve gerçek TCP protokol testleri |

## Tasarım kararları

- **Tek bağlantı, seri erişim:** okuma/yazma/yeniden bağlanma aynı `SemaphoreSlim` ile korunur. NModbus master'ına eşzamanlı erişim olmaz.
- **Tek sunucu simülasyonu:** her tarayıcı aynı durumu izler. Sekme kapatmak darbe bırakma işini iptal etmez. Start/Stop/Reset yaklaşık 200 ms, Jog yaklaşık 500 ms; bırakma ilk uygun izleme turunda olur.
- **Sensörler tek pakette:** bitişik 12 sensör FC15 ile yazılır; düşük/yüksek sensörlerin ayrı istekler arasında tutarsız görünmesi önlenir. Runtime'ın FC15 desteği yerel kabul testinde ayrıca doğrulanmalıdır.
- **Bağlantı kaybı:** eski veriler eski olarak işaretlenir, fizik donar ve yeniden bağlanınca otomatik devam etmez. `Durdur` → motor/AutoRun kapalı → `Hattı hazırla` → yeni Start gerekir. Hazırlama, sanal ürünü kaldırır, pistonları ev konumuna alır, zorlamaları kaldırır ve PLC reset girişlerine darbe verir.
- **Komut onayı:** HTTP başarısı coil yazımının onayıdır; PLC'nin motoru çalıştırdığının garantisi değildir. Sonuç canlı çıkışlardan izlenir.
- **Sayaç:** tamamlanan ürün, fizik modelinin oturum sayacıdır. Tek PLC çevrimi süren `ProductSortedPulse` örneklemede kaçabilir; bu sinyalden üretim sayacı türetilmez.
- **Yerel erişim:** uygulama loopback adresinde dinler; uzak istemciler ve farklı origin yazımları reddedilir. Kullanıcı/rol sistemi içeren ağ yayını bu sürümün kapsamı değildir.

Eğitim ve portföy uygulamasıdır. Ağ kesildiğinde uzaktaki PLC'nin durduğu garanti edilemez; son sensör/çıkış durumu PLC'de kalabilir. Donanımsal acil durdurma, PLC watchdog ve birleşik AlarmManager bu HMI'nin yerine getirdiği işlevler değildir. Mevcut PLC programında her arıza `xFaultAction`'a otomatik bağlanmış değildir. Uygulamayı kapatmadan hattı durdur; kapanış yalnızca momentary coil temizliğini en iyi çabayla dener.

## Ayrıntılar

- [Mimari ve öğrenme sırası](docs/architecture.md)
- [Adres haritası ve doğrulama durumu](docs/plc-map.md)
- [Canlı sensör, Signal Trace ve eğitim modu](docs/signal-analysis.md)
- [Yerel kabul testi](docs/acceptance.md)
- [Mevcut kaynakları koruma kontrolü](docs/source-preservation.json)
- [Üçüncü taraf bileşenleri](THIRD-PARTY-NOTICES.md)

Salt okunur PLC adres erişim kontrolü için `python3 scripts/read-plc.py --host 127.0.0.1 --port 502` kullanılabilir. Bu komut coil yazmaz ve bitlerin anlamını/fiziksel davranışını tek başına doğrulamaz.

## Canlı analiz

**Hat görünümü** 12 sensörün konumunu, algılama ışınını ve PLC'den okunan TRUE/FALSE · 1/0 değerini gösterir. Yeşil sensör geri bildirimi, mavi motor/piston komutudur. Üzerine gelince veya klavyeyle odaklanınca görevi ve adresleri görünür. **Eğitim modu** anahtarı, mevcut PLC state değerlerinden açıklama sunar.

**PLC değişken izleme** sekmesinde BOOL ve INT okumaları, Türkçe state açıklamaları, önceki farklı değer, değişikliğin gözlendiği zaman ve son okuma zamanı bulunur. Sensörlerde son onaylanmış simülatör yazımı ayrıca gösterilir.

**Signal Trace** sekmesinden değişkenleri seç; 10/30/60/300 saniyelik geçmişi incele, kaydı duraklat/devam ettir/temizle veya CSV indir. Kayıt sunucuda ortaktır; duraklatma canlı izlemeyi durdurmaz. Bağlantı ve örnekleme boşlukları doldurulmaz. Ayrıntılar `docs/signal-analysis.md` içindedir.

Grafik mantığı testleri (Node.js varsa): `node --test scripts/trace-tests.cjs`.
