# Stok Tanımları Modülü

[← Ana sayfa](../README.md) · 30 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`tabItem`](#tabitem) | Stok kartı | 73 |
| [`tabItem Group`](#tabitem-group) | Stok grupları | 8 |
| [`tabItem Default`](#tabitem-default) | Stokun şirket bazındaki varsayılanları (depo, hesap) | 26 |
| [`tabItem Barcode`](#tabitem-barcode) | Stok barkodları | 8 |
| [`tabItem Supplier`](#tabitem-supplier) | Stokun tedarikçileri | 7 |
| [`tabItem Customer Detail`](#tabitem-customer-detail) | Stokun müşterilerdeki kodları | 8 |
| [`tabItem Manufacturer`](#tabitem-manufacturer) | Stokun üreticileri ve parça numaraları | 7 |
| [`tabItem Alternative`](#tabitem-alternative) | Alternatif stoklar | 6 |
| [`tabItem Reorder`](#tabitem-reorder) | Depo bazında yeniden sipariş düzeyleri | 10 |
| [`tabItem Tax`](#tabitem-tax) | Stokun vergi şablonları | 10 |
| [`tabItem Attribute`](#tabitem-attribute) | Varyant özellikleri (renk, beden) | 7 |
| [`tabItem Attribute Value`](#tabitem-attribute-value) | Varyant özelliğinin değerleri | 7 |
| [`tabItem Variant`](#tabitem-variant) | Çoklu varyant oluşturma satırları | 7 |
| [`tabItem Variant Attribute`](#tabitem-variant-attribute) | Varyant stokun özellik değerleri | 13 |
| [`tabVariant Field`](#tabvariant-field) | Ana stoktan varyanta kopyalanan alanlar | 6 |
| [`tabItem Website Specification`](#tabitem-website-specification) | Stokun web sitesindeki teknik özellikleri | 7 |
| [`tabItem Lead Time`](#tabitem-lead-time) | Stokun tedarik ve üretim süreleri | 14 |
| [`tabItem Standard Cost`](#tabitem-standard-cost) | Stokun standart maliyetleri | 9 |
| [`tabItem Quality Inspection Parameter`](#tabitem-quality-inspection-parameter) | Kalite şablonundaki ölçüm parametreleri | 13 |
| [`tabCompany Restriction`](#tabcompany-restriction) | Kaydın kullanılabildiği şirketler | 6 |
| [`tabBrand`](#tabbrand) | Markalar | 4 |
| [`tabManufacturer`](#tabmanufacturer) | Üreticiler | 7 |
| [`tabCustoms Tariff Number`](#tabcustoms-tariff-number) | Gümrük tarife (GTİP) numaraları | 3 |
| [`tabUOM`](#tabuom) | Ölçü birimleri | 8 |
| [`tabUOM Category`](#tabuom-category) | Ölçü birimi kategorileri | 2 |
| [`tabUOM Conversion Factor`](#tabuom-conversion-factor) | Genel birim çevrim katsayıları | 5 |
| [`tabUOM Conversion Detail`](#tabuom-conversion-detail) | Stokun birim çevrim katsayıları | 7 |
| [`tabWarehouse`](#tabwarehouse) | Depolar | 22 |
| [`tabWarehouse Type`](#tabwarehouse-type) | Depo türleri | 2 |
| [`tabInventory Dimension`](#tabinventory-dimension) | Stok hareketlerine eklenen boyutlar | 14 |

## tabItem

Stok kartı

> `name` değeri `item_code` alanından gelir.

> Sürüm 15 içinde olmayan alanlar: `use_serial_no_wise_valuation`, `purchase_tax_withholding_category`, `sales_tax_withholding_category`, `restrict_to_companies`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `naming_series` | varchar | 140 | Belge serisi |
| `item_code` | varchar | 140 | Stok kodu |
| `variant_of` | varchar | 140 | Ana (şablon) stok |
| `item_name` | varchar | 140 | Stok adı |
| `item_group` | varchar | 140 | Stok grubu |
| `stock_uom` | varchar | 140 | Varsayılan ölçü birimi |
| `disabled` | tinyint |  | Devre dışı |
| `allow_alternative_item` | tinyint |  | Alternatif stoka izin ver |
| `is_stock_item` | tinyint |  | Stok takibi yap |
| `include_item_in_manufacturing` | tinyint |  | Üretime dahil et |
| `opening_stock` | decimal | 21,9 | Açılış stoku |
| `valuation_rate` | decimal | 21,9 | Değerleme fiyatı |
| `standard_rate` | decimal | 21,9 | Standart satış fiyatı |
| `is_fixed_asset` | tinyint |  | Sabit kıymet mi? |
| `asset_category` | varchar | 140 | Varlık kategorisi |
| `asset_naming_series` | varchar | 140 | Varlık numara serisi |
| `image` | text |  | Resim |
| `brand` | varchar | 140 | Marka |
| `description` | longtext |  | Açıklama |
| `shelf_life_in_days` | int |  | Raf ömrü (gün) |
| `end_of_life` | date |  | Ömrünün sonu |
| `default_material_request_type` | varchar | 140 | Varsayılan malzeme talebi türü (`Purchase` Alış, `Material Transfer` Malzeme aktarımı, `Material Issue` Malzeme çıkışı, `Manufacture` Üretim, `Customer Provided` Müşteri verdi) |
| `valuation_method` | varchar | 140 | Değerleme yöntemi (`FIFO` İlk giren ilk çıkar, `Moving Average` Hareketli ortalama, `LIFO` Son giren ilk çıkar, `Standard Cost` Standart maliyet) |
| `warranty_period` | varchar | 140 | Garanti süresi (gün olarak) |
| `weight_per_unit` | decimal | 21,9 | Birim başına ağırlık |
| `weight_uom` | varchar | 140 | Ağırlık birimi |
| `has_batch_no` | tinyint |  | Parti takibi var |
| `create_new_batch` | tinyint |  | Yeni partiyi otomatik oluştur |
| `batch_number_series` | varchar | 140 | Parti numara serisi |
| `has_expiry_date` | tinyint |  | Son kullanma tarihi var |
| `retain_sample` | tinyint |  | Numune sakla |
| `sample_quantity` | int |  | En fazla numune miktarı |
| `has_serial_no` | tinyint |  | Seri numarası takibi var |
| `serial_no_series` | varchar | 140 | Seri numarası serisi |
| `use_serial_no_wise_valuation` | tinyint |  | Seri numarası bazında değerleme kullan |
| `has_variants` | tinyint |  | Varyantları var |
| `variant_based_on` | varchar | 140 | Varyantın esası (`Item Attribute` Stok özelliği, `Manufacturer` Üretici) |
| `is_purchase_item` | tinyint |  | Satın almaya izin ver |
| `purchase_uom` | varchar | 140 | Varsayılan alış birimi |
| `min_order_qty` | decimal | 21,9 | Asgari sipariş miktarı |
| `safety_stock` | decimal | 21,9 | Emniyet stoku |
| `lead_time_days` | int |  | Tedarik süresi (gün) |
| `last_purchase_rate` | decimal | 21,9 | Son alış fiyatı |
| `is_customer_provided_item` | tinyint |  | Müşteri mi veriyor? |
| `delivered_by_supplier` | tinyint |  | Tedarikçi doğrudan müşteriye teslim eder |
| `country_of_origin` | varchar | 140 | Menşe ülkesi |
| `customs_tariff_number` | varchar | 140 | Gümrük tarife (GTİP) numarası |
| `sales_uom` | varchar | 140 | Varsayılan satış birimi |
| `is_sales_item` | tinyint |  | Satışa izin ver |
| `max_discount` | decimal | 21,9 | En yüksek indirim (%) |
| `enable_deferred_revenue` | tinyint |  | Gelir ertelemeyi aç |
| `no_of_months` | int |  | Ay sayısı (gelir) |
| `enable_deferred_expense` | tinyint |  | Gider ertelemeyi aç |
| `no_of_months_exp` | int |  | Ay sayısı (gider) |
| `inspection_required_before_purchase` | tinyint |  | Satın almadan önce muayene gerekli |
| `inspection_required_before_delivery` | tinyint |  | Teslimattan önce muayene gerekli |
| `quality_inspection_template` | varchar | 140 | Kalite muayenesi şablonu |
| `default_bom` | varchar | 140 | Varsayılan ürün ağacı |
| `is_sub_contracted_item` | tinyint |  | Fason ürün mü? |
| `customer_code` | text |  | Müşteri kodu |
| `total_projected_qty` | decimal | 21,9 | Öngörülen toplam miktar |
| `over_delivery_receipt_allowance` | decimal | 21,9 | Fazla teslim veya kabul payı (%) |
| `over_billing_allowance` | decimal | 21,9 | Fazla faturalama payı (%) |
| `auto_create_assets` | tinyint |  | Satın almada varlığı otomatik oluştur |
| `default_item_manufacturer` | varchar | 140 | Varsayılan üretici |
| `default_manufacturer_part_no` | varchar | 140 | Varsayılan üretici parça numarası |
| `grant_commission` | tinyint |  | Komisyon ver |
| `is_grouped_asset` | tinyint |  | Gruplu varlık oluştur |
| `allow_negative_stock` | tinyint |  | Eksi stoka izin ver |
| `purchase_tax_withholding_category` | varchar | 140 | Alış stopaj kategorisi |
| `sales_tax_withholding_category` | varchar | 140 | Satış stopaj kategorisi |
| `restrict_to_companies` | tinyint |  | Şirketlerle sınırla |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `variant_of` | [`tabItem`](#tabitem) | name ile eşleşir |
| `item_group` | [`tabItem Group`](#tabitem-group) | name ile eşleşir |
| `stock_uom` | [`tabUOM`](#tabuom) | name ile eşleşir |
| `asset_category` | [`tabAsset Category`](14-duran-varlik.md#tabasset-category) | name ile eşleşir |
| `brand` | [`tabBrand`](#tabbrand) | name ile eşleşir |
| `weight_uom` | [`tabUOM`](#tabuom) | name ile eşleşir |
| `purchase_uom` | [`tabUOM`](#tabuom) | name ile eşleşir |
| `country_of_origin` | [`tabCountry`](18-adres-iletisim.md#tabcountry) | name ile eşleşir |
| `customs_tariff_number` | [`tabCustoms Tariff Number`](#tabcustoms-tariff-number) | name ile eşleşir |
| `sales_uom` | [`tabUOM`](#tabuom) | name ile eşleşir |
| `quality_inspection_template` | [`tabQuality Inspection Template`](11-kalite.md#tabquality-inspection-template) | name ile eşleşir |
| `default_bom` | [`tabBOM`](12-uretim.md#tabbom) | name ile eşleşir |
| `default_item_manufacturer` | [`tabManufacturer`](#tabmanufacturer) | name ile eşleşir |
| `purchase_tax_withholding_category` | [`tabTax Withholding Category`](02-fatura-vergi.md#tabtax-withholding-category) | name ile eşleşir |
| `sales_tax_withholding_category` | [`tabTax Withholding Category`](02-fatura-vergi.md#tabtax-withholding-category) | name ile eşleşir |
| `name` | [`tabItem Barcode`](#tabitem-barcode) | parent ile eşleşir, parentfield = 'barcodes' |
| `name` | [`tabItem Reorder`](#tabitem-reorder) | parent ile eşleşir, parentfield = 'reorder_levels' |
| `name` | [`tabUOM Conversion Detail`](#tabuom-conversion-detail) | parent ile eşleşir, parentfield = 'uoms' |
| `name` | [`tabItem Variant Attribute`](#tabitem-variant-attribute) | parent ile eşleşir, parentfield = 'attributes' |
| `name` | [`tabItem Default`](#tabitem-default) | parent ile eşleşir, parentfield = 'item_defaults' |
| `name` | [`tabItem Supplier`](#tabitem-supplier) | parent ile eşleşir, parentfield = 'supplier_items' |
| `name` | [`tabItem Customer Detail`](#tabitem-customer-detail) | parent ile eşleşir, parentfield = 'customer_items' |
| `name` | [`tabItem Tax`](#tabitem-tax) | parent ile eşleşir, parentfield = 'taxes' |
| `name` | [`tabCompany Restriction`](#tabcompany-restriction) | parent ile eşleşir, parentfield = 'allowed_companies' |

## tabItem Group

Stok grupları

> `name` değeri `item_group_name` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `item_group_name` | varchar | 140 | Stok grubu adı |
| `parent_item_group` | varchar | 140 | Üst stok grubu |
| `is_group` | tinyint |  | Üst (grup) kayıt mı? |
| `image` | text |  | Resim |
| `lft` | int |  | Ağaçtaki sol sıra değeri |
| `rgt` | int |  | Ağaçtaki sağ sıra değeri |
| `old_parent` | varchar | 140 | Önceki üst kayıt (sistem) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent_item_group` | [`tabItem Group`](#tabitem-group) | name ile eşleşir |
| `old_parent` | [`tabItem Group`](#tabitem-group) | name ile eşleşir |
| `name` | [`tabItem Default`](#tabitem-default) | parent ile eşleşir, parentfield = 'item_group_defaults' |
| `name` | [`tabItem Tax`](#tabitem-tax) | parent ile eşleşir, parentfield = 'taxes' |

## tabItem Default

Stokun şirket bazındaki varsayılanları (depo, hesap)

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

> Sürüm 15 içinde olmayan alanlar: `default_cogs_account`, `purchase_expense_account`, `purchase_expense_contra_account`, `expenses_added_to_stock_account`, `expenses_added_to_stock_contra_account`, `purchase_price_variance_account`, `manufacturing_variance_account`, `default_inventory_account`, `inventory_account_currency`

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
| `default_warehouse` | varchar | 140 | Varsayılan depo |
| `default_price_list` | varchar | 140 | Varsayılan fiyat listesi |
| `buying_cost_center` | varchar | 140 | Varsayılan alış masraf merkezi |
| `default_supplier` | varchar | 140 | Varsayılan tedarikçi |
| `expense_account` | varchar | 140 | Varsayılan gider hesabı |
| `selling_cost_center` | varchar | 140 | Varsayılan satış masraf merkezi |
| `income_account` | varchar | 140 | Varsayılan gelir hesabı |
| `default_discount_account` | varchar | 140 | Varsayılan indirim hesabı |
| `default_provisional_account` | varchar | 140 | Varsayılan karşılık hesabı (hizmet) |
| `deferred_expense_account` | varchar | 140 | Ertelenmiş gider hesabı |
| `deferred_revenue_account` | varchar | 140 | Ertelenmiş gelir hesabı |
| `default_cogs_account` | varchar | 140 | Varsayılan satılan malın maliyeti hesabı |
| `purchase_expense_account` | varchar | 140 | Alış gideri hesabı |
| `purchase_expense_contra_account` | varchar | 140 | Alış gideri karşı hesabı |
| `expenses_added_to_stock_account` | varchar | 140 | Stoka eklenen giderler hesabı |
| `expenses_added_to_stock_contra_account` | varchar | 140 | Stoka eklenen giderlerin karşı hesabı |
| `purchase_price_variance_account` | varchar | 140 | Alış fiyat farkı hesabı |
| `manufacturing_variance_account` | varchar | 140 | Üretim farkı hesabı |
| `default_inventory_account` | varchar | 140 | Varsayılan stok hesabı |
| `inventory_account_currency` | varchar | 140 | Stok hesabının para birimi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabBrand`](#tabbrand) | name ile eşleşir, parenttype = 'Brand' |
| `parent` | [`tabItem Group`](#tabitem-group) | name ile eşleşir, parenttype = 'Item Group' |
| `parent` | [`tabItem`](#tabitem) | name ile eşleşir, parenttype = 'Item' |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `default_warehouse` | [`tabWarehouse`](#tabwarehouse) | name ile eşleşir |
| `default_price_list` | [`tabPrice List`](05-fiyat-iskonto.md#tabprice-list) | name ile eşleşir |
| `buying_cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `default_supplier` | [`tabSupplier`](08-satinalma.md#tabsupplier) | name ile eşleşir |
| `expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `selling_cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `income_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `default_discount_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `default_provisional_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `deferred_expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `deferred_revenue_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `default_cogs_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `purchase_expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `purchase_expense_contra_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `expenses_added_to_stock_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `expenses_added_to_stock_contra_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `purchase_price_variance_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `manufacturing_variance_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `default_inventory_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `inventory_account_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |

## tabItem Barcode

Stok barkodları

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
| `barcode` | varchar | 140 | Barkod |
| `barcode_type` | varchar | 140 | Barkod türü |
| `uom` | varchar | 140 | Birim |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabItem`](#tabitem) | name ile eşleşir, parenttype = 'Item' |
| `uom` | [`tabUOM`](#tabuom) | name ile eşleşir |

## tabItem Supplier

Stokun tedarikçileri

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
| `supplier` | varchar | 140 | Tedarikçi |
| `supplier_part_no` | varchar | 140 | Tedarikçinin parça numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabItem`](#tabitem) | name ile eşleşir, parenttype = 'Item' |
| `supplier` | [`tabSupplier`](08-satinalma.md#tabsupplier) | name ile eşleşir |

## tabItem Customer Detail

Stokun müşterilerdeki kodları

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
| `customer_name` | varchar | 140 | Müşteri adı |
| `customer_group` | varchar | 140 | Müşteri grubu |
| `ref_code` | varchar | 140 | Karşı tarafın kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabItem`](#tabitem) | name ile eşleşir, parenttype = 'Item' |
| `customer_name` | [`tabCustomer`](06-satis.md#tabcustomer) | name ile eşleşir |
| `customer_group` | [`tabCustomer Group`](06-satis.md#tabcustomer-group) | name ile eşleşir |

## tabItem Manufacturer

Stokun üreticileri ve parça numaraları

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `manufacturer` | varchar | 140 | Üretici |
| `manufacturer_part_no` | varchar | 140 | Üretici parça numarası |
| `item_code` | varchar | 140 | Stok kodu |
| `item_name` | varchar | 140 | Stok adı |
| `description` | text |  | Açıklama |
| `is_default` | tinyint |  | Varsayılan mı? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `manufacturer` | [`tabManufacturer`](#tabmanufacturer) | name ile eşleşir |
| `item_code` | [`tabItem`](#tabitem) | name ile eşleşir |

## tabItem Alternative

Alternatif stoklar

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `item_code` | varchar | 140 | Stok kodu |
| `alternative_item_code` | varchar | 140 | Alternatif stok kodu |
| `two_way` | tinyint |  | İki yönlü |
| `item_name` | varchar | 140 | Stok adı |
| `alternative_item_name` | varchar | 140 | Alternatif stok adı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `item_code` | [`tabItem`](#tabitem) | name ile eşleşir |
| `alternative_item_code` | [`tabItem`](#tabitem) | name ile eşleşir |

## tabItem Reorder

Depo bazında yeniden sipariş düzeyleri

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
| `warehouse_group` | varchar | 140 | Depoda uygunluğu denetle |
| `warehouse` | varchar | 140 | Talebin konusu |
| `warehouse_reorder_level` | decimal | 21,9 | Yeniden sipariş düzeyi |
| `warehouse_reorder_qty` | decimal | 21,9 | Yeniden sipariş miktarı |
| `material_request_type` | varchar | 140 | Malzeme talebi türü (`Purchase` Alış, `Transfer` Aktarım, `Material Issue` Malzeme çıkışı, `Manufacture` Üretim) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabItem`](#tabitem) | name ile eşleşir, parenttype = 'Item' |
| `warehouse_group` | [`tabWarehouse`](#tabwarehouse) | name ile eşleşir |
| `warehouse` | [`tabWarehouse`](#tabwarehouse) | name ile eşleşir |

## tabItem Tax

Stokun vergi şablonları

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
| `item_tax_template` | varchar | 140 | Stok vergi şablonu |
| `tax_category` | varchar | 140 | Vergi kategorisi |
| `valid_from` | date |  | Geçerlilik başlangıcı |
| `maximum_net_rate` | decimal | 21,9 | En yüksek net fiyat |
| `minimum_net_rate` | decimal | 21,9 | En düşük net fiyat |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabItem Group`](#tabitem-group) | name ile eşleşir, parenttype = 'Item Group' |
| `parent` | [`tabItem`](#tabitem) | name ile eşleşir, parenttype = 'Item' |
| `item_tax_template` | [`tabItem Tax Template`](02-fatura-vergi.md#tabitem-tax-template) | name ile eşleşir |
| `tax_category` | [`tabTax Category`](02-fatura-vergi.md#tabtax-category) | name ile eşleşir |

## tabItem Attribute

Varyant özellikleri (renk, beden)

> `name` değeri `attribute_name` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `attribute_name` | varchar | 140 | Özellik adı |
| `numeric_values` | tinyint |  | Sayısal değerler |
| `from_range` | decimal | 21,9 | Aralık başlangıcı |
| `increment` | decimal | 21,9 | Artış adımı |
| `to_range` | decimal | 21,9 | Aralık sonu |
| `disabled` | tinyint |  | Devre dışı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `name` | [`tabItem Attribute Value`](#tabitem-attribute-value) | parent ile eşleşir, parentfield = 'item_attribute_values' |

## tabItem Attribute Value

Varyant özelliğinin değerleri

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
| `attribute_value` | varchar | 140 | Özellik değeri |
| `abbr` | varchar | 140 | Kısaltma kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabItem Attribute`](#tabitem-attribute) | name ile eşleşir, parenttype = 'Item Attribute' |

## tabItem Variant

Çoklu varyant oluşturma satırları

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
| `item_attribute` | varchar | 140 | Stok özelliği |
| `item_attribute_value` | varchar | 140 | Stok özelliğinin değeri |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `item_attribute` | [`tabItem Attribute`](#tabitem-attribute) | name ile eşleşir |

## tabItem Variant Attribute

Varyant stokun özellik değerleri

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
| `variant_of` | varchar | 140 | Ana (şablon) stok |
| `attribute` | varchar | 140 | Özellik |
| `attribute_value` | varchar | 140 | Özellik değeri |
| `numeric_values` | tinyint |  | Sayısal değerler |
| `from_range` | decimal | 21,9 | Aralık başlangıcı |
| `increment` | decimal | 21,9 | Artış adımı |
| `to_range` | decimal | 21,9 | Aralık sonu |
| `disabled` | tinyint |  | Devre dışı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabItem`](#tabitem) | name ile eşleşir, parenttype = 'Item' |
| `variant_of` | [`tabItem`](#tabitem) | name ile eşleşir |
| `attribute` | [`tabItem Attribute`](#tabitem-attribute) | name ile eşleşir |

## tabVariant Field

Ana stoktan varyanta kopyalanan alanlar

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
| `field_name` | varchar | 140 | Alanın adı |

## tabItem Website Specification

Stokun web sitesindeki teknik özellikleri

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
| `label` | varchar | 140 | Etiket |
| `description` | longtext |  | Açıklama |

## tabItem Lead Time

Stokun tedarik ve üretim süreleri

> `name` değeri `item_code` alanından gelir.

> Sürüm 15 içinde yok, 16 ile geldi.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `item_code` | varchar | 140 | Stok kodu |
| `item_name` | varchar | 140 | Stok adı |
| `buffer_time` | int |  | Pay süresi |
| `no_of_shift` | int |  | Vardiya adedi |
| `manufacturing_time_in_mins` | int |  | Üretim süresi |
| `total_workstation_time` | int |  | İş istasyonlarının toplam süresi (saat) |
| `daily_yield` | decimal | 21,9 | Günlük verim (%) |
| `capacity_per_day` | int |  | Kapasite |
| `no_of_units_produced` | int |  | Üretilen birim sayısı |
| `purchase_time` | int |  | Satın alma süresi |
| `shift_time_in_hours` | int |  | Vardiya süresi (saat) |
| `no_of_workstations` | int |  | İş istasyonu sayısı |
| `stock_uom` | varchar | 140 | Stok birimi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `item_code` | [`tabItem`](#tabitem) | name ile eşleşir |
| `stock_uom` | [`tabUOM`](#tabuom) | name ile eşleşir |

## tabItem Standard Cost

Stokun standart maliyetleri

> `name` numara serisinden gelir, örnek seri: `ISC-.YYYY.-`

> Sürüm 15 içinde yok, 16 ile geldi.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `naming_series` | varchar | 140 | Belge serisi |
| `item_code` | varchar | 140 | Stok |
| `company` | varchar | 140 | Şirket |
| `standard_rate` | decimal | 21,9 | Standart değerleme fiyatı |
| `effective_date` | date |  | Yürürlük tarihi |
| `revaluation_entry` | varchar | 140 | Değerleme kaydı |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `item_code` | [`tabItem`](#tabitem) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `revaluation_entry` | [`tabStock Reconciliation`](10-stok-hareket.md#tabstock-reconciliation) | name ile eşleşir |
| `amended_from` | [`tabItem Standard Cost`](#tabitem-standard-cost) | name ile eşleşir |

## tabItem Quality Inspection Parameter

Kalite şablonundaki ölçüm parametreleri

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
| `acceptance_formula` | longtext |  | Kabul ölçütü formülü |
| `formula_based_criteria` | tinyint |  | Formüle dayalı ölçüt |
| `min_value` | decimal | 21,9 | En düşük değer |
| `max_value` | decimal | 21,9 | En yüksek değer |
| `numeric` | tinyint |  | Sayısal |
| `parameter_group` | varchar | 140 | Parametre grubu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabQuality Inspection Template`](11-kalite.md#tabquality-inspection-template) | name ile eşleşir, parenttype = 'Quality Inspection Template' |
| `specification` | [`tabQuality Inspection Parameter`](11-kalite.md#tabquality-inspection-parameter) | name ile eşleşir |
| `parameter_group` | [`tabQuality Inspection Parameter Group`](11-kalite.md#tabquality-inspection-parameter-group) | name ile eşleşir |

## tabCompany Restriction

Kaydın kullanılabildiği şirketler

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

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabSupplier`](08-satinalma.md#tabsupplier) | name ile eşleşir, parenttype = 'Supplier' |
| `parent` | [`tabCustomer`](06-satis.md#tabcustomer) | name ile eşleşir, parenttype = 'Customer' |
| `parent` | [`tabItem`](#tabitem) | name ile eşleşir, parenttype = 'Item' |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |

## tabBrand

Markalar

> `name` değeri `brand` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `brand` | varchar | 140 | Marka adı |
| `description` | text |  | Açıklama |
| `image` | text |  | Resim |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `name` | [`tabItem Default`](#tabitem-default) | parent ile eşleşir, parentfield = 'brand_defaults' |

## tabManufacturer

Üreticiler

> `name` değeri `short_name` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `short_name` | varchar | 140 | Kısa ad |
| `full_name` | varchar | 140 | Adı soyadı |
| `website` | varchar | 140 | Web sitesi |
| `country` | varchar | 140 | Ülke |
| `logo` | text |  | Logo |
| `notes` | text |  | Notlar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `country` | [`tabCountry`](18-adres-iletisim.md#tabcountry) | name ile eşleşir |

## tabCustoms Tariff Number

Gümrük tarife (GTİP) numaraları

> `name` değeri `tariff_number` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `tariff_number` | varchar | 140 | Tarife numarası |
| `description` | varchar | 140 | Açıklama |

## tabUOM

Ölçü birimleri

> `name` değeri `uom_name` alanından gelir.

> Sürüm 15 içinde olmayan alanlar: `symbol`, `common_code`, `description`, `category`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `uom_name` | varchar | 140 | Birim adı |
| `must_be_whole_number` | tinyint |  | Tam sayı olmalı |
| `enabled` | tinyint |  | Etkin |
| `symbol` | varchar | 140 | Simge |
| `common_code` | varchar | 3 | Ortak kod |
| `description` | text |  | Açıklama |
| `category` | varchar | 140 | Kategori |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `category` | [`tabUOM Category`](#tabuom-category) | name ile eşleşir |

## tabUOM Category

Ölçü birimi kategorileri

> `name` değeri `category_name` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `category_name` | varchar | 140 | Kategori adı |

## tabUOM Conversion Factor

Genel birim çevrim katsayıları

> `name` numara serisinden gelir, örnek seri: `MAT-UOM-CNV-.#####`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `category` | varchar | 140 | Kategori |
| `from_uom` | varchar | 140 | Başlangıç |
| `to_uom` | varchar | 140 | Bitiş |
| `value` | decimal | 21,9 | Değer |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `category` | [`tabUOM Category`](#tabuom-category) | name ile eşleşir |
| `from_uom` | [`tabUOM`](#tabuom) | name ile eşleşir |
| `to_uom` | [`tabUOM`](#tabuom) | name ile eşleşir |

## tabUOM Conversion Detail

Stokun birim çevrim katsayıları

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
| `uom` | varchar | 140 | Birim |
| `conversion_factor` | decimal | 21,9 | Çevrim katsayısı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabItem`](#tabitem) | name ile eşleşir, parenttype = 'Item' |
| `uom` | [`tabUOM`](#tabuom) | name ile eşleşir |

## tabWarehouse

Depolar

> Sürüm 15 içinde olmayan alanlar: `customer`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `warehouse_name` | varchar | 140 | Depo adı |
| `is_group` | tinyint |  | Üst (grup) depo mu? |
| `company` | varchar | 140 | Şirket |
| `disabled` | tinyint |  | Devre dışı |
| `account` | varchar | 140 | Hesap |
| `email_id` | varchar | 140 | E-posta adresi |
| `phone_no` | varchar | 140 | Telefon numarası |
| `mobile_no` | varchar | 140 | Cep numarası |
| `address_line_1` | varchar | 140 | Adres satırı 1 |
| `address_line_2` | varchar | 140 | Adres satırı 2 |
| `city` | varchar | 140 | Şehir |
| `state` | varchar | 140 | İl veya eyalet |
| `pin` | varchar | 140 | PIN |
| `parent_warehouse` | varchar | 140 | Üst depo |
| `lft` | int |  | Ağaçtaki sol sıra değeri |
| `rgt` | int |  | Ağaçtaki sağ sıra değeri |
| `old_parent` | varchar | 140 | Önceki üst kayıt |
| `warehouse_type` | varchar | 140 | Depo türü |
| `default_in_transit_warehouse` | varchar | 140 | Varsayılan yoldaki mal deposu |
| `is_rejected_warehouse` | tinyint |  | Ret deposu mu? |
| `customer` | varchar | 140 | Müşteri |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `parent_warehouse` | [`tabWarehouse`](#tabwarehouse) | name ile eşleşir |
| `old_parent` | [`tabWarehouse`](#tabwarehouse) | name ile eşleşir |
| `warehouse_type` | [`tabWarehouse Type`](#tabwarehouse-type) | name ile eşleşir |
| `default_in_transit_warehouse` | [`tabWarehouse`](#tabwarehouse) | name ile eşleşir |
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | name ile eşleşir |

## tabWarehouse Type

Depo türleri

> `name` değerini kullanıcı yazar.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `description` | text |  | Açıklama |

## tabInventory Dimension

Stok hareketlerine eklenen boyutlar

> `name` değeri `dimension_name` alanından gelir.

> Sürüm 15 içinde olmayan alanlar: `mandatory_depends_on_backend`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `reference_document` | varchar | 140 | Referans belgesi |
| `dimension_name` | varchar | 140 | Boyut adı |
| `document_type` | varchar | 140 | Uygulanacağı belge |
| `istable` | tinyint |  | Alt tablo mu? |
| `condition` | longtext |  | Koşul kuralı |
| `apply_to_all_doctypes` | tinyint |  | Bütün stok belgelerine uygula |
| `target_fieldname` | varchar | 140 | Stok hareketindeki hedef alan |
| `source_fieldname` | varchar | 140 | Kaynak alan |
| `type_of_transaction` | varchar | 140 | İşlemin yönü (`Inward` Giriş, `Outward` Çıkış, `Both` İkisi) |
| `fetch_from_parent` | varchar | 140 | Değerin alındığı alan |
| `reqd` | tinyint |  | Zorunlu |
| `mandatory_depends_on_backend` | text |  | Zorunluluk koşulu |
| `validate_negative_stock` | tinyint |  | Eksi stoku denetle |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `reference_document` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |
| `document_type` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |
