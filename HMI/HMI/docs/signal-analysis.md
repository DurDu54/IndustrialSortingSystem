# Canlı sensör izleme ve PLC sinyal analizi

## Ekranlar

- **Hat görünümü:** 12 sensör fiziksel konumda, ayrı algılama ışınlarıyla gösterilir. Yeşil = güncel TRUE/1, gri = güncel FALSE/0. Kesikli çerçeve ve “SON” = güncel olmayan son değer. Hiç okunmamış değer “—”dır. Pistonların ev/geri ve ileri konum sensörleri ayrıdır. Mavi motor/piston göstergeleri çıkış komutudur; sensör geri bildirimi değildir.
- **Sensör bilgisi:** fareyle üzerine gel veya Tab ile odaklan. Görev, birebir PLC değişken adı, PLC konumu ve sıfır tabanlı Modbus coil adresi görünür. Dar ekranlarda makine şeması yatay kaydırılabilir; etiketler küçültülmez.
- **Ürün algılama:** yalnızca PLC'de aktif okunan ürün sensörleri listelenir. Sensör zorlama açıkken bunun fiziksel ürün kanıtı olmadığı ayrıca belirtilir. Sanal ürün/piston geometrisi fizik modelidir; sensör ışıklarının kaynağı değildir.
- **PLC değişken izleme:** BOOL/INT, rol ve metin araması; son okunan değer, önceki farklı değer, Türkçe state anlamı, değişimin gözlendiği zaman ve son okuma. İlk gözlem için geçmiş değer/zaman uydurulmaz. Son simülatör yazımı ayrı sütundadır; uyuşmazlık renkle belirtilir. Okuma önce, simülasyon yazımı sonra yapıldığından kısa süreli fark normal olabilir.
- **Eğitim modu:** varsayılan kapalıdır. Makine kartından açılır/kapanır. `iTrackerState`, `iTrackedClass`, sınıflandırma ve piston state okumaları açıklanır. Beklenen koşul mevcut ST state sözlüğünden gelir. Sonraki state, kaçırılan pulse veya ürün sınıfı hesaplanmaz. Bağlantı kaybında güncel açıklama durur.

## Signal Trace

1. Sol menüden **Signal Trace** aç.
2. BOOL ve INT değişkenlerini seç; varsayılan altı sinyal önerisi kullanılabilir.
3. Son 10, 30, 60 veya 300 saniyeyi seç. Ekranda yerel saat gösterilir.
4. **Kaydı duraklat** geçmişi dondurur; canlı makine ve PLC okumaları devam eder. Bu kontrol sunucudaki tüm oturumlar için ortaktır.
5. **Kayda devam et** yeni bir kayıt segmenti başlatır. Duraklama aralığı doldurulmaz.
6. **Kaydı temizle** kayıt örnekleri ve olayları siler; PLC değişkenlerine ve canlı makineye dokunmaz.
7. **CSV dışa aktar** seçilen pencere ve değişkenlerin bütün saklanan örneklerini indirir. Zaman UTC ISO 8601, BOOL 0/1, INT signed 16-bit; veri kaynağı (Modbus/Bench), kalite ve segment dahildir. Bilinmeyen değer boş bırakılır.

Dijital ve sayısal grafikler örneklenmiş basamak eğrileridir. Örnekler arasında ara değer üretimi veya son örnekten bugüne uzatma yapılmaz. Kayıt segmenti değiştiğinde, değer bilinmediğinde veya örnekleme aralığı `max(3 × PollMs, 350 ms)` sınırını aştığında çizgi kesilir.

Olay günlüğü ilk gözlemi, gözlenen değişimi, bağlantı/kayıt boşluğunu ve kesinti sonrası yeniden gözlemi ayırır. İlk gözlem önceki durumun FALSE olduğu anlamına gelmez. Kesinti öncesi/sonrası farklı değer gözlenmesi aradaki gerçek geçiş sayısını/zamanını kanıtlamaz. Ekran seçili penceredeki son 500 olayı listeler; toplam olay sayısı yazılır.

