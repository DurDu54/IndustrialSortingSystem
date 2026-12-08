# IndustrialSortingSystem

**OpenPLC ile ürün sınıflandırma ve ayırma hattı; .NET 10 tabanlı web HMI, sanal makine ve canlı sinyal izleme.**

Bu kişisel eğitim ve portföy projesi, yazılım mühendisliği ile endüstriyel otomasyonu aynı uygulamada buluşturur. Konveyördeki ürünler sensör bilgileriyle küçük, orta veya büyük olarak sınıflandırılır; iki piston ve düz geçiş hattıyla ilgili çıkışa yönlendirilir.

Depo; PLC kaynaklarını, ilk Modbus haberleşme konsolunu, katmanlı .NET uygulamasını, testleri ve teknik dokümantasyonu birlikte içerir. Geliştirme devam etmektedir; saha devreye alması tamamlanmış bir ürün değildir.

## Ekran görüntüleri

Görüntüler 8 Aralık 2026 tarihinde uygulamanın **Bench / Test Tezgâhı** modundan alınmıştır. Gerçek PLC bağlı değildir; görünen değerler test belleğine aittir. Bu görseller, gerçek PLC ile otomatik ayırma kabul testinin kanıtı değildir.

![Operatör paneli - Bench modunda HMI ve hat görünümü](docs/screenshots/01-operator-panel.jpg)

<details>
<summary>Sanal makine, I/O izleme ve Signal Trace ekranları</summary>

### Sanal makine
![Sanal makine - Bench modu](docs/screenshots/02-machine-simulator.jpg)

### I/O izleme
![BOOL ve INT değişken izleme - Bench modu](docs/screenshots/03-io-monitor.jpg)

### Signal Trace
![Zaman ekseninde sinyal izleme - Bench modu](docs/screenshots/04-signal-trace.jpg)

</details>

## Projede neler var?

- **PLC kontrolü:** Ladder Diagram (LD) ve Structured Text (ST), modüler POU / fonksiyon blokları, otomatik ve manuel çalışma, konveyör kontrolü.
- **Ürün ayırma:** sensör tabanlı ölçüm, üç ürün sınıfı, ürün takibi, piston sıralaması ve hata durumları.
- **Web HMI:** Türkçe operatör paneli, başlatma/durdurma, mod seçimi, reset ve mevcut sürümde 0,5 saniyelik Jog darbesi.
- **Sanal makine:** konveyör ve piston fizik modeli, 12 sensörün geri bildirimi, sensör zorlama ve piston sıkışması denemeleri.
- **Canlı izleme:** BOOL / signed INT değerleri, PLC ve Modbus adresleri, önceki değer ve gözlem zamanı, eğitim açıklamaları.
- **Signal Trace:** 10/30/60/300 saniyelik kayıt pencereleri, olay listesi, duraklatma ve CSV dışa aktarma.
- **Haberleşme:** Modbus TCP üzerinden merkezi okuma/yazma; SignalR ile tarayıcıya durum aktarımı.

## Kontrol akışı

```mermaid
flowchart LR
    U[Operatör / Tarayıcı] <-->|HTTP ve SignalR| H[.NET Web HMI]
    H <-->|Modbus TCP| P[OpenPLC Runtime]
    P --> L[LD ve ST kontrol mantığı]
    L --> O[Motor ve piston komutları]
    O --> S[Sanal makine fizik modeli]
    S -->|Sensör geri bildirimi| H
```

Sınıflandırma ve sıralama kararları PLC programındadır. .NET fizik modeli, motor ve piston çıkışlarına göre makinenin tepkisini hesaplar. **Bench modunda PLC programı çalışmaz; çıkışlar test kontrollerinden elle verilir.**

