# Servis ve Bakım Modülü

[← Ana sayfa](../README.md) · 18 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`tabIssue`](#tabissue) | Destek kayıtları | 35 |
| [`tabIssue Type`](#tabissue-type) | Destek kaydı türleri | 2 |
| [`tabIssue Priority`](#tabissue-priority) | Destek kaydı öncelikleri | 2 |
| [`tabService Level Agreement`](#tabservice-level-agreement) | Hizmet düzeyi sözleşmeleri (SLA) | 13 |
| [`tabService Level Priority`](#tabservice-level-priority) | Önceliğe göre yanıt ve çözüm süreleri | 9 |
| [`tabService Day`](#tabservice-day) | Hizmet verilen günler ve saatler | 8 |
| [`tabPause SLA On Status`](#tabpause-sla-on-status) | SLA süresini durduran durumlar | 6 |
| [`tabSLA Fulfilled On Status`](#tabsla-fulfilled-on-status) | SLA'nın karşılandığı durumlar | 6 |
| [`tabSupport Search Source`](#tabsupport-search-source) | Destek aramasının kaynakları | 19 |
| [`tabWarranty Claim`](#tabwarranty-claim) | Garanti talepleri | 30 |
| [`tabMaintenance Schedule`](#tabmaintenance-schedule) | Müşteri bakım planı | 17 |
| [`tabMaintenance Schedule Item`](#tabmaintenance-schedule-item) | Bakım planındaki stoklar | 16 |
| [`tabMaintenance Schedule Detail`](#tabmaintenance-schedule-detail) | Planlanan bakım tarihleri | 13 |
| [`tabMaintenance Visit`](#tabmaintenance-visit) | Bakım ziyareti | 23 |
| [`tabMaintenance Visit Purpose`](#tabmaintenance-visit-purpose) | Ziyarette yapılan işler | 14 |
| [`tabCommunication Medium`](#tabcommunication-medium) | Destek iletişim kanalları | 6 |
| [`tabCommunication Medium Timeslot`](#tabcommunication-medium-timeslot) | Kanalın günlere göre çalışma saatleri | 9 |
| [`tabVideo`](#tabvideo) | Video kayıtları | 13 |

## tabIssue

Destek kayıtları

> `name` numara serisinden gelir, örnek seri: `ISS-.YYYY.-`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `naming_series` | varchar | 140 | Belge serisi |
| `subject` | varchar | 140 | Konu |
| `customer` | varchar | 140 | Müşteri |
| `raised_by` | varchar | 140 | Kaydı açanın e-postası |
| `status` | varchar | 140 | Durum (`Open` Açık, `Replied` Yanıtlandı, `On Hold` Beklemede, `Resolved` Çözüldü, `Closed` Kapatıldı) |
| `priority` | varchar | 140 | Öncelik |
| `issue_type` | varchar | 140 | Destek kaydı türü |
| `description` | longtext |  | Açıklama |
| `service_level_agreement` | varchar | 140 | Hizmet düzeyi sözleşmesi (SLA) |
| `response_by` | datetime | 6 | Yanıt için son zaman |
| `first_responded_on` | datetime | 6 | İlk yanıt zamanı |
| `lead` | varchar | 140 | Aday müşteri |
| `contact` | varchar | 140 | İlgili kişi |
| `email_account` | varchar | 140 | E-posta hesabı |
| `customer_name` | varchar | 140 | Müşteri adı |
| `project` | varchar | 140 | Proje |
| `company` | varchar | 140 | Şirket |
| `resolution_details` | longtext |  | Çözüm ayrıntıları |
| `opening_date` | date |  | Açılış tarihi |
| `opening_time` | time | 6 | Açılış saati |
| `content_type` | varchar | 140 | İçerik türü |
| `attachment` | text |  | Ek dosya |
| `via_customer_portal` | tinyint |  | Müşteri portalından |
| `service_level_agreement_creation` | datetime | 6 | Hizmet düzeyi sözleşmesinin başlama zamanı |
| `issue_split_from` | varchar | 140 | Ayrıldığı destek kaydı |
| `avg_response_time` | decimal | 21,9 | Ortalama yanıt süresi |
| `resolution_time` | decimal | 21,9 | Çözüm süresi |
| `user_resolution_time` | decimal | 21,9 | Kullanıcının çözüm süresi |
| `on_hold_since` | datetime | 6 | Bekletilmeye başlandığı tarih |
| `total_hold_time` | decimal | 21,9 | Toplam bekletme süresi |
| `agreement_status` | varchar | 140 | Hizmet düzeyi sözleşmesinin durumu (`First Response Due` İlk yanıt bekleniyor, `Resolution Due` Çözüm bekleniyor, `Fulfilled` Yerine getirildi, `Failed` Başarısız) |
| `first_response_time` | decimal | 21,9 | İlk yanıt süresi |
| `sla_resolution_by` | datetime | 6 | Çözüm için son zaman |
| `sla_resolution_date` | datetime | 6 | Çözüm tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | name ile eşleşir |
| `priority` | [`tabIssue Priority`](#tabissue-priority) | name ile eşleşir |
| `issue_type` | [`tabIssue Type`](#tabissue-type) | name ile eşleşir |
| `service_level_agreement` | [`tabService Level Agreement`](#tabservice-level-agreement) | name ile eşleşir |
| `lead` | [`tabLead`](07-crm.md#tablead) | name ile eşleşir |
| `contact` | [`tabContact`](18-adres-iletisim.md#tabcontact) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `issue_split_from` | [`tabIssue`](#tabissue) | name ile eşleşir |

## tabIssue Type

Destek kaydı türleri

> `name` değerini kullanıcı yazar.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `description` | text |  | Açıklama |

## tabIssue Priority

Destek kaydı öncelikleri

> `name` değerini kullanıcı yazar.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `description` | text |  | Açıklama |

## tabService Level Agreement

Hizmet düzeyi sözleşmeleri (SLA)

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `service_level` | varchar | 140 | Hizmet düzeyi adı |
| `holiday_list` | varchar | 140 | Tatil listesi |
| `start_date` | date |  | Başlama tarihi |
| `end_date` | date |  | Bitiş tarihi |
| `entity` | varchar | 140 | Kurum; belge türü `entity_type` alanında |
| `entity_type` | varchar | 140 | Kurum türü (`Customer` Müşteri, `Customer Group` Müşteri grubu, `Territory` Bölge) |
| `default_service_level_agreement` | tinyint |  | Varsayılan hizmet düzeyi sözleşmesi |
| `default_priority` | varchar | 140 | Varsayılan öncelik |
| `document_type` | varchar | 140 | Uygulandığı alan |
| `enabled` | tinyint |  | Etkin |
| `apply_sla_for_resolution` | tinyint |  | Çözüm süresi için hizmet düzeyi (SLA) uygula |
| `condition` | longtext |  | Koşul |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `holiday_list` | [`tabHoliday List`](17-sirket-personel.md#tabholiday-list) | name ile eşleşir |
| `default_priority` | [`tabIssue Priority`](#tabissue-priority) | name ile eşleşir |
| `document_type` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |
| `name` | [`tabService Day`](#tabservice-day) | parent ile eşleşir, parentfield = 'support_and_resolution' |
| `name` | [`tabService Level Priority`](#tabservice-level-priority) | parent ile eşleşir, parentfield = 'priorities' |
| `name` | [`tabPause SLA On Status`](#tabpause-sla-on-status) | parent ile eşleşir, parentfield = 'pause_sla_on' |
| `name` | [`tabSLA Fulfilled On Status`](#tabsla-fulfilled-on-status) | parent ile eşleşir, parentfield = 'sla_fulfilled_on' |

## tabService Level Priority

Önceliğe göre yanıt ve çözüm süreleri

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
| `priority` | varchar | 140 | Öncelik |
| `resolution_time` | decimal | 21,9 | Çözüm süresi |
| `default_priority` | tinyint |  | Varsayılan öncelik |
| `response_time` | decimal | 21,9 | İlk yanıt süresi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabService Level Agreement`](#tabservice-level-agreement) | name ile eşleşir, parenttype = 'Service Level Agreement' |
| `priority` | [`tabIssue Priority`](#tabissue-priority) | name ile eşleşir |

## tabService Day

Hizmet verilen günler ve saatler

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
| `workday` | varchar | 140 | İş günü (`Monday` Pazartesi, `Tuesday` Salı, `Wednesday` Çarşamba, `Thursday` Perşembe, `Friday` Cuma, `Saturday` Cumartesi, `Sunday` Pazar) |
| `start_time` | time | 6 | Başlama zamanı |
| `end_time` | time | 6 | Bitiş zamanı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabService Level Agreement`](#tabservice-level-agreement) | name ile eşleşir, parenttype = 'Service Level Agreement' |

## tabPause SLA On Status

SLA süresini durduran durumlar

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
| `status` | varchar | 140 | Durum |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabService Level Agreement`](#tabservice-level-agreement) | name ile eşleşir, parenttype = 'Service Level Agreement' |

## tabSLA Fulfilled On Status

SLA'nın karşılandığı durumlar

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
| `status` | varchar | 140 | Durum |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabService Level Agreement`](#tabservice-level-agreement) | name ile eşleşir, parenttype = 'Service Level Agreement' |

## tabSupport Search Source

Destek aramasının kaynakları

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
| `source_name` | varchar | 140 | Kaynak adı |
| `source_type` | varchar | 140 | Kaynak türü (`API`, `Link` Bağlantı) |
| `base_url` | varchar | 140 | Temel adres (URL) |
| `query_route` | varchar | 140 | Sorgu adresi |
| `search_term_param_name` | varchar | 140 | Arama sözcüğü parametresi |
| `response_result_key_path` | varchar | 140 | Yanıttaki sonuç yolu |
| `post_route` | varchar | 140 | Gönderi adresi |
| `post_route_key_list` | varchar | 140 | Gönderi adresinin anahtarları |
| `post_title_key` | varchar | 140 | Gönderi başlığı anahtarı |
| `post_description_key` | varchar | 140 | Gönderi açıklaması anahtarı |
| `source_doctype` | varchar | 140 | Kaynak belge türü |
| `result_title_field` | varchar | 140 | Sonuç başlığı alanı |
| `result_preview_field` | varchar | 140 | Sonuç önizleme alanı |
| `result_route_field` | varchar | 140 | Sonuç adresi alanı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `source_doctype` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |

## tabWarranty Claim

Garanti talepleri

> `name` numara serisinden gelir, örnek seri: `SER-WRN-.YYYY.-`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `naming_series` | varchar | 140 | Belge serisi |
| `status` | varchar | 140 | Durum (`Open` Açık, `Closed` Kapatıldı, `Work In Progress` Yapılmakta, `Cancelled` İptal edildi) |
| `complaint_date` | date |  | Düzenleme tarihi |
| `serial_no` | varchar | 140 | Seri numarası |
| `customer` | varchar | 140 | Müşteri |
| `complaint` | longtext |  | Destek kaydı |
| `item_code` | varchar | 140 | Stok kodu |
| `item_name` | varchar | 140 | Stok adı |
| `description` | text |  | Açıklama |
| `warranty_amc_status` | varchar | 140 | Garanti veya bakım sözleşmesi durumu (`Under Warranty` Garantide, `Out of Warranty` Garantisi bitti, `Under AMC` Bakım sözleşmesinde, `Out of AMC` Bakım sözleşmesi bitti) |
| `warranty_expiry_date` | date |  | Garanti bitiş tarihi |
| `amc_expiry_date` | date |  | Bakım sözleşmesinin (AMC) bitiş tarihi |
| `resolution_date` | datetime | 6 | Çözüm tarihi |
| `resolved_by` | varchar | 140 | Çözen kişi |
| `resolution_details` | text |  | Çözüm ayrıntıları |
| `customer_name` | varchar | 140 | Müşteri adı |
| `contact_person` | varchar | 140 | İlgili kişi (görünen ad) |
| `contact_display` | text |  | İlgili kişi |
| `contact_mobile` | varchar | 140 | Cep numarası |
| `contact_email` | varchar | 140 | İlgili kişinin e-postası |
| `territory` | varchar | 140 | Bölge |
| `customer_group` | varchar | 140 | Müşteri grubu |
| `customer_address` | varchar | 140 | Müşteri adresi |
| `address_display` | longtext |  | Adres |
| `service_address` | text |  | Hizmet adresi |
| `company` | varchar | 140 | Şirket |
| `complaint_raised_by` | varchar | 140 | Kaydı açan |
| `from_company` | varchar | 140 | Devreden şirket |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `serial_no` | [`tabSerial No`](10-stok-hareket.md#tabserial-no) | name ile eşleşir |
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | name ile eşleşir |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `resolved_by` | [`tabUser`](19-sistem.md#tabuser) | name ile eşleşir |
| `contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | name ile eşleşir |
| `territory` | [`tabTerritory`](06-satis.md#tabterritory) | name ile eşleşir |
| `customer_group` | [`tabCustomer Group`](06-satis.md#tabcustomer-group) | name ile eşleşir |
| `customer_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `amended_from` | [`tabWarranty Claim`](#tabwarranty-claim) | name ile eşleşir |

## tabMaintenance Schedule

Müşteri bakım planı

> `name` numara serisinden gelir, örnek seri: `MAT-MSH-.YYYY.-`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `naming_series` | varchar | 140 | Belge serisi |
| `customer` | varchar | 140 | Müşteri |
| `status` | varchar | 140 | Durum (`Draft` Taslak, `Submitted` Onaylandı, `Cancelled` İptal edildi) |
| `transaction_date` | date |  | İşlem tarihi |
| `customer_name` | varchar | 140 | Müşteri adı |
| `contact_person` | varchar | 140 | İlgili kişi (görünen ad) |
| `contact_mobile` | varchar | 140 | Cep numarası |
| `contact_email` | varchar | 140 | İlgili kişinin e-postası |
| `contact_display` | text |  | İlgili kişi |
| `customer_address` | varchar | 140 | Müşteri adresi |
| `address_display` | longtext |  | Adres |
| `territory` | varchar | 140 | Bölge |
| `customer_group` | varchar | 140 | Müşteri grubu |
| `company` | varchar | 140 | Şirket |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | name ile eşleşir |
| `contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | name ile eşleşir |
| `customer_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `territory` | [`tabTerritory`](06-satis.md#tabterritory) | name ile eşleşir |
| `customer_group` | [`tabCustomer Group`](06-satis.md#tabcustomer-group) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `amended_from` | [`tabMaintenance Schedule`](#tabmaintenance-schedule) | name ile eşleşir |
| `name` | [`tabMaintenance Schedule Item`](#tabmaintenance-schedule-item) | parent ile eşleşir, parentfield = 'items' |
| `name` | [`tabMaintenance Schedule Detail`](#tabmaintenance-schedule-detail) | parent ile eşleşir, parentfield = 'schedules' |

## tabMaintenance Schedule Item

Bakım planındaki stoklar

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
| `item_code` | varchar | 140 | Stok kodu |
| `item_name` | varchar | 140 | Stok adı |
| `description` | longtext |  | Açıklama |
| `start_date` | date |  | Başlama tarihi |
| `end_date` | date |  | Bitiş tarihi |
| `periodicity` | varchar | 140 | Dönem sıklığı (`Weekly` Haftalık, `Monthly` Aylık, `Quarterly` Üç aylık, `Half Yearly` Altı aylık, `Yearly` Yıllık, `Random` Rastgele) |
| `no_of_visits` | int |  | Ziyaret sayısı |
| `sales_person` | varchar | 140 | Satış elemanı |
| `serial_no` | text |  | Seri numarası |
| `sales_order` | varchar | 140 | Satış siparişi |
| `serial_and_batch_bundle` | varchar | 140 | Seri ve parti paketi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabMaintenance Schedule`](#tabmaintenance-schedule) | name ile eşleşir, parenttype = 'Maintenance Schedule' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `sales_person` | [`tabSales Person`](06-satis.md#tabsales-person) | name ile eşleşir |
| `sales_order` | [`tabSales Order`](06-satis.md#tabsales-order) | name ile eşleşir |
| `serial_and_batch_bundle` | [`tabSerial and Batch Bundle`](10-stok-hareket.md#tabserial-and-batch-bundle) | name ile eşleşir |

## tabMaintenance Schedule Detail

Planlanan bakım tarihleri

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
| `item_code` | varchar | 140 | Stok kodu |
| `item_name` | varchar | 140 | Stok adı |
| `scheduled_date` | date |  | Planlanan bakım tarihi |
| `actual_date` | date |  | Gerçekleşen tarih |
| `sales_person` | varchar | 140 | Satış elemanı |
| `serial_no` | text |  | Seri numarası |
| `completion_status` | varchar | 140 | Tamamlanma durumu (`Pending` Bekliyor, `Partially Completed` Kısmen tamamlandı, `Fully Completed` Tamamen tamamlandı) |
| `item_reference` | varchar | 140 | Stok bağlantısı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabMaintenance Schedule`](#tabmaintenance-schedule) | name ile eşleşir, parenttype = 'Maintenance Schedule' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `sales_person` | [`tabSales Person`](06-satis.md#tabsales-person) | name ile eşleşir |
| `item_reference` | [`tabMaintenance Schedule Item`](#tabmaintenance-schedule-item) | name ile eşleşir |

## tabMaintenance Visit

Bakım ziyareti

> `name` numara serisinden gelir, örnek seri: `MAT-MVS-.YYYY.-`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `naming_series` | varchar | 140 | Belge serisi |
| `customer` | varchar | 140 | Müşteri |
| `customer_name` | varchar | 140 | Müşteri adı |
| `address_display` | longtext |  | Adres |
| `contact_display` | text |  | İlgili kişi |
| `contact_mobile` | varchar | 140 | Cep numarası |
| `contact_email` | varchar | 140 | İlgili kişinin e-postası |
| `mntc_date` | date |  | Bakım tarihi |
| `mntc_time` | time | 6 | Bakım saati |
| `completion_status` | varchar | 140 | Tamamlanma durumu (`Partially Completed` Kısmen tamamlandı, `Fully Completed` Tamamen tamamlandı) |
| `maintenance_type` | varchar | 140 | Bakım türü (`Scheduled` Planlandı, `Unscheduled` Plansız, `Breakdown` Arıza) |
| `customer_feedback` | text |  | Müşteri geri bildirimi |
| `status` | varchar | 140 | Durum (`Draft` Taslak, `Cancelled` İptal edildi, `Submitted` Onaylandı) |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `company` | varchar | 140 | Şirket |
| `customer_address` | varchar | 140 | Müşteri adresi |
| `contact_person` | varchar | 140 | İlgili kişi (görünen ad) |
| `territory` | varchar | 140 | Bölge |
| `customer_group` | varchar | 140 | Müşteri grubu |
| `maintenance_schedule` | varchar | 140 | Bakım planı |
| `maintenance_schedule_detail` | varchar | 140 | Bakım planı satırı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | name ile eşleşir |
| `amended_from` | [`tabMaintenance Visit`](#tabmaintenance-visit) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `customer_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | name ile eşleşir |
| `territory` | [`tabTerritory`](06-satis.md#tabterritory) | name ile eşleşir |
| `customer_group` | [`tabCustomer Group`](06-satis.md#tabcustomer-group) | name ile eşleşir |
| `maintenance_schedule` | [`tabMaintenance Schedule`](#tabmaintenance-schedule) | name ile eşleşir |
| `maintenance_schedule_detail` | [`tabMaintenance Schedule Detail`](#tabmaintenance-schedule-detail) | name ile eşleşir |
| `name` | [`tabMaintenance Visit Purpose`](#tabmaintenance-visit-purpose) | parent ile eşleşir, parentfield = 'purposes' |

## tabMaintenance Visit Purpose

Ziyarette yapılan işler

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
| `item_code` | varchar | 140 | Stok kodu |
| `item_name` | varchar | 140 | Stok adı |
| `serial_no` | varchar | 140 | Seri numarası |
| `description` | longtext |  | Açıklama |
| `service_person` | varchar | 140 | Satış elemanı |
| `work_done` | text |  | Yapılan iş |
| `prevdoc_doctype` | varchar | 140 | Belge türü |
| `prevdoc_docname` | varchar | 140 | Bağlı belge numarası; belge türü `prevdoc_doctype` alanında |
| `maintenance_schedule_detail` | varchar | 140 | Bakım planı satırı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabMaintenance Visit`](#tabmaintenance-visit) | name ile eşleşir, parenttype = 'Maintenance Visit' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `serial_no` | [`tabSerial No`](10-stok-hareket.md#tabserial-no) | name ile eşleşir |
| `service_person` | [`tabSales Person`](06-satis.md#tabsales-person) | name ile eşleşir |
| `prevdoc_doctype` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |

## tabCommunication Medium

Destek iletişim kanalları

> `name` değerini kullanıcı yazar.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `communication_medium_type` | varchar | 140 | İletişim kanalı türü (`Voice` Ses, `Email` E-posta, `Chat` Yazışma) |
| `catch_all` | varchar | 140 | Yakalanmayan çağrıları alan grup |
| `provider` | varchar | 140 | Sağlayıcı |
| `disabled` | tinyint |  | Devre dışı |
| `communication_channel` | varchar | 140 | İletişim kanalı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `catch_all` | [`tabEmployee Group`](17-sirket-personel.md#tabemployee-group) | name ile eşleşir |
| `provider` | [`tabSupplier`](08-satinalma.md#tabsupplier) | name ile eşleşir |
| `name` | [`tabCommunication Medium Timeslot`](#tabcommunication-medium-timeslot) | parent ile eşleşir, parentfield = 'timeslots' |

## tabCommunication Medium Timeslot

Kanalın günlere göre çalışma saatleri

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
| `day_of_week` | varchar | 140 | Haftanın günü (`Monday` Pazartesi, `Tuesday` Salı, `Wednesday` Çarşamba, `Thursday` Perşembe, `Friday` Cuma, `Saturday` Cumartesi, `Sunday` Pazar) |
| `from_time` | time | 6 | Başlangıç saati |
| `to_time` | time | 6 | Bitiş saati |
| `employee_group` | varchar | 140 | Çalışan grubu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabCommunication Medium`](#tabcommunication-medium) | name ile eşleşir, parenttype = 'Communication Medium' |
| `employee_group` | [`tabEmployee Group`](17-sirket-personel.md#tabemployee-group) | name ile eşleşir |

## tabVideo

Video kayıtları

> `name` değeri `title` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `title` | varchar | 140 | Başlık |
| `provider` | varchar | 140 | Sağlayıcı (`YouTube`, `Vimeo`) |
| `url` | varchar | 140 | Web adresi |
| `publish_date` | date |  | Yayın tarihi |
| `duration` | decimal | 21,9 | Süre |
| `description` | longtext |  | Açıklama |
| `like_count` | decimal | 21,9 | Beğeni sayısı |
| `view_count` | decimal | 21,9 | Görüntülenme sayısı |
| `dislike_count` | decimal | 21,9 | Beğenmeme sayısı |
| `comment_count` | decimal | 21,9 | Yorum sayısı |
| `image` | text |  | Resim |
| `youtube_video_id` | varchar | 140 | YouTube kimliği |
