# Fiyat ve İskonto Modülü

[← Ana sayfa](../README.md) · 22 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`tabPrice List`](#tabprice-list) | Fiyat listeleri | 7 |
| [`tabPrice List Country`](#tabprice-list-country) | Fiyat listesinin geçerli olduğu ülkeler | 6 |
| [`tabItem Price`](#tabitem-price) | Stok fiyatları | 20 |
| [`tabPricing Rule`](#tabpricing-rule) | Fiyat ve iskonto kuralları | 60 |
| [`tabPricing Rule Detail`](#tabpricing-rule-detail) | Belgeye uygulanan fiyat kuralları | 11 |
| [`tabPricing Rule Item Code`](#tabpricing-rule-item-code) | Kuralın geçerli olduğu stoklar | 7 |
| [`tabPricing Rule Item Group`](#tabpricing-rule-item-group) | Kuralın geçerli olduğu stok grupları | 7 |
| [`tabPricing Rule Brand`](#tabpricing-rule-brand) | Kuralın geçerli olduğu markalar | 7 |
| [`tabPromotional Scheme`](#tabpromotional-scheme) | Promosyon şemaları | 16 |
| [`tabPromotional Scheme Price Discount`](#tabpromotional-scheme-price-discount) | Promosyonun fiyat indirimi kademeleri | 22 |
| [`tabPromotional Scheme Product Discount`](#tabpromotional-scheme-product-discount) | Promosyonun bedelsiz ürün kademeleri | 24 |
| [`tabCustomer Item`](#tabcustomer-item) | Promosyonun geçerli olduğu müşteriler | 6 |
| [`tabCustomer Group Item`](#tabcustomer-group-item) | Promosyonun geçerli olduğu müşteri grupları | 6 |
| [`tabTerritory Item`](#tabterritory-item) | Promosyonun geçerli olduğu bölgeler | 6 |
| [`tabSales Partner Item`](#tabsales-partner-item) | Promosyonun geçerli olduğu satış ortakları | 6 |
| [`tabCampaign Item`](#tabcampaign-item) | Promosyonun geçerli olduğu kampanyalar | 6 |
| [`tabSupplier Item`](#tabsupplier-item) | Promosyonun geçerli olduğu tedarikçiler | 6 |
| [`tabSupplier Group Item`](#tabsupplier-group-item) | Promosyonun geçerli olduğu tedarikçi grupları | 6 |
| [`tabCoupon Code`](#tabcoupon-code) | Kupon kodları | 13 |
| [`tabShipping Rule`](#tabshipping-rule) | Kargo ücreti kuralları | 10 |
| [`tabShipping Rule Condition`](#tabshipping-rule-condition) | Kargo ücretinin tutar veya ağırlık kademeleri | 8 |
| [`tabShipping Rule Country`](#tabshipping-rule-country) | Kargo kuralının geçerli olduğu ülkeler | 6 |

## tabPrice List

Fiyat listeleri

> `name` değeri `price_list_name` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `enabled` | tinyint |  | Etkin |
| `price_list_name` | varchar | 140 | Fiyat listesi adı |
| `currency` | varchar | 140 | Para birimi |
| `buying` | tinyint |  | Alış |
| `selling` | tinyint |  | Satış |
| `price_not_uom_dependent` | tinyint |  | Fiyat birime bağlı değil |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `name` | [`tabPrice List Country`](#tabprice-list-country) | parent ile eşleşir, parentfield = 'countries' |

## tabPrice List Country

Fiyat listesinin geçerli olduğu ülkeler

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
| `country` | varchar | 140 | Ülke |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabPrice List`](#tabprice-list) | name ile eşleşir, parenttype = 'Price List' |
| `country` | [`tabCountry`](18-adres-iletisim.md#tabcountry) | name ile eşleşir |

## tabItem Price

Stok fiyatları

> `name` rastgele üretilir, anlam taşımaz.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `item_code` | varchar | 140 | Stok kodu |
| `uom` | varchar | 140 | Birim |
| `packing_unit` | int |  | Paketleme birimi |
| `item_name` | varchar | 140 | Stok adı |
| `brand` | varchar | 140 | Marka |
| `item_description` | longtext |  | Stok açıklaması |
| `price_list` | varchar | 140 | Fiyat listesi |
| `customer` | varchar | 140 | Müşteri |
| `supplier` | varchar | 140 | Tedarikçi |
| `buying` | tinyint |  | Alış |
| `selling` | tinyint |  | Satış |
| `currency` | varchar | 140 | Para birimi |
| `price_list_rate` | decimal | 21,9 | Birim fiyat |
| `valid_from` | date |  | Geçerlilik başlangıcı |
| `lead_time_days` | int |  | Tedarik süresi (gün) |
| `valid_upto` | date |  | Geçerli olduğu son tarih |
| `note` | text |  | Not |
| `reference` | varchar | 140 | Referans |
| `batch_no` | varchar | 140 | Parti numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `brand` | [`tabBrand`](09-stok-tanim.md#tabbrand) | name ile eşleşir |
| `price_list` | [`tabPrice List`](#tabprice-list) | name ile eşleşir |
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | name ile eşleşir |
| `supplier` | [`tabSupplier`](08-satinalma.md#tabsupplier) | name ile eşleşir |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `batch_no` | [`tabBatch`](10-stok-hareket.md#tabbatch) | name ile eşleşir |

## tabPricing Rule

Fiyat ve iskonto kuralları

> `name` numara serisinden gelir, örnek seri: `PRLE-.####`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `title` | varchar | 140 | Başlık |
| `disable` | tinyint |  | Devre dışı bırak |
| `apply_on` | varchar | 140 | Uygulandığı alan (`Item Code` Stok kodu, `Item Group` Stok grubu, `Brand` Marka, `Transaction` İşlem) |
| `price_or_product_discount` | varchar | 140 | Fiyat veya ürün indirimi (`Price` Fiyat, `Product` Ürün) |
| `warehouse` | varchar | 140 | Depo |
| `mixed_conditions` | tinyint |  | Karma koşullar |
| `is_cumulative` | tinyint |  | Birikimli mi? |
| `coupon_code_based` | tinyint |  | Kupon koduna bağlı |
| `apply_rule_on_other` | varchar | 140 | Kuralı başka alana uygula (`Item Code` Stok kodu, `Item Group` Stok grubu, `Brand` Marka) |
| `other_item_code` | varchar | 140 | Stok kodu |
| `other_item_group` | varchar | 140 | Stok grubu |
| `other_brand` | varchar | 140 | Marka |
| `selling` | tinyint |  | Satış |
| `buying` | tinyint |  | Alış |
| `applicable_for` | varchar | 140 | Geçerli olduğu taraf (`Customer` Müşteri, `Customer Group` Müşteri grubu, `Territory` Bölge, `Sales Partner` Satış ortağı, `Campaign` Kampanya, `Supplier` Tedarikçi, `Supplier Group` Tedarikçi grubu) |
| `customer` | varchar | 140 | Müşteri |
| `customer_group` | varchar | 140 | Müşteri grubu |
| `territory` | varchar | 140 | Bölge |
| `sales_partner` | varchar | 140 | Satış ortağı |
| `campaign` | varchar | 140 | Kampanya |
| `supplier` | varchar | 140 | Tedarikçi |
| `supplier_group` | varchar | 140 | Tedarikçi grubu |
| `min_qty` | decimal | 21,9 | En az miktar (stok biriminde) |
| `max_qty` | decimal | 21,9 | En fazla miktar (stok biriminde) |
| `min_amt` | decimal | 21,9 | En az tutar |
| `max_amt` | decimal | 21,9 | En fazla tutar |
| `valid_from` | date |  | Geçerlilik başlangıcı |
| `valid_upto` | date |  | Geçerli olduğu son tarih |
| `company` | varchar | 140 | Şirket |
| `currency` | varchar | 140 | Para birimi |
| `margin_type` | varchar | 140 | Marj türü (`Percentage` Yüzde, `Amount` Tutar) |
| `margin_rate_or_amount` | decimal | 21,9 | Marj oranı veya tutarı |
| `rate_or_discount` | varchar | 140 | Fiyat veya indirim (`Rate` Birim fiyat, `Discount Percentage` İndirim yüzdesi, `Discount Amount` İndirim tutarı) |
| `apply_discount_on` | varchar | 140 | İndirimin uygulanacağı tutar (`Grand Total` Genel toplam, `Net Total` Net toplam) |
| `rate` | decimal | 21,9 | Birim fiyat |
| `discount_amount` | decimal | 21,9 | İndirim tutarı |
| `discount_percentage` | decimal | 21,9 | İndirim yüzdesi |
| `for_price_list` | varchar | 140 | Fiyat listesi için |
| `same_item` | tinyint |  | Aynı ürün |
| `free_item` | varchar | 140 | Bedelsiz ürün |
| `free_qty` | decimal | 21,9 | Miktar |
| `free_item_uom` | varchar | 140 | Birim |
| `free_item_rate` | decimal | 21,9 | Bedelsiz ürünün fiyatı |
| `threshold_percentage` | decimal | 21,9 | Öneri sınırı (yüzde) |
| `priority` | varchar | 140 | Öncelik |
| `apply_multiple_pricing_rules` | tinyint |  | Birden çok fiyat kuralı uygula |
| `apply_discount_on_rate` | tinyint |  | İndirimi indirimli fiyata uygula |
| `validate_applied_rule` | tinyint |  | Uygulanan kuralı denetle |
| `rule_description` | text |  | Kural açıklaması |
| `promotional_scheme_id` | varchar | 140 | Promosyon şeması kimliği |
| `promotional_scheme` | varchar | 140 | Promosyon şeması |
| `condition` | longtext |  | Koşul |
| `is_recursive` | tinyint |  | Tekrarlanır mı? |
| `naming_series` | varchar | 140 | Numara serisi |
| `round_free_qty` | tinyint |  | Bedelsiz miktarı yuvarla |
| `recurse_for` | decimal | 21,9 | Tekrar aralığı (işlem biriminde) |
| `apply_recursion_over` | decimal | 21,9 | Tekrarın uygulanacağı üst sınır (işlem biriminde) |
| `has_priority` | tinyint |  | Önceliği var |
| `dont_enforce_free_item_qty` | tinyint |  | Bedelsiz ürün miktarını zorunlu tutma |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `other_item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `other_item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | name ile eşleşir |
| `other_brand` | [`tabBrand`](09-stok-tanim.md#tabbrand) | name ile eşleşir |
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | name ile eşleşir |
| `customer_group` | [`tabCustomer Group`](06-satis.md#tabcustomer-group) | name ile eşleşir |
| `territory` | [`tabTerritory`](06-satis.md#tabterritory) | name ile eşleşir |
| `sales_partner` | [`tabSales Partner`](06-satis.md#tabsales-partner) | name ile eşleşir |
| `supplier` | [`tabSupplier`](08-satinalma.md#tabsupplier) | name ile eşleşir |
| `supplier_group` | [`tabSupplier Group`](08-satinalma.md#tabsupplier-group) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `for_price_list` | [`tabPrice List`](#tabprice-list) | name ile eşleşir |
| `free_item` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `free_item_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `promotional_scheme` | [`tabPromotional Scheme`](#tabpromotional-scheme) | name ile eşleşir |
| `name` | [`tabPricing Rule Item Code`](#tabpricing-rule-item-code) | parent ile eşleşir, parentfield = 'items' |
| `name` | [`tabPricing Rule Item Group`](#tabpricing-rule-item-group) | parent ile eşleşir, parentfield = 'item_groups' |
| `name` | [`tabPricing Rule Brand`](#tabpricing-rule-brand) | parent ile eşleşir, parentfield = 'brands' |

## tabPricing Rule Detail

Belgeye uygulanan fiyat kuralları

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
| `pricing_rule` | varchar | 140 | Fiyat kuralı |
| `item_code` | varchar | 140 | Stok kodu |
| `margin_type` | varchar | 140 | Marj türü |
| `rate_or_discount` | varchar | 140 | Fiyat veya indirim |
| `child_docname` | varchar | 140 | Alt satırın adı |
| `rule_applied` | tinyint |  | Kural uygulandı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabPOS Invoice`](04-perakende.md#tabpos-invoice) | name ile eşleşir, parenttype = 'POS Invoice' |
| `parent` | [`tabPurchase Invoice`](02-fatura-vergi.md#tabpurchase-invoice) | name ile eşleşir, parenttype = 'Purchase Invoice' |
| `parent` | [`tabSales Invoice`](02-fatura-vergi.md#tabsales-invoice) | name ile eşleşir, parenttype = 'Sales Invoice' |
| `parent` | [`tabPurchase Order`](08-satinalma.md#tabpurchase-order) | name ile eşleşir, parenttype = 'Purchase Order' |
| `parent` | [`tabSupplier Quotation`](08-satinalma.md#tabsupplier-quotation) | name ile eşleşir, parenttype = 'Supplier Quotation' |
| `parent` | [`tabQuotation`](06-satis.md#tabquotation) | name ile eşleşir, parenttype = 'Quotation' |
| `parent` | [`tabSales Order`](06-satis.md#tabsales-order) | name ile eşleşir, parenttype = 'Sales Order' |
| `parent` | [`tabDelivery Note`](10-stok-hareket.md#tabdelivery-note) | name ile eşleşir, parenttype = 'Delivery Note' |
| `parent` | [`tabPurchase Receipt`](10-stok-hareket.md#tabpurchase-receipt) | name ile eşleşir, parenttype = 'Purchase Receipt' |
| `pricing_rule` | [`tabPricing Rule`](#tabpricing-rule) | name ile eşleşir |

## tabPricing Rule Item Code

Kuralın geçerli olduğu stoklar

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
| `uom` | varchar | 140 | Birim |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabPricing Rule`](#tabpricing-rule) | name ile eşleşir, parenttype = 'Pricing Rule' |
| `parent` | [`tabPromotional Scheme`](#tabpromotional-scheme) | name ile eşleşir, parenttype = 'Promotional Scheme' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |

## tabPricing Rule Item Group

Kuralın geçerli olduğu stok grupları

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
| `item_group` | varchar | 140 | Stok grubu |
| `uom` | varchar | 140 | Birim |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabPricing Rule`](#tabpricing-rule) | name ile eşleşir, parenttype = 'Pricing Rule' |
| `parent` | [`tabPromotional Scheme`](#tabpromotional-scheme) | name ile eşleşir, parenttype = 'Promotional Scheme' |
| `item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | name ile eşleşir |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |

## tabPricing Rule Brand

Kuralın geçerli olduğu markalar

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
| `brand` | varchar | 140 | Marka |
| `uom` | varchar | 140 | Birim |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabPricing Rule`](#tabpricing-rule) | name ile eşleşir, parenttype = 'Pricing Rule' |
| `parent` | [`tabPromotional Scheme`](#tabpromotional-scheme) | name ile eşleşir, parenttype = 'Promotional Scheme' |
| `brand` | [`tabBrand`](09-stok-tanim.md#tabbrand) | name ile eşleşir |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |

## tabPromotional Scheme

Promosyon şemaları

> `name` değerini kullanıcı yazar.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `apply_on` | varchar | 140 | Uygulandığı alan (`Item Code` Stok kodu, `Item Group` Stok grubu, `Brand` Marka, `Transaction` İşlem) |
| `disable` | tinyint |  | Devre dışı bırak |
| `mixed_conditions` | tinyint |  | Karma koşullar |
| `is_cumulative` | tinyint |  | Birikimli mi? |
| `apply_rule_on_other` | varchar | 140 | Kuralı başka alana uygula (`Item Code` Stok kodu, `Item Group` Stok grubu, `Brand` Marka) |
| `other_item_code` | varchar | 140 | Stok kodu |
| `other_item_group` | varchar | 140 | Stok grubu |
| `other_brand` | varchar | 140 | Marka |
| `selling` | tinyint |  | Satış |
| `buying` | tinyint |  | Alış |
| `applicable_for` | varchar | 140 | Geçerli olduğu taraf (`Customer` Müşteri, `Customer Group` Müşteri grubu, `Territory` Bölge, `Sales Partner` Satış ortağı, `Campaign` Kampanya, `Supplier` Tedarikçi, `Supplier Group` Tedarikçi grubu) |
| `valid_from` | date |  | Geçerlilik başlangıcı |
| `valid_upto` | date |  | Geçerli olduğu son tarih |
| `company` | varchar | 140 | Şirket |
| `currency` | varchar | 140 | Para birimi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `other_item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `other_item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | name ile eşleşir |
| `other_brand` | [`tabBrand`](09-stok-tanim.md#tabbrand) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `name` | [`tabPricing Rule Item Code`](#tabpricing-rule-item-code) | parent ile eşleşir, parentfield = 'items' |
| `name` | [`tabPricing Rule Item Group`](#tabpricing-rule-item-group) | parent ile eşleşir, parentfield = 'item_groups' |
| `name` | [`tabPricing Rule Brand`](#tabpricing-rule-brand) | parent ile eşleşir, parentfield = 'brands' |
| `name` | [`tabCustomer Item`](#tabcustomer-item) | parent ile eşleşir, parentfield = 'customer' |
| `name` | [`tabCustomer Group Item`](#tabcustomer-group-item) | parent ile eşleşir, parentfield = 'customer_group' |
| `name` | [`tabTerritory Item`](#tabterritory-item) | parent ile eşleşir, parentfield = 'territory' |
| `name` | [`tabSales Partner Item`](#tabsales-partner-item) | parent ile eşleşir, parentfield = 'sales_partner' |
| `name` | [`tabCampaign Item`](#tabcampaign-item) | parent ile eşleşir, parentfield = 'campaign' |
| `name` | [`tabSupplier Item`](#tabsupplier-item) | parent ile eşleşir, parentfield = 'supplier' |
| `name` | [`tabSupplier Group Item`](#tabsupplier-group-item) | parent ile eşleşir, parentfield = 'supplier_group' |
| `name` | [`tabPromotional Scheme Price Discount`](#tabpromotional-scheme-price-discount) | parent ile eşleşir, parentfield = 'price_discount_slabs' |
| `name` | [`tabPromotional Scheme Product Discount`](#tabpromotional-scheme-product-discount) | parent ile eşleşir, parentfield = 'product_discount_slabs' |

## tabPromotional Scheme Price Discount

Promosyonun fiyat indirimi kademeleri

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
| `disable` | tinyint |  | Devre dışı bırak |
| `rule_description` | text |  | Kural açıklaması |
| `min_qty` | decimal | 21,9 | En az miktar |
| `max_qty` | decimal | 21,9 | En fazla miktar |
| `min_amount` | decimal | 21,9 | En düşük tutar |
| `max_amount` | decimal | 21,9 | En yüksek tutar |
| `rate_or_discount` | varchar | 140 | İndirim türü (`Rate` Birim fiyat, `Discount Percentage` İndirim yüzdesi, `Discount Amount` İndirim tutarı) |
| `rate` | decimal | 21,9 | Birim fiyat |
| `discount_amount` | decimal | 21,9 | İndirim tutarı |
| `discount_percentage` | decimal | 21,9 | İndirim yüzdesi |
| `for_price_list` | varchar | 140 | Fiyat listesi için |
| `warehouse` | varchar | 140 | Depo |
| `threshold_percentage` | decimal | 21,9 | Öneri sınırı |
| `validate_applied_rule` | tinyint |  | Uygulanan kuralı denetle |
| `priority` | varchar | 140 | Öncelik |
| `apply_multiple_pricing_rules` | tinyint |  | Birden çok fiyat kuralı uygula |
| `apply_discount_on_rate` | tinyint |  | İndirimin uygulanacağı fiyat |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabPromotional Scheme`](#tabpromotional-scheme) | name ile eşleşir, parenttype = 'Promotional Scheme' |
| `for_price_list` | [`tabPrice List`](#tabprice-list) | name ile eşleşir |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |

## tabPromotional Scheme Product Discount

Promosyonun bedelsiz ürün kademeleri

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
| `disable` | tinyint |  | Devre dışı bırak |
| `rule_description` | text |  | Kural açıklaması |
| `min_qty` | decimal | 21,9 | En az miktar |
| `max_qty` | decimal | 21,9 | En fazla miktar |
| `min_amount` | decimal | 21,9 | En düşük tutar |
| `max_amount` | decimal | 21,9 | En yüksek tutar |
| `same_item` | tinyint |  | Aynı ürün |
| `free_item` | varchar | 140 | Stok kodu |
| `free_qty` | decimal | 21,9 | Miktar |
| `free_item_uom` | varchar | 140 | Birim |
| `free_item_rate` | decimal | 21,9 | Birim fiyat |
| `warehouse` | varchar | 140 | Depo |
| `threshold_percentage` | decimal | 21,9 | Öneri sınırı |
| `priority` | varchar | 140 | Öncelik |
| `apply_multiple_pricing_rules` | tinyint |  | Birden çok fiyat kuralı uygula |
| `is_recursive` | tinyint |  | Tekrarlanır mı? |
| `recurse_for` | decimal | 21,9 | Tekrar aralığı (işlem biriminde) |
| `apply_recursion_over` | decimal | 21,9 | Tekrarın uygulanacağı üst sınır (işlem biriminde) |
| `round_free_qty` | tinyint |  | Bedelsiz miktarı yuvarla |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabPromotional Scheme`](#tabpromotional-scheme) | name ile eşleşir, parenttype = 'Promotional Scheme' |
| `free_item` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `free_item_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |

## tabCustomer Item

Promosyonun geçerli olduğu müşteriler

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
| `customer` | varchar | 140 | Müşteri |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabPromotional Scheme`](#tabpromotional-scheme) | name ile eşleşir, parenttype = 'Promotional Scheme' |
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | name ile eşleşir |

## tabCustomer Group Item

Promosyonun geçerli olduğu müşteri grupları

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
| `customer_group` | varchar | 140 | Müşteri grubu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabPromotional Scheme`](#tabpromotional-scheme) | name ile eşleşir, parenttype = 'Promotional Scheme' |
| `customer_group` | [`tabCustomer Group`](06-satis.md#tabcustomer-group) | name ile eşleşir |

## tabTerritory Item

Promosyonun geçerli olduğu bölgeler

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
| `territory` | varchar | 140 | Bölge |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabPromotional Scheme`](#tabpromotional-scheme) | name ile eşleşir, parenttype = 'Promotional Scheme' |
| `territory` | [`tabTerritory`](06-satis.md#tabterritory) | name ile eşleşir |

## tabSales Partner Item

Promosyonun geçerli olduğu satış ortakları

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
| `sales_partner` | varchar | 140 | Satış ortağı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabPromotional Scheme`](#tabpromotional-scheme) | name ile eşleşir, parenttype = 'Promotional Scheme' |
| `sales_partner` | [`tabSales Partner`](06-satis.md#tabsales-partner) | name ile eşleşir |

## tabCampaign Item

Promosyonun geçerli olduğu kampanyalar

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
| `campaign` | varchar | 140 | Kampanya |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabPromotional Scheme`](#tabpromotional-scheme) | name ile eşleşir, parenttype = 'Promotional Scheme' |

## tabSupplier Item

Promosyonun geçerli olduğu tedarikçiler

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

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabPromotional Scheme`](#tabpromotional-scheme) | name ile eşleşir, parenttype = 'Promotional Scheme' |
| `supplier` | [`tabSupplier`](08-satinalma.md#tabsupplier) | name ile eşleşir |

## tabSupplier Group Item

Promosyonun geçerli olduğu tedarikçi grupları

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
| `supplier_group` | varchar | 140 | Tedarikçi grubu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabPromotional Scheme`](#tabpromotional-scheme) | name ile eşleşir, parenttype = 'Promotional Scheme' |
| `supplier_group` | [`tabSupplier Group`](08-satinalma.md#tabsupplier-group) | name ile eşleşir |

## tabCoupon Code

Kupon kodları

> `name` değeri `coupon_name` alanından gelir.

> Sürüm 15 içinde olmayan alanlar: `from_external_ecomm_platform`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `coupon_name` | varchar | 140 | Kupon adı |
| `coupon_type` | varchar | 140 | Kupon türü (`Promotional` Promosyon, `Gift Card` Hediye kartı) |
| `customer` | varchar | 140 | Müşteri |
| `coupon_code` | varchar | 140 | Kupon kodu |
| `pricing_rule` | varchar | 140 | Fiyat kuralı |
| `valid_from` | date |  | Geçerlilik başlangıcı |
| `valid_upto` | date |  | Geçerli olduğu son tarih |
| `maximum_use` | int |  | En fazla kullanım |
| `used` | int |  | Kullanım sayısı |
| `description` | longtext |  | Kupon açıklaması |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `from_external_ecomm_platform` | tinyint |  | Dış e-ticaret platformundan geldi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | name ile eşleşir |
| `pricing_rule` | [`tabPricing Rule`](#tabpricing-rule) | name ile eşleşir |
| `amended_from` | [`tabCoupon Code`](#tabcoupon-code) | name ile eşleşir |

## tabShipping Rule

Kargo ücreti kuralları

> `name` değeri `label` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `label` | varchar | 140 | Kargo kuralı etiketi |
| `disabled` | tinyint |  | Devre dışı |
| `shipping_rule_type` | varchar | 140 | Kargo kuralı türü (`Selling` Satış, `Buying` Alış) |
| `company` | varchar | 140 | Şirket |
| `account` | varchar | 140 | Kargo hesabı |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `calculate_based_on` | varchar | 140 | Hesaplamada esas alınan (`Fixed` Sabit, `Net Total` Net toplam, `Net Weight` Net ağırlık) |
| `shipping_amount` | decimal | 21,9 | Kargo tutarı |
| `project` | varchar | 140 | Proje |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `name` | [`tabShipping Rule Condition`](#tabshipping-rule-condition) | parent ile eşleşir, parentfield = 'conditions' |
| `name` | [`tabShipping Rule Country`](#tabshipping-rule-country) | parent ile eşleşir, parentfield = 'countries' |

## tabShipping Rule Condition

Kargo ücretinin tutar veya ağırlık kademeleri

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
| `from_value` | decimal | 21,9 | Alt değer |
| `to_value` | decimal | 21,9 | Üst değer |
| `shipping_amount` | decimal | 21,9 | Kargo tutarı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabShipping Rule`](#tabshipping-rule) | name ile eşleşir, parenttype = 'Shipping Rule' |

## tabShipping Rule Country

Kargo kuralının geçerli olduğu ülkeler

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
| `country` | varchar | 140 | Ülke |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabShipping Rule`](#tabshipping-rule) | name ile eşleşir, parenttype = 'Shipping Rule' |
| `country` | [`tabCountry`](18-adres-iletisim.md#tabcountry) | name ile eşleşir |