| Ölçüm | Sınıf | Hedef |
| --- | --- | --- |
| Alt sensör 0, üst sensör 0 | Küçük | Piston A çıkışı |
| Alt sensör 1, üst sensör 0 | Orta | Piston B çıkışı |
| Alt sensör 1, üst sensör 1 | Büyük | Düz çıkış |
| Alt sensör 0, üst sensör 1 | Geçersiz kombinasyon | Hata durumu |

## Teknolojiler

| Alan | Teknolojiler |
| --- | --- |
| PLC | OpenPLC Editor, OpenPLC Runtime v4, IEC 61131-3, LD, ST |
| Uygulama | C#, .NET 10, ASP.NET Core, SignalR |
| Haberleşme | Modbus TCP, NModbus 3.0.83 |
| Arayüz | HTML, CSS, JavaScript, SVG |
| Test | xUnit, ASP.NET Core TestHost, TCP protokol testleri, Node.js test çalıştırıcısı |

## Klasör yapısı

```text
IndustrialSortingSystem/
├── project.json                 # OpenPLC proje tanımı; 20 ms çevrim
├── devices/                     # Runtime ve Modbus buffer eşlemesi
├── pous/
│   ├── programs/                # PRG_SortingLine.ld
│   └── function-blocks/         # Konveyör, mod, ölçüm, sınıflandırma, takip, piston
├── HMI/HMI/
│   ├── HMI.sln
│   ├── PlcCommunicationTest/    # İlk Modbus konsol uygulaması
│   ├── IndustrialSortingSystem.Domain/
│   ├── IndustrialSortingSystem.Application/
│   ├── IndustrialSortingSystem.Infrastructure/
│   ├── IndustrialSortingSystem.Web/
│   ├── IndustrialSortingSystem.Tests/
│   ├── docs/                   # Mimari, adres haritası, kabul testleri
│   └── scripts/                # Salt okunur PLC kontrolü ve grafik testleri
└── docs/screenshots/            # Uygulama ekran görüntüleri
```

Derleme çıktıları (`build`, `bin`, `obj`), yerel IDE ayarları ve geçici dosyalar Git'e dahil edilmez. Kaynak klasör yapısı korunmuştur; boş `datatypes` klasörü Git tarafından izlenmez.

## Hızlı başlangıç

Gereksinim: **.NET 10 SDK** (`global.json`: 10.0.100, latestFeature). JavaScript testleri için Node.js 18 veya üzeri gerekir. Çevrimdışı önizleme ve Bench modu için OpenPLC gerekmez.

Depoyu indirdikten sonra kök dizinde:

```sh
cd HMI/HMI
dotnet restore HMI.sln
dotnet build HMI.sln
dotnet test HMI.sln --no-build
dotnet run --project IndustrialSortingSystem.Web --launch-profile Offline
```

Tarayıcı: **http://127.0.0.1:5080**

| Profil | Kullanım |
| --- | --- |
| `Offline` | PLC bağlantısı olmadan arayüz önizlemesi |
| `Bench` | Gerçek PLC olmadan test belleği ve sanal fizik denemeleri |
| `OpenPLC` | Çalışan OpenPLC Runtime'a Modbus TCP bağlantısı |

PLC olmadan test tezgâhını açmak için:

```sh
dotnet run --project IndustrialSortingSystem.Web --launch-profile Bench
```

Hat durmuşken **Sanal makine → Simülatörü bağla** seçilir. Test tezgâhında `AutoRun` ve `Motor` çıkışları elle açılarak ürün hareketi denenebilir. Bench modunda Başlat komutu bir PLC programı çalıştırmaz; ayırma için piston çıkışları da elle verilmelidir.

## OpenPLC ile çalıştırma

1. OpenPLC Editor'de deponun kökündeki `project.json` dosyasını açın.
2. `OpenPLC Runtime v4` hedefini, `PRG_SortingLine` programını ve `T#20ms` görev süresini kontrol edin; projeyi kendi runtime ortamınız için derleyip yükleyin.
3. Modbus TCP portunu ve `devices/servers/ModbusServer.json` içindeki buffer mapping ayarlarını koruyun. Varsayılan HMI bağlantısı `127.0.0.1:502`, unit ID `1` değerlerini kullanır. Docker kullanılıyorsa port erişimi ayrıca yapılandırılmalıdır.
4. Aynı anda başka bir konsol/HMI komut yazmasın; OpenPLC'deki Force değerlerini kaldırın.
5. HMI'yi açın:

