# PLC adres haritası

NModbus sıfır tabanlı coil adresleri kullanır. `00001` gibi insan gösterimleriyle +1 eklenmez.

Kaynak: mevcut `devices/servers/ModbusServer.json` ve `build/OpenPLC Runtime v4/src/program.st`. `qxBits=8192`, `mxBits=64`; dolayısıyla `%MXb.i = 8192 + b×8 + i`, `%QXb.i = b×8 + i`.

Altı temel adresin davranışı önceki konsol testinde kullanıcı tarafından başarılı olarak bildirildi. Ek sensör ve çıkış adresleri yerel kaynakta incelendi; bunlara “canlı doğrulandı” denmez. NModbus taşıma testleri bağımsız yerel test sunucusuna karşı yapılır.

| PLC değişkeni | PLC konumu | NModbus coil | Durum |
| --- | --- | ---: | --- |
| `xAutoModeSelector` | `%MX0.2` | 8194 | Önceki konsol testinde doğrulandı |
| `xAutoActive` | `%QX1.0` | 8 | Yerel kaynak + buffer mapping; canlı davranış testi bekliyor |
| `xManuelActive` | `%QX1.1` | 9 | Yerel kaynak + buffer mapping; canlı davranış testi bekliyor |
| `xStartPB` | `%MX0.0` | 8192 | Önceki konsol testinde doğrulandı |
| `xJogPB` | `%MX0.3` | 8195 | Önceki konsol testinde doğrulandı |
| `xFaultAction` | `%QX3.0` | 24 | Yerel kaynak + buffer mapping; canlı davranış testi bekliyor |
| `xConveyorMotor` | `%QX0.0` | 0 | Önceki konsol testinde doğrulandı |
| `xAutoRunActive` | `%QX1.2` | 10 | Önceki konsol testinde doğrulandı |
| `xStopRequest` | `%MX0.1` | 8193 | Önceki konsol testinde doğrulandı |
| `xProductPresent` | `%MX1.0` | 8200 | Yerel kaynak + buffer mapping; canlı davranış testi bekliyor |
| `xHeighLow` | `%MX1.1` | 8201 | Yerel kaynak + buffer mapping; canlı davranış testi bekliyor |
| `xHeighHigh` | `%MX1.2` | 8202 | Yerel kaynak + buffer mapping; canlı davranış testi bekliyor |
| `xSmallProduct` | `%QX2.1` | 17 | Yerel kaynak + buffer mapping; canlı davranış testi bekliyor |
| `xMediumProduct` | `%QX2.2` | 18 | Yerel kaynak + buffer mapping; canlı davranış testi bekliyor |
| `xLargeProduct` | `%QX2.3` | 19 | Yerel kaynak + buffer mapping; canlı davranış testi bekliyor |
| `xClassificationValid` | `%QX2.4` | 20 | Yerel kaynak + buffer mapping; canlı davranış testi bekliyor |
| `xSensorCombinatedFault` | `%QX3.2` | 26 | Yerel kaynak + buffer mapping; canlı davranış testi bekliyor |
| `xDetectionReset` | `%MX0.4` | 8196 | Yerel kaynak + buffer mapping; canlı davranış testi bekliyor |
| `xProductComplete` | `%QX2.5` | 21 | Yerel kaynak + buffer mapping; canlı davranış testi bekliyor |
| `xMeasureLow` | `%QX2.6` | 22 | Yerel kaynak + buffer mapping; canlı davranış testi bekliyor |
| `xMeasureHigh` | `%QX2.7` | 23 | Yerel kaynak + buffer mapping; canlı davranış testi bekliyor |
| `xMeasurementFault` | `%QX3.1` | 25 | Yerel kaynak + buffer mapping; canlı davranış testi bekliyor |
| `xProductBusy` | `%QX1.4` | 12 | Yerel kaynak + buffer mapping; canlı davranış testi bekliyor |
| `xAtPusherA` | `%MX1.3` | 8203 | Yerel kaynak + buffer mapping; canlı davranış testi bekliyor |
| `xAtPusherB` | `%MX1.4` | 8204 | Yerel kaynak + buffer mapping; canlı davranış testi bekliyor |
| `xExitSmall` | `%MX1.5` | 8205 | Yerel kaynak + buffer mapping; canlı davranış testi bekliyor |
| `xExitMedium` | `%MX1.6` | 8206 | Yerel kaynak + buffer mapping; canlı davranış testi bekliyor |
| `xExitLarge` | `%MX1.7` | 8207 | Yerel kaynak + buffer mapping; canlı davranış testi bekliyor |
| `xTrackingBusy` | `%QX1.3` | 11 | Yerel kaynak + buffer mapping; canlı davranış testi bekliyor |
| `xSortARequest` | `%QX4.0` | 32 | Yerel kaynak + buffer mapping; canlı davranış testi bekliyor |
| `xSortBRequest` | `%QX4.1` | 33 | Yerel kaynak + buffer mapping; canlı davranış testi bekliyor |
| `xProductSortedPulse` | `%QX4.2` | 34 | Yerel kaynak + buffer mapping; canlı davranış testi bekliyor |
| `xTrackingFault` | `%QX3.3` | 27 | Yerel kaynak + buffer mapping; canlı davranış testi bekliyor |
| `xPusherReset` | `%MX0.5` | 8197 | Yerel kaynak + buffer mapping; canlı davranış testi bekliyor |
| `xPusherAHome` | `%MX2.0` | 8208 | Yerel kaynak + buffer mapping; canlı davranış testi bekliyor |
| `xPusherAExtended` | `%MX2.1` | 8209 | Yerel kaynak + buffer mapping; canlı davranış testi bekliyor |
| `xPusherAExtend` | `%QX0.1` | 1 | Yerel kaynak + buffer mapping; canlı davranış testi bekliyor |
| `xPusherARetract` | `%QX0.2` | 2 | Yerel kaynak + buffer mapping; canlı davranış testi bekliyor |
| `xPusherABusy` | `%QX1.5` | 13 | Yerel kaynak + buffer mapping; canlı davranış testi bekliyor |
| `xPusherAReady` | `%QX1.7` | 15 | Yerel kaynak + buffer mapping; canlı davranış testi bekliyor |
| `xPusherAFault` | `%QX3.4` | 28 | Yerel kaynak + buffer mapping; canlı davranış testi bekliyor |
| `xPusherBHome` | `%MX2.2` | 8210 | Yerel kaynak + buffer mapping; canlı davranış testi bekliyor |
| `xPusherBExtended` | `%MX2.3` | 8211 | Yerel kaynak + buffer mapping; canlı davranış testi bekliyor |
| `xPusherBExtend` | `%QX0.3` | 3 | Yerel kaynak + buffer mapping; canlı davranış testi bekliyor |
| `xPusherBRetract` | `%QX0.4` | 4 | Yerel kaynak + buffer mapping; canlı davranış testi bekliyor |
| `xPusherBReady` | `%QX2.0` | 16 | Yerel kaynak + buffer mapping; canlı davranış testi bekliyor |
| `xPusherBBusy` | `%QX1.6` | 14 | Yerel kaynak + buffer mapping; canlı davranış testi bekliyor |
| `xPusherBFAult` | `%QX3.5` | 29 | Yerel kaynak + buffer mapping; canlı davranış testi bekliyor |

