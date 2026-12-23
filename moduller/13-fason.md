# Fason Üretim Modülü

[← Ana sayfa](../README.md) · 13 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`tabSubcontracting BOM`](#tabsubcontracting-bom) | Fason ürün ile hizmet kaleminin eşleşmesi | 10 |
| [`tabSubcontracting Order`](#tabsubcontracting-order) | Fasoncuya verilen sipariş | 38 |
| [`tabSubcontracting Order Item`](#tabsubcontracting-order-item) | Fason siparişindeki mamuller | 36 |
| [`tabSubcontracting Order Service Item`](#tabsubcontracting-order-service-item) | Fason siparişindeki hizmet kalemleri | 17 |
| [`tabSubcontracting Order Supplied Item`](#tabsubcontracting-order-supplied-item) | Fasoncuya gönderilecek malzemeler | 20 |
| [`tabSubcontracting Receipt`](#tabsubcontracting-receipt) | Fasoncudan mal kabul | 49 |
| [`tabSubcontracting Receipt Item`](#tabsubcontracting-receipt-item) | Fasoncudan gelen mamuller | 55 |
| [`tabSubcontracting Receipt Supplied Item`](#tabsubcontracting-receipt-supplied-item) | Fason kabulünde tüketilen malzemeler | 26 |
| [`tabSubcontracting Inward Order`](#tabsubcontracting-inward-order) | Müşteri için yapılan fason işin siparişi | 20 |
| [`tabSubcontracting Inward Order Item`](#tabsubcontracting-inward-order-item) | Müşteri için üretilecek mamuller | 19 |
| [`tabSubcontracting Inward Order Received Item`](#tabsubcontracting-inward-order-received-item) | Müşteriden gelen malzemeler | 20 |
| [`tabSubcontracting Inward Order Secondary Item`](#tabsubcontracting-inward-order-secondary-item) | Müşteri işinden çıkan yan ürün ve hurdalar | 13 |
| [`tabSubcontracting Inward Order Service Item`](#tabsubcontracting-inward-order-service-item) | Müşteri işinin hizmet kalemleri | 14 |

## tabSubcontracting BOM

Fason ürün ile hizmet kaleminin eşleşmesi

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `is_active` | tinyint |  | Etkin mi? |
| `finished_good` | varchar | 140 | Mamul |
| `finished_good_qty` | decimal | 21,9 | Mamul miktarı |
| `finished_good_bom` | varchar | 140 | Mamulün ürün ağacı |
| `service_item` | varchar | 140 | Hizmet kalemi |
| `service_item_qty` | decimal | 21,9 | Hizmet kalemi miktarı |
| `service_item_uom` | varchar | 140 | Hizmet kalemi birimi |
| `conversion_factor` | decimal | 21,9 | Çevrim katsayısı |
| `finished_good_uom` | varchar | 140 | Mamul birimi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `finished_good` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `finished_good_bom` | [`tabBOM`](12-uretim.md#tabbom) | name ile eşleşir |
| `service_item` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `service_item_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `finished_good_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |

## tabSubcontracting Order

Fasoncuya verilen sipariş

> `name` numara serisinden gelir, örnek seri: `SC-ORD-.YYYY.-`

> Sürüm 15 içinde olmayan alanlar: `supplier_currency`, `conversion_rate`, `reserve_stock`, `production_plan`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `title` | varchar | 140 | Başlık |
| `naming_series` | varchar | 140 | Belge serisi |
| `purchase_order` | varchar | 140 | Fason satınalma siparişi |
| `supplier` | varchar | 140 | Fasoncu |
| `supplier_name` | varchar | 140 | Fasoncu adı |
| `supplier_warehouse` | varchar | 140 | Fasoncu deposu |
| `company` | varchar | 140 | Şirket |
| `transaction_date` | date |  | Tarih |
| `schedule_date` | date |  | İstenen tarih |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `supplier_address` | varchar | 140 | Fasoncu adresi |
| `address_display` | longtext |  | Fasoncu adresinin ayrıntısı |
| `contact_person` | varchar | 140 | Fasoncudaki ilgili kişi |
| `contact_display` | text |  | İlgili kişinin adı |
| `contact_mobile` | text |  | İlgili kişinin cep numarası |
| `contact_email` | text |  | İlgili kişinin e-postası |
| `shipping_address` | varchar | 140 | Şirket teslimat adresi |
| `shipping_address_display` | longtext |  | Teslimat adresinin ayrıntısı |
| `billing_address` | varchar | 140 | Şirket fatura adresi |
| `billing_address_display` | longtext |  | Fatura adresinin ayrıntısı |
| `set_warehouse` | varchar | 140 | Hedef depoyu toplu ata |
| `total_qty` | decimal | 21,9 | Toplam miktar |
| `total` | decimal | 21,9 | Toplam |
| `set_reserve_warehouse` | varchar | 140 | Rezerv deposunu toplu ata |
| `total_additional_costs` | decimal | 21,9 | Ek maliyetler toplamı |
| `status` | varchar | 140 | Durum (`Draft` Taslak, `Open` Açık, `Partially Received` Kısmen teslim alındı, `Completed` Tamamlandı, `Material Transferred` Malzeme aktarıldı, `Partial Material Transferred` Malzeme kısmen aktarıldı, `Cancelled` İptal edildi, `Closed` Kapatıldı) |
| `per_received` | decimal | 21,9 | Teslim alınan yüzde |
| `select_print_heading` | varchar | 140 | Baskı başlığı |
| `letter_head` | varchar | 140 | Antet |
| `distribute_additional_costs_based_on` | varchar | 140 | Ek maliyetlerin dağıtım esası (`Qty` Miktar, `Amount` Tutar) |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `project` | varchar | 140 | Proje |
| `supplier_currency` | varchar | 140 | Fasoncu para birimi |
| `conversion_rate` | decimal | 21,9 | Döviz kuru |
| `reserve_stock` | tinyint |  | Stoku rezerve et |
| `production_plan` | varchar | 140 | Üretim planı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `purchase_order` | [`tabPurchase Order`](08-satinalma.md#tabpurchase-order) | name ile eşleşir |
| `supplier` | [`tabSupplier`](08-satinalma.md#tabsupplier) | name ile eşleşir |
| `supplier_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `amended_from` | [`tabSubcontracting Order`](#tabsubcontracting-order) | name ile eşleşir |
| `supplier_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | name ile eşleşir |
| `shipping_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `billing_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `set_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `set_reserve_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `letter_head` | [`tabLetter Head`](18-adres-iletisim.md#tabletter-head) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `supplier_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `name` | [`tabSubcontracting Order Item`](#tabsubcontracting-order-item) | parent ile eşleşir, parentfield = 'items' |
| `name` | [`tabSubcontracting Order Service Item`](#tabsubcontracting-order-service-item) | parent ile eşleşir, parentfield = 'service_items' |
| `name` | [`tabSubcontracting Order Supplied Item`](#tabsubcontracting-order-supplied-item) | parent ile eşleşir, parentfield = 'supplied_items' |
| `name` | [`tabLanded Cost Taxes and Charges`](10-stok-hareket.md#tablanded-cost-taxes-and-charges) | parent ile eşleşir, parentfield = 'additional_costs' |

## tabSubcontracting Order Item

Fason siparişindeki mamuller

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

> `name` rastgele üretilir, anlam taşımaz.

> Sürüm 15 içinde olmayan alanlar: `production_plan_sub_assembly_item`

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
| `schedule_date` | date |  | İstenen tarih |
| `expected_delivery_date` | date |  | Beklenen teslim tarihi |
| `description` | longtext |  | Açıklama |
| `image` | text |  | Resim |
| `qty` | decimal | 21,9 | Toplam miktar değeri |
| `stock_uom` | varchar | 140 | Stok birimi |
| `conversion_factor` | decimal | 21,9 | Çevrim katsayısı |
| `rate` | decimal | 21,9 | Birim fiyat |
| `amount` | decimal | 21,9 | Tutar |
| `warehouse` | varchar | 140 | Depo |
| `expense_account` | varchar | 140 | Gider hesabı |
| `manufacturer` | varchar | 140 | Üretici |
| `manufacturer_part_no` | varchar | 140 | Üretici parça numarası |
| `bom` | varchar | 140 | Ürün ağacı (BOM) |
| `include_exploded_items` | tinyint |  | Alt malzemeleri açarak dahil et |
| `service_cost_per_qty` | decimal | 21,9 | Birim başına hizmet maliyeti |
| `additional_cost_per_qty` | decimal | 21,9 | Birim başına ek maliyet |
| `rm_cost_per_qty` | decimal | 21,9 | Birim başına hammadde maliyeti |
| `page_break` | tinyint |  | Sayfa sonu |
| `received_qty` | decimal | 21,9 | Teslim alınan miktar |
| `returned_qty` | decimal | 21,9 | İade edilen miktar |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `project` | varchar | 140 | Proje |
| `material_request` | varchar | 140 | Malzeme talebi |
| `material_request_item` | varchar | 140 | Malzeme talebi satırı |
| `purchase_order_item` | varchar | 140 | Satınalma siparişi satırı |
| `job_card` | varchar | 140 | İş kartı |
| `subcontracting_conversion_factor` | decimal | 21,9 | Fason çevrim katsayısı |
| `production_plan_sub_assembly_item` | varchar | 140 | Üretim planının yarı mamul satırı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabSubcontracting Order`](#tabsubcontracting-order) | name ile eşleşir, parenttype = 'Subcontracting Order' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `manufacturer` | [`tabManufacturer`](09-stok-tanim.md#tabmanufacturer) | name ile eşleşir |
| `bom` | [`tabBOM`](12-uretim.md#tabbom) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `material_request` | [`tabMaterial Request`](10-stok-hareket.md#tabmaterial-request) | name ile eşleşir |
| `job_card` | [`tabJob Card`](12-uretim.md#tabjob-card) | name ile eşleşir |

## tabSubcontracting Order Service Item

Fason siparişindeki hizmet kalemleri

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

> `name` rastgele üretilir, anlam taşımaz.

> Sürüm 15 içinde olmayan alanlar: `base_rate`, `base_amount`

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
| `qty` | decimal | 21,9 | Toplam miktar değeri |
| `rate` | decimal | 21,9 | Birim fiyat |
| `amount` | decimal | 21,9 | Tutar |
| `base_rate` | decimal | 21,9 | Birim fiyat (şirket para birimi) |
| `base_amount` | decimal | 21,9 | Tutar (şirket para birimi) |
| `fg_item` | varchar | 140 | Mamul stoku |
| `fg_item_qty` | decimal | 21,9 | Mamul stok miktarı |
| `purchase_order_item` | varchar | 140 | Satınalma siparişi satırı |
| `material_request` | varchar | 140 | Malzeme talebi |
| `material_request_item` | varchar | 140 | Malzeme talebi satırı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabSubcontracting Order`](#tabsubcontracting-order) | name ile eşleşir, parenttype = 'Subcontracting Order' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `fg_item` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `material_request` | [`tabMaterial Request`](10-stok-hareket.md#tabmaterial-request) | name ile eşleşir |

## tabSubcontracting Order Supplied Item

Fasoncuya gönderilecek malzemeler

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

> Sürüm 15 içinde olmayan alanlar: `stock_reserved_qty`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `parent` | varchar | 140 | Bağlı olduğu kaydın adı |
| `parenttype` | varchar | 140 | Bağlı olduğu belge türü |
| `parentfield` | varchar | 140 | Üst belgedeki satır alanının adı |
| `idx` | int |  | Satır sırası |
| `main_item_code` | varchar | 140 | Stok kodu |
| `rm_item_code` | varchar | 140 | Hammadde stok kodu |
| `stock_uom` | varchar | 140 | Stok birimi |
| `conversion_factor` | decimal | 21,9 | Çevrim katsayısı |
| `reserve_warehouse` | varchar | 140 | Rezerv deposu |
| `bom_detail_no` | varchar | 140 | Ürün ağacı satır numarası |
| `reference_name` | varchar | 140 | Referans kaydın adı |
| `rate` | decimal | 21,9 | Birim fiyat |
| `amount` | decimal | 21,9 | Tutar |
| `required_qty` | decimal | 21,9 | Gereken miktar |
| `supplied_qty` | decimal | 21,9 | Verilen miktar |
| `consumed_qty` | decimal | 21,9 | Tüketilen miktar |
| `returned_qty` | decimal | 21,9 | İade edilen miktar |
| `total_supplied_qty` | decimal | 21,9 | Verilen toplam miktar |
| `stock_reserved_qty` | decimal | 21,9 | Rezerve miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabSubcontracting Order`](#tabsubcontracting-order) | name ile eşleşir, parenttype = 'Subcontracting Order' |
| `main_item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `rm_item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `reserve_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |

## tabSubcontracting Receipt

Fasoncudan mal kabul

> `name` numara serisinden gelir, örnek seri: `MAT-SCR-.YYYY.-`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `title` | varchar | 140 | Başlık |
| `naming_series` | varchar | 140 | Belge serisi |
| `supplier` | varchar | 140 | Fasoncu |
| `supplier_name` | varchar | 140 | Fasoncu adı |
| `posting_date` | date |  | Tarih |
| `posting_time` | time | 6 | Kayıt saati |
| `company` | varchar | 140 | Şirket |
| `supplier_address` | varchar | 140 | Seçilen fasoncu adresi |
| `contact_person` | varchar | 140 | İlgili kişi (görünen ad) |
| `address_display` | longtext |  | Adres |
| `contact_display` | text |  | İlgili kişi |
| `contact_mobile` | text |  | Cep numarası |
| `contact_email` | text |  | İlgili kişinin e-postası |
| `shipping_address` | varchar | 140 | Seçilen teslimat adresi |
| `shipping_address_display` | longtext |  | Teslimat adresi bilgisi |
| `set_warehouse` | varchar | 140 | Kabul deposu |
| `rejected_warehouse` | varchar | 140 | Ret deposu |
| `supplier_warehouse` | varchar | 140 | Fasoncu deposu |
| `total_qty` | decimal | 21,9 | Toplam miktar |
| `total` | decimal | 21,9 | Toplam |
| `in_words` | varchar | 240 | Yazıyla |
| `bill_no` | varchar | 140 | Fatura numarası |
| `bill_date` | date |  | Fatura tarihi |
| `status` | varchar | 140 | Durum (`Draft` Taslak, `Completed` Tamamlandı, `Return` İade, `Return Issued` İade kesildi, `Cancelled` İptal edildi, `Closed` Kapatıldı) |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `range` | varchar | 140 | Aralık |
| `auto_repeat` | varchar | 140 | Otomatik tekrar kaydı |
| `letter_head` | varchar | 140 | Antet |
| `select_print_heading` | varchar | 140 | Baskı başlığı |
| `language` | varchar | 140 | Baskı dili |
| `instructions` | text |  | Yönergeler |
| `remarks` | text |  | Açıklamalar |
| `transporter_name` | varchar | 140 | Nakliyeci adı |
| `lr_no` | varchar | 140 | Taşıt plakası |
| `lr_date` | date |  | Taşıt tarihi |
| `billing_address` | varchar | 140 | Seçilen fatura adresi |
| `billing_address_display` | longtext |  | Fatura adresi |
| `represents_company` | varchar | 140 | Temsil ettiği şirket |
| `is_return` | tinyint |  | İade mi? |
| `return_against` | varchar | 140 | İade edilen fason kabulü |
| `per_returned` | decimal | 21,9 | İade edilen yüzde |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `project` | varchar | 140 | Proje |
| `distribute_additional_costs_based_on` | varchar | 140 | Ek maliyetlerin dağıtım esası (`Qty` Miktar, `Amount` Tutar) |
| `total_additional_costs` | decimal | 21,9 | Ek maliyetler toplamı |
| `set_posting_time` | tinyint |  | Kayıt tarihini ve saatini elle gir |
| `supplier_delivery_note` | varchar | 140 | Fasoncunun irsaliyesi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `supplier` | [`tabSupplier`](08-satinalma.md#tabsupplier) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `supplier_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | name ile eşleşir |
| `shipping_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `set_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `rejected_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `supplier_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `amended_from` | [`tabSubcontracting Receipt`](#tabsubcontracting-receipt) | name ile eşleşir |
| `auto_repeat` | [`tabAuto Repeat`](19-sistem.md#tabauto-repeat) | name ile eşleşir |
| `letter_head` | [`tabLetter Head`](18-adres-iletisim.md#tabletter-head) | name ile eşleşir |
| `billing_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `represents_company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `return_against` | [`tabSubcontracting Receipt`](#tabsubcontracting-receipt) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `name` | [`tabSubcontracting Receipt Item`](#tabsubcontracting-receipt-item) | parent ile eşleşir, parentfield = 'items' |
| `name` | [`tabSubcontracting Receipt Supplied Item`](#tabsubcontracting-receipt-supplied-item) | parent ile eşleşir, parentfield = 'supplied_items' |
| `name` | [`tabLanded Cost Taxes and Charges`](10-stok-hareket.md#tablanded-cost-taxes-and-charges) | parent ile eşleşir, parentfield = 'additional_costs' |

## tabSubcontracting Receipt Item

Fasoncudan gelen mamuller

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

> `name` rastgele üretilir, anlam taşımaz.

> Sürüm 15 içinde olmayan alanlar: `job_card`, `landed_cost_voucher_amount`, `secondary_item_type`, `secondary_items_cost_per_qty`, `valuation_type`, `bom_secondary_item`, `process_loss_qty`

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
| `image` | text |  | Resim |
| `received_qty` | decimal | 21,9 | Ürün ağacına göre miktar |
| `qty` | decimal | 21,9 | Kabul edilen miktar |
| `rejected_qty` | decimal | 21,9 | Reddedilen miktar |
| `stock_uom` | varchar | 140 | Stok birimi |
| `conversion_factor` | decimal | 21,9 | Çevrim katsayısı |
| `rate` | decimal | 21,9 | Birim fiyat |
| `amount` | decimal | 21,9 | Tutar |
| `rm_cost_per_qty` | decimal | 21,9 | Birim başına hammadde maliyeti |
| `service_cost_per_qty` | decimal | 21,9 | Birim başına hizmet maliyeti |
| `additional_cost_per_qty` | decimal | 21,9 | Birim başına ek maliyet |
| `warehouse` | varchar | 140 | Kabul deposu |
| `rejected_warehouse` | varchar | 140 | Ret deposu |
| `return_qty_from_rejected_warehouse` | tinyint |  | Ret deposundan iade edilen miktar |
| `quality_inspection` | varchar | 140 | Kalite muayenesi |
| `subcontracting_order` | varchar | 140 | Fason siparişi |
| `schedule_date` | date |  | İstenen tarih |
| `serial_no` | text |  | Seri numarası |
| `batch_no` | varchar | 140 | Parti numarası |
| `rejected_serial_no` | text |  | Reddedilen seri numaraları |
| `subcontracting_order_item` | varchar | 140 | Fason siparişi satırı |
| `bom` | varchar | 140 | Ürün ağacı (BOM) |
| `brand` | varchar | 140 | Marka |
| `rm_supp_cost` | decimal | 21,9 | Verilen hammaddenin maliyeti |
| `expense_account` | varchar | 140 | Gider hesabı |
| `manufacturer` | varchar | 140 | Üretici |
| `manufacturer_part_no` | varchar | 140 | Üretici parça numarası |
| `subcontracting_receipt_item` | varchar | 140 | Fason kabulü satırı |
| `project` | varchar | 140 | Proje |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `page_break` | tinyint |  | Sayfa sonu |
| `returned_qty` | decimal | 21,9 | İade edilen miktar |
| `serial_and_batch_bundle` | varchar | 140 | Seri ve parti paketi |
| `rejected_serial_and_batch_bundle` | varchar | 140 | Reddedilen seri ve parti paketi |
| `reference_name` | varchar | 140 | Referans kaydın adı |
| `purchase_order_item` | varchar | 140 | Satınalma siparişi satırı |
| `purchase_order` | varchar | 140 | Satınalma siparişi |
| `include_exploded_items` | tinyint |  | Alt malzemeleri açarak dahil et |
| `use_serial_batch_fields` | tinyint |  | Seri ve parti alanlarını kullan |
| `job_card` | varchar | 140 | İş kartı |
| `landed_cost_voucher_amount` | decimal | 21,9 | Ek alış maliyeti tutarı |
| `service_expense_account` | varchar | 140 | Hizmet gideri hesabı |
| `secondary_item_type` | varchar | 140 | Tür (`Co-Product` Ortak ürün, `By-Product` Yan ürün, `Scrap` Hurda, `Additional Finished Good` Ek mamul) |
| `secondary_items_cost_per_qty` | decimal | 21,9 | Birim başına ikincil ürün maliyeti |
| `valuation_type` | varchar | 140 | Değerleme türü (`Valuation Rate` Değerleme fiyatı, `% of Component Cost` Bileşen maliyetinin yüzdesi, `Manual` Elle) |
| `bom_secondary_item` | varchar | 140 | Ürün ağacının ikincil ürünü |
| `process_loss_qty` | decimal | 21,9 | Proses fire miktarı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabSubcontracting Receipt`](#tabsubcontracting-receipt) | name ile eşleşir, parenttype = 'Subcontracting Receipt' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `rejected_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `quality_inspection` | [`tabQuality Inspection`](11-kalite.md#tabquality-inspection) | name ile eşleşir |
| `subcontracting_order` | [`tabSubcontracting Order`](#tabsubcontracting-order) | name ile eşleşir |
| `batch_no` | [`tabBatch`](10-stok-hareket.md#tabbatch) | name ile eşleşir |
| `bom` | [`tabBOM`](12-uretim.md#tabbom) | name ile eşleşir |
| `brand` | [`tabBrand`](09-stok-tanim.md#tabbrand) | name ile eşleşir |
| `expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `manufacturer` | [`tabManufacturer`](09-stok-tanim.md#tabmanufacturer) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `serial_and_batch_bundle` | [`tabSerial and Batch Bundle`](10-stok-hareket.md#tabserial-and-batch-bundle) | name ile eşleşir |
| `rejected_serial_and_batch_bundle` | [`tabSerial and Batch Bundle`](10-stok-hareket.md#tabserial-and-batch-bundle) | name ile eşleşir |
| `purchase_order` | [`tabPurchase Order`](08-satinalma.md#tabpurchase-order) | name ile eşleşir |
| `job_card` | [`tabJob Card`](12-uretim.md#tabjob-card) | name ile eşleşir |
| `service_expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |

## tabSubcontracting Receipt Supplied Item

Fason kabulünde tüketilen malzemeler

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
| `main_item_code` | varchar | 140 | Stok kodu |
| `rm_item_code` | varchar | 140 | Hammadde stok kodu |
| `description` | longtext |  | Açıklama |
| `batch_no` | varchar | 140 | Parti numarası |
| `serial_no` | text |  | Seri numarası |
| `required_qty` | decimal | 21,9 | Gereken miktar |
| `consumed_qty` | decimal | 21,9 | Tüketilen miktar |
| `stock_uom` | varchar | 140 | Stok birimi |
| `rate` | decimal | 21,9 | Birim fiyat |
| `amount` | decimal | 21,9 | Tutar |
| `conversion_factor` | decimal | 21,9 | Çevrim katsayısı |
| `current_stock` | decimal | 21,9 | Güncel stok |
| `reference_name` | varchar | 140 | Referans kaydın adı |
| `bom_detail_no` | varchar | 140 | Ürün ağacı satır numarası |
| `item_name` | varchar | 140 | Stok adı |
| `subcontracting_order` | varchar | 140 | Fason siparişi |
| `available_qty_for_consumption` | decimal | 21,9 | Tüketilebilecek miktar |
| `serial_and_batch_bundle` | varchar | 140 | Seri veya parti paketi |
| `use_serial_batch_fields` | tinyint |  | Seri ve parti alanlarını kullan |
| `expense_account` | varchar | 140 | Gider hesabı |
| `cost_center` | varchar | 140 | Masraf merkezi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabSubcontracting Receipt`](#tabsubcontracting-receipt) | name ile eşleşir, parenttype = 'Subcontracting Receipt' |
| `main_item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `rm_item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `batch_no` | [`tabBatch`](10-stok-hareket.md#tabbatch) | name ile eşleşir |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `subcontracting_order` | [`tabSubcontracting Order`](#tabsubcontracting-order) | name ile eşleşir |
| `serial_and_batch_bundle` | [`tabSerial and Batch Bundle`](10-stok-hareket.md#tabserial-and-batch-bundle) | name ile eşleşir |
| `expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |

## tabSubcontracting Inward Order

Müşteri için yapılan fason işin siparişi

> `name` numara serisinden gelir, örnek seri: `SCI-ORD-.YYYY.-`

> Sürüm 15 içinde yok, 16 ile geldi.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `title` | varchar | 140 | Başlık |
| `naming_series` | varchar | 140 | Belge serisi |
| `sales_order` | varchar | 140 | Fason satış siparişi |
| `customer` | varchar | 140 | Müşteri |
| `customer_name` | varchar | 140 | Müşteri adı |
| `company` | varchar | 140 | Şirket |
| `transaction_date` | date |  | Tarih |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `status` | varchar | 140 | Durum (`Draft` Taslak, `Open` Açık, `Ongoing` Sürüyor, `Produced` Üretildi, `Delivered` Teslim edildi, `Returned` İade edildi, `Cancelled` İptal edildi, `Closed` Kapatıldı) |
| `per_delivered` | decimal | 21,9 | Teslim edilen yüzde |
| `per_produced` | decimal | 21,9 | Üretilen yüzde |
| `per_process_loss` | decimal | 21,9 | Proses fire yüzdesi |
| `set_delivery_warehouse` | varchar | 140 | Teslimat deposunu toplu ata |
| `customer_warehouse` | varchar | 140 | Müşteri deposu |
| `per_returned` | decimal | 21,9 | İade edilen yüzde |
| `per_raw_material_returned` | decimal | 21,9 | İade edilen hammadde yüzdesi |
| `per_raw_material_received` | decimal | 21,9 | Teslim alınan hammadde yüzdesi |
| `currency` | varchar | 140 | Müşterinin para birimi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `sales_order` | [`tabSales Order`](06-satis.md#tabsales-order) | name ile eşleşir |
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `amended_from` | [`tabSubcontracting Inward Order`](#tabsubcontracting-inward-order) | name ile eşleşir |
| `set_delivery_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `customer_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `name` | [`tabSubcontracting Inward Order Item`](#tabsubcontracting-inward-order-item) | parent ile eşleşir, parentfield = 'items' |
| `name` | [`tabSubcontracting Inward Order Service Item`](#tabsubcontracting-inward-order-service-item) | parent ile eşleşir, parentfield = 'service_items' |
| `name` | [`tabSubcontracting Inward Order Received Item`](#tabsubcontracting-inward-order-received-item) | parent ile eşleşir, parentfield = 'received_items' |
| `name` | [`tabSubcontracting Inward Order Secondary Item`](#tabsubcontracting-inward-order-secondary-item) | parent ile eşleşir, parentfield = 'secondary_items' |

## tabSubcontracting Inward Order Item

Müşteri için üretilecek mamuller

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

> `name` rastgele üretilir, anlam taşımaz.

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
| `qty` | decimal | 21,9 | Toplam miktar değeri |
| `stock_uom` | varchar | 140 | Stok birimi |
| `conversion_factor` | decimal | 21,9 | Çevrim katsayısı |
| `bom` | varchar | 140 | Ürün ağacı (BOM) |
| `include_exploded_items` | tinyint |  | Alt malzemeleri açarak dahil et |
| `delivered_qty` | decimal | 21,9 | Teslim edilen miktar |
| `returned_qty` | decimal | 21,9 | İade edilen miktar |
| `sales_order_item` | varchar | 140 | Satış siparişi satırı |
| `subcontracting_conversion_factor` | decimal | 21,9 | Fason çevrim katsayısı |
| `produced_qty` | decimal | 21,9 | Üretilen adet |
| `process_loss_qty` | decimal | 21,9 | Proses fire miktarı |
| `delivery_warehouse` | varchar | 140 | Teslimat deposu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabSubcontracting Inward Order`](#tabsubcontracting-inward-order) | name ile eşleşir, parenttype = 'Subcontracting Inward Order' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `bom` | [`tabBOM`](12-uretim.md#tabbom) | name ile eşleşir |
| `delivery_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |

## tabSubcontracting Inward Order Received Item

Müşteriden gelen malzemeler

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
| `main_item_code` | varchar | 140 | Stok kodu |
| `rm_item_code` | varchar | 140 | Hammadde stok kodu |
| `stock_uom` | varchar | 140 | Stok birimi |
| `bom_detail_no` | varchar | 140 | Ürün ağacı satır numarası |
| `reference_name` | varchar | 140 | Referans kaydın adı |
| `required_qty` | decimal | 21,9 | Gereken miktar |
| `received_qty` | decimal | 21,9 | Teslim alınan miktar |
| `consumed_qty` | decimal | 21,9 | Tüketilen miktar |
| `returned_qty` | decimal | 21,9 | İade edilen miktar |
| `work_order_qty` | decimal | 21,9 | İş emri miktarı |
| `is_customer_provided_item` | tinyint |  | Müşteri mi veriyor? |
| `warehouse` | varchar | 140 | Depo |
| `billed_qty` | decimal | 21,9 | Faturalanan miktar |
| `is_additional_item` | tinyint |  | Ek malzeme mi? |
| `rate` | decimal | 21,9 | Birim fiyat |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabSubcontracting Inward Order`](#tabsubcontracting-inward-order) | name ile eşleşir, parenttype = 'Subcontracting Inward Order' |
| `main_item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `rm_item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |

## tabSubcontracting Inward Order Secondary Item

Müşteri işinden çıkan yan ürün ve hurdalar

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
| `stock_uom` | varchar | 140 | Stok birimi |
| `reference_name` | varchar | 140 | Referans kaydın adı |
| `produced_qty` | decimal | 21,9 | Üretilen adet |
| `delivered_qty` | decimal | 21,9 | Teslim edilen miktar |
| `fg_item_code` | varchar | 140 | Mamul stok kodu |
| `warehouse` | varchar | 140 | Depo |
| `secondary_item_type` | varchar | 140 | Tür (`Co-Product` Ortak ürün, `By-Product` Yan ürün, `Scrap` Hurda, `Additional Finished Good` Ek mamul) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabSubcontracting Inward Order`](#tabsubcontracting-inward-order) | name ile eşleşir, parenttype = 'Subcontracting Inward Order' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `fg_item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |

## tabSubcontracting Inward Order Service Item

Müşteri işinin hizmet kalemleri

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

> `name` rastgele üretilir, anlam taşımaz.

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
| `qty` | decimal | 21,9 | Toplam miktar değeri |
| `rate` | decimal | 21,9 | Birim fiyat |
| `amount` | decimal | 21,9 | Tutar |
| `fg_item` | varchar | 140 | Mamul stoku |
| `fg_item_qty` | decimal | 21,9 | Mamul stok miktarı |
| `sales_order_item` | varchar | 140 | Satış siparişi satırı |
| `uom` | varchar | 140 | Birim |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabSubcontracting Inward Order`](#tabsubcontracting-inward-order) | name ile eşleşir, parenttype = 'Subcontracting Inward Order' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `fg_item` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