```sh
cd HMI/HMI
dotnet run --project IndustrialSortingSystem.Web --launch-profile OpenPLC
```

Farklı bir PLC adresi için:

```sh
dotnet run --project IndustrialSortingSystem.Web --launch-profile OpenPLC -- --Plc:Host=192.168.1.50 --Plc:Port=502
```

`127.0.0.1`, .NET uygulamasının çalıştığı makineyi ifade eder. OpenPLC profilinin ilk bağlantısında darbe komutlarını temizleyen yazımlar yapılır. Salt okunur kontrol için [read-plc.py](HMI/HMI/scripts/read-plc.py) kullanılabilir.

Operatör adımları ve ayrıntılı senaryolar: [HMI kullanım kılavuzu](HMI/HMI/README.md) ve [yerel kabul testi](HMI/HMI/docs/acceptance.md).

## Doğrulama

8 Aralık 2026 tarihinde bu kaynaklarla yapılan kontroller:

| Kontrol | Sonuç |
| --- | --- |
| .NET test çalıştırması | 62 başarılı, 0 başarısız, 0 atlanan |
| JavaScript Signal Trace testleri | 5 başarılı, 0 başarısız |
| HMI başlangıcı | Bench modunda başarılı |
| Görsel kontrol | Operatör paneli, sanal makine, I/O izleme, Signal Trace açıldı |
| Gerçek PLC ile uçtan uca ayırma | Bu doğrulamada çalıştırılmadı |

Tekrar çalıştırmak için `HMI/HMI` dizininde:

```sh
dotnet test HMI.sln
node --test scripts/trace-tests.cjs
```

## Mevcut sınırlar ve geliştirme alanları

- Tek ürünlü eğitim hattıdır; eşzamanlı çoklu ürün koordinasyonu tamamlanmamıştır.
- Jog, mevcut web HMI sürümünde **500 ms darbe** olarak uygulanır. Basılı tutma/bırakma davranışına dönüştürülmesi geliştirme konusudur.
- PLC görevi 20 ms, HMI polling hedefi 100 ms'dir. Tek çevrimlik olaylar ve ara durumlar kaçabilir.
- Tamamlanan ürün göstergesi simülasyon oturum sayacıdır; kalıcı PLC üretim sayacı değildir.
- Birleşik AlarmManager, PLC haberleşme watchdog'u ve saha güvenlik doğrulaması tamamlanmamıştır. Uygulamadaki Durdur komutu donanımsal acil durdurma yerine geçmez.
- Gerçek PLC ile FC15 sensör yazımı, üç ürün sınıfı ve bağlantı kaybı senaryoları yerel kabul testleriyle ayrıca doğrulanmalıdır.
- Siemens TIA Portal / WinCC entegrasyonu bu deponun mevcut uygulaması değildir.

## Teknik dokümanlar

- [HMI çalıştırma ve kullanım](HMI/HMI/README.md)
- [Katmanlar ve mimari kararlar](HMI/HMI/docs/architecture.md)
- [PLC / Modbus adres haritası](HMI/HMI/docs/plc-map.md)
- [Canlı sensör analizi ve Signal Trace](HMI/HMI/docs/signal-analysis.md)
- [Kabul testi senaryoları](HMI/HMI/docs/acceptance.md)
- [Önceki doğrulama kayıtları](HMI/HMI/docs/verification.md)
- [Üçüncü taraf bileşenleri ve lisansları](HMI/HMI/THIRD-PARTY-NOTICES.md)

**Geliştiren:** Mücahit Durdu
