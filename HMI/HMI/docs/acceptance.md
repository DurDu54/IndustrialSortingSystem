# Yerel kabul testi

## Otomatik testler

```sh
dotnet test HMI.sln
```

Birim testleri fizik, boyut-sensör ilişkisi, birden fazla ürün engeli, A/B/düz çıkış, sıkışma, motor duruşu, çelişkili çıkış ve bağlantı kaybını kapsar. Gateway testleri seri erişim, yeniden bağlantı temizliği ve çıktı adresine yazma yasağını kontrol eder. HTTP testleri modlar, hata kodları, origin kontrolü ve SignalR negotiation'ı sınar. NModbus testleri geçici bir loopback TCP sunucusunda FC01/05/15 tel formatını ve sessiz eş timeout'unu sınar.

Bu testler gerçek OpenPLC programını çalıştırmaz. Bench testleri ve TCP peer testleri gerçek PLC kabulünün yerine geçmez.

## OpenPLC ile yapılacaklar

1. OpenPLC Runtime çalışıyor, 502 portu erişilebilir, Force bitleri temiz; tek komut yazıcısı HMI.
2. I/O ekranında altı doğrulanmış adresi mevcut console testiyle karşılaştır.
3. Manuel modda 0,5 s Jog; motor yalnızca darbe boyunca açık olmalı. Stop sırasında Jog bırakılmalı.
4. Otomatik moda geç; Start ile motor/AutoRun açılmalı, Stop ile kapanmalı.
5. Hat durmuşken simülatörü bağla. Piston home bitleri TRUE; extended bitleri FALSE olmalı. FC15 hata vermemeli.
6. Otomatik çalışmada küçük ürün: ölçümde low/high 0/0; A çıkış komutu, A extended, küçük çıkış, A retract, A home sırası görülmeli.
7. Orta ürün: 1/0, B pistonuyla çıkış. Büyük ürün: 1/1, düz çıkış. Her ürün sonrasında tracking busy kapanmalı.
8. İkinci ürünü erken eklemeyi dene: `409`, ilk ürün korunmalı.
9. Manuel sensör panelinde high=TRUE, low=FALSE ve present=TRUE yapıp present=FALSE'a düşür. Mevcut PLC'nin ölçüm/sensör arızasını gözle. Sonra durdur ve hattı hazırla.
10. Piston sıkışması: bir ürün ilerlerken ilgili pistonu sıkıştır. Kaynaktaki timeout 60 s; PLC arıza bayrağı beklenir. HMI bu timeout'u değiştirmez.
11. Simülasyon sırasında Runtime bağlantısını kes. Ekran eski veri/bağlantısız göstermeli, fizik ilerlememeli. Bağlantı döndüğünde otomatik devam etmemeli. Durdur, motor/AutoRun kapalı bilgisi, Hattı hazırla sırası gerekli.
12. İkinci bir tarayıcı aç: aynı ürün ve konum görülmeli. Bir sekmeyi kapatmak server-side darbe bırakma işini durdurmamalı.

Üretim sayacı, tüm arızaların motoru güvenli durdurması ve PLC watchdog sonraki PLC geliştirmeleri olarak ayrıca ele alınmalı. Bu çalışma mevcut kontrol programını değiştirmez.

## Sensör ve sinyal analizi kabulü

1. HMI'yi yeniden başlat. OpenPLC modunda BOOL ve INT alanlarının okunduğunu kontrol et. I/O ekranında `iTrackerState` ve `%MW1 / HR1025` eşlemesini gör.
2. On iki sensörün etiketini ve tooltip bilgisini incele. PLC TRUE olan geri bildirim yeşil olmalı; motor/piston komutu ayrı mavi gösterilmeli.
3. Bir sensör yazımından hemen sonra simülatör son yazımı ile PLC son okumasının farklı zaman damgalarını kontrol et; sonraki polling turunda okuma güncellenmeli.
4. Signal Trace'te Motor + TrackerState seç. Pencereleri 10/30/60/300 s değiştir. Sinyal değişimleri timestamp ile listelenmeli.
5. Kaydı duraklat: canlı tablo güncellenirken geçmiş pencere sabit kalmalı. Devam et: aradaki boşluk çizgiyle birleştirilmemeli.
6. Kayıt temizleme makineyi ve PLC bitlerini değiştirmemeli. CSV seçilen sinyalleri, UTC zamanı, kaynak ve veri kalitesini içermeli.
7. Eğitim modunu aç: tracker state ve beklediği koşul PLC kaynağıyla uyumlu olmalı. Bilinmeyen state açıklanmadan “Bilinmeyen” gösterilmeli.
8. Bağlantıyı kes: son değerlerde SON/eski işareti, gri sensörler ve güncel veri yok açıklaması olmalı. Yeniden bağlantıdaki farklı değer tek bir kesin PLC kenarı gibi sunulmamalı.
9. Beklenen tek-scan pulse görünmezse eksik sinyal kabul edilmeli; çizelgeye yapay pulse eklenmemeli.
