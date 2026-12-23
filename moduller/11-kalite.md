# Kalite Modülü

[← Ana sayfa](../README.md) · 21 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`tabQuality Inspection`](#tabquality-inspection) | Kalite muayenesi kaydı | 24 |
| [`tabQuality Inspection Reading`](#tabquality-inspection-reading) | Muayenede okunan ölçüm değerleri | 26 |
| [`tabQuality Inspection Template`](#tabquality-inspection-template) | Kalite muayenesi şablonları | 2 |
| [`tabQuality Inspection Parameter`](#tabquality-inspection-parameter) | Kalite parametreleri | 4 |
| [`tabQuality Inspection Parameter Group`](#tabquality-inspection-parameter-group) | Kalite parametre grupları | 2 |
| [`tabQuality Goal`](#tabquality-goal) | Kalite hedefleri | 6 |
| [`tabQuality Goal Objective`](#tabquality-goal-objective) | Kalite hedefinin ölçülebilir amaçları | 8 |
| [`tabQuality Procedure`](#tabquality-procedure) | Kalite prosedürleri | 9 |
| [`tabQuality Procedure Process`](#tabquality-procedure-process) | Kalite prosedürünün adımları | 7 |
| [`tabQuality Review`](#tabquality-review) | Kalite gözden geçirmeleri | 6 |
| [`tabQuality Review Objective`](#tabquality-review-objective) | Gözden geçirilen amaçlar | 10 |
| [`tabQuality Action`](#tabquality-action) | Kalite faaliyetleri (düzeltici ve önleyici) | 8 |
| [`tabQuality Action Resolution`](#tabquality-action-resolution) | Kalite faaliyetinin çözüm adımları | 10 |
| [`tabQuality Meeting`](#tabquality-meeting) | Kalite toplantıları | 2 |
| [`tabQuality Meeting Agenda`](#tabquality-meeting-agenda) | Kalite toplantısının gündemi | 6 |
| [`tabQuality Meeting Minutes`](#tabquality-meeting-minutes) | Kalite toplantısının tutanağı | 8 |
| [`tabQuality Feedback`](#tabquality-feedback) | Kalite geri bildirimleri | 4 |
| [`tabQuality Feedback Parameter`](#tabquality-feedback-parameter) | Geri bildirimde verilen puanlar | 8 |
| [`tabQuality Feedback Template`](#tabquality-feedback-template) | Geri bildirim şablonları | 2 |
| [`tabQuality Feedback Template Parameter`](#tabquality-feedback-template-parameter) | Geri bildirim şablonunun parametreleri | 6 |
| [`tabNon Conformance`](#tabnon-conformance) | Uygunsuzluk kayıtları | 9 |

## tabQuality Inspection

Kalite muayenesi kaydı

> `name` numara serisinden gelir, örnek seri: `MAT-QA-.YYYY.-`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `naming_series` | varchar | 140 | Belge serisi |
| `report_date` | date |  | Rapor tarihi |
| `inspection_type` | varchar | 140 | Muayene türü (`Incoming` Giriş, `Outgoing` Çıkış, `In Process` İnceleniyor) |
| `reference_type` | varchar | 140 | Referans türü (`Purchase Receipt` Alış irsaliyesi, `Purchase Invoice` Alış faturası, `Subcontracting Receipt` Fason kabulü, `Delivery Note` Satış irsaliyesi, `Sales Invoice` Satış faturası, `Stock Entry` Stok fişi, `Job Card` İş kartı) |
| `reference_name` | varchar | 140 | Referans kaydın adı; belge türü `reference_type` alanında |
| `item_code` | varchar | 140 | Stok kodu |
| `item_serial_no` | varchar | 140 | Stokun seri numarası |
| `batch_no` | varchar | 140 | Parti numarası |
| `sample_size` | decimal | 21,9 | Numune sayısı |
| `item_name` | varchar | 140 | Stok adı |
| `description` | text |  | Açıklama |
| `inspected_by` | varchar | 140 | Muayeneyi yapan |
| `verified_by` | varchar | 140 | Doğrulayan |
| `bom_no` | varchar | 140 | Ürün ağacı numarası |
| `remarks` | text |  | Açıklamalar |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `quality_inspection_template` | varchar | 140 | Kalite muayenesi şablonu |
| `status` | varchar | 140 | Durum (`Accepted` Kabul, `Rejected` Ret, `Cancelled` İptal edildi) |
| `manual_inspection` | tinyint |  | Elle muayene |
| `child_row_reference` | varchar | 140 | Alt satır bağlantısı |
| `company` | varchar | 140 | Şirket |
| `letter_head` | varchar | 140 | Antet |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `item_serial_no` | [`tabSerial No`](10-stok-hareket.md#tabserial-no) | name ile eşleşir |
| `batch_no` | [`tabBatch`](10-stok-hareket.md#tabbatch) | name ile eşleşir |
| `inspected_by` | [`tabUser`](19-sistem.md#tabuser) | name ile eşleşir |
| `bom_no` | [`tabBOM`](12-uretim.md#tabbom) | name ile eşleşir |
| `amended_from` | [`tabQuality Inspection`](#tabquality-inspection) | name ile eşleşir |
| `quality_inspection_template` | [`tabQuality Inspection Template`](#tabquality-inspection-template) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `letter_head` | [`tabLetter Head`](18-adres-iletisim.md#tabletter-head) | name ile eşleşir |
| `name` | [`tabQuality Inspection Reading`](#tabquality-inspection-reading) | parent ile eşleşir, parentfield = 'readings' |

## tabQuality Inspection Reading

Muayenede okunan ölçüm değerleri

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

> `name` rastgele üretilir, anlam taşımaz.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `parent` | varchar | 140 | Bağlı olduğu kaydın adı |
| `parenttype` | varchar | 140 | Bağlı olduğu belge türü |
| `parentfield` | varchar | 140 | Üst belgedeki satır alanının adı |
| `idx` | int |  | Satır sırası |
| `specification` | varchar | 140 | Parametre |
| `value` | varchar | 140 | Kabul ölçütü değeri |
| `reading_1` | varchar | 140 | 1. ölçüm |
| `reading_2` | varchar | 140 | 2. ölçüm |
| `reading_3` | varchar | 140 | 3. ölçüm |
| `reading_4` | varchar | 140 | 4. ölçüm |
| `reading_5` | varchar | 140 | 5. ölçüm |
| `reading_6` | varchar | 140 | 6. ölçüm |
| `reading_7` | varchar | 140 | 7. ölçüm |
| `reading_8` | varchar | 140 | 8. ölçüm |
| `reading_9` | varchar | 140 | 9. ölçüm |
| `reading_10` | varchar | 140 | 10. ölçüm |
| `status` | varchar | 140 | Durum (`Accepted` Kabul, `Rejected` Ret) |
| `acceptance_formula` | longtext |  | Kabul ölçütü formülü |
| `formula_based_criteria` | tinyint |  | Formüle dayalı ölçüt |
| `min_value` | decimal | 21,9 | En düşük değer |
| `max_value` | decimal | 21,9 | En yüksek değer |
| `reading_value` | varchar | 140 | Ölçüm değeri |
| `manual_inspection` | tinyint |  | Elle muayene |
| `numeric` | tinyint |  | Sayısal |
| `parameter_group` | varchar | 140 | Parametre grubu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabQuality Inspection`](#tabquality-inspection) | name ile eşleşir, parenttype = 'Quality Inspection' |
| `specification` | [`tabQuality Inspection Parameter`](#tabquality-inspection-parameter) | name ile eşleşir |
| `parameter_group` | [`tabQuality Inspection Parameter Group`](#tabquality-inspection-parameter-group) | name ile eşleşir |

## tabQuality Inspection Template

Kalite muayenesi şablonları

> `name` değeri `quality_inspection_template_name` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `quality_inspection_template_name` | varchar | 140 | Kalite muayenesi şablonu adı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `name` | [`tabItem Quality Inspection Parameter`](09-stok-tanim.md#tabitem-quality-inspection-parameter) | parent ile eşleşir, parentfield = 'item_quality_inspection_parameter' |

## tabQuality Inspection Parameter

Kalite parametreleri

> `name` değeri `parameter` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `parameter` | varchar | 140 | Parametre |
| `description` | longtext |  | Açıklama |
| `parameter_group` | varchar | 140 | Parametre grubu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parameter_group` | [`tabQuality Inspection Parameter Group`](#tabquality-inspection-parameter-group) | name ile eşleşir |

## tabQuality Inspection Parameter Group

Kalite parametre grupları

> `name` değeri `group_name` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `group_name` | varchar | 140 | Parametre grubu adı |

## tabQuality Goal

Kalite hedefleri

> `name` değeri `goal` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `frequency` | varchar | 140 | İzleme sıklığı (`None` Yok, `Daily` Günlük, `Weekly` Haftalık, `Monthly` Aylık, `Quarterly` Üç aylık) |
| `procedure` | varchar | 140 | Prosedür |
| `date` | varchar | 140 | Tarih |
| `weekday` | varchar | 140 | Hafta günü (`Monday` Pazartesi, `Tuesday` Salı, `Wednesday` Çarşamba, `Thursday` Perşembe, `Friday` Cuma, `Saturday` Cumartesi, `Sunday` Pazar) |
| `goal` | varchar | 140 | Hedef |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `procedure` | [`tabQuality Procedure`](#tabquality-procedure) | name ile eşleşir |
| `name` | [`tabQuality Goal Objective`](#tabquality-goal-objective) | parent ile eşleşir, parentfield = 'objectives' |

## tabQuality Goal Objective

Kalite hedefinin ölçülebilir amaçları

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `parent` | varchar | 140 | Bağlı olduğu kaydın adı |
| `parenttype` | varchar | 140 | Bağlı olduğu belge türü |
| `parentfield` | varchar | 140 | Üst belgedeki satır alanının adı |
| `idx` | int |  | Satır sırası |
| `objective` | text |  | Amaç |
| `target` | varchar | 140 | Hedef değer |
| `uom` | varchar | 140 | Birim |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabQuality Goal`](#tabquality-goal) | name ile eşleşir, parenttype = 'Quality Goal' |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |

## tabQuality Procedure

Kalite prosedürleri

> `name` değeri `quality_procedure_name` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `parent_quality_procedure` | varchar | 140 | Üst prosedür |
| `is_group` | tinyint |  | Üst (grup) kayıt mı? |
| `lft` | int |  | Ağaçtaki sol sıra |
| `rgt` | int |  | Ağaçtaki sağ sıra |
| `old_parent` | varchar | 140 | Önceki üst kayıt (sistem) |
| `quality_procedure_name` | varchar | 140 | Kalite prosedürü |
| `process_owner` | varchar | 140 | Süreç sahibi |
| `process_owner_full_name` | varchar | 140 | Süreç sahibinin adı soyadı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent_quality_procedure` | [`tabQuality Procedure`](#tabquality-procedure) | name ile eşleşir |
| `process_owner` | [`tabUser`](19-sistem.md#tabuser) | name ile eşleşir |
| `name` | [`tabQuality Procedure Process`](#tabquality-procedure-process) | parent ile eşleşir, parentfield = 'processes' |

## tabQuality Procedure Process

Kalite prosedürünün adımları

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `parent` | varchar | 140 | Bağlı olduğu kaydın adı |
| `parenttype` | varchar | 140 | Bağlı olduğu belge türü |
| `parentfield` | varchar | 140 | Üst belgedeki satır alanının adı |
| `idx` | int |  | Satır sırası |
| `process_description` | longtext |  | Süreç açıklaması |
| `procedure` | varchar | 140 | Alt prosedür |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabQuality Procedure`](#tabquality-procedure) | name ile eşleşir, parenttype = 'Quality Procedure' |
| `procedure` | [`tabQuality Procedure`](#tabquality-procedure) | name ile eşleşir |

## tabQuality Review

Kalite gözden geçirmeleri

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `date` | date |  | Tarih |
| `procedure` | varchar | 140 | Prosedür |
| `additional_information` | text |  | Ek bilgi |
| `status` | varchar | 140 | Durum (`Open` Açık, `Passed` Geçti, `Failed` Başarısız) |
| `goal` | varchar | 140 | Hedef |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `procedure` | [`tabQuality Procedure`](#tabquality-procedure) | name ile eşleşir |
| `goal` | [`tabQuality Goal`](#tabquality-goal) | name ile eşleşir |
| `name` | [`tabQuality Review Objective`](#tabquality-review-objective) | parent ile eşleşir, parentfield = 'reviews' |

## tabQuality Review Objective

Gözden geçirilen amaçlar

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `parent` | varchar | 140 | Bağlı olduğu kaydın adı |
| `parenttype` | varchar | 140 | Bağlı olduğu belge türü |
| `parentfield` | varchar | 140 | Üst belgedeki satır alanının adı |
| `idx` | int |  | Satır sırası |
| `objective` | text |  | Amaç |
| `target` | varchar | 140 | Hedef değer |
| `uom` | varchar | 140 | Birim |
| `review` | longtext |  | İnceleme |
| `status` | varchar | 140 | Durum (`Open` Açık, `Passed` Geçti, `Failed` Başarısız) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabQuality Review`](#tabquality-review) | name ile eşleşir, parenttype = 'Quality Review' |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |

## tabQuality Action

Kalite faaliyetleri (düzeltici ve önleyici)

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `goal` | varchar | 140 | Hedef |
| `date` | date |  | Tarih |
| `procedure` | varchar | 140 | Prosedür |
| `status` | varchar | 140 | Durum (`Open` Açık, `Completed` Tamamlandı) |
| `corrective_preventive` | varchar | 140 | Düzeltici veya önleyici (`Corrective` Düzeltici, `Preventive` Önleyici) |
| `review` | varchar | 140 | İnceleme |
| `feedback` | varchar | 140 | Geri bildirim |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `goal` | [`tabQuality Goal`](#tabquality-goal) | name ile eşleşir |
| `procedure` | [`tabQuality Procedure`](#tabquality-procedure) | name ile eşleşir |
| `review` | [`tabQuality Review`](#tabquality-review) | name ile eşleşir |
| `feedback` | [`tabQuality Feedback`](#tabquality-feedback) | name ile eşleşir |
| `name` | [`tabQuality Action Resolution`](#tabquality-action-resolution) | parent ile eşleşir, parentfield = 'resolutions' |

## tabQuality Action Resolution

Kalite faaliyetinin çözüm adımları

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `parent` | varchar | 140 | Bağlı olduğu kaydın adı |
| `parenttype` | varchar | 140 | Bağlı olduğu belge türü |
| `parentfield` | varchar | 140 | Üst belgedeki satır alanının adı |
| `idx` | int |  | Satır sırası |
| `problem` | longtext |  | Sorun |
| `resolution` | longtext |  | Çözüm |
| `status` | varchar | 140 | Durum (`Open` Açık, `Completed` Tamamlandı) |
| `responsible` | varchar | 140 | Sorumlu |
| `completion_by` | date |  | Tamamlanacağı tarih |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabQuality Action`](#tabquality-action) | name ile eşleşir, parenttype = 'Quality Action' |
| `responsible` | [`tabUser`](19-sistem.md#tabuser) | name ile eşleşir |

## tabQuality Meeting

Kalite toplantıları

> `name` numara serisinden gelir, örnek seri: `QA-MEET-.YY.-.MM.-.DD.-.###`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `status` | varchar | 140 | Durum (`Open` Açık, `Closed` Kapatıldı) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `name` | [`tabQuality Meeting Minutes`](#tabquality-meeting-minutes) | parent ile eşleşir, parentfield = 'minutes' |
| `name` | [`tabQuality Meeting Agenda`](#tabquality-meeting-agenda) | parent ile eşleşir, parentfield = 'agenda' |

## tabQuality Meeting Agenda

Kalite toplantısının gündemi

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `parent` | varchar | 140 | Bağlı olduğu kaydın adı |
| `parenttype` | varchar | 140 | Bağlı olduğu belge türü |
| `parentfield` | varchar | 140 | Üst belgedeki satır alanının adı |
| `idx` | int |  | Satır sırası |
| `agenda` | longtext |  | Gündem |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabQuality Meeting`](#tabquality-meeting) | name ile eşleşir, parenttype = 'Quality Meeting' |

## tabQuality Meeting Minutes

Kalite toplantısının tutanağı

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `parent` | varchar | 140 | Bağlı olduğu kaydın adı |
| `parenttype` | varchar | 140 | Bağlı olduğu belge türü |
| `parentfield` | varchar | 140 | Üst belgedeki satır alanının adı |
| `idx` | int |  | Satır sırası |
| `minute` | longtext |  | Tutanak metni |
| `document_type` | varchar | 140 | Belge türü (`Quality Review` Kalite gözden geçirmesi, `Quality Action` Kalite faaliyeti, `Quality Feedback` Kalite geri bildirimi) |
| `document_name` | varchar | 140 | Belge adı; belge türü `document_type` alanında |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabQuality Meeting`](#tabquality-meeting) | name ile eşleşir, parenttype = 'Quality Meeting' |

## tabQuality Feedback

Kalite geri bildirimleri

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `template` | varchar | 140 | Şablon |
| `document_type` | varchar | 140 | Tür (`User` Kullanıcı, `Customer` Müşteri) |
| `document_name` | varchar | 140 | Geri bildirimi veren; belge türü `document_type` alanında |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `template` | [`tabQuality Feedback Template`](#tabquality-feedback-template) | name ile eşleşir |
| `name` | [`tabQuality Feedback Parameter`](#tabquality-feedback-parameter) | parent ile eşleşir, parentfield = 'parameters' |

## tabQuality Feedback Parameter

Geri bildirimde verilen puanlar

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `parent` | varchar | 140 | Bağlı olduğu kaydın adı |
| `parenttype` | varchar | 140 | Bağlı olduğu belge türü |
| `parentfield` | varchar | 140 | Üst belgedeki satır alanının adı |
| `idx` | int |  | Satır sırası |
| `parameter` | varchar | 140 | Parametre |
| `rating` | varchar | 140 | Verilen puan |
| `feedback` | longtext |  | Geri bildirim |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabQuality Feedback`](#tabquality-feedback) | name ile eşleşir, parenttype = 'Quality Feedback' |

## tabQuality Feedback Template

Geri bildirim şablonları

> `name` değeri `template` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `template` | varchar | 140 | Şablon adı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `name` | [`tabQuality Feedback Template Parameter`](#tabquality-feedback-template-parameter) | parent ile eşleşir, parentfield = 'parameters' |

## tabQuality Feedback Template Parameter

Geri bildirim şablonunun parametreleri

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `parent` | varchar | 140 | Bağlı olduğu kaydın adı |
| `parenttype` | varchar | 140 | Bağlı olduğu belge türü |
| `parentfield` | varchar | 140 | Üst belgedeki satır alanının adı |
| `idx` | int |  | Satır sırası |
| `parameter` | varchar | 140 | Parametre |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabQuality Feedback Template`](#tabquality-feedback-template) | name ile eşleşir, parenttype = 'Quality Feedback Template' |

## tabNon Conformance

Uygunsuzluk kayıtları

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `subject` | varchar | 140 | Konu |
| `procedure` | varchar | 140 | Prosedür |
| `status` | varchar | 140 | Durum (`Open` Açık, `Resolved` Çözüldü, `Cancelled` İptal edildi) |
| `details` | longtext |  | Ayrıntılar |
| `process_owner` | varchar | 140 | Süreç sahibi |
| `full_name` | varchar | 140 | Adı soyadı |
| `corrective_action` | longtext |  | Düzeltici faaliyet |
| `preventive_action` | longtext |  | Önleyici faaliyet |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `procedure` | [`tabQuality Procedure`](#tabquality-procedure) | name ile eşleşir |
