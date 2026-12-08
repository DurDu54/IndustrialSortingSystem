# Mimari ve öğrenme sırası

```mermaid
flowchart LR
  Browser["Türkçe HMI · SVG"] -->|REST komut| Web[ASP.NET Core]
  Web --> Application[MachineController]
  Application --> Domain[MachineSimulation]
  Application --> Gateway[SerializedPlcGateway]
  Gateway -->|NModbus · FC01/03/05/15| PLC[Mevcut OpenPLC]
  Application -->|durum| Hub[SignalR]
  Hub --> Browser
```

## Domain: fizik ve adres sözlüğü

`PlcMap` altı doğrulanmış adresi ve yerel kaynaklardan çıkarılmış ek adresleri tek yerde tutar. FC05 için yazılabilir giriş listesi kapalıdır; HMI, motor veya pistonun QX çıkışına keyfi yazamaz. MW0–MW7 aynı bağlantı/kilit içinde 1024–1031 holding register aralığından FC03 ile okunur. Register yazımı yoktur.

`MachineSimulation` yalnızca fiziksel davranışları hesaplar: motor çıkışı taşıma yapar, uzat/geri çek çıkışları piston konumunu değiştirir. Ürün boyutu ölçüm sensörlerini etkiler. Ürün sınıfını belirleyen veya sınıfa göre pistonu çalıştıran kod yoktur. Mekanik modelde piston istasyonu, piston ilerlerken ürünü tutar; çıkış rampası pasif boşalır. Bu idealize fizik modeli gerçek makinenin mekanik ayrıntıları değildir.

Normalize konumlar: ölçüm 0,12–0,24; A istasyonu 0,48; B istasyonu 0,72; düz çıkış 1,00. Hız 0,10 hat/s, piston hareketi 0,5 s, çıkış sensörü yaklaşık 0,6 s. Poll gecikmesi en fazla 100 ms fizik adımına kırpılır; sensör bölgesi atlanmaz. Yüksek poll süresi fiziksel ilerlemeyi yavaşlatabilir.

## Application: tek durum sahibi

`MachineController` tüm simülasyon değişikliklerini seri yürütür. Aynı anda ürün ekleyen iki istemciden yalnızca biri başarılı olur. Start/Stop/Jog/reset coil'lerinin bırakılma zamanı sunucuda tutulur; HMI sekmesine bağlı değildir. Stop, bekleyen Start ve Jog'u da bırakır.

İzleme döngüsü sırası: süresi dolan komutları bırak → coil durumlarını oku → fizik adımı → sensör çerçevesini yaz → immutable durum kopyasını yayınla. Giriş/çıkış ve register okumaları üç Modbus isteğidir; tüm PLC değişkenleri için aynı scan'in atomik görüntüsü iddia edilmez.

Bağlantı hatasında en son okuma zamanı korunur, durum bağlantısız olur. Sensör simülasyonu önceki konumunda donar. Bağlantı geri geldiğinde hata mandalı korunur. `Hattı hazırla` ancak motor ve AutoRun kapalıyken çalışır; bu sanal makinenin elle başlangıca alınmasıdır.

## Infrastructure: haberleşme sınırı

`SerializedPlcGateway` tek Modbus master için eşzamanlı erişimi engeller. Kayıp bağlantıya yazma işlemleri bağlanıp tekrar denenmez; yalnızca okuma döngüsü yeniden bağlanır. Başarısı belirsiz TRUE komutları yeniden gönderilmez. Yeniden bağlantıda tüm darbe adresleri FALSE'a çekilmeden sağlıklı veri yayınlanmaz.

NModbus 3.0.83 mevcut konsol projesiyle aynıdır. TCP timeout'larının uygulanması için senkron NModbus çağrıları bir görevde çalıştırılır; iptal soketi kapatır, görev tamamlanmadan erişim kilidi bırakılmaz. Böylece iptal edilen işlem arka planda sürerken yeni bir işlem aynı master'a erişemez. Otomatik NModbus tekrar sayısı sıfırdır.

Bench adaptörü sadece elle değiştirilebilen coil belleğidir. PLC Ladder/ST'nin ikinci bir kopyası değildir. Offline adaptörü açıkça bağlantı yok hatası üretir.

## Web: görüntü ve komut

REST yalnızca tanımlı komutları kabul eder. `400` hatalı istek, `409` makine durumu uygun değil, `503` haberleşme hatasıdır. Başarılı yanıt motor hareketi anlamına gelmez. SignalR tüm tarayıcılara aynı durumu taşır; istemci yeniden bağlanmayı dener, 2,5 s güncelleme yoksa kontrolü kilitler.

Ekran: operatör kontrolü, SVG makine görünümü, ürün ekleme, sensör zorlaması, piston sıkışması, I/O haritası ve canlı alarm listesi. Alarm geçmişi kalıcı değildir; işlem günlüğü o tarayıcı oturumuna aittir. Sunucu bağlantı geçişlerini yapılandırılmış log olarak yazar.

## Birlikte öğrenme sırası

1. Domain'de `PlcMap` ile `%MX0.0 → 8192` eşlemesini açıkla.
2. Infrastructure'da neden tek NModbus master kullandığımızı incele.
3. Application'da Start darbesinin tarayıcıdan bağımsız bırakılmasını izle.
4. I/O ekranında Auto seçimi ile AutoRun çıkışının farkını gözle.
5. Küçük ürünün ölçüm bölgesinden çıkışını ve ardından PLC piston isteğini izle.
6. Sensör zorlaması ve piston sıkışmasıyla mevcut PLC hata kodlarını incele.
7. Bağlantı kesilmesi ve elle yeniden hazırlama akışını dene.

Kaynaklar: [NModbus API](https://nmodbus.github.io/api/NModbus.IModbusMaster.html), [SignalR JavaScript istemcisi](https://learn.microsoft.com/aspnet/core/signalr/javascript-client?view=aspnetcore-10.0).

## Merkezi sinyal analizi

`SignalMonitor`, `MachineController` üzerinden yalnızca başarılı polling örneklerini tüketir; cihaz bağlantısı açmaz. Son farklı değer ve değişikliğin gözlendiği zaman burada tutulur. `SignalCatalog` orijinal PLC değişken isimlerini, rolleri, adresleri ve mevcut ST kaynağından alınmış state açıklamalarını içerir.

SignalR her durumla güncel analizi gönderir. Geçmiş REST uçları yalnızca hafızadaki ring buffer'ı okur. Kayıt 300 saniye / en çok 6002 örnek ve 20000 olayla sınırlıdır; olay kapasitesi aşıldığında arayüzde sayısı bildirilir. Son okumanın 2 saniyeden eski olması veya bağlantı kaybı kaliteyi düşürür. Geçişler “gerçek PLC kenar zamanı” değil, polling gözlem zamanıdır.

`SensorWriteReceipt`, sadece başarılı sensör yazımının değerlerini ve onay zamanını tutar. `PlcFrame.Inputs` bağımsız okuma sonucudur; yazma sonucu okuma alanına kopyalanmaz. Eğitim görünümü read-only state sözlüğüdür; kontrol çıkışı üretmez ve backend'de PLC karar algoritması çalıştırmaz.
