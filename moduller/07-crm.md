# CRM Modülü

[← Ana sayfa](../README.md) · 26 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`tabLead`](#tablead) | Aday müşteriler | 44 |
| [`tabProspect`](#tabprospect) | Potansiyel müşteriler | 12 |
| [`tabProspect Lead`](#tabprospect-lead) | Potansiyel müşteriye bağlı adaylar | 11 |
| [`tabProspect Opportunity`](#tabprospect-opportunity) | Potansiyel müşterinin fırsatları | 13 |
| [`tabOpportunity`](#tabopportunity) | Satış fırsatları | 49 |
| [`tabOpportunity Item`](#tabopportunity-item) | Fırsattaki stok satırları | 17 |
| [`tabOpportunity Type`](#tabopportunity-type) | Fırsat türleri | 2 |
| [`tabOpportunity Lost Reason`](#tabopportunity-lost-reason) | Fırsatın kaybedilme nedenleri | 2 |
| [`tabOpportunity Lost Reason Detail`](#tabopportunity-lost-reason-detail) | Kaybedilme nedeni satırları (tekil ayar) | 6 |
| [`tabLost Reason Detail`](#tablost-reason-detail) | Fırsatta seçilen kaybedilme nedenleri | 6 |
| [`tabSales Stage`](#tabsales-stage) | Satış aşamaları | 2 |
| [`tabMarket Segment`](#tabmarket-segment) | Pazar bölümleri | 2 |
| [`tabCompetitor`](#tabcompetitor) | Rakip firmalar | 3 |
| [`tabCompetitor Detail`](#tabcompetitor-detail) | Belgede seçilen rakipler | 6 |
| [`tabCRM Note`](#tabcrm-note) | Aday, potansiyel müşteri ve fırsat notları | 8 |
| [`tabCampaign`](#tabcampaign) | Pazarlama kampanyaları | 4 |
| [`tabCampaign Email Schedule`](#tabcampaign-email-schedule) | Kampanyanın e-posta takvimi | 7 |
| [`tabEmail Campaign`](#tabemail-campaign) | Kişilere atanan e-posta kampanyaları | 8 |
| [`tabAppointment`](#tabappointment) | Müşteri randevuları | 14 |
| [`tabAppointment Booking Slots`](#tabappointment-booking-slots) | Randevu verilebilen saat aralıkları | 8 |
| [`tabAvailability Of Slots`](#tabavailability-of-slots) | Günlere göre uygun randevu saatleri | 8 |
| [`tabContract`](#tabcontract) | Sözleşmeler | 23 |
| [`tabContract Fulfilment Checklist`](#tabcontract-fulfilment-checklist) | Sözleşmenin yerine getirme listesi | 10 |
| [`tabContract Template`](#tabcontract-template) | Sözleşme şablonları | 4 |
| [`tabContract Template Fulfilment Terms`](#tabcontract-template-fulfilment-terms) | Sözleşme şablonunun yerine getirme koşulları | 6 |
| [`tabFrappe CRM Allowed User`](#tabfrappe-crm-allowed-user) | Frappe CRM bağlantısında izin verilen kullanıcılar | 6 |

## tabLead

Aday müşteriler

> `name` numara serisinden gelir, örnek seri: `CRM-LEAD-.YYYY.-`

> Sürüm 15 içinde olmayan alanlar: `utm_content`, `utm_source`, `utm_medium`, `utm_campaign`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `naming_series` | varchar | 140 | Belge serisi |
| `lead_name` | varchar | 140 | Adı soyadı |
| `company_name` | varchar | 140 | Kuruluş adı |
| `email_id` | varchar | 140 | E-posta |
| `lead_owner` | varchar | 140 | Aday müşterinin sorumlusu |
| `status` | varchar | 140 | Durum (`Lead` Aday müşteri, `Open` Açık, `Replied` Yanıtlandı, `Opportunity` Satış fırsatı, `Quotation` Teklif, `Lost Quotation` Kaybedilen teklif, `Interested` İlgileniyor, `Converted` Dönüştürüldü, `Do Not Contact` İletişim kurulmasın) |
| `salutation` | varchar | 140 | Hitap |
| `gender` | varchar | 140 | Cinsiyet |
| `customer` | varchar | 140 | Gönderen müşteri |
| `image` | text |  | Resim |
| `phone` | varchar | 140 | Telefon |
| `mobile_no` | varchar | 140 | Cep numarası |
| `fax` | varchar | 140 | Faks |
| `type` | varchar | 140 | Aday türü (`Client` Müşteri, `Channel Partner` Kanal iş ortağı, `Consultant` Danışman) |
| `market_segment` | varchar | 140 | Pazar bölümü |
| `industry` | varchar | 140 | Sektör |
| `request_type` | varchar | 140 | Talep türü (`Product Enquiry` Ürün sorusu, `Request for Information` Bilgi isteği, `Suggestions` Öneri, `Other` Diğer) |
| `company` | varchar | 140 | Şirket |
| `website` | varchar | 140 | Web sitesi |
| `territory` | varchar | 140 | Bölge |
| `unsubscribed` | tinyint |  | Abonelikten çıktı |
| `blog_subscriber` | tinyint |  | Blog abonesi |
| `title` | varchar | 140 | Başlık |
| `language` | varchar | 140 | Baskı dili |
| `first_name` | varchar | 140 | Ad |
| `middle_name` | varchar | 140 | İkinci ad |
| `last_name` | varchar | 140 | Soyadı |
| `no_of_employees` | varchar | 140 | Çalışan sayısı |
| `whatsapp_no` | varchar | 140 | WhatsApp numarası |
| `phone_ext` | varchar | 140 | Dahili numara |
| `qualified_by` | varchar | 140 | Yeterliliği onaylayan |
| `qualified_on` | date |  | Yeterlilik tarihi |
| `qualification_status` | varchar | 140 | Aday yeterlilik durumu (`Unqualified` Nitelikli değil, `In Process` İnceleniyor, `Qualified` Nitelikli) |
| `job_title` | varchar | 140 | Görev unvanı |
| `annual_revenue` | decimal | 21,9 | Yıllık ciro |
| `disabled` | tinyint |  | Devre dışı |
| `city` | varchar | 140 | Şehir |
| `state` | varchar | 140 | İl veya eyalet |
| `country` | varchar | 140 | Ülke |
| `utm_content` | varchar | 140 | İçerik |
| `utm_source` | varchar | 140 | Kaynak |
| `utm_medium` | varchar | 140 | İletişim yolu |
| `utm_campaign` | varchar | 140 | Kampanya |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `lead_owner` | [`tabUser`](19-sistem.md#tabuser) | name ile eşleşir |
| `salutation` | [`tabSalutation`](18-adres-iletisim.md#tabsalutation) | name ile eşleşir |
| `gender` | [`tabGender`](18-adres-iletisim.md#tabgender) | name ile eşleşir |
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | name ile eşleşir |
| `market_segment` | [`tabMarket Segment`](#tabmarket-segment) | name ile eşleşir |
| `industry` | [`tabIndustry Type`](06-satis.md#tabindustry-type) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `territory` | [`tabTerritory`](06-satis.md#tabterritory) | name ile eşleşir |
| `language` | [`tabLanguage`](18-adres-iletisim.md#tablanguage) | name ile eşleşir |
| `qualified_by` | [`tabUser`](19-sistem.md#tabuser) | name ile eşleşir |
| `country` | [`tabCountry`](18-adres-iletisim.md#tabcountry) | name ile eşleşir |
| `name` | [`tabCRM Note`](#tabcrm-note) | parent ile eşleşir, parentfield = 'notes' |

## tabProspect

Potansiyel müşteriler

> `name` değeri `company_name` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `company_name` | varchar | 140 | Şirket adı |
| `industry` | varchar | 140 | Sektör |
| `market_segment` | varchar | 140 | Pazar bölümü |
| `customer_group` | varchar | 140 | Müşteri grubu |
| `territory` | varchar | 140 | Bölge |
| `no_of_employees` | varchar | 140 | Çalışan sayısı |
| `annual_revenue` | decimal | 21,9 | Yıllık ciro |
| `fax` | varchar | 140 | Faks |
| `website` | varchar | 140 | Web sitesi |
| `prospect_owner` | varchar | 140 | Potansiyel müşterinin sorumlusu |
| `company` | varchar | 140 | Şirket |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `industry` | [`tabIndustry Type`](06-satis.md#tabindustry-type) | name ile eşleşir |
| `market_segment` | [`tabMarket Segment`](#tabmarket-segment) | name ile eşleşir |
| `customer_group` | [`tabCustomer Group`](06-satis.md#tabcustomer-group) | name ile eşleşir |
| `territory` | [`tabTerritory`](06-satis.md#tabterritory) | name ile eşleşir |
| `prospect_owner` | [`tabUser`](19-sistem.md#tabuser) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `name` | [`tabProspect Opportunity`](#tabprospect-opportunity) | parent ile eşleşir, parentfield = 'opportunities' |
| `name` | [`tabProspect Lead`](#tabprospect-lead) | parent ile eşleşir, parentfield = 'leads' |
| `name` | [`tabCRM Note`](#tabcrm-note) | parent ile eşleşir, parentfield = 'notes' |

## tabProspect Lead

Potansiyel müşteriye bağlı adaylar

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
| `lead` | varchar | 140 | Aday müşteri |
| `lead_name` | varchar | 140 | Aday adı |
| `status` | varchar | 140 | Durum |
| `email` | varchar | 140 | E-posta |
| `mobile_no` | varchar | 140 | Cep numarası |
| `lead_owner` | varchar | 140 | Aday müşterinin sorumlusu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabProspect`](#tabprospect) | name ile eşleşir, parenttype = 'Prospect' |
| `lead` | [`tabLead`](#tablead) | name ile eşleşir |

## tabProspect Opportunity

Potansiyel müşterinin fırsatları

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | bigint |  | Kaydın adı (birincil anahtar) |
| `parent` | varchar | 140 | Bağlı olduğu kaydın adı |
| `parenttype` | varchar | 140 | Bağlı olduğu belge türü |
| `parentfield` | varchar | 140 | Üst belgedeki satır alanının adı |
| `idx` | int |  | Satır sırası |
| `opportunity` | varchar | 140 | Satış fırsatı |
| `amount` | decimal | 21,9 | Tutar |
| `stage` | varchar | 140 | Aşama |
| `probability` | decimal | 21,9 | Olasılık |
| `expected_closing` | date |  | Kapanış |
| `currency` | varchar | 140 | Para birimi |
| `deal_owner` | varchar | 140 | Fırsatın sahibi |
| `contact_person` | varchar | 140 | İlgili kişi (görünen ad) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabProspect`](#tabprospect) | name ile eşleşir, parenttype = 'Prospect' |
| `opportunity` | [`tabOpportunity`](#tabopportunity) | name ile eşleşir |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | name ile eşleşir |

## tabOpportunity

Satış fırsatları

> `name` numara serisinden gelir, örnek seri: `CRM-OPP-.YYYY.-`

> Sürüm 15 içinde olmayan alanlar: `utm_source`, `utm_campaign`, `utm_medium`, `utm_content`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `naming_series` | varchar | 140 | Belge serisi |
| `opportunity_from` | varchar | 140 | Fırsatın kaynağı |
| `party_name` | varchar | 140 | Cari; belge türü `opportunity_from` alanında |
| `customer_name` | varchar | 140 | Müşteri adı |
| `title` | varchar | 140 | Başlık |
| `opportunity_type` | varchar | 140 | Fırsat türü |
| `status` | varchar | 140 | Durum (`Open` Açık, `Quotation` Teklif, `Converted` Dönüştürüldü, `Lost` Kaybedildi, `Replied` Yanıtlandı, `Closed` Kapatıldı) |
| `order_lost_reason` | text |  | Ayrıntılı neden |
| `lost_on` | date |  | Kaybedildiği tarih |
| `expected_closing` | date |  | Beklenen kapanış tarihi |
| `currency` | varchar | 140 | Para birimi |
| `opportunity_amount` | decimal | 21,9 | Fırsat tutarı |
| `sales_stage` | varchar | 140 | Satış aşaması |
| `probability` | decimal | 21,9 | Olasılık (%) |
| `customer_address` | varchar | 140 | Müşteri veya aday adresi |
| `address_display` | longtext |  | Adres |
| `territory` | varchar | 140 | Bölge |
| `customer_group` | varchar | 140 | Müşteri grubu |
| `contact_person` | varchar | 140 | İlgili kişi (görünen ad) |
| `contact_display` | text |  | İlgili kişi |
| `contact_email` | varchar | 140 | İlgili kişinin e-postası |
| `contact_mobile` | varchar | 140 | İlgili kişinin cep telefonu |
| `company` | varchar | 140 | Şirket |
| `transaction_date` | date |  | Fırsat tarihi |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `first_response_time` | decimal | 21,9 | İlk yanıt süresi |
| `language` | varchar | 140 | Baskı dili |
| `base_opportunity_amount` | decimal | 21,9 | Fırsat tutarı (şirket para birimi) |
| `base_total` | decimal | 21,9 | Toplam (şirket para birimi) |
| `total` | decimal | 21,9 | Toplam |
| `conversion_rate` | decimal | 21,9 | Döviz kuru |
| `no_of_employees` | varchar | 140 | Çalışan sayısı |
| `annual_revenue` | decimal | 21,9 | Yıllık ciro |
| `industry` | varchar | 140 | Sektör |
| `market_segment` | varchar | 140 | Pazar bölümü |
| `opportunity_owner` | varchar | 140 | Fırsatın sorumlusu |
| `website` | varchar | 140 | Web sitesi |
| `whatsapp` | varchar | 140 | WhatsApp numarası |
| `phone` | varchar | 140 | Telefon |
| `phone_ext` | varchar | 140 | Dahili numara |
| `job_title` | varchar | 140 | Görev unvanı |
| `city` | varchar | 140 | Şehir |
| `state` | varchar | 140 | İl veya eyalet |
| `country` | varchar | 140 | Ülke |
| `utm_source` | varchar | 140 | Kaynak |
| `utm_campaign` | varchar | 140 | Kampanya |
| `utm_medium` | varchar | 140 | İletişim yolu |
| `utm_content` | varchar | 140 | İçerik |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `opportunity_from` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |
| `opportunity_type` | [`tabOpportunity Type`](#tabopportunity-type) | name ile eşleşir |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `sales_stage` | [`tabSales Stage`](#tabsales-stage) | name ile eşleşir |
| `customer_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `territory` | [`tabTerritory`](06-satis.md#tabterritory) | name ile eşleşir |
| `customer_group` | [`tabCustomer Group`](06-satis.md#tabcustomer-group) | name ile eşleşir |
| `contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `amended_from` | [`tabOpportunity`](#tabopportunity) | name ile eşleşir |
| `language` | [`tabLanguage`](18-adres-iletisim.md#tablanguage) | name ile eşleşir |
| `industry` | [`tabIndustry Type`](06-satis.md#tabindustry-type) | name ile eşleşir |
| `market_segment` | [`tabMarket Segment`](#tabmarket-segment) | name ile eşleşir |
| `opportunity_owner` | [`tabUser`](19-sistem.md#tabuser) | name ile eşleşir |
| `country` | [`tabCountry`](18-adres-iletisim.md#tabcountry) | name ile eşleşir |
| `name` | [`tabOpportunity Item`](#tabopportunity-item) | parent ile eşleşir, parentfield = 'items' |
| `name` | [`tabOpportunity Lost Reason Detail`](#tabopportunity-lost-reason-detail) | parent ile eşleşir, parentfield = 'lost_reasons' |
| `name` | [`tabCompetitor Detail`](#tabcompetitor-detail) | parent ile eşleşir, parentfield = 'competitors' |
| `name` | [`tabCRM Note`](#tabcrm-note) | parent ile eşleşir, parentfield = 'notes' |

## tabOpportunity Item

Fırsattaki stok satırları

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
| `item_code` | varchar | 140 | Stok kodu |
| `qty` | decimal | 21,9 | Miktar |
| `item_group` | varchar | 140 | Stok grubu |
| `brand` | varchar | 140 | Marka |
| `uom` | varchar | 140 | Birim |
| `item_name` | varchar | 140 | Stok adı |
| `description` | longtext |  | Açıklama |
| `image` | text |  | Resim |
| `rate` | decimal | 21,9 | Birim fiyat |
| `base_amount` | decimal | 21,9 | Tutar (şirket para birimi) |
| `amount` | decimal | 21,9 | Tutar |
| `base_rate` | decimal | 21,9 | Birim fiyat (şirket para birimi) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabOpportunity`](#tabopportunity) | name ile eşleşir, parenttype = 'Opportunity' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | name ile eşleşir |
| `brand` | [`tabBrand`](09-stok-tanim.md#tabbrand) | name ile eşleşir |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |

## tabOpportunity Type

Fırsat türleri

> `name` değerini kullanıcı yazar.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `description` | text |  | Açıklama |

## tabOpportunity Lost Reason

Fırsatın kaybedilme nedenleri

> `name` değeri `lost_reason` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `lost_reason` | varchar | 140 | Kaybedilme nedeni |

## tabOpportunity Lost Reason Detail

Kaybedilme nedeni satırları (tekil ayar)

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
| `lost_reason` | varchar | 140 | Fırsatın kaybedilme nedeni |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabOpportunity`](#tabopportunity) | name ile eşleşir, parenttype = 'Opportunity' |
| `lost_reason` | [`tabOpportunity Lost Reason`](#tabopportunity-lost-reason) | name ile eşleşir |

## tabLost Reason Detail

Fırsatta seçilen kaybedilme nedenleri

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
| `lost_reason` | varchar | 140 | Fırsatın kaybedilme nedeni |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `lost_reason` | [`tabOpportunity Lost Reason`](#tabopportunity-lost-reason) | name ile eşleşir |

## tabSales Stage

Satış aşamaları

> `name` değeri `stage_name` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `stage_name` | varchar | 140 | Aşama adı |

## tabMarket Segment

Pazar bölümleri

> `name` değeri `market_segment` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `market_segment` | varchar | 140 | Pazar bölümü |

## tabCompetitor

Rakip firmalar

> `name` değeri `competitor_name` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `competitor_name` | varchar | 140 | Rakip adı |
| `website` | varchar | 140 | Web sitesi |

## tabCompetitor Detail

Belgede seçilen rakipler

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
| `competitor` | varchar | 140 | Rakip |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabOpportunity`](#tabopportunity) | name ile eşleşir, parenttype = 'Opportunity' |
| `parent` | [`tabQuotation`](06-satis.md#tabquotation) | name ile eşleşir, parenttype = 'Quotation' |
| `competitor` | [`tabCompetitor`](#tabcompetitor) | name ile eşleşir |

## tabCRM Note

Aday, potansiyel müşteri ve fırsat notları

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | bigint |  | Kaydın adı (birincil anahtar) |
| `parent` | varchar | 140 | Bağlı olduğu kaydın adı |
| `parenttype` | varchar | 140 | Bağlı olduğu belge türü |
| `parentfield` | varchar | 140 | Üst belgedeki satır alanının adı |
| `idx` | int |  | Satır sırası |
| `note` | longtext |  | Not |
| `added_by` | varchar | 140 | Ekleyen |
| `added_on` | datetime | 6 | Eklenme tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabLead`](#tablead) | name ile eşleşir, parenttype = 'Lead' |
| `parent` | [`tabOpportunity`](#tabopportunity) | name ile eşleşir, parenttype = 'Opportunity' |
| `parent` | [`tabProspect`](#tabprospect) | name ile eşleşir, parenttype = 'Prospect' |
| `added_by` | [`tabUser`](19-sistem.md#tabuser) | name ile eşleşir |

## tabCampaign

Pazarlama kampanyaları

> `name` numara serisinden gelir, örnek seri: `SAL-CAM-.YYYY.-`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `campaign_name` | varchar | 140 | Kampanya adı |
| `naming_series` | varchar | 140 | Numara serisi |
| `description` | text |  | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `name` | [`tabCampaign Email Schedule`](#tabcampaign-email-schedule) | parent ile eşleşir, parentfield = 'campaign_schedules' |

## tabCampaign Email Schedule

Kampanyanın e-posta takvimi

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
| `send_after_days` | int |  | Gönderim gecikmesi (gün) |
| `email_template` | varchar | 140 | E-posta şablonu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabCampaign`](#tabcampaign) | name ile eşleşir, parenttype = 'Campaign' |
| `email_template` | [`tabEmail Template`](18-adres-iletisim.md#tabemail-template) | name ile eşleşir |

## tabEmail Campaign

Kişilere atanan e-posta kampanyaları

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `campaign_name` | varchar | 140 | Kampanya |
| `status` | varchar | 140 | Durum (`Scheduled` Planlandı, `In Progress` Sürüyor, `Completed` Tamamlandı, `Unsubscribed` Abonelikten çıktı) |
| `start_date` | date |  | Başlama tarihi |
| `end_date` | date |  | Bitiş tarihi |
| `email_campaign_for` | varchar | 140 | E-posta kampanyasının alıcı türü (`Lead` Aday müşteri, `Contact` İlgili kişi, `Email Group` E-posta grubu) |
| `recipient` | varchar | 140 | Alıcı; belge türü `email_campaign_for` alanında |
| `sender` | varchar | 140 | Gönderen |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `campaign_name` | [`tabCampaign`](#tabcampaign) | name ile eşleşir |
| `sender` | [`tabUser`](19-sistem.md#tabuser) | name ile eşleşir |

## tabAppointment

Müşteri randevuları

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `customer_name` | varchar | 140 | Adı |
| `customer_phone_number` | varchar | 140 | Telefon numarası bilgisi |
| `customer_skype` | varchar | 140 | Skype adresi |
| `customer_details` | longtext |  | Ayrıntılar |
| `scheduled_time` | datetime | 6 | Planlanan saat |
| `status` | varchar | 140 | Durum (`Open` Açık, `Unverified` Doğrulanmadı, `Closed` Kapatıldı) |
| `calendar_event` | varchar | 140 | Takvim etkinliği |
| `customer_email` | varchar | 140 | E-posta |
| `appointment_with` | varchar | 140 | Randevunun tarafı |
| `party` | varchar | 140 | Cari; belge türü `appointment_with` alanında |
| `created_through_portal` | tinyint |  | Portaldan oluşturuldu |
| `email_verified` | tinyint |  | E-posta doğrulandı |
| `verification_token` | varchar | 140 | Doğrulama anahtarı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `calendar_event` | [`tabEvent`](18-adres-iletisim.md#tabevent) | name ile eşleşir |
| `appointment_with` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |

## tabAppointment Booking Slots

Randevu verilebilen saat aralıkları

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
| `day_of_week` | varchar | 140 | Haftanın günü (`Sunday` Pazar, `Monday` Pazartesi, `Tuesday` Salı, `Wednesday` Çarşamba, `Thursday` Perşembe, `Friday` Cuma, `Saturday` Cumartesi) |
| `from_time` | time | 6 | Başlangıç saati |
| `to_time` | time | 6 | Bitiş saati |

## tabAvailability Of Slots

Günlere göre uygun randevu saatleri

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
| `day_of_week` | varchar | 140 | Haftanın günü (`Sunday` Pazar, `Monday` Pazartesi, `Tuesday` Salı, `Wednesday` Çarşamba, `Thursday` Perşembe, `Friday` Cuma, `Saturday` Cumartesi) |
| `from_time` | time | 6 | Başlangıç saati |
| `to_time` | time | 6 | Bitiş saati |

## tabContract

Sözleşmeler

> `name` numara serisinden gelir, örnek seri: `CON-.YYYY.-.#####`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `party_type` | varchar | 140 | Cari türü (`Customer` Müşteri, `Supplier` Tedarikçi, `Employee` Çalışan) |
| `is_signed` | tinyint |  | İmzalandı |
| `party_name` | varchar | 140 | Cari adı; belge türü `party_type` alanında |
| `party_user` | varchar | 140 | Carinin kullanıcısı |
| `status` | varchar | 140 | Durum (`Unsigned` İmzasız, `Active` Etkin, `Inactive` Pasif, `Cancelled` İptal edildi) |
| `fulfilment_status` | varchar | 140 | Yerine getirme durumu (`N/A` Yok, `Unfulfilled` Yerine getirilmedi, `Partially Fulfilled` Kısmen yerine getirildi, `Fulfilled` Yerine getirildi, `Lapsed` Süresi geçti) |
| `start_date` | date |  | Başlama tarihi |
| `end_date` | date |  | Bitiş tarihi |
| `signee` | varchar | 140 | İmzalayan |
| `signed_on` | datetime | 6 | İmza tarihi |
| `ip_address` | varchar | 140 | IP adresi |
| `contract_template` | varchar | 140 | Sözleşme şablonu |
| `contract_terms` | longtext |  | Sözleşme koşulları |
| `requires_fulfilment` | tinyint |  | Yerine getirme gerekiyor |
| `fulfilment_deadline` | date |  | Yerine getirme son tarihi |
| `document_type` | varchar | 140 | Belge türü (`Quotation` Teklif, `Project` Proje, `Sales Order` Satış siparişi, `Purchase Order` Satınalma siparişi, `Sales Invoice` Satış faturası, `Purchase Invoice` Alış faturası) |
| `document_name` | varchar | 140 | Belge adı; belge türü `document_type` alanında |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `signee_company` | longtext |  | İmzalayan kişi (şirket) |
| `signed_by_company` | varchar | 140 | İmzalayan (şirket) |
| `party_full_name` | varchar | 140 | Carinin tam adı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `party_user` | [`tabUser`](19-sistem.md#tabuser) | name ile eşleşir |
| `contract_template` | [`tabContract Template`](#tabcontract-template) | name ile eşleşir |
| `amended_from` | [`tabContract`](#tabcontract) | name ile eşleşir |
| `signed_by_company` | [`tabUser`](19-sistem.md#tabuser) | name ile eşleşir |
| `name` | [`tabContract Fulfilment Checklist`](#tabcontract-fulfilment-checklist) | parent ile eşleşir, parentfield = 'fulfilment_terms' |

## tabContract Fulfilment Checklist

Sözleşmenin yerine getirme listesi

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `parent` | varchar | 140 | Bağlı olduğu kaydın adı |
| `parenttype` | varchar | 140 | Bağlı olduğu belge türü |
| `parentfield` | varchar | 140 | Üst belgedeki satır alanının adı |
| `idx` | int |  | Satır sırası |
| `fulfilled` | tinyint |  | Yerine getirildi |
| `requirement` | varchar | 140 | Gereklilik |
| `notes` | text |  | Notlar |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabContract`](#tabcontract) | name ile eşleşir, parenttype = 'Contract' |
| `amended_from` | [`tabContract Fulfilment Checklist`](#tabcontract-fulfilment-checklist) | name ile eşleşir |

## tabContract Template

Sözleşme şablonları

> `name` değeri `title` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `title` | varchar | 140 | Başlık |
| `contract_terms` | longtext |  | Sözleşmenin şart ve koşulları |
| `requires_fulfilment` | tinyint |  | Yerine getirme gerekiyor |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `name` | [`tabContract Template Fulfilment Terms`](#tabcontract-template-fulfilment-terms) | parent ile eşleşir, parentfield = 'fulfilment_terms' |

## tabContract Template Fulfilment Terms

Sözleşme şablonunun yerine getirme koşulları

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
| `requirement` | varchar | 140 | Gereklilik |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabContract Template`](#tabcontract-template) | name ile eşleşir, parenttype = 'Contract Template' |

## tabFrappe CRM Allowed User

Frappe CRM bağlantısında izin verilen kullanıcılar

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
| `user` | varchar | 140 | Kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `user` | [`tabUser`](19-sistem.md#tabuser) | name ile eşleşir |
