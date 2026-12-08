# Doğrulama kaydı — 2 Aralık 2026

Kontroller kullanıcının gösterdiği `HMI/HMI/HMI.sln` konumunda yapıldı.

| Kontrol | Sonuç |
| --- | --- |
| Solution derlemesi | 6 proje; 0 hata, 0 uyarı |
| Otomatik testler | 37 başarılı, 0 başarısız, 0 atlandı |
| JavaScript sözdizimi | Başarılı |
| Mevcut dosyaların SHA-256 karşılaştırması | 218 dosya aynı; solution eklemeleri ve macOS `.DS_Store` görünüm verisi kapsam dışı |
| Gerçek OpenPLC salt okunur erişim | Yerel `127.0.0.1:502`, unit 1; FC01 ile 0–34 ve 8192–8211 aralıkları okundu |
| Gerçek PLC gözlemi | Motor=FALSE, AutoRun=FALSE, Auto=TRUE, PusherAHome=TRUE, PusherBHome=TRUE |
| Uygulama başlangıcı | Bench modunda Kestrel başladı; gerçek PLC bağlantısı kullanılmadı; deneme sonunda kapatıldı |
| Tarayıcı görsel kontrolü | Önizleme erişimine izin verilmediği için yapılmadı |
| Gerçek PLC ile otomatik ayırma / FC15 | Bu çalışmada çalıştırılmadı; kabul testi bekliyor |

Gerçek PLC kontrolünde coil yazılmadı. TCP protokol testleri geçici test sunucularını, HTTP testleri ASP.NET Core TestHost'u kullanır. Bench modu PLC kontrol mantığını içermez. Test başarısı, mevcut OpenPLC'nin bütün ayrıştırma senaryolarının doğrulandığı anlamına gelmez.

Mevcut solution'ın ilk hali `docs/HMI.sln.before` içinde saklandı. Orijinal konsol ve PLC program kaynakları değiştirilmedi.

## Canlı sinyal analizi eklemesi — 2 Aralık 2026

- 62 .NET testi ve 5 JavaScript trace geometrisi testi başarılı.
- Tüm solution: 0 hata / 0 uyarı.
- FC03 ile HR1024–1031 salt okunur erişim başarılı; INT değerleri signed 16-bit olarak ele alınıyor.
- FC03 / negatif INT / register hata yalıtımı, kayıt duraklatma, boşluklar, CSV, zaman pencereleri ve SignalR WebSocket analizi test edildi.
- HTML yapısı, benzersiz id'ler, yerel script dosyaları ve JavaScript sözdizimi kontrol edildi.
- 218 mevcut PLC/konsol dosyası değişmedi.
- Tarayıcı görsel doğrulaması yapılmadı; önceki önizleme erişim kısıtı korunuyor. Canlı PLC'ye kontrol yazımı yapılmadı.
