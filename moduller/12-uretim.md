# Üretim Modülü

[← Ana sayfa](../README.md) · 45 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`tabBOM`](#tabbom) | Ürün ağacı (reçete) | 55 |
| [`tabBOM Item`](#tabbom-item) | Ürün ağacının malzemeleri | 32 |
| [`tabBOM Operation`](#tabbom-operation) | Ürün ağacının operasyonları | 32 |
| [`tabBOM Explosion Item`](#tabbom-explosion-item) | Ürün ağacının açılmış hammadde listesi | 19 |
| [`tabBOM Secondary Item`](#tabbom-secondary-item) | Ürün ağacının yan ürün, ortak ürün ve hurdaları | 21 |
| [`tabBOM Website Item`](#tabbom-website-item) | Ürün ağacının web sitesinde gösterilen malzemeleri | 10 |
| [`tabBOM Website Operation`](#tabbom-website-operation) | Ürün ağacının web sitesinde gösterilen operasyonları | 10 |
| [`tabBOM Creator`](#tabbom-creator) | Çok düzeyli ürün ağacı oluşturucu | 31 |
| [`tabBOM Creator Item`](#tabbom-creator-item) | Oluşturucudaki malzeme satırları | 36 |
| [`tabBOM Creator Material`](#tabbom-creator-material) | Oluşturucudaki hammadde seçimi | 12 |
| [`tabBOM Creator Operation`](#tabbom-creator-operation) | Oluşturucudaki operasyonlar | 13 |
| [`tabBOM Update Log`](#tabbom-update-log) | Ürün ağacı toplu güncelleme günlüğü | 10 |
| [`tabBOM Update Batch`](#tabbom-update-batch) | Toplu güncellemenin alt işleri | 9 |
| [`tabRouting`](#tabrouting) | Üretim rotaları | 3 |
| [`tabOperation`](#taboperation) | Üretim operasyonları | 8 |
| [`tabSub Operation`](#tabsub-operation) | Alt operasyonlar | 8 |
| [`tabWorkstation`](#tabworkstation) | İş istasyonları (makineler) | 14 |
| [`tabWorkstation Type`](#tabworkstation-type) | İş istasyonu türleri | 4 |
| [`tabWorkstation Working Hour`](#tabworkstation-working-hour) | İş istasyonunun çalışma saatleri | 9 |
| [`tabWorkstation Cost`](#tabworkstation-cost) | İş istasyonunun saatlik maliyet kalemleri | 7 |
| [`tabWorkstation Operating Component`](#tabworkstation-operating-component) | İş istasyonu maliyet bileşenleri | 2 |
| [`tabWorkstation Operating Component Account`](#tabworkstation-operating-component-account) | Maliyet bileşeninin gider hesapları | 7 |
| [`tabPlant Floor`](#tabplant-floor) | Üretim alanları | 4 |
| [`tabWork Order`](#tabwork-order) | Üretim iş emri | 58 |
| [`tabWork Order Item`](#tabwork-order-item) | İş emrinin malzemeleri | 29 |
| [`tabWork Order Operation`](#tabwork-order-operation) | İş emrinin operasyonları | 36 |
| [`tabJob Card`](#tabjob-card) | Operasyon iş kartı | 53 |
| [`tabJob Card Item`](#tabjob-card-item) | İş kartının malzemeleri | 16 |
| [`tabJob Card Operation`](#tabjob-card-operation) | İş kartının alt operasyonları | 10 |
| [`tabJob Card Time Log`](#tabjob-card-time-log) | İş kartının süre kayıtları | 12 |
| [`tabJob Card Scheduled Time`](#tabjob-card-scheduled-time) | İş kartının planlanan saatleri | 8 |
| [`tabJob Card Secondary Item`](#tabjob-card-secondary-item) | İş kartındaki yan ürün ve hurdalar | 12 |
| [`tabDowntime Entry`](#tabdowntime-entry) | Makine duruş kayıtları | 9 |
| [`tabProduction Plan`](#tabproduction-plan) | Üretim planı belgesi | 32 |
| [`tabProduction Plan Item`](#tabproduction-plan-item) | Üretim planındaki mamuller | 24 |
| [`tabProduction Plan Item Reference`](#tabproduction-plan-item-reference) | Plan satırının satış siparişi bağlantısı | 9 |
| [`tabProduction Plan Sub Assembly Item`](#tabproduction-plan-sub-assembly-item) | Üretim planındaki yarı mamuller | 31 |
| [`tabProduction Plan Sales Order`](#tabproduction-plan-sales-order) | Plana alınan satış siparişleri | 10 |
| [`tabProduction Plan Material Request`](#tabproduction-plan-material-request) | Plana alınan malzeme talepleri | 7 |
| [`tabProduction Plan Material Request Warehouse`](#tabproduction-plan-material-request-warehouse) | Malzeme ihtiyacında bakılan depolar | 6 |
| [`tabMaterial Request Plan Item`](#tabmaterial-request-plan-item) | Üretim planının hammadde ihtiyaçları | 28 |
| [`tabSales Forecast`](#tabsales-forecast) | Satış tahminleri | 11 |
| [`tabSales Forecast Item`](#tabsales-forecast-item) | Satış tahmininin stok satırları | 11 |
| [`tabMaster Production Schedule`](#tabmaster-production-schedule) | Ana üretim programı | 9 |
| [`tabMaster Production Schedule Item`](#tabmaster-production-schedule-item) | Ana üretim programının satırları | 14 |

## tabBOM

Ürün ağacı (reçete)

> Sürüm 15 içinde olmayan alanlar: `track_semi_finished_goods`, `default_source_warehouse`, `default_target_warehouse`, `is_phantom_bom`, `secondary_items_cost`, `base_secondary_items_cost`, `cost_allocation`, `cost_allocation_per`, `backflush_based_on`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `item` | varchar | 140 | Üretilecek stok |
| `item_name` | varchar | 140 | Stok adı |
| `image` | text |  | Resim |
| `uom` | varchar | 140 | Ölçü birimi |
| `quantity` | decimal | 21,9 | Miktar (çıktı) |
| `is_active` | tinyint |  | Etkin mi? |
| `is_default` | tinyint |  | Varsayılan mı? |
| `with_operations` | tinyint |  | Operasyonlu |
| `inspection_required` | tinyint |  | Kalite muayenesi gerekli |
| `allow_alternative_item` | tinyint |  | Alternatif stoka izin ver |
| `set_rate_of_sub_assembly_item_based_on_bom` | tinyint |  | Yarı mamul fiyatını kendi ürün ağacından al |
| `quality_inspection_template` | varchar | 140 | Kalite muayenesi şablonu |
| `company` | varchar | 140 | Şirket |
| `transfer_material_against` | varchar | 140 | Malzeme aktarımının esası (`Work Order` İş emri, `Job Card` İş kartı) |
| `conversion_rate` | decimal | 21,9 | Çevrim kuru |
| `currency` | varchar | 140 | Para birimi |
| `rm_cost_as_per` | varchar | 140 | Malzeme fiyatında esas alınan (`Valuation Rate` Değerleme fiyatı, `Last Purchase Rate` Son alış fiyatı, `Price List` Fiyat listesi) |
| `buying_price_list` | varchar | 140 | Fiyat listesi |
| `routing` | varchar | 140 | Rota |
| `operating_cost` | decimal | 21,9 | Operasyon maliyeti |
| `raw_material_cost` | decimal | 21,9 | Hammadde maliyeti |
| `base_operating_cost` | decimal | 21,9 | Operasyon maliyeti (şirket para birimi) |
| `base_raw_material_cost` | decimal | 21,9 | Hammadde maliyeti (şirket para birimi) |
| `total_cost` | decimal | 21,9 | Toplam maliyet |
| `base_total_cost` | decimal | 21,9 | Toplam maliyet (şirket para birimi) |
| `project` | varchar | 140 | Proje |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `description` | longtext |  | Stok açıklaması |
| `show_in_website` | tinyint |  | Web sitesinde göster |
| `route` | text |  | Adres yolu |
| `website_image` | text |  | Web sitesi resmi |
| `thumbnail` | varchar | 140 | Küçük resim |
| `web_long_description` | longtext |  | Web sitesi açıklaması |
| `show_items` | tinyint |  | Stokları göster |
| `show_operations` | tinyint |  | Operasyonları göster |
| `plc_conversion_rate` | decimal | 21,9 | Fiyat listesi kuru |
| `price_list_currency` | varchar | 140 | Fiyat listesinin para birimi |
| `has_variants` | tinyint |  | Varyantları var |
| `process_loss_percentage` | decimal | 21,9 | Proses fire yüzdesi |
| `process_loss_qty` | decimal | 21,9 | Proses fire miktarı |
| `fg_based_operating_cost` | tinyint |  | Mamule göre operasyon maliyeti |
| `operating_cost_per_bom_quantity` | decimal | 21,9 | Ürün ağacı miktarı başına operasyon maliyeti |
| `bom_creator` | varchar | 140 | Ürün ağacı oluşturucu |
| `bom_creator_item` | varchar | 140 | Ürün ağacı oluşturucu satırı |
| `track_semi_finished_goods` | tinyint |  | Operasyon başına üretilen ürün |
| `default_source_warehouse` | varchar | 140 | Varsayılan kaynak depo |
| `default_target_warehouse` | varchar | 140 | Varsayılan hedef depo |
| `is_phantom_bom` | tinyint |  | Hayalet ürün ağacı mı? |
| `secondary_items_cost` | decimal | 21,9 | İkincil ürünlerin maliyeti |
| `base_secondary_items_cost` | decimal | 21,9 | İkincil ürünlerin maliyeti (şirket para birimi) |
| `cost_allocation` | decimal | 21,9 | Maliyet dağıtımı |
| `cost_allocation_per` | decimal | 21,9 | Dağıtılan maliyet yüzdesi |
| `backflush_based_on` | varchar | 140 | Esas alınan (`BOM` Ürün ağacı, `Material Transferred for Manufacture` Üretime aktarılan malzeme) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `item` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `quality_inspection_template` | [`tabQuality Inspection Template`](11-kalite.md#tabquality-inspection-template) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `buying_price_list` | [`tabPrice List`](05-fiyat-iskonto.md#tabprice-list) | name ile eşleşir |
| `routing` | [`tabRouting`](#tabrouting) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `amended_from` | [`tabBOM`](#tabbom) | name ile eşleşir |
| `price_list_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `bom_creator` | [`tabBOM Creator`](#tabbom-creator) | name ile eşleşir |
| `default_source_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `default_target_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `name` | [`tabBOM Operation`](#tabbom-operation) | parent ile eşleşir, parentfield = 'operations' |
| `name` | [`tabBOM Item`](#tabbom-item) | parent ile eşleşir, parentfield = 'items' |
| `name` | [`tabBOM Explosion Item`](#tabbom-explosion-item) | parent ile eşleşir, parentfield = 'exploded_items' |
| `name` | [`tabBOM Secondary Item`](#tabbom-secondary-item) | parent ile eşleşir, parentfield = 'secondary_items' |

## tabBOM Item

Ürün ağacının malzemeleri

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

> Sürüm 15 içinde olmayan alanlar: `operation_row_id`, `is_sub_assembly_item`, `is_phantom_item`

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
| `operation` | varchar | 140 | Stok operasyonu |
| `bom_no` | varchar | 140 | Ürün ağacı numarası |
| `source_warehouse` | varchar | 140 | Kaynak depo |
| `description` | longtext |  | Stok açıklaması |
| `image` | text |  | Resim |
| `qty` | decimal | 21,9 | Miktar |
| `uom` | varchar | 140 | Birim |
| `stock_qty` | decimal | 21,9 | Stok miktarı |
| `stock_uom` | varchar | 140 | Stok birimi |
| `conversion_factor` | decimal | 21,9 | Çevrim katsayısı |
| `rate` | decimal | 21,9 | Birim fiyat |
| `base_rate` | decimal | 21,9 | Temel fiyat (şirket para birimi) |
| `amount` | decimal | 21,9 | Tutar |
| `base_amount` | decimal | 21,9 | Tutar (şirket para birimi) |
| `qty_consumed_per_unit` | decimal | 21,9 | Birim başına tüketilen miktar |
| `allow_alternative_item` | tinyint |  | Alternatif stoka izin ver |
| `include_item_in_manufacturing` | tinyint |  | Üretime dahil et |
| `original_item` | varchar | 140 | Asıl stok |
| `has_variants` | tinyint |  | Varyantları var |
| `sourced_by_supplier` | tinyint |  | Tedarikçi mi temin ediyor? |
| `do_not_explode` | tinyint |  | Alt ürün ağacını açma |
| `is_stock_item` | tinyint |  | Stoklu ürün mü? |
| `operation_row_id` | int |  | Operasyon kimliği |
| `is_sub_assembly_item` | tinyint |  | Yarı mamul mü? |
| `is_phantom_item` | tinyint |  | Hayalet ürün mü? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabBOM`](#tabbom) | name ile eşleşir, parenttype = 'BOM' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `operation` | [`tabOperation`](#taboperation) | name ile eşleşir |
| `bom_no` | [`tabBOM`](#tabbom) | name ile eşleşir |
| `source_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `original_item` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |

## tabBOM Operation

Ürün ağacının operasyonları

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

> Sürüm 15 içinde olmayan alanlar: `finished_good`, `bom_no`, `finished_good_qty`, `is_final_finished_good`, `wip_warehouse`, `fg_warehouse`, `source_warehouse`, `is_subcontracted`, `skip_material_transfer`, `backflush_from_wip_warehouse`, `quality_inspection_required`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `parent` | varchar | 140 | Bağlı olduğu kaydın adı |
| `parenttype` | varchar | 140 | Bağlı olduğu belge türü |
| `parentfield` | varchar | 140 | Üst belgedeki satır alanının adı |
| `idx` | int |  | Satır sırası |
| `operation` | varchar | 140 | Operasyon |
| `workstation` | varchar | 140 | İş istasyonu |
| `description` | longtext |  | Açıklama |
| `hour_rate` | decimal | 21,9 | Saat ücreti |
| `time_in_mins` | decimal | 21,9 | Operasyon süresi |
| `fixed_time` | tinyint |  | Sabit süre |
| `operating_cost` | decimal | 21,9 | Operasyon maliyeti |
| `base_hour_rate` | decimal | 21,9 | Saat ücreti (şirket para birimi) |
| `base_operating_cost` | decimal | 21,9 | Operasyon maliyeti (şirket para birimi) |
| `image` | text |  | Resim |
| `batch_size` | decimal | 21,9 | Parti büyüklüğü |
| `sequence_id` | int |  | Sıra numarası |
| `cost_per_unit` | decimal | 21,9 | Birim maliyet |
| `base_cost_per_unit` | decimal | 21,9 | Birim başına temel maliyet |
| `set_cost_based_on_bom_qty` | tinyint |  | Operasyon maliyetini ürün ağacı miktarına göre belirle |
| `workstation_type` | varchar | 140 | İş istasyonu türü |
| `finished_good` | varchar | 140 | Çıktı stoku |
| `bom_no` | varchar | 140 | Çıktı stokunun ürün ağacı |
| `finished_good_qty` | decimal | 21,9 | Çıktı miktarı |
| `is_final_finished_good` | tinyint |  | Son adım |
| `wip_warehouse` | varchar | 140 | Yarı mamul deposu (WIP) |
| `fg_warehouse` | varchar | 140 | Mamul deposu |
| `source_warehouse` | varchar | 140 | Kaynak depo |
| `is_subcontracted` | tinyint |  | Fason mu? |
| `skip_material_transfer` | tinyint |  | Malzeme aktarımını atla |
| `backflush_from_wip_warehouse` | tinyint |  | Malzemeyi yarı mamul deposundan düş |
| `quality_inspection_required` | tinyint |  | Kalite muayenesi gerekli |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabBOM`](#tabbom) | name ile eşleşir, parenttype = 'BOM' |
| `parent` | [`tabRouting`](#tabrouting) | name ile eşleşir, parenttype = 'Routing' |
| `operation` | [`tabOperation`](#taboperation) | name ile eşleşir |
| `workstation` | [`tabWorkstation`](#tabworkstation) | name ile eşleşir |
| `workstation_type` | [`tabWorkstation Type`](#tabworkstation-type) | name ile eşleşir |
| `finished_good` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `bom_no` | [`tabBOM`](#tabbom) | name ile eşleşir |
| `wip_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `fg_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `source_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |

## tabBOM Explosion Item

Ürün ağacının açılmış hammadde listesi

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

> `name` rastgele üretilir, anlam taşımaz.

> Sürüm 15 içinde olmayan alanlar: `is_sub_assembly_item`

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
| `source_warehouse` | varchar | 140 | Kaynak depo |
| `operation` | varchar | 140 | Operasyon |
| `description` | longtext |  | Açıklama |
| `image` | text |  | Resim |
| `stock_qty` | decimal | 21,9 | Stok miktarı |
| `rate` | decimal | 21,9 | Birim fiyat |
| `qty_consumed_per_unit` | decimal | 21,9 | Birim başına tüketilen miktar |
| `stock_uom` | varchar | 140 | Stok birimi |
| `amount` | decimal | 21,9 | Tutar |
| `include_item_in_manufacturing` | tinyint |  | Üretime dahil et |
| `sourced_by_supplier` | tinyint |  | Tedarikçi mi temin ediyor? |
| `is_sub_assembly_item` | tinyint |  | Yarı mamul mü? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabBOM`](#tabbom) | name ile eşleşir, parenttype = 'BOM' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `source_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `operation` | [`tabOperation`](#taboperation) | name ile eşleşir |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |

## tabBOM Secondary Item

Ürün ağacının yan ürün, ortak ürün ve hurdaları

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
| `secondary_item_type` | varchar | 140 | Tür (`Co-Product` Ortak ürün, `By-Product` Yan ürün, `Scrap` Hurda, `Additional Finished Good` Ek mamul) |
| `item_code` | varchar | 140 | Stok kodu |
| `item_name` | varchar | 140 | Stok adı |
| `cost` | decimal | 21,9 | Maliyet |
| `stock_uom` | varchar | 140 | Stok birimi |
| `uom` | varchar | 140 | Birim |
| `conversion_factor` | decimal | 21,9 | Çevrim katsayısı |
| `image` | text |  | Resim |
| `stock_qty` | decimal | 21,9 | Stok miktarı |
| `qty` | decimal | 21,9 | Miktar |
| `cost_allocation_per` | decimal | 21,9 | Maliyet dağıtım yüzdesi |
| `process_loss_per` | decimal | 21,9 | Proses firesi (%) |
| `description` | longtext |  | Açıklama |
| `base_cost` | decimal | 21,9 | Temel maliyet (şirket para birimi) |
| `valuation_type` | varchar | 140 | Değerleme türü (`Valuation Rate` Değerleme fiyatı, `% of Component Cost` Bileşen maliyetinin yüzdesi, `Manual` Elle) |
| `process_loss_qty` | decimal | 21,9 | Proses fire miktarı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabBOM`](#tabbom) | name ile eşleşir, parenttype = 'BOM' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |

## tabBOM Website Item

Ürün ağacının web sitesinde gösterilen malzemeleri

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
| `description` | longtext |  | Stok açıklaması |
| `qty` | decimal | 21,9 | Miktar |
| `website_image` | text |  | Resim |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |

## tabBOM Website Operation

Ürün ağacının web sitesinde gösterilen operasyonları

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
| `operation` | varchar | 140 | Operasyon |
| `workstation` | varchar | 140 | İş istasyonu |
| `time_in_mins` | decimal | 21,9 | Operasyon süresi |
| `website_image` | text |  | Resim |
| `thumbnail` | varchar | 140 | Küçük resim |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `operation` | [`tabOperation`](#taboperation) | name ile eşleşir |
| `workstation` | [`tabWorkstation`](#tabworkstation) | name ile eşleşir |

## tabBOM Creator

Çok düzeyli ürün ağacı oluşturucu

> `name` numara serisinden gelir, örnek seri: `BOM-CRE-.YYYY.-`

> Sürüm 15 içinde olmayan alanlar: `design_name`, `design_file`, `track_semi_finished_goods`, `naming_series`, `part_number`, `is_phantom`, `routing`, `revision`, `previous_revision`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `design_name` | varchar | 140 | Tasarım adı |
| `item_code` | varchar | 140 | Mamul |
| `company` | varchar | 140 | Şirket |
| `design_file` | text |  | Tasarım dosyası |
| `track_semi_finished_goods` | tinyint |  | Operasyon başına üretilen ürün |
| `qty` | decimal | 21,9 | Üretilen mamul miktarı |
| `rm_cost_as_per` | varchar | 140 | Malzeme fiyatında esas alınan (`Valuation Rate` Değerleme fiyatı, `Last Purchase Rate` Son alış fiyatı, `Price List` Fiyat listesi) |
| `buying_price_list` | varchar | 140 | Fiyat listesi |
| `price_list_currency` | varchar | 140 | Fiyat listesinin para birimi |
| `plc_conversion_rate` | decimal | 21,9 | Fiyat listesi kuru |
| `set_rate_based_on_warehouse` | tinyint |  | Değerleme fiyatını kaynak depodan al |
| `default_warehouse` | varchar | 140 | Varsayılan kaynak depo |
| `currency` | varchar | 140 | Para birimi |
| `conversion_rate` | decimal | 21,9 | Çevrim kuru |
| `raw_material_cost` | decimal | 21,9 | Toplam maliyet |
| `naming_series` | varchar | 140 | Belge serisi |
| `item_group` | varchar | 140 | Yeni stokların grubu |
| `part_number` | varchar | 140 | Parça numarası |
| `project` | varchar | 140 | Proje |
| `is_phantom` | tinyint |  | Hayalet ürün ağacı mı? |
| `routing` | varchar | 140 | Rota |
| `revision` | int |  | Revizyon |
| `previous_revision` | varchar | 140 | Önceki revizyon |
| `item_name` | varchar | 140 | Stok adı |
| `uom` | varchar | 140 | Birim |
| `status` | varchar | 140 | Durum (`Draft` Taslak, `Submitted` Onaylandı, `In Progress` Sürüyor, `Completed` Tamamlandı, `Failed` Başarısız, `Superseded` Yenisi yayımlandı, `Cancelled` İptal edildi) |
| `remarks` | longtext |  | Açıklamalar |
| `error_log` | text |  | Hata kaydı |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `buying_price_list` | [`tabPrice List`](05-fiyat-iskonto.md#tabprice-list) | name ile eşleşir |
| `price_list_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `default_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `routing` | [`tabRouting`](#tabrouting) | name ile eşleşir |
| `previous_revision` | [`tabBOM Creator`](#tabbom-creator) | name ile eşleşir |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `amended_from` | [`tabBOM Creator`](#tabbom-creator) | name ile eşleşir |
| `name` | [`tabBOM Creator Item`](#tabbom-creator-item) | parent ile eşleşir, parentfield = 'items' |
| `name` | [`tabBOM Creator Operation`](#tabbom-creator-operation) | parent ile eşleşir, parentfield = 'operations' |
| `name` | [`tabBOM Creator Material`](#tabbom-creator-material) | parent ile eşleşir, parentfield = 'materials' |

## tabBOM Creator Item

Oluşturucudaki malzeme satırları

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

> Sürüm 15 içinde olmayan alanlar: `part_number`, `part_name`, `design_quantity`, `node_id`, `parent_node_id`, `source`, `change_type`, `exclude_from_bom`, `is_phantom_item`, `operation`, `model_file`, `placements`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `parent` | varchar | 140 | Bağlı olduğu kaydın adı |
| `parenttype` | varchar | 140 | Bağlı olduğu belge türü |
| `parentfield` | varchar | 140 | Üst belgedeki satır alanının adı |
| `idx` | int |  | Satır sırası |
| `part_number` | varchar | 140 | Parça numarası |
| `part_name` | varchar | 140 | Parça adı |
| `qty` | decimal | 21,9 | Toplam miktar değeri |
| `design_quantity` | decimal | 21,9 | Tasarım miktarı |
| `node_id` | int |  | Düğüm |
| `parent_node_id` | int |  | Üst düğüm |
| `is_expandable` | tinyint |  | Montaj mı? |
| `source` | varchar | 140 | Kaynak (`CAD File` CAD dosyası, `Manual` Elle) |
| `change_type` | varchar | 140 | Değişiklik (`Added` Eklendi, `Quantity Changed` Miktarı değişti) |
| `exclude_from_bom` | tinyint |  | Ürün ağacına alma |
| `description` | text |  | Açıklama |
| `item_code` | varchar | 140 | Stok kodu |
| `item_name` | varchar | 140 | Stok adı |
| `item_group` | varchar | 140 | Stok grubu |
| `is_phantom_item` | tinyint |  | Hayalet ürün mü? |
| `sourced_by_supplier` | tinyint |  | Tedarikçi mi temin ediyor? |
| `bom_created` | tinyint |  | Ürün ağacı oluşturuldu |
| `uom` | varchar | 140 | Birim |
| `stock_qty` | decimal | 21,9 | Stok miktarı |
| `conversion_factor` | decimal | 21,9 | Çevrim katsayısı |
| `stock_uom` | varchar | 140 | Stok birimi |
| `rate` | decimal | 21,9 | Birim fiyat |
| `amount` | decimal | 21,9 | Tutar |
| `base_rate` | decimal | 21,9 | Birim fiyat (şirket para birimi) |
| `base_amount` | decimal | 21,9 | Temel birim tutarı |
| `do_not_explode` | tinyint |  | Alt ürün ağacını açma |
| `bom_no` | varchar | 140 | Ürün ağacı numarası |
| `operation` | varchar | 140 | Operasyon |
| `instruction` | text |  | Yönerge |
| `model_file` | text |  | 3B model |
| `placements` | longtext |  | Modeldeki yerleşimler |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabBOM Creator`](#tabbom-creator) | name ile eşleşir, parenttype = 'BOM Creator' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | name ile eşleşir |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `bom_no` | [`tabBOM`](#tabbom) | name ile eşleşir |
| `operation` | [`tabOperation`](#taboperation) | name ile eşleşir |

## tabBOM Creator Material

Oluşturucudaki hammadde seçimi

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
| `bom_node_id` | int |  | Ürün ağacı düğümü |
| `operation_id` | int |  | Operasyon kimliği |
| `from_operation_id` | int |  | Çıktısı olduğu operasyon |
| `part_node_id` | int |  | Parça düğümü |
| `item_code` | varchar | 140 | Stok kodu |
| `qty` | decimal | 21,9 | Toplam miktar değeri |
| `uom` | varchar | 140 | Birim |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabBOM Creator`](#tabbom-creator) | name ile eşleşir, parenttype = 'BOM Creator' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |

## tabBOM Creator Operation

Oluşturucudaki operasyonlar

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
| `operation_id` | int |  | Operasyon kimliği |
| `bom_node_id` | int |  | Ürün ağacı düğümü |
| `operation` | varchar | 140 | Operasyon |
| `workstation_type` | varchar | 140 | İş istasyonu türü |
| `time_in_mins` | decimal | 21,9 | Operasyon süresi (dakika) |
| `output_node_id` | int |  | Çıktı düğümü |
| `output_item` | varchar | 140 | Çıktı stoku |
| `output_quantity` | decimal | 21,9 | Çıktı adedi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabBOM Creator`](#tabbom-creator) | name ile eşleşir, parenttype = 'BOM Creator' |
| `operation` | [`tabOperation`](#taboperation) | name ile eşleşir |
| `workstation_type` | [`tabWorkstation Type`](#tabworkstation-type) | name ile eşleşir |
| `output_item` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |

## tabBOM Update Log

Ürün ağacı toplu güncelleme günlüğü

> `name` numara serisinden gelir, örnek seri: `BOM-UPDT-LOG-.#####`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `current_bom` | varchar | 140 | Geçerli ürün ağacı |
| `new_bom` | varchar | 140 | Yeni ürün ağacı |
| `update_type` | varchar | 140 | Güncelleme türü (`Replace BOM` Ürün ağacını değiştir, `Update Cost` Maliyeti güncelle) |
| `status` | varchar | 140 | Durum (`Queued` Kuyrukta, `In Progress` Sürüyor, `Completed` Tamamlandı, `Failed` Başarısız, `Cancelled` İptal edildi) |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `error_log` | varchar | 140 | Hata kaydı |
| `processed_boms` | longtext |  | İşlenen ürün ağaçları |
| `current_level` | int |  | Geçerli düzey |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `current_bom` | [`tabBOM`](#tabbom) | name ile eşleşir |
| `new_bom` | [`tabBOM`](#tabbom) | name ile eşleşir |
| `amended_from` | [`tabBOM Update Log`](#tabbom-update-log) | name ile eşleşir |
| `error_log` | [`tabError Log`](19-sistem.md#taberror-log) | name ile eşleşir |
| `name` | [`tabBOM Update Batch`](#tabbom-update-batch) | parent ile eşleşir, parentfield = 'bom_batches' |

## tabBOM Update Batch

Toplu güncellemenin alt işleri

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
| `level` | int |  | Düzey |
| `batch_no` | int |  | Parti numarası |
| `boms_updated` | longtext |  | Güncellenen ürün ağaçları |
| `status` | varchar | 140 | Durum (`Pending` Bekliyor, `Completed` Tamamlandı) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabBOM Update Log`](#tabbom-update-log) | name ile eşleşir, parenttype = 'BOM Update Log' |

## tabRouting

Üretim rotaları

> `name` değeri `routing_name` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `routing_name` | varchar | 140 | Rota adı |
| `disabled` | tinyint |  | Devre dışı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `name` | [`tabBOM Operation`](#tabbom-operation) | parent ile eşleşir, parentfield = 'operations' |

## tabOperation

Üretim operasyonları

> `name` değerini kullanıcı yazar.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `workstation` | varchar | 140 | Varsayılan iş istasyonu |
| `description` | text |  | Açıklama |
| `total_operation_time` | decimal | 21,9 | Toplam operasyon süresi |
| `batch_size` | int |  | Parti büyüklüğü |
| `create_job_card_based_on_batch_size` | tinyint |  | İş kartlarını parti büyüklüğüne göre oluştur |
| `is_corrective_operation` | tinyint |  | Düzeltici operasyon mu? |
| `quality_inspection_template` | varchar | 140 | Kalite muayenesi şablonu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `workstation` | [`tabWorkstation`](#tabworkstation) | name ile eşleşir |
| `quality_inspection_template` | [`tabQuality Inspection Template`](11-kalite.md#tabquality-inspection-template) | name ile eşleşir |
| `name` | [`tabSub Operation`](#tabsub-operation) | parent ile eşleşir, parentfield = 'sub_operations' |

## tabSub Operation

Alt operasyonlar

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
| `operation` | varchar | 140 | Operasyon |
| `time_in_mins` | decimal | 21,9 | Operasyon süresi |
| `description` | text |  | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabOperation`](#taboperation) | name ile eşleşir, parenttype = 'Operation' |
| `operation` | [`tabOperation`](#taboperation) | name ile eşleşir |

## tabWorkstation

İş istasyonları (makineler)

> `name` değeri `workstation_name` alanından gelir.

> Sürüm 15 içinde olmayan alanlar: `disabled`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `workstation_name` | varchar | 140 | İş istasyonu adı |
| `description` | text |  | Açıklama |
| `hour_rate` | decimal | 21,9 | Net saat ücreti |
| `holiday_list` | varchar | 140 | Tatil listesi |
| `production_capacity` | int |  | İş kapasitesi |
| `workstation_type` | varchar | 140 | İş istasyonu türü |
| `plant_floor` | varchar | 140 | Üretim alanı |
| `status` | varchar | 140 | Durum (`Production` Üretimde, `Off` Kapalı, `Idle` Boşta, `Problem` Sorunlu, `Maintenance` Bakım, `Setup` Hazırlıkta) |
| `on_status_image` | text |  | Etkinlik durumu |
| `off_status_image` | text |  | Pasiflik nedeni |
| `warehouse` | varchar | 140 | Depo |
| `total_working_hours` | decimal | 21,9 | Toplam çalışma saati |
| `disabled` | tinyint |  | Devre dışı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `holiday_list` | [`tabHoliday List`](17-sirket-personel.md#tabholiday-list) | name ile eşleşir |
| `workstation_type` | [`tabWorkstation Type`](#tabworkstation-type) | name ile eşleşir |
| `plant_floor` | [`tabPlant Floor`](#tabplant-floor) | name ile eşleşir |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `name` | [`tabWorkstation Working Hour`](#tabworkstation-working-hour) | parent ile eşleşir, parentfield = 'working_hours' |
| `name` | [`tabWorkstation Cost`](#tabworkstation-cost) | parent ile eşleşir, parentfield = 'workstation_costs' |

## tabWorkstation Type

İş istasyonu türleri

> `name` değeri `workstation_type` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `workstation_type` | varchar | 140 | İş istasyonu türü |
| `hour_rate` | decimal | 21,9 | Net saat ücreti |
| `description` | text |  | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `name` | [`tabWorkstation Cost`](#tabworkstation-cost) | parent ile eşleşir, parentfield = 'workstation_costs' |

## tabWorkstation Working Hour

İş istasyonunun çalışma saatleri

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
| `start_time` | time | 6 | Başlama zamanı |
| `end_time` | time | 6 | Bitiş zamanı |
| `enabled` | tinyint |  | Etkin |
| `hours` | decimal | 21,9 | Saat olarak süre |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabWorkstation`](#tabworkstation) | name ile eşleşir, parenttype = 'Workstation' |

## tabWorkstation Cost

İş istasyonunun saatlik maliyet kalemleri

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
| `operating_cost` | decimal | 21,9 | Operasyon maliyeti |
| `operating_component` | varchar | 140 | Operasyon bileşeni |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabWorkstation`](#tabworkstation) | name ile eşleşir, parenttype = 'Workstation' |
| `parent` | [`tabWorkstation Type`](#tabworkstation-type) | name ile eşleşir, parenttype = 'Workstation Type' |
| `operating_component` | [`tabWorkstation Operating Component`](#tabworkstation-operating-component) | name ile eşleşir |

## tabWorkstation Operating Component

İş istasyonu maliyet bileşenleri

> `name` değeri `component_name` alanından gelir.

> Sürüm 15 içinde yok, 16 ile geldi.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `component_name` | varchar | 140 | Bileşen adı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `name` | [`tabWorkstation Operating Component Account`](#tabworkstation-operating-component-account) | parent ile eşleşir, parentfield = 'accounts' |

## tabWorkstation Operating Component Account

Maliyet bileşeninin gider hesapları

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
| `company` | varchar | 140 | Şirket |
| `expense_account` | varchar | 140 | Gider hesabı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabWorkstation Operating Component`](#tabworkstation-operating-component) | name ile eşleşir, parenttype = 'Workstation Operating Component' |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |

## tabPlant Floor

Üretim alanları

> `name` değeri `floor_name` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `floor_name` | varchar | 140 | Üretim alanı adı |
| `warehouse` | varchar | 140 | Depo |
| `company` | varchar | 140 | Şirket |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |

## tabWork Order

Üretim iş emri

> `name` numara serisinden gelir, örnek seri: `MFG-WO-.YYYY.-`

> Sürüm 15 içinde olmayan alanlar: `track_semi_finished_goods`, `complete_work_order_based_on`, `reserve_stock`, `mps`, `additional_transferred_qty`, `subcontracting_inward_order`, `subcontracting_inward_order_item`, `max_producible_qty`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `naming_series` | varchar | 140 | Belge serisi |
| `status` | varchar | 140 | Durum (`Draft` Taslak, `Submitted` Onaylandı, `Not Started` Başlamadı, `In Process` İnceleniyor, `Stock Reserved` Stok rezerve edildi, `Stock Partially Reserved` Stok kısmen rezerve edildi, `Completed` Tamamlandı, `Stopped` Durduruldu, `Closed` Kapatıldı, `Cancelled` İptal edildi) |
| `production_item` | varchar | 140 | Üretilecek stok |
| `item_name` | varchar | 140 | Stok adı |
| `image` | text |  | Resim |
| `bom_no` | varchar | 140 | Ürün ağacı numarası |
| `allow_alternative_item` | tinyint |  | Alternatif stoka izin ver |
| `use_multi_level_bom` | tinyint |  | Çok düzeyli ürün ağacı kullan |
| `skip_transfer` | tinyint |  | Yarı mamul deposuna aktarımı atla |
| `company` | varchar | 140 | Şirket |
| `qty` | decimal | 21,9 | Üretilecek miktar |
| `material_transferred_for_manufacturing` | decimal | 21,9 | Üretime aktarılan malzeme |
| `produced_qty` | decimal | 21,9 | Üretilen miktar |
| `sales_order` | varchar | 140 | Satış siparişi |
| `project` | varchar | 140 | Proje |
| `from_wip_warehouse` | tinyint |  | Hammaddeyi yarı mamul deposundan düş |
| `wip_warehouse` | varchar | 140 | Üretimdeki yarı mamul deposu |
| `fg_warehouse` | varchar | 140 | Hedef depo |
| `scrap_warehouse` | varchar | 140 | Hurda deposu |
| `planned_start_date` | datetime | 6 | Planlanan başlangıç tarihi |
| `actual_start_date` | datetime | 6 | Gerçekleşen başlangıç tarihi |
| `planned_end_date` | datetime | 6 | Planlanan bitiş tarihi |
| `actual_end_date` | datetime | 6 | Gerçekleşen bitiş tarihi |
| `expected_delivery_date` | date |  | Beklenen teslim tarihi |
| `transfer_material_against` | varchar | 140 | Malzeme aktarımının esası (`Work Order` İş emri, `Job Card` İş kartı) |
| `planned_operating_cost` | decimal | 21,9 | Planlanan operasyon maliyeti |
| `actual_operating_cost` | decimal | 21,9 | Gerçekleşen operasyon maliyeti |
| `additional_operating_cost` | decimal | 21,9 | Ek operasyon maliyeti |
| `total_operating_cost` | decimal | 21,9 | Toplam operasyon maliyeti |
| `description` | text |  | Stok açıklaması |
| `stock_uom` | varchar | 140 | Stok birimi |
| `material_request` | varchar | 140 | Malzeme talebi |
| `material_request_item` | varchar | 140 | Malzeme talebi satırı |
| `sales_order_item` | varchar | 140 | Satış siparişi satırı |
| `production_plan` | varchar | 140 | Üretim planı |
| `production_plan_item` | varchar | 140 | Üretim planı satırı |
| `product_bundle_item` | varchar | 140 | Ürün paketi satırı |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `update_consumed_material_cost_in_project` | tinyint |  | Tüketilen malzeme maliyetini projeye yaz |
| `source_warehouse` | varchar | 140 | Varsayılan kaynak depo |
| `lead_time` | decimal | 21,9 | Tedarik süresi |
| `has_serial_no` | tinyint |  | Seri numarası takibi var |
| `has_batch_no` | tinyint |  | Parti takibi var |
| `batch_size` | decimal | 21,9 | Parti büyüklüğü |
| `corrective_operation_cost` | decimal | 21,9 | Düzeltici operasyon maliyeti |
| `production_plan_sub_assembly_item` | varchar | 140 | Üretim planının yarı mamul satırı |
| `process_loss_qty` | decimal | 21,9 | Proses fire miktarı |
| `track_semi_finished_goods` | tinyint |  | Operasyon başına üretilen ürün |
| `complete_work_order_based_on` | varchar | 140 | İş emrinin tamamlanma ölçütü (`Manufactured Qty + Process Loss Qty` Üretilen ve fire miktarı toplamı, `Manufactured Qty` Üretilen miktar) |
| `reserve_stock` | tinyint |  | Stoku rezerve et |
| `disassembled_qty` | decimal | 21,9 | Sökülen miktar |
| `mps` | varchar | 140 | Ana üretim programı (MPS) |
| `additional_transferred_qty` | decimal | 21,9 | Fazladan aktarılan miktar |
| `subcontracting_inward_order` | varchar | 140 | Fason giriş siparişi |
| `subcontracting_inward_order_item` | varchar | 140 | Fason giriş siparişinin stok satırı |
| `max_producible_qty` | decimal | 21,9 | Üretilebilecek en fazla miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `production_item` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `bom_no` | [`tabBOM`](#tabbom) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `sales_order` | [`tabSales Order`](06-satis.md#tabsales-order) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `wip_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `fg_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `scrap_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `material_request` | [`tabMaterial Request`](10-stok-hareket.md#tabmaterial-request) | name ile eşleşir |
| `production_plan` | [`tabProduction Plan`](#tabproduction-plan) | name ile eşleşir |
| `product_bundle_item` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `amended_from` | [`tabWork Order`](#tabwork-order) | name ile eşleşir |
| `source_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `mps` | [`tabMaster Production Schedule`](#tabmaster-production-schedule) | name ile eşleşir |
| `subcontracting_inward_order` | [`tabSubcontracting Inward Order`](13-fason.md#tabsubcontracting-inward-order) | name ile eşleşir |
| `name` | [`tabWork Order Item`](#tabwork-order-item) | parent ile eşleşir, parentfield = 'required_items' |
| `name` | [`tabWork Order Operation`](#tabwork-order-operation) | parent ile eşleşir, parentfield = 'operations' |

## tabWork Order Item

İş emrinin malzemeleri

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

> Sürüm 15 içinde olmayan alanlar: `requested_qty`, `picked_qty`, `subcontracted_qty`, `operation_row_id`, `stock_reserved_qty`, `is_additional_item`, `voucher_detail_reference`, `is_customer_provided_item`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `parent` | varchar | 140 | Bağlı olduğu kaydın adı |
| `parenttype` | varchar | 140 | Bağlı olduğu belge türü |
| `parentfield` | varchar | 140 | Üst belgedeki satır alanının adı |
| `idx` | int |  | Satır sırası |
| `operation` | varchar | 140 | Operasyon |
| `item_code` | varchar | 140 | Stok kodu |
| `source_warehouse` | varchar | 140 | Kaynak depo |
| `item_name` | varchar | 140 | Stok adı |
| `description` | text |  | Açıklama |
| `required_qty` | decimal | 21,9 | Gereken miktar |
| `transferred_qty` | decimal | 21,9 | Aktarılan miktar |
| `requested_qty` | decimal | 21,9 | Talep edilen miktar |
| `picked_qty` | decimal | 21,9 | Toplanan miktar |
| `allow_alternative_item` | tinyint |  | Alternatif stoka izin ver |
| `include_item_in_manufacturing` | tinyint |  | Üretime dahil et |
| `consumed_qty` | decimal | 21,9 | Tüketilen miktar |
| `available_qty_at_source_warehouse` | decimal | 21,9 | Kaynak depodaki kullanılabilir miktar |
| `available_qty_at_wip_warehouse` | decimal | 21,9 | Yarı mamul deposundaki kullanılabilir miktar |
| `rate` | decimal | 21,9 | Birim fiyat |
| `amount` | decimal | 21,9 | Tutar |
| `returned_qty` | decimal | 21,9 | İade edilen miktar |
| `subcontracted_qty` | decimal | 21,9 | Fason miktar |
| `operation_row_id` | int |  | Operasyon satırının kimliği |
| `stock_uom` | varchar | 140 | Stok birimi |
| `stock_reserved_qty` | decimal | 21,9 | Rezerve edilen stok miktarı |
| `is_additional_item` | tinyint |  | Ek malzeme mi? |
| `voucher_detail_reference` | varchar | 140 | Fiş satırının referansı |
| `is_customer_provided_item` | tinyint |  | Müşteri mi veriyor? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabWork Order`](#tabwork-order) | name ile eşleşir, parenttype = 'Work Order' |
| `operation` | [`tabOperation`](#taboperation) | name ile eşleşir |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `source_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |

## tabWork Order Operation

İş emrinin operasyonları

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

> Sürüm 15 içinde olmayan alanlar: `bom_operation`, `bom_no`, `finished_good`, `output_qty`, `wip_warehouse`, `fg_warehouse`, `source_warehouse`, `is_subcontracted`, `skip_material_transfer`, `backflush_from_wip_warehouse`, `quality_inspection_required`, `pending_qty`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `parent` | varchar | 140 | Bağlı olduğu kaydın adı |
| `parenttype` | varchar | 140 | Bağlı olduğu belge türü |
| `parentfield` | varchar | 140 | Üst belgedeki satır alanının adı |
| `idx` | int |  | Satır sırası |
| `operation` | varchar | 140 | Operasyon |
| `bom` | varchar | 140 | Ürün ağacı (BOM) |
| `bom_operation` | varchar | 140 | Ürün ağacı operasyonu |
| `description` | longtext |  | Operasyon açıklaması |
| `completed_qty` | decimal | 21,9 | Tamamlanan miktar |
| `status` | varchar | 140 | Durum (`Pending` Bekliyor, `Work in Progress` Üretimde, `Completed` Tamamlandı) |
| `workstation` | varchar | 140 | İş istasyonu |
| `planned_start_time` | datetime | 6 | Planlanan başlangıç zamanı |
| `planned_end_time` | datetime | 6 | Planlanan bitiş zamanı |
| `time_in_mins` | decimal | 21,9 | Saat bilgisi |
| `hour_rate` | decimal | 21,9 | Saat ücreti |
| `planned_operating_cost` | decimal | 21,9 | Planlanan operasyon maliyeti |
| `actual_start_time` | datetime | 6 | Gerçekleşen başlangıç zamanı |
| `actual_end_time` | datetime | 6 | Gerçekleşen bitiş zamanı |
| `actual_operation_time` | decimal | 21,9 | Gerçekleşen operasyon süresi |
| `actual_operating_cost` | decimal | 21,9 | Gerçekleşen operasyon maliyeti |
| `batch_size` | decimal | 21,9 | Parti büyüklüğü |
| `sequence_id` | int |  | Sıra numarası |
| `workstation_type` | varchar | 140 | İş istasyonu türü |
| `process_loss_qty` | decimal | 21,9 | Proses fire miktarı |
| `bom_no` | varchar | 140 | Çıktı stokunun ürün ağacı |
| `finished_good` | varchar | 140 | Çıktı stoku |
| `output_qty` | decimal | 21,9 | Çıktı miktarı |
| `wip_warehouse` | varchar | 140 | Yarı mamul deposu kodu |
| `fg_warehouse` | varchar | 140 | Mamul deposu |
| `source_warehouse` | varchar | 140 | Kaynak depo |
| `is_subcontracted` | tinyint |  | Fason mu? |
| `skip_material_transfer` | tinyint |  | Malzeme aktarımını atla |
| `backflush_from_wip_warehouse` | tinyint |  | Malzemeyi yarı mamul deposundan düş |
| `quality_inspection_required` | tinyint |  | Kalite muayenesi gerekli |
| `pending_qty` | decimal | 21,9 | Bekleyen miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabWork Order`](#tabwork-order) | name ile eşleşir, parenttype = 'Work Order' |
| `operation` | [`tabOperation`](#taboperation) | name ile eşleşir |
| `bom` | [`tabBOM`](#tabbom) | name ile eşleşir |
| `workstation` | [`tabWorkstation`](#tabworkstation) | name ile eşleşir |
| `workstation_type` | [`tabWorkstation Type`](#tabworkstation-type) | name ile eşleşir |
| `bom_no` | [`tabBOM`](#tabbom) | name ile eşleşir |
| `finished_good` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `wip_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `fg_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `source_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |

## tabJob Card

Operasyon iş kartı

> `name` numara serisinden gelir, örnek seri: `PO-JOB.#####`

> Sürüm 15 içinde olmayan alanlar: `stock_uom`, `finished_good`, `target_warehouse`, `operation_row_id`, `source_warehouse`, `semi_fg_bom`, `is_subcontracted`, `manufactured_qty`, `skip_material_transfer`, `backflush_from_wip_warehouse`, `is_paused`, `track_semi_finished_goods`, `pending_qty`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `work_order` | varchar | 140 | İş emri |
| `bom_no` | varchar | 140 | Son ürün ağacı |
| `workstation` | varchar | 140 | İş istasyonu |
| `operation` | varchar | 140 | Operasyon |
| `posting_date` | date |  | Kayıt tarihi |
| `company` | varchar | 140 | Şirket |
| `for_quantity` | decimal | 21,9 | Üretilecek miktar |
| `stock_uom` | varchar | 140 | Stok birimi |
| `wip_warehouse` | varchar | 140 | Yarı mamul deposu (WIP) |
| `total_completed_qty` | decimal | 21,9 | Tamamlanan toplam miktar |
| `total_time_in_mins` | decimal | 21,9 | Toplam süre (dakika) |
| `operation_id` | varchar | 140 | Operasyon kimliği |
| `transferred_qty` | decimal | 21,9 | Aktarılan hammaddeler |
| `requested_qty` | decimal | 21,9 | Talep edilen miktar |
| `project` | varchar | 140 | Proje |
| `remarks` | text |  | Açıklamalar |
| `status` | varchar | 140 | Durum (`Open` Açık, `Work In Progress` Yapılmakta, `Partially Transferred` Kısmen aktarıldı, `Material Transferred` Malzeme aktarıldı, `On Hold` Beklemede, `Submitted` Onaylandı, `To Manufacture` Üretilecek, `Cancelled` İptal edildi, `Completed` Tamamlandı) |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `naming_series` | varchar | 140 | Numara serisi |
| `production_item` | varchar | 140 | Son ürün |
| `barcode` | longtext |  | Barkod |
| `item_name` | varchar | 140 | Stok adı |
| `sequence_id` | int |  | Sıra numarası |
| `quality_inspection` | varchar | 140 | Kalite muayenesi |
| `hour_rate` | decimal | 21,9 | Saat ücreti |
| `is_corrective_job_card` | tinyint |  | Düzeltici iş kartı mı? |
| `for_job_card` | varchar | 140 | İş kartı için |
| `for_operation` | varchar | 140 | Operasyon için |
| `serial_no` | text |  | Seri numarası |
| `batch_no` | varchar | 140 | Parti numarası |
| `quality_inspection_template` | varchar | 140 | Kalite muayenesi şablonu |
| `workstation_type` | varchar | 140 | İş istasyonu türü |
| `expected_start_date` | datetime | 6 | Beklenen başlangıç tarihi |
| `expected_end_date` | datetime | 6 | Beklenen bitiş tarihi |
| `serial_and_batch_bundle` | varchar | 140 | Seri ve parti paketi |
| `process_loss_qty` | decimal | 21,9 | Proses fire miktarı |
| `time_required` | decimal | 21,9 | Beklenen süre (dakika) |
| `actual_start_date` | datetime | 6 | Gerçekleşen başlangıç tarihi |
| `actual_end_date` | datetime | 6 | Gerçekleşen bitiş tarihi |
| `finished_good` | varchar | 140 | Üretilecek stok |
| `target_warehouse` | varchar | 140 | Hedef depo |
| `operation_row_id` | int |  | Operasyon satırının kimliği |
| `source_warehouse` | varchar | 140 | Kaynak depo |
| `semi_fg_bom` | varchar | 140 | Üretim ürün ağacı |
| `is_subcontracted` | tinyint |  | Fason mu? |
| `manufactured_qty` | decimal | 21,9 | Üretilen miktar |
| `skip_material_transfer` | tinyint |  | Yarı mamule aktarımı atla |
| `backflush_from_wip_warehouse` | tinyint |  | Malzemeyi yarı mamul deposundan düş |
| `is_paused` | tinyint |  | Duraklatıldı mı? |
| `track_semi_finished_goods` | tinyint |  | Operasyon başına üretilen ürün |
| `pending_qty` | decimal | 21,9 | Bekleyen miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `work_order` | [`tabWork Order`](#tabwork-order) | name ile eşleşir |
| `bom_no` | [`tabBOM`](#tabbom) | name ile eşleşir |
| `workstation` | [`tabWorkstation`](#tabworkstation) | name ile eşleşir |
| `operation` | [`tabOperation`](#taboperation) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `wip_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `amended_from` | [`tabJob Card`](#tabjob-card) | name ile eşleşir |
| `production_item` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `quality_inspection` | [`tabQuality Inspection`](11-kalite.md#tabquality-inspection) | name ile eşleşir |
| `for_job_card` | [`tabJob Card`](#tabjob-card) | name ile eşleşir |
| `for_operation` | [`tabOperation`](#taboperation) | name ile eşleşir |
| `batch_no` | [`tabBatch`](10-stok-hareket.md#tabbatch) | name ile eşleşir |
| `quality_inspection_template` | [`tabQuality Inspection Template`](11-kalite.md#tabquality-inspection-template) | name ile eşleşir |
| `workstation_type` | [`tabWorkstation Type`](#tabworkstation-type) | name ile eşleşir |
| `serial_and_batch_bundle` | [`tabSerial and Batch Bundle`](10-stok-hareket.md#tabserial-and-batch-bundle) | name ile eşleşir |
| `finished_good` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `target_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `source_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `semi_fg_bom` | [`tabBOM`](#tabbom) | name ile eşleşir |
| `name` | [`tabJob Card Time Log`](#tabjob-card-time-log) | parent ile eşleşir, parentfield = 'time_logs' |
| `name` | [`tabJob Card Item`](#tabjob-card-item) | parent ile eşleşir, parentfield = 'items' |
| `name` | [`tabJob Card Operation`](#tabjob-card-operation) | parent ile eşleşir, parentfield = 'sub_operations' |
| `name` | [`tabJob Card Time Log`](#tabjob-card-time-log) | parent ile eşleşir, parentfield = 'employee' |
| `name` | [`tabJob Card Scheduled Time`](#tabjob-card-scheduled-time) | parent ile eşleşir, parentfield = 'scheduled_time_logs' |
| `name` | [`tabJob Card Secondary Item`](#tabjob-card-secondary-item) | parent ile eşleşir, parentfield = 'secondary_items' |

## tabJob Card Item

İş kartının malzemeleri

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

> Sürüm 15 içinde olmayan alanlar: `consumed_qty`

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
| `source_warehouse` | varchar | 140 | Kaynak depo |
| `uom` | varchar | 140 | Birim |
| `item_name` | varchar | 140 | Stok adı |
| `description` | text |  | Açıklama |
| `required_qty` | decimal | 21,9 | Gereken miktar |
| `allow_alternative_item` | tinyint |  | Alternatif stoka izin ver |
| `item_group` | varchar | 140 | Stok grubu |
| `stock_uom` | varchar | 140 | Stok birimi |
| `transferred_qty` | decimal | 21,9 | Aktarılan miktar |
| `consumed_qty` | decimal | 21,9 | Tüketilen miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabJob Card`](#tabjob-card) | name ile eşleşir, parenttype = 'Job Card' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `source_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | name ile eşleşir |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |

## tabJob Card Operation

İş kartının alt operasyonları

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

> Sürüm 15 içinde olmayan alanlar: `process_loss_qty`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `parent` | varchar | 140 | Bağlı olduğu kaydın adı |
| `parenttype` | varchar | 140 | Bağlı olduğu belge türü |
| `parentfield` | varchar | 140 | Üst belgedeki satır alanının adı |
| `idx` | int |  | Satır sırası |
| `status` | varchar | 140 | Durum (`Complete` Tamamla, `Pause` Duraklat, `Pending` Bekliyor, `Work In Progress` Yapılmakta) |
| `completed_time` | varchar | 140 | Tamamlanan süre |
| `sub_operation` | varchar | 140 | Operasyon |
| `completed_qty` | decimal | 21,9 | Tamamlanan miktar |
| `process_loss_qty` | decimal | 21,9 | Proses fire miktarı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabJob Card`](#tabjob-card) | name ile eşleşir, parenttype = 'Job Card' |
| `sub_operation` | [`tabOperation`](#taboperation) | name ile eşleşir |

## tabJob Card Time Log

İş kartının süre kayıtları

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

> Sürüm 15 içinde olmayan alanlar: `process_loss_qty`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `parent` | varchar | 140 | Bağlı olduğu kaydın adı |
| `parenttype` | varchar | 140 | Bağlı olduğu belge türü |
| `parentfield` | varchar | 140 | Üst belgedeki satır alanının adı |
| `idx` | int |  | Satır sırası |
| `from_time` | datetime | 6 | Başlangıç saati |
| `to_time` | datetime | 6 | Bitiş saati |
| `time_in_mins` | decimal | 21,9 | Süre, dakika |
| `completed_qty` | decimal | 21,9 | Tamamlanan miktar |
| `process_loss_qty` | decimal | 21,9 | Proses fire miktarı |
| `employee` | varchar | 140 | Çalışan |
| `operation` | varchar | 140 | Alt operasyon |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabJob Card`](#tabjob-card) | name ile eşleşir, parenttype = 'Job Card' |
| `parent` | [`tabJob Card`](#tabjob-card) | name ile eşleşir, parenttype = 'Job Card' |
| `employee` | [`tabEmployee`](17-sirket-personel.md#tabemployee) | name ile eşleşir |
| `operation` | [`tabOperation`](#taboperation) | name ile eşleşir |

## tabJob Card Scheduled Time

İş kartının planlanan saatleri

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
| `from_time` | datetime | 6 | Başlangıç saati |
| `to_time` | datetime | 6 | Bitiş saati |
| `time_in_mins` | decimal | 21,9 | Süre (dakika) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabJob Card`](#tabjob-card) | name ile eşleşir, parenttype = 'Job Card' |

## tabJob Card Secondary Item

İş kartındaki yan ürün ve hurdalar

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
| `item_code` | varchar | 140 | İkincil ürün kodu |
| `item_name` | varchar | 140 | İkincil ürün adı |
| `description` | text |  | Açıklama |
| `stock_qty` | decimal | 21,9 | Miktar |
| `stock_uom` | varchar | 140 | Stok birimi |
| `secondary_item_type` | varchar | 140 | Tür (`Co-Product` Ortak ürün, `By-Product` Yan ürün, `Scrap` Hurda, `Additional Finished Good` Ek mamul) |
| `bom_secondary_item` | varchar | 140 | Ürün ağacı ikincil ürün referansı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabJob Card`](#tabjob-card) | name ile eşleşir, parenttype = 'Job Card' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |

## tabDowntime Entry

Makine duruş kayıtları

> `name` numara serisinden gelir, örnek seri: `DT-`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `workstation` | varchar | 140 | İş istasyonu veya makine |
| `from_time` | datetime | 6 | Başlangıç saati |
| `to_time` | datetime | 6 | Bitiş saati |
| `operator` | varchar | 140 | Operatör |
| `downtime` | decimal | 21,9 | Duruş süresi |
| `stop_reason` | varchar | 140 | Duruş nedeni (`Excessive machine set up time` Uzun makine hazırlığı, `Unplanned machine maintenance` Plansız makine bakımı, `On-machine press checks` Makine başı baskı denetimi, `Machine operator errors` Operatör hatası, `Machine malfunction` Makine arızası, `Electricity down` Elektrik kesintisi, `Other` Diğer) |
| `remarks` | text |  | Açıklamalar |
| `naming_series` | varchar | 140 | Numara serisi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `workstation` | [`tabWorkstation`](#tabworkstation) | name ile eşleşir |
| `operator` | [`tabEmployee`](17-sirket-personel.md#tabemployee) | name ile eşleşir |

## tabProduction Plan

Üretim planı belgesi

> `name` numara serisinden gelir, örnek seri: `MFG-PP-.YYYY.-`

> Sürüm 15 içinde olmayan alanlar: `raw_material_group_warehouse`, `reserve_stock`, `consider_process_loss`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `naming_series` | varchar | 140 | Numara serisi |
| `company` | varchar | 140 | Şirket |
| `get_items_from` | varchar | 140 | Satırların alındığı kaynak (`Sales Order` Satış siparişi, `Material Request` Malzeme talebi) |
| `posting_date` | date |  | Kayıt tarihi |
| `item_code` | varchar | 140 | Stok kodu |
| `customer` | varchar | 140 | Müşteri |
| `warehouse` | varchar | 140 | Depo |
| `project` | varchar | 140 | Proje |
| `from_date` | date |  | Başlangıç tarihi |
| `to_date` | date |  | Bitiş tarihi bilgisi |
| `include_non_stock_items` | tinyint |  | Stok dışı kalemleri dahil et |
| `include_subcontracted_items` | tinyint |  | Fason ürünleri dahil et |
| `ignore_existing_ordered_qty` | tinyint |  | Hesaplamada öngörülen miktarı dikkate al (hammadde) |
| `total_planned_qty` | decimal | 21,9 | Planlanan toplam |
| `total_produced_qty` | decimal | 21,9 | Üretilen toplam |
| `status` | varchar | 140 | Durum (`Draft` Taslak, `Submitted` Onaylandı, `Not Started` Başlamadı, `In Process` İnceleniyor, `Completed` Tamamlandı, `Closed` Kapatıldı, `Cancelled` İptal edildi, `Material Requested` Malzeme talep edildi) |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `for_warehouse` | varchar | 140 | Depo için |
| `raw_material_group_warehouse` | varchar | 140 | Hammadde grup deposu |
| `sales_order_status` | varchar | 140 | Satış siparişi durumu (`To Deliver and Bill` Teslim edilecek ve faturalanacak, `To Bill` Faturalanacak, `To Deliver` Teslim edilecek) |
| `include_safety_stock` | tinyint |  | İhtiyaç hesabına emniyet stokunu kat |
| `combine_items` | tinyint |  | Satış siparişi satırlarını birleştir |
| `from_delivery_date` | date |  | İlk teslim tarihi |
| `to_delivery_date` | date |  | Son teslim tarihi |
| `combine_sub_items` | tinyint |  | Yarı mamulleri birleştir |
| `skip_available_sub_assembly_item` | tinyint |  | Hesaplamada öngörülen miktarı dikkate al |
| `sub_assembly_warehouse` | varchar | 140 | Yarı mamul deposu |
| `consider_minimum_order_qty` | tinyint |  | En az sipariş miktarını dikkate al |
| `reserve_stock` | tinyint |  | Stoku rezerve et |
| `consider_process_loss` | tinyint |  | Proses firesini dikkate al |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | name ile eşleşir |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `amended_from` | [`tabProduction Plan`](#tabproduction-plan) | name ile eşleşir |
| `for_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `raw_material_group_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `sub_assembly_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `name` | [`tabProduction Plan Sales Order`](#tabproduction-plan-sales-order) | parent ile eşleşir, parentfield = 'sales_orders' |
| `name` | [`tabProduction Plan Material Request`](#tabproduction-plan-material-request) | parent ile eşleşir, parentfield = 'material_requests' |
| `name` | [`tabProduction Plan Item`](#tabproduction-plan-item) | parent ile eşleşir, parentfield = 'po_items' |
| `name` | [`tabMaterial Request Plan Item`](#tabmaterial-request-plan-item) | parent ile eşleşir, parentfield = 'mr_items' |
| `name` | [`tabProduction Plan Material Request Warehouse`](#tabproduction-plan-material-request-warehouse) | parent ile eşleşir, parentfield = 'warehouses' |
| `name` | [`tabProduction Plan Item Reference`](#tabproduction-plan-item-reference) | parent ile eşleşir, parentfield = 'prod_plan_references' |
| `name` | [`tabProduction Plan Sub Assembly Item`](#tabproduction-plan-sub-assembly-item) | parent ile eşleşir, parentfield = 'sub_assembly_items' |

## tabProduction Plan Item

Üretim planındaki mamuller

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

> `name` rastgele üretilir, anlam taşımaz.

> Sürüm 15 içinde olmayan alanlar: `process_loss_percentage`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `parent` | varchar | 140 | Bağlı olduğu kaydın adı |
| `parenttype` | varchar | 140 | Bağlı olduğu belge türü |
| `parentfield` | varchar | 140 | Üst belgedeki satır alanının adı |
| `idx` | int |  | Satır sırası |
| `include_exploded_items` | tinyint |  | Alt malzemeleri açarak dahil et |
| `item_code` | varchar | 140 | Stok kodu |
| `bom_no` | varchar | 140 | Ürün ağacı numarası |
| `planned_qty` | decimal | 21,9 | Planlanan miktar |
| `process_loss_percentage` | decimal | 21,9 | Proses fire yüzdesi |
| `warehouse` | varchar | 140 | Mamul deposu |
| `planned_start_date` | datetime | 6 | Planlanan başlangıç tarihi |
| `pending_qty` | decimal | 21,9 | Bekleyen miktar |
| `ordered_qty` | decimal | 21,9 | Sipariş edilen miktar |
| `produced_qty` | decimal | 21,9 | Üretilen adet |
| `description` | longtext |  | Açıklama |
| `stock_uom` | varchar | 140 | Birim |
| `sales_order` | varchar | 140 | Satış siparişi |
| `sales_order_item` | varchar | 140 | Satış siparişi satırı |
| `material_request` | varchar | 140 | Malzeme talebi |
| `material_request_item` | varchar | 140 | Malzeme talebi satırının kimliği |
| `product_bundle_item` | varchar | 140 | Ürün paketi satırı |
| `item_reference` | varchar | 140 | Stok bağlantısı |
| `temporary_name` | varchar | 140 | Geçici ad |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabProduction Plan`](#tabproduction-plan) | name ile eşleşir, parenttype = 'Production Plan' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `bom_no` | [`tabBOM`](#tabbom) | name ile eşleşir |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `sales_order` | [`tabSales Order`](06-satis.md#tabsales-order) | name ile eşleşir |
| `material_request` | [`tabMaterial Request`](10-stok-hareket.md#tabmaterial-request) | name ile eşleşir |
| `product_bundle_item` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |

## tabProduction Plan Item Reference

Plan satırının satış siparişi bağlantısı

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
| `sales_order` | varchar | 140 | Satış siparişi referansı |
| `sales_order_item` | varchar | 140 | Satış siparişi satırı |
| `qty` | decimal | 21,9 | Miktar |
| `item_reference` | varchar | 140 | Stok bağlantısı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabProduction Plan`](#tabproduction-plan) | name ile eşleşir, parenttype = 'Production Plan' |
| `sales_order` | [`tabSales Order`](06-satis.md#tabsales-order) | name ile eşleşir |

## tabProduction Plan Sub Assembly Item

Üretim planındaki yarı mamuller

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

> Sürüm 15 içinde olmayan alanlar: `required_qty`, `process_loss_percentage`, `stock_reserved_qty`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `parent` | varchar | 140 | Bağlı olduğu kaydın adı |
| `parenttype` | varchar | 140 | Bağlı olduğu belge türü |
| `parentfield` | varchar | 140 | Üst belgedeki satır alanının adı |
| `idx` | int |  | Satır sırası |
| `item_name` | varchar | 140 | Stok adı |
| `qty` | decimal | 21,9 | Sipariş edilecek miktar |
| `purchase_order` | varchar | 140 | Satınalma siparişi |
| `received_qty` | decimal | 21,9 | Teslim alınan miktar |
| `bom_no` | varchar | 140 | Ürün ağacı numarası |
| `production_plan_item` | varchar | 140 | Üretim planı satırı |
| `parent_item_code` | varchar | 140 | Mamul |
| `bom_level` | int |  | Ürün ağacı düzeyi |
| `uom` | varchar | 140 | Birim |
| `stock_uom` | varchar | 140 | Stok birimi |
| `description` | text |  | Açıklama |
| `production_item` | varchar | 140 | Yarı mamul stok kodu |
| `indent` | int |  | Girinti |
| `fg_warehouse` | varchar | 140 | Hedef depo |
| `type_of_manufacturing` | varchar | 140 | Üretim türü (`In House` İçeride üretim, `Subcontract` Fasona verme, `Material Request` Malzeme talebi) |
| `supplier` | varchar | 140 | Tedarikçi |
| `schedule_date` | datetime | 6 | Planlanan tarih |
| `actual_qty` | decimal | 21,9 | Gerçek miktar |
| `projected_qty` | decimal | 21,9 | Öngörülen miktar |
| `wo_produced_qty` | decimal | 21,9 | Üretilen adet |
| `required_qty` | decimal | 21,9 | Gereken miktar |
| `process_loss_percentage` | decimal | 21,9 | Proses fire yüzdesi |
| `stock_reserved_qty` | decimal | 21,9 | Rezerve edilen stok miktarı |
| `ordered_qty` | decimal | 21,9 | Sipariş edilen miktar |
| `sales_order` | varchar | 140 | Satış siparişi |
| `sales_order_item` | varchar | 140 | Satış siparişi satırı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabProduction Plan`](#tabproduction-plan) | name ile eşleşir, parenttype = 'Production Plan' |
| `purchase_order` | [`tabPurchase Order`](08-satinalma.md#tabpurchase-order) | name ile eşleşir |
| `bom_no` | [`tabBOM`](#tabbom) | name ile eşleşir |
| `parent_item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `production_item` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `fg_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `supplier` | [`tabSupplier`](08-satinalma.md#tabsupplier) | name ile eşleşir |
| `sales_order` | [`tabSales Order`](06-satis.md#tabsales-order) | name ile eşleşir |

## tabProduction Plan Sales Order

Plana alınan satış siparişleri

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

> `name` rastgele üretilir, anlam taşımaz.

> Sürüm 15 içinde olmayan alanlar: `status`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `parent` | varchar | 140 | Bağlı olduğu kaydın adı |
| `parenttype` | varchar | 140 | Bağlı olduğu belge türü |
| `parentfield` | varchar | 140 | Üst belgedeki satır alanının adı |
| `idx` | int |  | Satır sırası |
| `sales_order` | varchar | 140 | Satış siparişi |
| `sales_order_date` | date |  | Satış siparişi tarihi |
| `customer` | varchar | 140 | Müşteri |
| `grand_total` | decimal | 21,9 | Genel toplam |
| `status` | varchar | 140 | Durum |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabMaster Production Schedule`](#tabmaster-production-schedule) | name ile eşleşir, parenttype = 'Master Production Schedule' |
| `parent` | [`tabProduction Plan`](#tabproduction-plan) | name ile eşleşir, parenttype = 'Production Plan' |
| `sales_order` | [`tabSales Order`](06-satis.md#tabsales-order) | name ile eşleşir |
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | name ile eşleşir |

## tabProduction Plan Material Request

Plana alınan malzeme talepleri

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
| `material_request` | varchar | 140 | Malzeme talebi |
| `material_request_date` | date |  | Malzeme talebi tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabMaster Production Schedule`](#tabmaster-production-schedule) | name ile eşleşir, parenttype = 'Master Production Schedule' |
| `parent` | [`tabProduction Plan`](#tabproduction-plan) | name ile eşleşir, parenttype = 'Production Plan' |
| `material_request` | [`tabMaterial Request`](10-stok-hareket.md#tabmaterial-request) | name ile eşleşir |

## tabProduction Plan Material Request Warehouse

Malzeme ihtiyacında bakılan depolar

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

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabProduction Plan`](#tabproduction-plan) | name ile eşleşir, parenttype = 'Production Plan' |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |

## tabMaterial Request Plan Item

Üretim planının hammadde ihtiyaçları

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

> Sürüm 15 içinde olmayan alanlar: `stock_reserved_qty`, `from_bom`, `sub_assembly_item_reference`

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
| `warehouse` | varchar | 140 | Depo için |
| `material_request_type` | varchar | 140 | Tür (`Purchase` Alış, `Material Transfer` Malzeme aktarımı, `Material Issue` Malzeme çıkışı, `Manufacture` Üretim, `Subcontracting` Fason, `Customer Provided` Müşteri verdi) |
| `quantity` | decimal | 21,9 | Gereken miktar |
| `projected_qty` | decimal | 21,9 | Öngörülen miktar |
| `actual_qty` | decimal | 21,9 | Stoktaki miktar |
| `min_order_qty` | decimal | 21,9 | En az sipariş adedi |
| `sales_order` | varchar | 140 | Satış siparişi |
| `requested_qty` | decimal | 21,9 | Talep edilen miktar |
| `description` | longtext |  | Açıklama |
| `uom` | varchar | 140 | Birim |
| `from_warehouse` | varchar | 140 | Çıkış deposu |
| `safety_stock` | decimal | 21,9 | Emniyet stoku |
| `ordered_qty` | decimal | 21,9 | Sipariş edilen miktar |
| `reserved_qty_for_production` | decimal | 21,9 | Üretim için rezerve miktar |
| `required_bom_qty` | decimal | 21,9 | Gereken miktar (ürün ağacı) |
| `conversion_factor` | decimal | 21,9 | Çevrim katsayısı |
| `schedule_date` | date |  | İstenen tarih |
| `stock_reserved_qty` | decimal | 21,9 | Rezerve edilen stok miktarı |
| `from_bom` | varchar | 140 | Kaynak ürün ağacı |
| `sub_assembly_item_reference` | varchar | 140 | Yarı mamul satırının referansı |
| `main_item_code` | varchar | 140 | Ana stok kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabProduction Plan`](#tabproduction-plan) | name ile eşleşir, parenttype = 'Production Plan' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `sales_order` | [`tabSales Order`](06-satis.md#tabsales-order) | name ile eşleşir |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `from_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `from_bom` | [`tabBOM`](#tabbom) | name ile eşleşir |
| `main_item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |

## tabSales Forecast

Satış tahminleri

> `name` numara serisinden gelir, örnek seri: `SF.YY.-.######`

> Sürüm 15 içinde yok, 16 ile geldi.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `naming_series` | varchar | 140 | Numara serisi |
| `company` | varchar | 140 | Şirket |
| `posting_date` | date |  | Kayıt tarihi |
| `parent_warehouse` | varchar | 140 | Üst depo |
| `from_date` | date |  | Başlangıç tarihi |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `demand_number` | int |  | Hafta veya ay sayısı |
| `status` | varchar | 140 | Durum (`Planned` Planlandı, `MPS Generated` Üretim programı oluştu, `Cancelled` İptal edildi) |
| `frequency` | varchar | 140 | Sıklık (`Weekly` Haftalık, `Monthly` Aylık) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `parent_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `amended_from` | [`tabSales Forecast`](#tabsales-forecast) | name ile eşleşir |
| `name` | [`tabSales Forecast Item`](#tabsales-forecast-item) | parent ile eşleşir, parentfield = 'selected_items' |
| `name` | [`tabSales Forecast Item`](#tabsales-forecast-item) | parent ile eşleşir, parentfield = 'items' |

## tabSales Forecast Item

Satış tahmininin stok satırları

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
| `item_code` | varchar | 140 | Stok kodu |
| `item_name` | varchar | 140 | Stok adı |
| `uom` | varchar | 140 | Birim |
| `delivery_date` | date |  | Teslim tarihi |
| `demand_qty` | decimal | 21,9 | Talep miktarı |
| `warehouse` | varchar | 140 | Depo |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabSales Forecast`](#tabsales-forecast) | name ile eşleşir, parenttype = 'Sales Forecast' |
| `parent` | [`tabSales Forecast`](#tabsales-forecast) | name ile eşleşir, parenttype = 'Sales Forecast' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |

## tabMaster Production Schedule

Ana üretim programı

> `name` numara serisinden gelir, örnek seri: `MPS.YY.-.######`

> Sürüm 15 içinde yok, 16 ile geldi.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `company` | varchar | 140 | Şirket |
| `posting_date` | date |  | Kayıt tarihi |
| `naming_series` | varchar | 140 | Numara serisi |
| `parent_warehouse` | varchar | 140 | Üst depo |
| `from_date` | date |  | Başlangıç tarihi |
| `to_date` | date |  | Bitiş tarihi bilgisi |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `sales_forecast` | varchar | 140 | Satış tahmini |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `parent_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `amended_from` | [`tabMaster Production Schedule`](#tabmaster-production-schedule) | name ile eşleşir |
| `sales_forecast` | [`tabSales Forecast`](#tabsales-forecast) | name ile eşleşir |
| `name` | [`tabMaster Production Schedule Item`](#tabmaster-production-schedule-item) | parent ile eşleşir, parentfield = 'items' |
| `name` | [`tabProduction Plan Sales Order`](#tabproduction-plan-sales-order) | parent ile eşleşir, parentfield = 'sales_orders' |
| `name` | [`tabProduction Plan Material Request`](#tabproduction-plan-material-request) | parent ile eşleşir, parentfield = 'material_requests' |
| `name` | [`tabMaster Production Schedule Item`](#tabmaster-production-schedule-item) | parent ile eşleşir, parentfield = 'select_items' |

## tabMaster Production Schedule Item

Ana üretim programının satırları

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
| `item_code` | varchar | 140 | Stok kodu |
| `warehouse` | varchar | 140 | Depo |
| `delivery_date` | date |  | Teslim tarihi |
| `planned_qty` | decimal | 21,9 | Planlanan miktar |
| `order_release_date` | date |  | Başlama tarihi |
| `item_name` | varchar | 140 | Stok adı |
| `bom_no` | varchar | 140 | Ürün ağacı numarası |
| `uom` | varchar | 140 | Birim |
| `cumulative_lead_time` | int |  | Tedarik süresi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabMaster Production Schedule`](#tabmaster-production-schedule) | name ile eşleşir, parenttype = 'Master Production Schedule' |
| `parent` | [`tabMaster Production Schedule`](#tabmaster-production-schedule) | name ile eşleşir, parenttype = 'Master Production Schedule' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `bom_no` | [`tabBOM`](#tabbom) | name ile eşleşir |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