Kayıt RAM'dedir; uygulama yeniden başlayınca silinir. Son 300 saniye, en çok 6002 örnek tutulur. Olay deposu 20000 kayıtla sınırlıdır; kapasite nedeniyle çıkarılan olay sayısı ekranda belirtilir. Duraklatılmış pencere korunur; devam edilince 300 saniyeden eski kayıtlar temizlenir.

## Polling sınırı

Mevcut PLC task süresi 20 ms; varsayılan polling hedefi 100 ms. `xClassificationValid`, `xProductComplete`, `xProductSortedPulse` gibi tek çevrimlik sinyaller ve kısa state'ler örnekler arasında kaçabilir. Trace bir PLC scan kayıt cihazı değildir. Yakalanmayan pulse'lar ve ara state'ler yeniden oluşturulmaz. Kalıcı üretim sayacı veya eksiksiz kenar kaydı gerekiyorsa PLC tarafında latch/counter/timestamp tasarımı ayrı geliştirme konusudur; bu çalışma PLC kodunu değiştirmez.

## Mimari ve veri kalitesi

FC01 coil blokları ve FC03 INT bloğu, aynı `NModbusTransport` ve `SerializedPlcGateway` kilidinden sırayla okunur. Her sensör, grafik veya tarayıcı için ayrı Modbus bağlantısı açılmaz. Signal Trace REST okumaları sadece sunucu belleğini okur. Bağlantı veya sample yaşı uygun değilse ışıklar aktif yeşil gösterilmez, son değerler güncel olarak sunulmaz. Üç ayrı Modbus isteği aynı PLC scan'inin atomik görüntüsü değildir.

Adres kaynağı mevcut `program.st` ve `ModbusServer.json` dosyalarıdır. `%MW0` başlangıcı `qwCount=1024` değerinden gelir. Yerel FC03 salt okunur probe başarılı oldu; PLC'ye test amacıyla register veya coil yazılmadı. [OpenPLC segmentleme kaynağı](https://github.com/Autonomy-Logic/openplc-runtime/blob/main/core/src/drivers/plugins/python/modbus_slave/simple_modbus.py) bu adresleme düzenini açıklar.

## API

- `GET /api/map`: adres/rol/açıklama kataloğu ve polling hedefi.
- `GET /api/state`, SignalR `MachineState`: canlı değerler, kalite, değişim zamanları, eğitim açıklaması ve son sensör yazım onayı.
- `GET /api/trace?seconds=30&names=Motor,TrackerState`: seçili geçmiş; cihaz erişimi yapmaz.
- `GET /api/trace/csv?seconds=60&names=ProductPresent,ProductClass`: UTF-8 BOM içeren CSV.
- `POST /api/trace/pause`, `/resume`, `/clear`: ortak kayıt yönetimi. Mevcut `X-HMI-Client: local-hmi` ve same-origin kısıtları geçerlidir.
- `POST /api/bench/register`: sadece Bench modunda elle verilen test INT değeri. Gerçek PLC register yazımı değildir.

## Doğrulama

2 Aralık 2026: 62 .NET testi + 5 saf grafik mantığı testi geçti. Tüm solution 0 hata, 0 uyarıyla derlendi. Testler FC03 signed INT, FC03 exception durumunda coil erişiminin korunması, izleme/kayıt ayrımı, zaman pencereleri, CSV, boşluklar, SignalR WebSocket analiz mesajı ve bilinmeyen state davranışını kapsar. Mevcut 218 PLC/konsol dosyası değişmedi.

Tarayıcı görsel doğrulaması önceki önizleme erişim kısıtı nedeniyle bu çalışmada yapılmadı. Gerçek PLC'de yeni state geçişlerini tetikleyen canlı kontrol testi yapılmadı; INT kontrolü salt okunur erişimle sınırlıdır.