Mevcut PLC yazımındaki `xHeighLow`, `xHeighHigh`, `xManuelActive` ve `xPusherBFAult` isimleri kaynakta aynen korunur; .NET tarafı daha okunur display isimleri kullanır. PLC kaynakları değiştirilmez.

`%MW0..%MW7`, `qwCount=1024` nedeniyle holding register 1024–1031 olarak merkezi polling turunda FC03 ile okunur. Değerler signed 16-bit INT olarak yorumlanır. 2 Aralık 2026 tarihinde mevcut yerel runtime bu aralık için salt okunur FC03 isteğine başarıyla yanıt verdi; gözlenen değerler `(1, 0, 0, 1, 0, 0, 0, 0)` idi. Bu, her state geçişinin canlı çalıştırılıp doğrulandığı anlamına gelmez.

| Değişken | PLC | Holding register |
| --- | --- | ---: |
| iProductClass | %MW0 | 1024 |
| iTrackerState | %MW1 | 1025 |
| iTrackedClass | %MW2 | 1026 |
| iLastSortedClass | %MW3 | 1027 |
| iPusherAState | %MW4 | 1028 |
| iPusherBState | %MW5 | 1029 |
| iPusherAFaultCode | %MW6 | 1030 |
| iPusherBFaultCode | %MW7 | 1031 |

FC03 Modbus exception döndürürse çalışan coil okumaları korunur; INT alanları güncel sayılmaz ve hata gösterilir. Taşıma/bağlantı hatası tüm örneği geçersiz kılar. Register yazımı eklenmemiştir.

`ClassificationValid`, `ProductComplete`, `ProductSortedPulse` tek PLC çevrimi sürebilir. 100 ms polling ile her pulse yakalanamaz. Bunlar yalnızca gözlem göstergesidir; kritik sayaç/sıralama için kullanılmaz.

Sensör paketi FC15: 8200–8211 (12 coil). Mevcut konsol FC01/FC05'i doğrulamıştır; FC15'in gerçek OpenPLC runtime'ında kabulü ayrıca test edilmelidir.
