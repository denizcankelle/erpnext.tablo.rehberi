# Duran Varlık Modülü

[← Ana sayfa](../README.md) · 26 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`tabAsset`](#tabasset) | Duran varlık kartı | 54 |
| [`tabAsset Category`](#tabasset-category) | Duran varlık kategorileri | 4 |
| [`tabAsset Category Account`](#tabasset-category-account) | Varlık kategorisinin muhasebe hesapları | 10 |
| [`tabAsset Finance Book`](#tabasset-finance-book) | Varlığın mali defterlere göre amortisman ayarları | 20 |
| [`tabAsset Depreciation Schedule`](#tabasset-depreciation-schedule) | Varlığın amortisman planı | 21 |
| [`tabDepreciation Schedule`](#tabdepreciation-schedule) | Amortisman planının dönem satırları | 10 |
| [`tabAsset Shift Factor`](#tabasset-shift-factor) | Vardiyaya göre amortisman katsayıları | 4 |
| [`tabAsset Shift Allocation`](#tabasset-shift-allocation) | Varlığın dönemlere göre vardiyaları | 7 |
| [`tabAsset Movement`](#tabasset-movement) | Varlığın yer ve zimmet hareketi | 8 |
| [`tabAsset Movement Item`](#tabasset-movement-item) | Hareketteki varlıklar | 12 |
| [`tabAsset Value Adjustment`](#tabasset-value-adjustment) | Varlık değer düzeltmesi | 14 |
| [`tabAsset Capitalization`](#tabasset-capitalization) | Harcamaların varlığa dönüştürülmesi | 21 |
| [`tabAsset Capitalization Asset Item`](#tabasset-capitalization-asset-item) | Aktifleştirmede tüketilen varlıklar | 15 |
| [`tabAsset Capitalization Service Item`](#tabasset-capitalization-service-item) | Aktifleştirmeye eklenen hizmetler | 13 |
| [`tabAsset Capitalization Stock Item`](#tabasset-capitalization-stock-item) | Aktifleştirmede tüketilen stoklar | 19 |
| [`tabAsset Repair`](#tabasset-repair) | Varlık onarımları | 21 |
| [`tabAsset Repair Consumed Item`](#tabasset-repair-consumed-item) | Onarımda kullanılan stoklar | 12 |
| [`tabAsset Repair Purchase Invoice`](#tabasset-repair-purchase-invoice) | Onarımın alış faturaları | 8 |
| [`tabAsset Maintenance`](#tabasset-maintenance) | Varlık bakım planı | 9 |
| [`tabAsset Maintenance Task`](#tabasset-maintenance-task) | Bakım planındaki görevler | 17 |
| [`tabAsset Maintenance Log`](#tabasset-maintenance-log) | Yapılan varlık bakımları | 21 |
| [`tabAsset Maintenance Team`](#tabasset-maintenance-team) | Bakım ekipleri | 5 |
| [`tabMaintenance Team Member`](#tabmaintenance-team-member) | Bakım ekibinin üyeleri | 8 |
| [`tabAsset Activity`](#tabasset-activity) | Varlığın olay günlüğü | 5 |
| [`tabLocation`](#tablocation) | Varlıkların bulunduğu yerler | 13 |
| [`tabLinked Location`](#tablinked-location) | Bağlı yerler | 6 |

## tabAsset

Duran varlık kartı

> `name` numara serisinden gelir, örnek seri: `ACC-ASS-.YYYY.-`

> Sürüm 15 içinde olmayan alanlar: `net_purchase_amount`, `asset_type`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `naming_series` | varchar | 140 | Belge serisi |
| `asset_name` | varchar | 140 | Varlık adı |
| `item_code` | varchar | 140 | Stok kodu |
| `asset_category` | varchar | 140 | Varlık kategorisi |
| `asset_owner` | varchar | 140 | Varlığın sahibi (`Company` Şirket, `Supplier` Tedarikçi, `Customer` Müşteri) |
| `asset_owner_company` | varchar | 140 | Varlığın sahibi olan şirket |
| `supplier` | varchar | 140 | Tedarikçi |
| `customer` | varchar | 140 | Müşteri |
| `image` | text |  | Resim |
| `company` | varchar | 140 | Şirket |
| `location` | varchar | 140 | Yer |
| `custodian` | varchar | 140 | Zimmetli kişi |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `department` | varchar | 140 | Departman |
| `purchase_date` | date |  | Satın alma tarihi |
| `disposal_date` | date |  | Elden çıkarma tarihi |
| `journal_entry_for_scrap` | varchar | 140 | Hurda için yevmiye fişi |
| `available_for_use_date` | date |  | Kullanıma hazır olduğu tarih |
| `calculate_depreciation` | tinyint |  | Amortisman hesapla |
| `opening_accumulated_depreciation` | decimal | 21,9 | Açılış birikmiş amortismanı |
| `depreciation_method` | varchar | 140 | Amortisman yöntemi (`Straight Line` Doğrusal, `Double Declining Balance` Çift azalan bakiyeler, `Written Down Value` Azalan bakiyeler, `Manual` Elle) |
| `value_after_depreciation` | decimal | 21,9 | Amortisman sonrası değer |
| `total_number_of_depreciations` | int |  | Toplam amortisman sayısı |
| `frequency_of_depreciation` | int |  | Amortisman sıklığı (ay) |
| `next_depreciation_date` | date |  | Sonraki amortisman tarihi |
| `policy_number` | varchar | 140 | Sigorta poliçesi numarası |
| `insurer` | varchar | 140 | Sigortacı |
| `insured_value` | varchar | 140 | Sigorta bedeli |
| `insurance_start_date` | date |  | Sigorta başlangıç tarihi |
| `insurance_end_date` | date |  | Sigorta bitiş tarihi |
| `comprehensive_insurance` | varchar | 140 | Kapsamlı sigorta |
| `maintenance_required` | tinyint |  | Bakım gerekli |
| `status` | varchar | 140 | Durum (`Draft` Taslak, `Submitted` Onaylandı, `Cancelled` İptal edildi, `Partially Depreciated` Kısmen amorti edildi, `Fully Depreciated` Tamamen amorti edildi, `Sold` Satıldı, `Scrapped` Hurdaya ayrıldı, `In Maintenance` Bakımda, `Out of Order` Arızalı, `Issue` Verme, `Receipt` Alma, `Capitalized` Aktifleştirildi, `Work In Progress` Yapılmakta) |
| `booked_fixed_asset` | tinyint |  | Kaydedilen sabit kıymet |
| `purchase_receipt` | varchar | 140 | Alış irsaliyesi |
| `purchase_invoice` | varchar | 140 | Alış faturası |
| `default_finance_book` | varchar | 140 | Varsayılan mali defter |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `split_from` | varchar | 140 | Bölündüğü kayıt |
| `asset_quantity` | int |  | Varlık miktarı |
| `depr_entry_posting_status` | varchar | 140 | Amortisman kaydının muhasebeleşme durumu (`Successful` Başarılı, `Failed` Başarısız) |
| `is_fully_depreciated` | tinyint |  | Tamamen amorti edildi mi? |
| `total_asset_cost` | decimal | 21,9 | Varlığın toplam maliyeti |
| `additional_asset_cost` | decimal | 21,9 | Ek varlık maliyeti |
| `value_adjustment_amount` | decimal | 21,9 | Değer düzeltme tutarı |
| `purchase_amount` | decimal | 21,9 | Alış tutarı |
| `opening_number_of_booked_depreciations` | int |  | Açılışa kadar ayrılan amortisman sayısı |
| `purchase_receipt_item` | varchar | 140 | Alış irsaliyesi satırı |
| `purchase_invoice_item` | varchar | 140 | Alış faturası satırı |
| `net_purchase_amount` | decimal | 21,9 | Net alış tutarı |
| `asset_type` | varchar | 140 | Varlık türü (`Existing Asset` Var olan varlık, `Composite Asset` Bileşik varlık, `Composite Component` Bileşik varlığın parçası) |
| `item_name` | varchar | 140 | Stok adı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `asset_category` | [`tabAsset Category`](#tabasset-category) | name ile eşleşir |
| `asset_owner_company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `supplier` | [`tabSupplier`](08-satinalma.md#tabsupplier) | name ile eşleşir |
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `location` | [`tabLocation`](#tablocation) | name ile eşleşir |
| `custodian` | [`tabEmployee`](17-sirket-personel.md#tabemployee) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `department` | [`tabDepartment`](17-sirket-personel.md#tabdepartment) | name ile eşleşir |
| `journal_entry_for_scrap` | [`tabJournal Entry`](01-genel-muhasebe.md#tabjournal-entry) | name ile eşleşir |
| `purchase_receipt` | [`tabPurchase Receipt`](10-stok-hareket.md#tabpurchase-receipt) | name ile eşleşir |
| `purchase_invoice` | [`tabPurchase Invoice`](02-fatura-vergi.md#tabpurchase-invoice) | name ile eşleşir |
| `default_finance_book` | [`tabFinance Book`](01-genel-muhasebe.md#tabfinance-book) | name ile eşleşir |
| `amended_from` | [`tabAsset`](#tabasset) | name ile eşleşir |
| `split_from` | [`tabAsset`](#tabasset) | name ile eşleşir |
| `name` | [`tabAsset Finance Book`](#tabasset-finance-book) | parent ile eşleşir, parentfield = 'finance_books' |

## tabAsset Category

Duran varlık kategorileri

> `name` değeri `asset_category_name` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `asset_category_name` | varchar | 140 | Varlık kategorisi adı |
| `enable_cwip_accounting` | tinyint |  | Yapılmakta olan yatırım muhasebesini aç |
| `non_depreciable_category` | tinyint |  | Amortismana tabi olmayan kategori |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `name` | [`tabAsset Finance Book`](#tabasset-finance-book) | parent ile eşleşir, parentfield = 'finance_books' |
| `name` | [`tabAsset Category Account`](#tabasset-category-account) | parent ile eşleşir, parentfield = 'accounts' |

## tabAsset Category Account

Varlık kategorisinin muhasebe hesapları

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
| `company_name` | varchar | 140 | Şirket |
| `fixed_asset_account` | varchar | 140 | Sabit kıymet hesabı |
| `accumulated_depreciation_account` | varchar | 140 | Birikmiş amortisman hesabı |
| `depreciation_expense_account` | varchar | 140 | Amortisman gideri hesabı |
| `capital_work_in_progress_account` | varchar | 140 | Yapılmakta olan yatırımlar hesabı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabAsset Category`](#tabasset-category) | name ile eşleşir, parenttype = 'Asset Category' |
| `company_name` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `fixed_asset_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `accumulated_depreciation_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `depreciation_expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `capital_work_in_progress_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |

## tabAsset Finance Book

Varlığın mali defterlere göre amortisman ayarları

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

> Sürüm 15 içinde olmayan alanlar: `increase_in_asset_life`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `parent` | varchar | 140 | Bağlı olduğu kaydın adı |
| `parenttype` | varchar | 140 | Bağlı olduğu belge türü |
| `parentfield` | varchar | 140 | Üst belgedeki satır alanının adı |
| `idx` | int |  | Satır sırası |
| `finance_book` | varchar | 140 | Mali defter |
| `depreciation_method` | varchar | 140 | Amortisman yöntemi (`Straight Line` Doğrusal, `Double Declining Balance` Çift azalan bakiyeler, `Written Down Value` Azalan bakiyeler, `Manual` Elle) |
| `total_number_of_depreciations` | int |  | Toplam amortisman sayısı |
| `frequency_of_depreciation` | int |  | Amortisman sıklığı (ay) |
| `depreciation_start_date` | date |  | Amortisman kayıt tarihi |
| `expected_value_after_useful_life` | decimal | 21,9 | Hurda değeri |
| `value_after_depreciation` | decimal | 21,9 | Amortisman sonrası değer |
| `value_adjustment_amount` | decimal | 21,9 | Değer düzeltme tutarı |
| `rate_of_depreciation` | decimal | 21,9 | Amortisman oranı (%) |
| `is_rate_of_depreciation_entered` | tinyint |  | Amortisman oranı girildi mi? |
| `salvage_value_percentage` | decimal | 21,9 | Hurda değeri yüzdesi |
| `daily_prorata_based` | tinyint |  | Günlük oranla amortisman ayır |
| `shift_based` | tinyint |  | Vardiyaya göre amortisman ayır |
| `total_number_of_booked_depreciations` | int |  | Kaydedilen toplam amortisman sayısı |
| `increase_in_asset_life` | int |  | Varlık ömründeki artış (ay olarak) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabAsset`](#tabasset) | name ile eşleşir, parenttype = 'Asset' |
| `parent` | [`tabAsset Category`](#tabasset-category) | name ile eşleşir, parenttype = 'Asset Category' |
| `finance_book` | [`tabFinance Book`](01-genel-muhasebe.md#tabfinance-book) | name ile eşleşir |

## tabAsset Depreciation Schedule

Varlığın amortisman planı

> `name` numara serisinden gelir, örnek seri: `ACC-ADS-.YYYY.-`

> Sürüm 15 içinde olmayan alanlar: `value_after_depreciation`, `net_purchase_amount`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `asset` | varchar | 140 | Varlık |
| `naming_series` | varchar | 140 | Numara serisi |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `finance_book` | varchar | 140 | Mali defter |
| `depreciation_method` | varchar | 140 | Amortisman yöntemi (`Straight Line` Doğrusal, `Double Declining Balance` Çift azalan bakiyeler, `Written Down Value` Azalan bakiyeler, `Manual` Elle) |
| `rate_of_depreciation` | decimal | 21,9 | Amortisman oranı |
| `total_number_of_depreciations` | int |  | Toplam amortisman sayısı |
| `notes` | text |  | Notlar |
| `status` | varchar | 140 | Durum (`Draft` Taslak, `Active` Etkin, `Cancelled` İptal edildi) |
| `frequency_of_depreciation` | int |  | Amortisman sıklığı (ay) |
| `expected_value_after_useful_life` | decimal | 21,9 | Faydalı ömür sonunda beklenen değer |
| `finance_book_id` | int |  | Mali defter kimliği |
| `opening_accumulated_depreciation` | decimal | 21,9 | Açılış birikmiş amortismanı |
| `opening_number_of_booked_depreciations` | int |  | Açılışa kadar ayrılan amortisman sayısı |
| `daily_prorata_based` | tinyint |  | Günlük oranla amortisman ayır |
| `shift_based` | tinyint |  | Vardiyaya göre amortisman ayır |
| `company` | varchar | 140 | Şirket |
| `value_after_depreciation` | decimal | 21,9 | Amortisman sonrası değer |
| `net_purchase_amount` | decimal | 21,9 | Net alış tutarı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `asset` | [`tabAsset`](#tabasset) | name ile eşleşir |
| `amended_from` | [`tabAsset Depreciation Schedule`](#tabasset-depreciation-schedule) | name ile eşleşir |
| `finance_book` | [`tabFinance Book`](01-genel-muhasebe.md#tabfinance-book) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `name` | [`tabDepreciation Schedule`](#tabdepreciation-schedule) | parent ile eşleşir, parentfield = 'depreciation_schedule' |

## tabDepreciation Schedule

Amortisman planının dönem satırları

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
| `schedule_date` | date |  | Planlanan tarih |
| `depreciation_amount` | decimal | 21,9 | Amortisman tutarı |
| `accumulated_depreciation_amount` | decimal | 21,9 | Birikmiş amortisman tutarı |
| `journal_entry` | varchar | 140 | Yevmiye fişi |
| `shift` | varchar | 140 | Vardiya |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabAsset Depreciation Schedule`](#tabasset-depreciation-schedule) | name ile eşleşir, parenttype = 'Asset Depreciation Schedule' |
| `parent` | [`tabAsset Shift Allocation`](#tabasset-shift-allocation) | name ile eşleşir, parenttype = 'Asset Shift Allocation' |
| `journal_entry` | [`tabJournal Entry`](01-genel-muhasebe.md#tabjournal-entry) | name ile eşleşir |
| `shift` | [`tabAsset Shift Factor`](#tabasset-shift-factor) | name ile eşleşir |

## tabAsset Shift Factor

Vardiyaya göre amortisman katsayıları

> `name` değeri `shift_name` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `shift_name` | varchar | 140 | Vardiya adı |
| `shift_factor` | decimal | 21,9 | Vardiya katsayısı |
| `default` | tinyint |  | Varsayılan |

## tabAsset Shift Allocation

Varlığın dönemlere göre vardiyaları

> `name` numara serisinden gelir, örnek seri: `ACC-ASA-.YYYY.-`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `asset` | varchar | 140 | Varlık |
| `finance_book` | varchar | 140 | Mali defter |
| `previous_depreciation_schedule` | varchar | 140 | Önceki amortisman planı |
| `naming_series` | varchar | 140 | Numara serisi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `amended_from` | [`tabAsset Shift Allocation`](#tabasset-shift-allocation) | name ile eşleşir |
| `asset` | [`tabAsset`](#tabasset) | name ile eşleşir |
| `finance_book` | [`tabFinance Book`](01-genel-muhasebe.md#tabfinance-book) | name ile eşleşir |
| `previous_depreciation_schedule` | [`tabAsset Depreciation Schedule`](#tabasset-depreciation-schedule) | name ile eşleşir |
| `name` | [`tabDepreciation Schedule`](#tabdepreciation-schedule) | parent ile eşleşir, parentfield = 'depreciation_schedule' |

## tabAsset Movement

Varlığın yer ve zimmet hareketi

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `company` | varchar | 140 | Şirket |
| `purpose` | varchar | 140 | İşlemin amacı (`Issue` Verme, `Receipt` Alma, `Transfer` Aktarım, `Transfer and Issue` Aktarım ve verme) |
| `transaction_date` | datetime | 6 | İşlem tarihi |
| `reference_doctype` | varchar | 140 | Referans belgenin türü |
| `reference_name` | varchar | 140 | Referans belgenin kimliği; belge türü `reference_doctype` alanında |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `reference_doctype` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |
| `amended_from` | [`tabAsset Movement`](#tabasset-movement) | name ile eşleşir |
| `name` | [`tabAsset Movement Item`](#tabasset-movement-item) | parent ile eşleşir, parentfield = 'assets' |

## tabAsset Movement Item

Hareketteki varlıklar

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
| `asset` | varchar | 140 | Varlık |
| `asset_name` | varchar | 140 | Varlık adı |
| `source_location` | varchar | 140 | Kaynak yer |
| `target_location` | varchar | 140 | Hedef yer |
| `from_employee` | varchar | 140 | Teslim eden çalışan |
| `to_employee` | varchar | 140 | Teslim alan çalışan |
| `company` | varchar | 140 | Şirket |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabAsset Movement`](#tabasset-movement) | name ile eşleşir, parenttype = 'Asset Movement' |
| `asset` | [`tabAsset`](#tabasset) | name ile eşleşir |
| `source_location` | [`tabLocation`](#tablocation) | name ile eşleşir |
| `target_location` | [`tabLocation`](#tablocation) | name ile eşleşir |
| `from_employee` | [`tabEmployee`](17-sirket-personel.md#tabemployee) | name ile eşleşir |
| `to_employee` | [`tabEmployee`](17-sirket-personel.md#tabemployee) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |

## tabAsset Value Adjustment

Varlık değer düzeltmesi

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `company` | varchar | 140 | Şirket |
| `asset` | varchar | 140 | Varlık |
| `asset_category` | varchar | 140 | Varlık kategorisi |
| `finance_book` | varchar | 140 | Mali defter |
| `journal_entry` | varchar | 140 | Yevmiye fişi |
| `date` | date |  | Tarih |
| `current_asset_value` | decimal | 21,9 | Varlığın güncel değeri |
| `new_asset_value` | decimal | 21,9 | Yeni varlık değeri |
| `difference_amount` | decimal | 21,9 | Fark tutarı |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `difference_account` | varchar | 140 | Fark hesabı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `asset` | [`tabAsset`](#tabasset) | name ile eşleşir |
| `finance_book` | [`tabFinance Book`](01-genel-muhasebe.md#tabfinance-book) | name ile eşleşir |
| `journal_entry` | [`tabJournal Entry`](01-genel-muhasebe.md#tabjournal-entry) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `amended_from` | [`tabAsset Value Adjustment`](#tabasset-value-adjustment) | name ile eşleşir |
| `difference_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |

## tabAsset Capitalization

Harcamaların varlığa dönüştürülmesi

> `name` numara serisinden gelir, örnek seri: `ACC-ASC-.YYYY.-`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `title` | varchar | 140 | Başlık |
| `target_item_code` | varchar | 140 | Hedef stok kodu |
| `target_asset` | varchar | 140 | Hedef varlık |
| `target_asset_name` | varchar | 140 | Varlık adı |
| `company` | varchar | 140 | Şirket |
| `posting_date` | date |  | Kayıt tarihi |
| `posting_time` | time | 6 | Kayıt saati |
| `set_posting_time` | tinyint |  | Kayıt tarihini ve saatini elle gir |
| `naming_series` | varchar | 140 | Belge serisi |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `stock_items_total` | decimal | 21,9 | Tüketilen stokun toplam değeri |
| `asset_items_total` | decimal | 21,9 | Tüketilen varlıkların toplam değeri |
| `finance_book` | varchar | 140 | Mali defter |
| `service_items_total` | decimal | 21,9 | Hizmet giderlerinin toplamı |
| `total_value` | decimal | 21,9 | Toplam değer |
| `target_incoming_rate` | decimal | 21,9 | Hedef giriş maliyeti |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `project` | varchar | 140 | Proje |
| `target_fixed_asset_account` | varchar | 140 | Hedef sabit kıymet hesabı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `target_item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `target_asset` | [`tabAsset`](#tabasset) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `amended_from` | [`tabAsset Capitalization`](#tabasset-capitalization) | name ile eşleşir |
| `finance_book` | [`tabFinance Book`](01-genel-muhasebe.md#tabfinance-book) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `target_fixed_asset_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `name` | [`tabAsset Capitalization Stock Item`](#tabasset-capitalization-stock-item) | parent ile eşleşir, parentfield = 'stock_items' |
| `name` | [`tabAsset Capitalization Asset Item`](#tabasset-capitalization-asset-item) | parent ile eşleşir, parentfield = 'asset_items' |
| `name` | [`tabAsset Capitalization Service Item`](#tabasset-capitalization-service-item) | parent ile eşleşir, parentfield = 'service_items' |

## tabAsset Capitalization Asset Item

Aktifleştirmede tüketilen varlıklar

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
| `asset` | varchar | 140 | Varlık |
| `asset_name` | varchar | 140 | Varlık adı |
| `item_code` | varchar | 140 | Stok kodu |
| `item_name` | varchar | 140 | Stok adı |
| `asset_value` | decimal | 21,9 | Varlık değeri |
| `fixed_asset_account` | varchar | 140 | Sabit kıymet hesabı |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `project` | varchar | 140 | Proje |
| `finance_book` | varchar | 140 | Mali defter |
| `current_asset_value` | decimal | 21,9 | Varlığın güncel değeri |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabAsset Capitalization`](#tabasset-capitalization) | name ile eşleşir, parenttype = 'Asset Capitalization' |
| `asset` | [`tabAsset`](#tabasset) | name ile eşleşir |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `fixed_asset_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `finance_book` | [`tabFinance Book`](01-genel-muhasebe.md#tabfinance-book) | name ile eşleşir |

## tabAsset Capitalization Service Item

Aktifleştirmeye eklenen hizmetler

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
| `item_name` | varchar | 140 | Stok adı |
| `expense_account` | varchar | 140 | Gider hesabı |
| `qty` | decimal | 21,9 | Miktar |
| `uom` | varchar | 140 | Birim |
| `rate` | decimal | 21,9 | Birim fiyat |
| `amount` | decimal | 21,9 | Tutar |
| `cost_center` | varchar | 140 | Masraf merkezi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabAsset Capitalization`](#tabasset-capitalization) | name ile eşleşir, parenttype = 'Asset Capitalization' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |

## tabAsset Capitalization Stock Item

Aktifleştirmede tüketilen stoklar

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
| `warehouse` | varchar | 140 | Depo |
| `batch_no` | varchar | 140 | Parti numarası |
| `stock_qty` | decimal | 21,9 | Toplam miktar değeri |
| `stock_uom` | varchar | 140 | Stok birimi |
| `valuation_rate` | decimal | 21,9 | Değerleme fiyatı |
| `amount` | decimal | 21,9 | Tutar |
| `serial_no` | text |  | Seri numarası |
| `item_code` | varchar | 140 | Stok kodu |
| `item_name` | varchar | 140 | Stok adı |
| `actual_qty` | decimal | 21,9 | Depodaki gerçek miktar |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `serial_and_batch_bundle` | varchar | 140 | Seri ve parti paketi |
| `use_serial_batch_fields` | tinyint |  | Seri ve parti alanlarını kullan |
| `purchase_receipt_item` | varchar | 140 | Alış irsaliyesi satırı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabAsset Capitalization`](#tabasset-capitalization) | name ile eşleşir, parenttype = 'Asset Capitalization' |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `batch_no` | [`tabBatch`](10-stok-hareket.md#tabbatch) | name ile eşleşir |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `serial_and_batch_bundle` | [`tabSerial and Batch Bundle`](10-stok-hareket.md#tabserial-and-batch-bundle) | name ile eşleşir |

## tabAsset Repair

Varlık onarımları

> `name` numara serisinden gelir, örnek seri: `ACC-ASR-.YYYY.-`

> Sürüm 15 içinde olmayan alanlar: `consumed_items_cost`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `naming_series` | varchar | 140 | Belge serisi |
| `failure_date` | datetime | 6 | Arıza tarihi |
| `completion_date` | datetime | 6 | Tamamlanma (bitiş) tarihi |
| `repair_status` | varchar | 140 | Onarım durumu (`Pending` Bekliyor, `Completed` Tamamlandı, `Cancelled` İptal edildi) |
| `description` | longtext |  | Hata açıklaması |
| `actions_performed` | longtext |  | Yapılan işlemler |
| `downtime` | varchar | 140 | Duruş süresi |
| `repair_cost` | decimal | 21,9 | Onarım maliyeti |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `asset` | varchar | 140 | Varlık |
| `asset_name` | varchar | 140 | Varlık adı |
| `capitalize_repair_cost` | tinyint |  | Onarım maliyetini varlığa ekle |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `project` | varchar | 140 | Proje |
| `total_repair_cost` | decimal | 21,9 | Toplam onarım maliyeti |
| `increase_in_asset_life` | int |  | Varlık ömründeki artış (ay) |
| `asset_value_updated` | tinyint |  | Varlık değeri güncellendi |
| `company` | varchar | 140 | Şirket |
| `consumed_items_cost` | decimal | 21,9 | Tüketilen malzemelerin maliyeti |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `amended_from` | [`tabAsset Repair`](#tabasset-repair) | name ile eşleşir |
| `asset` | [`tabAsset`](#tabasset) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `name` | [`tabAsset Repair Consumed Item`](#tabasset-repair-consumed-item) | parent ile eşleşir, parentfield = 'stock_items' |
| `name` | [`tabAsset Repair Purchase Invoice`](#tabasset-repair-purchase-invoice) | parent ile eşleşir, parentfield = 'invoices' |

## tabAsset Repair Consumed Item

Onarımda kullanılan stoklar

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
| `valuation_rate` | decimal | 21,9 | Değerleme fiyatı |
| `consumed_quantity` | varchar | 140 | Tüketilen adet |
| `total_value` | decimal | 21,9 | Toplam değer |
| `serial_no` | text |  | Seri numarası |
| `item_code` | varchar | 140 | Stok |
| `serial_and_batch_bundle` | varchar | 140 | Seri ve parti paketi |
| `warehouse` | varchar | 140 | Depo |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabAsset Repair`](#tabasset-repair) | name ile eşleşir, parenttype = 'Asset Repair' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `serial_and_batch_bundle` | [`tabSerial and Batch Bundle`](10-stok-hareket.md#tabserial-and-batch-bundle) | name ile eşleşir |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |

## tabAsset Repair Purchase Invoice

Onarımın alış faturaları

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

> Sürüm 15 içinde yok, 16 ile geldi.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `parent` | varchar | 140 | Bağlı olduğu kaydın adı |
| `parenttype` | varchar | 140 | Bağlı olduğu belge türü |
| `parentfield` | varchar | 140 | Üst belgedeki satır alanının adı |
| `idx` | int |  | Satır sırası |
| `purchase_invoice` | varchar | 140 | Alış faturası |
| `expense_account` | varchar | 140 | Gider hesabı |
| `repair_cost` | decimal | 21,9 | Onarım maliyeti |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabAsset Repair`](#tabasset-repair) | name ile eşleşir, parenttype = 'Asset Repair' |
| `purchase_invoice` | [`tabPurchase Invoice`](02-fatura-vergi.md#tabpurchase-invoice) | name ile eşleşir |
| `expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |

## tabAsset Maintenance

Varlık bakım planı

> `name` değeri `asset_name` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `asset_name` | varchar | 140 | Varlık adı |
| `asset_category` | varchar | 140 | Varlık kategorisi |
| `item_code` | varchar | 140 | Stok kodu |
| `item_name` | varchar | 140 | Stok adı |
| `company` | varchar | 140 | Şirket |
| `maintenance_team` | varchar | 140 | Bakım ekibi |
| `maintenance_manager` | varchar | 140 | Bakım sorumlusu |
| `maintenance_manager_name` | varchar | 140 | Bakım sorumlusunun adı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `asset_name` | [`tabAsset`](#tabasset) | name ile eşleşir |
| `asset_category` | [`tabAsset Category`](#tabasset-category) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `maintenance_team` | [`tabAsset Maintenance Team`](#tabasset-maintenance-team) | name ile eşleşir |
| `name` | [`tabAsset Maintenance Task`](#tabasset-maintenance-task) | parent ile eşleşir, parentfield = 'asset_maintenance_tasks' |

## tabAsset Maintenance Task

Bakım planındaki görevler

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
| `maintenance_task` | varchar | 140 | Bakım görevi |
| `maintenance_type` | varchar | 140 | Bakım türü (`Preventive Maintenance` Önleyici bakım, `Calibration` Kalibrasyon) |
| `maintenance_status` | varchar | 140 | Bakım durumu (`Planned` Planlandı, `Overdue` Gecikti, `Cancelled` İptal edildi) |
| `start_date` | date |  | Başlama tarihi |
| `periodicity` | varchar | 140 | Dönem sıklığı (`Daily` Günlük, `Weekly` Haftalık, `Monthly` Aylık, `Quarterly` Üç aylık, `Half-yearly` Altı aylık, `Yearly` Yıllık, `2 Yearly` 2 yılda bir, `3 Yearly` 3 yılda bir) |
| `end_date` | date |  | Bitiş tarihi |
| `certificate_required` | tinyint |  | Sertifika gerekli |
| `assign_to` | varchar | 140 | Atanacak kişi |
| `assign_to_name` | varchar | 140 | Atanan kişinin adı |
| `next_due_date` | date |  | Sonraki bakım tarihi |
| `last_completion_date` | date |  | Son tamamlanma tarihi |
| `description` | longtext |  | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabAsset Maintenance`](#tabasset-maintenance) | name ile eşleşir, parenttype = 'Asset Maintenance' |
| `assign_to` | [`tabUser`](19-sistem.md#tabuser) | name ile eşleşir |

## tabAsset Maintenance Log

Yapılan varlık bakımları

> `name` numara serisinden gelir, örnek seri: `ACC-AML-.YYYY.-`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `asset_maintenance` | varchar | 140 | Varlık bakımı |
| `naming_series` | varchar | 140 | Belge serisi |
| `asset_name` | varchar | 140 | Varlık adı |
| `item_code` | varchar | 140 | Stok kodu |
| `item_name` | varchar | 140 | Stok adı |
| `task` | varchar | 140 | Görev |
| `maintenance_type` | varchar | 140 | Bakım türü |
| `periodicity` | varchar | 140 | Dönem sıklığı |
| `assign_to_name` | varchar | 140 | Atanacak kişi |
| `due_date` | date |  | Vade tarihi |
| `completion_date` | date |  | Tamamlanma (bitiş) tarihi |
| `maintenance_status` | varchar | 140 | Bakım durumu (`Planned` Planlandı, `Completed` Tamamlandı, `Cancelled` İptal edildi, `Overdue` Gecikti) |
| `has_certificate` | tinyint |  | Sertifikası var |
| `certificate_attachement` | text |  | Sertifika |
| `description` | varchar | 140 | Açıklama |
| `actions_performed` | longtext |  | Yapılan işlemler |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `task_name` | varchar | 140 | Görev adı |
| `task_assignee_email` | varchar | 140 | Görevlinin e-postası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `asset_maintenance` | [`tabAsset Maintenance`](#tabasset-maintenance) | name ile eşleşir |
| `task` | [`tabAsset Maintenance Task`](#tabasset-maintenance-task) | name ile eşleşir |
| `amended_from` | [`tabAsset Maintenance Log`](#tabasset-maintenance-log) | name ile eşleşir |

## tabAsset Maintenance Team

Bakım ekipleri

> `name` değeri `maintenance_team_name` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `maintenance_team_name` | varchar | 140 | Bakım ekibi adı |
| `maintenance_manager` | varchar | 140 | Bakım sorumlusu |
| `maintenance_manager_name` | varchar | 140 | Bakım sorumlusunun adı |
| `company` | varchar | 140 | Şirket |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `maintenance_manager` | [`tabUser`](19-sistem.md#tabuser) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `name` | [`tabMaintenance Team Member`](#tabmaintenance-team-member) | parent ile eşleşir, parentfield = 'maintenance_team_members' |

## tabMaintenance Team Member

Bakım ekibinin üyeleri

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
| `team_member` | varchar | 140 | Ekip üyesi |
| `full_name` | varchar | 140 | Adı soyadı |
| `maintenance_role` | varchar | 140 | Bakım rolü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabAsset Maintenance Team`](#tabasset-maintenance-team) | name ile eşleşir, parenttype = 'Asset Maintenance Team' |
| `team_member` | [`tabUser`](19-sistem.md#tabuser) | name ile eşleşir |
| `maintenance_role` | [`tabRole`](19-sistem.md#tabrole) | name ile eşleşir |

## tabAsset Activity

Varlığın olay günlüğü

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `asset` | varchar | 140 | Varlık |
| `subject` | text |  | Konu |
| `date` | datetime | 6 | Tarih |
| `user` | varchar | 140 | Kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `asset` | [`tabAsset`](#tabasset) | name ile eşleşir |
| `user` | [`tabUser`](19-sistem.md#tabuser) | name ile eşleşir |

## tabLocation

Varlıkların bulunduğu yerler

> `name` değeri `location_name` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `location_name` | varchar | 140 | Yer adı |
| `parent_location` | varchar | 140 | Üst yer |
| `is_container` | tinyint |  | Kapsayıcı mı? |
| `is_group` | tinyint |  | Üst (grup) kayıt mı? |
| `latitude` | decimal | 21,9 | Enlem |
| `longitude` | decimal | 21,9 | Boylam |
| `area` | decimal | 21,9 | Alan (yüzölçümü) |
| `area_uom` | varchar | 140 | Alan birimi |
| `location` | longtext |  | Yer |
| `lft` | int |  | Ağaçtaki sol sıra değeri |
| `rgt` | int |  | Ağaçtaki sağ sıra değeri |
| `old_parent` | varchar | 140 | Önceki üst kayıt |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent_location` | [`tabLocation`](#tablocation) | name ile eşleşir |
| `area_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |

## tabLinked Location

Bağlı yerler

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
| `location` | varchar | 140 | Yer |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `location` | [`tabLocation`](#tablocation) | name ile eşleşir |
