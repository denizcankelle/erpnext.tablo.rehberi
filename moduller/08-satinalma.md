# Satınalma Modülü

[← Ana sayfa](../README.md) · 20 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`tabSupplier`](#tabsupplier) | Tedarikçiler | 40 |
| [`tabSupplier Group`](#tabsupplier-group) | Tedarikçi grupları | 8 |
| [`tabCustomer Number At Supplier`](#tabcustomer-number-at-supplier) | Tedarikçinin bize verdiği müşteri numaraları | 7 |
| [`tabRequest for Quotation`](#tabrequest-for-quotation) | Tedarikçiden teklif isteği | 29 |
| [`tabRequest for Quotation Item`](#tabrequest-for-quotation-item) | Teklif isteğinin stok satırları | 24 |
| [`tabRequest for Quotation Supplier`](#tabrequest-for-quotation-supplier) | Teklif istenen tedarikçiler | 12 |
| [`tabSupplier Quotation`](#tabsupplier-quotation) | Tedarikçi teklifi belgesi | 71 |
| [`tabSupplier Quotation Item`](#tabsupplier-quotation-item) | Tedarikçi teklifinin stok satırları | 56 |
| [`tabPurchase Order`](#tabpurchase-order) | Satınalma siparişi belgesi | 101 |
| [`tabPurchase Order Item`](#tabpurchase-order-item) | Satınalma siparişinin stok satırları | 82 |
| [`tabPurchase Receipt Item Supplied`](#tabpurchase-receipt-item-supplied) | Fason alımda tüketilen malzemeler (eski yapı) | 21 |
| [`tabSupplier Scorecard`](#tabsupplier-scorecard) | Tedarikçi puan kartı | 14 |
| [`tabSupplier Scorecard Period`](#tabsupplier-scorecard-period) | Tedarikçinin dönemlik değerlendirmesi | 9 |
| [`tabSupplier Scorecard Criteria`](#tabsupplier-scorecard-criteria) | Tedarikçi değerlendirme ölçütleri | 5 |
| [`tabSupplier Scorecard Scoring Criteria`](#tabsupplier-scorecard-scoring-criteria) | Puan kartındaki ölçütler ve puanları | 10 |
| [`tabSupplier Scorecard Variable`](#tabsupplier-scorecard-variable) | Değerlendirme formüllerinde kullanılan değişkenler | 6 |
| [`tabSupplier Scorecard Scoring Variable`](#tabsupplier-scorecard-scoring-variable) | Dönem değerlendirmesindeki değişken değerleri | 10 |
| [`tabSupplier Scorecard Standing`](#tabsupplier-scorecard-standing) | Tedarikçi dereceleri | 12 |
| [`tabSupplier Scorecard Scoring Standing`](#tabsupplier-scorecard-scoring-standing) | Puan kartındaki derece aralıkları | 16 |
| [`tabPurchase Order Item Supplied`](#tabpurchase-order-item-supplied) | Fason siparişinde verilecek malzemeler (eski yapı) | 19 |

## tabSupplier

Tedarikçiler

> `name` numara serisinden gelir, örnek seri: `SUP-.YYYY.-`

> Sürüm 15 içinde olmayan alanlar: `alias`, `restrict_to_companies`, `tax_withholding_group`, `gender`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `naming_series` | varchar | 140 | Belge serisi |
| `supplier_name` | varchar | 140 | Tedarikçi adı |
| `alias` | varchar | 140 | Takma ad |
| `country` | varchar | 140 | Ülke |
| `default_bank_account` | varchar | 140 | Şirket banka hesabı |
| `tax_id` | varchar | 140 | Vergi numarası |
| `tax_category` | varchar | 140 | Vergi kategorisi |
| `tax_withholding_category` | varchar | 140 | Stopaj kategorisi |
| `is_transporter` | tinyint |  | Nakliyeci mi? |
| `is_internal_supplier` | tinyint |  | Grup içi tedarikçi mi? |
| `represents_company` | varchar | 140 | Temsil ettiği şirket |
| `image` | text |  | Resim |
| `supplier_group` | varchar | 140 | Tedarikçi grubu |
| `supplier_type` | varchar | 140 | Tedarikçi türü (`Company` Şirket, `Individual` Şahıs, `Partnership` Ortaklık) |
| `language` | varchar | 140 | Baskı dili |
| `disabled` | tinyint |  | Devre dışı |
| `warn_rfqs` | tinyint |  | Teklif isteğinde uyar |
| `warn_pos` | tinyint |  | Satınalma siparişinde uyar |
| `prevent_rfqs` | tinyint |  | Teklif isteğini engelle |
| `prevent_pos` | tinyint |  | Satınalma siparişini engelle |
| `default_currency` | varchar | 140 | Fatura para birimi |
| `default_price_list` | varchar | 140 | Fiyat listesi |
| `payment_terms` | varchar | 140 | Ödeme koşulu şablonu |
| `on_hold` | tinyint |  | Tedarikçiyi engelle |
| `hold_type` | varchar | 140 | Bekletme türü (`All` Tümü, `Invoices` Faturalar, `Payments` Ödemeler) |
| `release_date` | date |  | Serbest bırakma tarihi |
| `website` | varchar | 140 | Web sitesi |
| `supplier_details` | text |  | Tedarikçi ayrıntıları |
| `is_frozen` | tinyint |  | Dondurulmuş mu? |
| `allow_purchase_invoice_creation_without_purchase_order` | tinyint |  | Siparişsiz alış faturasına izin ver |
| `allow_purchase_invoice_creation_without_purchase_receipt` | tinyint |  | Alış irsaliyesi olmadan alış faturasına izin ver |
| `supplier_primary_contact` | varchar | 140 | Ana ilgili kişi |
| `mobile_no` | varchar | 140 | Cep numarası |
| `email_id` | varchar | 140 | E-posta kimliği |
| `primary_address` | longtext |  | Ana adresin önizlemesi |
| `supplier_primary_address` | varchar | 140 | Ana adres |
| `restrict_to_companies` | tinyint |  | Şirketlerle sınırla |
| `tax_withholding_group` | varchar | 140 | Stopaj grubu |
| `gender` | varchar | 140 | Cinsiyet |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `country` | [`tabCountry`](18-adres-iletisim.md#tabcountry) | name ile eşleşir |
| `default_bank_account` | [`tabBank Account`](03-odeme-banka.md#tabbank-account) | name ile eşleşir |
| `tax_category` | [`tabTax Category`](02-fatura-vergi.md#tabtax-category) | name ile eşleşir |
| `tax_withholding_category` | [`tabTax Withholding Category`](02-fatura-vergi.md#tabtax-withholding-category) | name ile eşleşir |
| `represents_company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `supplier_group` | [`tabSupplier Group`](#tabsupplier-group) | name ile eşleşir |
| `language` | [`tabLanguage`](18-adres-iletisim.md#tablanguage) | name ile eşleşir |
| `default_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `default_price_list` | [`tabPrice List`](05-fiyat-iskonto.md#tabprice-list) | name ile eşleşir |
| `payment_terms` | [`tabPayment Terms Template`](03-odeme-banka.md#tabpayment-terms-template) | name ile eşleşir |
| `supplier_primary_contact` | [`tabContact`](18-adres-iletisim.md#tabcontact) | name ile eşleşir |
| `supplier_primary_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `tax_withholding_group` | [`tabTax Withholding Group`](02-fatura-vergi.md#tabtax-withholding-group) | name ile eşleşir |
| `gender` | [`tabGender`](18-adres-iletisim.md#tabgender) | name ile eşleşir |
| `name` | [`tabAllowed To Transact With`](06-satis.md#taballowed-to-transact-with) | parent ile eşleşir, parentfield = 'companies' |
| `name` | [`tabParty Account`](03-odeme-banka.md#tabparty-account) | parent ile eşleşir, parentfield = 'accounts' |
| `name` | [`tabCompany Restriction`](09-stok-tanim.md#tabcompany-restriction) | parent ile eşleşir, parentfield = 'allowed_companies' |
| `name` | [`tabCustomer Number At Supplier`](#tabcustomer-number-at-supplier) | parent ile eşleşir, parentfield = 'customer_numbers' |

## tabSupplier Group

Tedarikçi grupları

> `name` değeri `supplier_group_name` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `supplier_group_name` | varchar | 140 | Tedarikçi grubu adı |
| `parent_supplier_group` | varchar | 140 | Üst tedarikçi grubu |
| `is_group` | tinyint |  | Üst (grup) kayıt mı? |
| `payment_terms` | varchar | 140 | Varsayılan ödeme koşulu şablonu |
| `lft` | int |  | Ağaçtaki sol sıra değeri |
| `rgt` | int |  | Ağaçtaki sağ sıra değeri |
| `old_parent` | varchar | 140 | Önceki üst kayıt |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent_supplier_group` | [`tabSupplier Group`](#tabsupplier-group) | name ile eşleşir |
| `payment_terms` | [`tabPayment Terms Template`](03-odeme-banka.md#tabpayment-terms-template) | name ile eşleşir |
| `old_parent` | [`tabSupplier Group`](#tabsupplier-group) | name ile eşleşir |
| `name` | [`tabParty Account`](03-odeme-banka.md#tabparty-account) | parent ile eşleşir, parentfield = 'accounts' |

## tabCustomer Number At Supplier

Tedarikçinin bize verdiği müşteri numaraları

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
| `customer_number` | varchar | 140 | Müşteri numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabSupplier`](#tabsupplier) | name ile eşleşir, parenttype = 'Supplier' |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |

## tabRequest for Quotation

Tedarikçiden teklif isteği

> `name` numara serisinden gelir, örnek seri: `PUR-RFQ-.YYYY.-`

> Sürüm 15 içinde olmayan alanlar: `shipping_address`, `shipping_address_display`, `title`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `naming_series` | varchar | 140 | Belge serisi |
| `company` | varchar | 140 | Şirket |
| `vendor` | varchar | 140 | Tedarikçi |
| `transaction_date` | date |  | Tarih |
| `email_template` | varchar | 140 | E-posta şablonu |
| `message_for_supplier` | longtext |  | Tedarikçiye mesaj |
| `tc_name` | varchar | 140 | Koşullar |
| `terms` | longtext |  | Şartlar ve koşullar |
| `select_print_heading` | varchar | 140 | Baskı başlığı |
| `letter_head` | varchar | 140 | Antet |
| `opportunity` | varchar | 140 | Satış fırsatı |
| `status` | varchar | 140 | Durum (`Draft` Taslak, `Submitted` Onaylandı, `Cancelled` İptal edildi) |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `schedule_date` | date |  | Gereken tarih |
| `incoterm` | varchar | 140 | Teslim şekli (Incoterm) |
| `named_place` | varchar | 140 | Teslim yeri |
| `send_attached_files` | tinyint |  | Ek dosyaları gönder |
| `send_document_print` | tinyint |  | Belgenin baskısını gönder |
| `billing_address` | varchar | 140 | Şirket fatura adresi |
| `billing_address_display` | longtext |  | Fatura adresinin ayrıntısı |
| `has_unit_price_items` | tinyint |  | Yalnızca birim fiyatlı satır var |
| `subject` | varchar | 140 | Konu |
| `mfs_html` | longtext |  | Tedarikçiye mesaj |
| `use_html` | tinyint |  | HTML kullan |
| `shipping_address` | varchar | 140 | Şirket teslimat adresi |
| `shipping_address_display` | longtext |  | Teslimat adresinin ayrıntısı |
| `title` | varchar | 140 | Başlık |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `vendor` | [`tabSupplier`](#tabsupplier) | name ile eşleşir |
| `email_template` | [`tabEmail Template`](18-adres-iletisim.md#tabemail-template) | name ile eşleşir |
| `tc_name` | [`tabTerms and Conditions`](06-satis.md#tabterms-and-conditions) | name ile eşleşir |
| `letter_head` | [`tabLetter Head`](18-adres-iletisim.md#tabletter-head) | name ile eşleşir |
| `opportunity` | [`tabOpportunity`](07-crm.md#tabopportunity) | name ile eşleşir |
| `amended_from` | [`tabRequest for Quotation`](#tabrequest-for-quotation) | name ile eşleşir |
| `incoterm` | [`tabIncoterm`](10-stok-hareket.md#tabincoterm) | name ile eşleşir |
| `billing_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `shipping_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `name` | [`tabRequest for Quotation Supplier`](#tabrequest-for-quotation-supplier) | parent ile eşleşir, parentfield = 'suppliers' |
| `name` | [`tabRequest for Quotation Item`](#tabrequest-for-quotation-item) | parent ile eşleşir, parentfield = 'items' |

## tabRequest for Quotation Item

Teklif isteğinin stok satırları

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

> `name` rastgele üretilir, anlam taşımaz.

> Sürüm 15 içinde olmayan alanlar: `cost_center`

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
| `supplier_part_no` | varchar | 140 | Tedarikçi parça numarası |
| `item_name` | varchar | 140 | Stok adı |
| `description` | longtext |  | Açıklama |
| `image` | text |  | Resim |
| `qty` | decimal | 21,9 | Toplam miktar değeri |
| `schedule_date` | date |  | Gereken tarih |
| `uom` | varchar | 140 | Birim |
| `warehouse` | varchar | 140 | Depo |
| `project_name` | varchar | 140 | Proje |
| `material_request` | varchar | 140 | Malzeme talebi |
| `material_request_item` | varchar | 140 | Malzeme talebi satırı |
| `brand` | varchar | 140 | Marka |
| `item_group` | varchar | 140 | Stok grubu |
| `page_break` | tinyint |  | Sayfa sonu |
| `stock_uom` | varchar | 140 | Stok birimi |
| `conversion_factor` | decimal | 21,9 | Birim çevrim katsayısı |
| `stock_qty` | decimal | 21,9 | Stok birimiyle miktar |
| `cost_center` | varchar | 140 | Masraf merkezi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabRequest for Quotation`](#tabrequest-for-quotation) | name ile eşleşir, parenttype = 'Request for Quotation' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `project_name` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `material_request` | [`tabMaterial Request`](10-stok-hareket.md#tabmaterial-request) | name ile eşleşir |
| `brand` | [`tabBrand`](09-stok-tanim.md#tabbrand) | name ile eşleşir |
| `item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | name ile eşleşir |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |

## tabRequest for Quotation Supplier

Teklif istenen tedarikçiler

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
| `send_email` | tinyint |  | E-posta gönder |
| `email_sent` | tinyint |  | E-posta gönderildi |
| `supplier` | varchar | 140 | Tedarikçi |
| `contact` | varchar | 140 | İlgili kişi |
| `quote_status` | varchar | 140 | Teklif durumu (`Pending` Bekliyor, `Received` Teslim alındı) |
| `supplier_name` | varchar | 140 | Tedarikçi adı |
| `email_id` | varchar | 140 | E-posta kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabRequest for Quotation`](#tabrequest-for-quotation) | name ile eşleşir, parenttype = 'Request for Quotation' |
| `supplier` | [`tabSupplier`](#tabsupplier) | name ile eşleşir |
| `contact` | [`tabContact`](18-adres-iletisim.md#tabcontact) | name ile eşleşir |

## tabSupplier Quotation

Tedarikçi teklifi belgesi

> `name` numara serisinden gelir, örnek seri: `PUR-SQTN-.YYYY.-`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `title` | varchar | 140 | Başlık |
| `naming_series` | varchar | 140 | Belge serisi |
| `supplier` | varchar | 140 | Tedarikçi |
| `supplier_name` | varchar | 140 | Tedarikçi adı |
| `transaction_date` | date |  | Tarih |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `company` | varchar | 140 | Şirket |
| `supplier_address` | varchar | 140 | Tedarikçi adresi |
| `contact_person` | varchar | 140 | İlgili kişi (görünen ad) |
| `address_display` | longtext |  | Adres |
| `contact_display` | text |  | İlgili kişi |
| `contact_mobile` | text |  | Cep numarası |
| `contact_email` | varchar | 140 | İlgili kişinin e-postası |
| `currency` | varchar | 140 | Para birimi |
| `conversion_rate` | decimal | 21,9 | Döviz kuru |
| `buying_price_list` | varchar | 140 | Fiyat listesi |
| `price_list_currency` | varchar | 140 | Fiyat listesinin para birimi |
| `plc_conversion_rate` | decimal | 21,9 | Fiyat listesi kuru |
| `ignore_pricing_rule` | tinyint |  | Fiyat kuralını uygulama |
| `total_qty` | decimal | 21,9 | Toplam miktar |
| `base_total` | decimal | 21,9 | Toplam (şirket para birimi) |
| `base_net_total` | decimal | 21,9 | Net toplam (şirket para birimi) |
| `total` | decimal | 21,9 | Toplam |
| `net_total` | decimal | 21,9 | Net toplam |
| `total_net_weight` | decimal | 21,9 | Toplam net ağırlık |
| `tax_category` | varchar | 140 | Vergi kategorisi |
| `shipping_rule` | varchar | 140 | Kargo kuralı |
| `taxes_and_charges` | varchar | 140 | Alış vergi ve masraf şablonu |
| `other_charges_calculation` | longtext |  | Vergi ve masraf hesabı |
| `base_taxes_and_charges_added` | decimal | 21,9 | Eklenen vergi ve masraflar (şirket para birimi) |
| `base_taxes_and_charges_deducted` | decimal | 21,9 | Düşülen vergi ve masraflar (şirket para birimi) |
| `base_total_taxes_and_charges` | decimal | 21,9 | Vergi ve masraflar toplamı (şirket para birimi) |
| `taxes_and_charges_added` | decimal | 21,9 | Eklenen vergi ve masraflar |
| `taxes_and_charges_deducted` | decimal | 21,9 | Düşülen vergi ve masraflar |
| `total_taxes_and_charges` | decimal | 21,9 | Vergi ve masraflar toplamı |
| `apply_discount_on` | varchar | 140 | Ek indirimin uygulanacağı tutar (`Grand Total` Genel toplam, `Net Total` Net toplam) |
| `base_discount_amount` | decimal | 21,9 | Ek indirim tutarı (şirket para birimi) |
| `additional_discount_percentage` | decimal | 21,9 | Ek indirim yüzdesi |
| `discount_amount` | decimal | 21,9 | Ek indirim tutarı |
| `base_grand_total` | decimal | 21,9 | Genel toplam (şirket para birimi) |
| `base_rounding_adjustment` | decimal | 21,9 | Yuvarlama düzeltmesi (şirket para birimi) |
| `base_in_words` | varchar | 240 | Yazıyla (şirket para birimi) |
| `base_rounded_total` | decimal | 21,9 | Yuvarlanmış toplam (şirket para birimi) |
| `grand_total` | decimal | 21,9 | Genel toplam |
| `rounding_adjustment` | decimal | 21,9 | Yuvarlama düzeltmesi |
| `rounded_total` | decimal | 21,9 | Yuvarlanmış toplam |
| `in_words` | varchar | 240 | Yazıyla |
| `disable_rounded_total` | tinyint |  | Yuvarlanmış toplamı kapat |
| `tc_name` | varchar | 140 | Koşul şablonu |
| `terms` | longtext |  | Şartlar ve koşullar |
| `select_print_heading` | varchar | 140 | Baskı başlığı |
| `group_same_items` | tinyint |  | Aynı stokları grupla |
| `letter_head` | varchar | 140 | Antet |
| `language` | varchar | 140 | Baskı dili |
| `auto_repeat` | varchar | 140 | Otomatik tekrar kaydı |
| `status` | varchar | 140 | Durum (`Draft` Taslak, `Submitted` Onaylandı, `Partially Ordered` Kısmen sipariş edildi, `Ordered` Sipariş edildi, `Stopped` Durduruldu, `Cancelled` İptal edildi, `Expired` Süresi doldu) |
| `is_subcontracted` | tinyint |  | Fason mu? |
| `opportunity` | varchar | 140 | Satış fırsatı |
| `valid_till` | date |  | Geçerlilik sonu |
| `quotation_number` | varchar | 140 | Teklif numarası |
| `incoterm` | varchar | 140 | Teslim şekli (Incoterm) |
| `named_place` | varchar | 140 | Teslim yeri |
| `shipping_address` | varchar | 140 | Teslimat adresi bilgisi |
| `shipping_address_display` | longtext |  | Teslimat adresinin ayrıntısı |
| `billing_address` | varchar | 140 | Şirket fatura adresi |
| `billing_address_display` | longtext |  | Fatura adresinin ayrıntısı |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `project` | varchar | 140 | Proje |
| `has_unit_price_items` | tinyint |  | Yalnızca birim fiyatlı satır var |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `supplier` | [`tabSupplier`](#tabsupplier) | name ile eşleşir |
| `amended_from` | [`tabSupplier Quotation`](#tabsupplier-quotation) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `supplier_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | name ile eşleşir |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `buying_price_list` | [`tabPrice List`](05-fiyat-iskonto.md#tabprice-list) | name ile eşleşir |
| `price_list_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `tax_category` | [`tabTax Category`](02-fatura-vergi.md#tabtax-category) | name ile eşleşir |
| `shipping_rule` | [`tabShipping Rule`](05-fiyat-iskonto.md#tabshipping-rule) | name ile eşleşir |
| `taxes_and_charges` | [`tabPurchase Taxes and Charges Template`](02-fatura-vergi.md#tabpurchase-taxes-and-charges-template) | name ile eşleşir |
| `tc_name` | [`tabTerms and Conditions`](06-satis.md#tabterms-and-conditions) | name ile eşleşir |
| `letter_head` | [`tabLetter Head`](18-adres-iletisim.md#tabletter-head) | name ile eşleşir |
| `auto_repeat` | [`tabAuto Repeat`](19-sistem.md#tabauto-repeat) | name ile eşleşir |
| `opportunity` | [`tabOpportunity`](07-crm.md#tabopportunity) | name ile eşleşir |
| `incoterm` | [`tabIncoterm`](10-stok-hareket.md#tabincoterm) | name ile eşleşir |
| `shipping_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `billing_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `name` | [`tabSupplier Quotation Item`](#tabsupplier-quotation-item) | parent ile eşleşir, parentfield = 'items' |
| `name` | [`tabPricing Rule Detail`](05-fiyat-iskonto.md#tabpricing-rule-detail) | parent ile eşleşir, parentfield = 'pricing_rules' |
| `name` | [`tabPurchase Taxes and Charges`](02-fatura-vergi.md#tabpurchase-taxes-and-charges) | parent ile eşleşir, parentfield = 'taxes' |
| `name` | [`tabItem Wise Tax Detail`](02-fatura-vergi.md#tabitem-wise-tax-detail) | parent ile eşleşir, parentfield = 'item_wise_tax_details' |

## tabSupplier Quotation Item

Tedarikçi teklifinin stok satırları

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

> `name` rastgele üretilir, anlam taşımaz.

> Sürüm 15 içinde olmayan alanlar: `ordered_qty`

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
| `supplier_part_no` | varchar | 140 | Tedarikçinin parça numarası |
| `item_name` | varchar | 140 | Stok adı |
| `lead_time_days` | int |  | Tedarikçinin tedarik süresi (gün) |
| `description` | longtext |  | Açıklama |
| `image` | text |  | Resim |
| `qty` | decimal | 21,9 | Toplam miktar değeri |
| `stock_uom` | varchar | 140 | Stok birimi |
| `price_list_rate` | decimal | 21,9 | Liste fiyatı |
| `discount_percentage` | decimal | 21,9 | Liste fiyatına uygulanan indirim yüzdesi |
| `discount_amount` | decimal | 21,9 | İndirim tutarı |
| `uom` | varchar | 140 | Birim |
| `conversion_factor` | decimal | 21,9 | Birim çevrim katsayısı |
| `stock_qty` | decimal | 21,9 | Stok birimiyle miktar |
| `ordered_qty` | decimal | 21,9 | Sipariş edilen miktar |
| `base_price_list_rate` | decimal | 21,9 | Liste fiyatı (şirket para birimi) |
| `rate` | decimal | 21,9 | Birim fiyat |
| `amount` | decimal | 21,9 | Tutar |
| `base_rate` | decimal | 21,9 | Birim fiyat (şirket para birimi) |
| `base_amount` | decimal | 21,9 | Tutar (şirket para birimi) |
| `pricing_rules` | text |  | Fiyat kuralları |
| `net_rate` | decimal | 21,9 | Net fiyat |
| `net_amount` | decimal | 21,9 | Net tutar |
| `base_net_rate` | decimal | 21,9 | Net fiyat (şirket para birimi) |
| `base_net_amount` | decimal | 21,9 | Net tutar (şirket para birimi) |
| `weight_per_unit` | decimal | 21,9 | Birim başına ağırlık |
| `total_weight` | decimal | 21,9 | Toplam ağırlık |
| `weight_uom` | varchar | 140 | Ağırlık birimi |
| `warehouse` | varchar | 140 | Depo |
| `project` | varchar | 140 | Proje |
| `prevdoc_doctype` | varchar | 140 | Referans belgenin türü |
| `material_request` | varchar | 140 | Malzeme talebi |
| `sales_order` | varchar | 140 | Satış siparişi |
| `request_for_quotation` | varchar | 140 | Teklif isteği |
| `item_tax_template` | varchar | 140 | Stok vergi şablonu |
| `material_request_item` | varchar | 140 | Malzeme talebi satırı |
| `request_for_quotation_item` | varchar | 140 | Teklif isteği satırı |
| `brand` | varchar | 140 | Marka |
| `item_group` | varchar | 140 | Stok grubu |
| `item_tax_rate` | longtext |  | Stokun vergi oranı |
| `page_break` | tinyint |  | Sayfa sonu |
| `manufacturer` | varchar | 140 | Üretici |
| `manufacturer_part_no` | varchar | 140 | Üretici parça numarası |
| `is_free_item` | tinyint |  | Bedelsiz mi? |
| `expected_delivery_date` | date |  | Beklenen teslim tarihi |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `distributed_discount_amount` | decimal | 21,9 | Satıra dağıtılan indirim |
| `mapped_additional_discount_amount` | decimal | 21,9 | Stok birimi başına ek indirim |
| `margin_type` | varchar | 140 | Marj türü (`Percentage` Yüzde, `Amount` Tutar) |
| `margin_rate_or_amount` | decimal | 21,9 | Marj oranı veya tutarı |
| `rate_with_margin` | decimal | 21,9 | Marjlı fiyat |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabSupplier Quotation`](#tabsupplier-quotation) | name ile eşleşir, parenttype = 'Supplier Quotation' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `weight_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `material_request` | [`tabMaterial Request`](10-stok-hareket.md#tabmaterial-request) | name ile eşleşir |
| `sales_order` | [`tabSales Order`](06-satis.md#tabsales-order) | name ile eşleşir |
| `request_for_quotation` | [`tabRequest for Quotation`](#tabrequest-for-quotation) | name ile eşleşir |
| `item_tax_template` | [`tabItem Tax Template`](02-fatura-vergi.md#tabitem-tax-template) | name ile eşleşir |
| `brand` | [`tabBrand`](09-stok-tanim.md#tabbrand) | name ile eşleşir |
| `item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | name ile eşleşir |
| `manufacturer` | [`tabManufacturer`](09-stok-tanim.md#tabmanufacturer) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |

## tabPurchase Order

Satınalma siparişi belgesi

> `name` numara serisinden gelir, örnek seri: `PUR-ORD-.YYYY.-`

> Sürüm 15 içinde olmayan alanlar: `remarks`, `advance_payment_status`, `supplier_group`, `mps`, `transaction_time`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `naming_series` | varchar | 140 | Belge serisi |
| `supplier` | varchar | 140 | Tedarikçi |
| `supplier_name` | varchar | 140 | Tedarikçi adı |
| `company` | varchar | 140 | Şirket |
| `transaction_date` | date |  | Tarih |
| `schedule_date` | date |  | İstenen tarih |
| `order_confirmation_no` | varchar | 140 | Sipariş onay numarası |
| `order_confirmation_date` | date |  | Sipariş onay tarihi |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `customer` | varchar | 140 | Müşteri |
| `customer_name` | varchar | 140 | Müşteri adı |
| `customer_contact_person` | varchar | 140 | Müşterideki ilgili kişi |
| `customer_contact_display` | text |  | Müşterideki ilgili kişi |
| `customer_contact_mobile` | text |  | Müşterinin cep telefonu |
| `customer_contact_email` | longtext |  | Müşterideki ilgili kişinin e-postası |
| `supplier_address` | varchar | 140 | Tedarikçi adresi |
| `contact_person` | varchar | 140 | Tedarikçideki ilgili kişi |
| `address_display` | longtext |  | Tedarikçi adresinin ayrıntısı |
| `contact_display` | text |  | İlgili kişinin adı |
| `contact_mobile` | text |  | İlgili kişinin cep numarası |
| `contact_email` | text |  | İlgili kişinin e-postası |
| `shipping_address` | varchar | 140 | Teslimat adresi bilgisi |
| `shipping_address_display` | longtext |  | Teslimat adresinin ayrıntısı |
| `currency` | varchar | 140 | Para birimi |
| `conversion_rate` | decimal | 21,9 | Döviz kuru |
| `buying_price_list` | varchar | 140 | Fiyat listesi |
| `price_list_currency` | varchar | 140 | Fiyat listesinin para birimi |
| `plc_conversion_rate` | decimal | 21,9 | Fiyat listesi kuru |
| `ignore_pricing_rule` | tinyint |  | Fiyat kuralını uygulama |
| `set_warehouse` | varchar | 140 | Hedef depoyu toplu ata |
| `is_subcontracted` | tinyint |  | Fason mu? |
| `supplier_warehouse` | varchar | 140 | Tedarikçi deposu |
| `scan_barcode` | varchar | 140 | Barkod okutma alanı |
| `total_qty` | decimal | 21,9 | Toplam miktar |
| `base_total` | decimal | 21,9 | Toplam (şirket para birimi) |
| `base_net_total` | decimal | 21,9 | Net toplam (şirket para birimi) |
| `total` | decimal | 21,9 | Toplam |
| `net_total` | decimal | 21,9 | Net toplam |
| `total_net_weight` | decimal | 21,9 | Toplam net ağırlık |
| `taxes_and_charges` | varchar | 140 | Alış vergi ve masraf şablonu |
| `shipping_rule` | varchar | 140 | Kargo kuralı |
| `other_charges_calculation` | longtext |  | Vergi ve masraf hesabı |
| `base_taxes_and_charges_added` | decimal | 21,9 | Eklenen vergi ve masraflar (şirket para birimi) |
| `base_taxes_and_charges_deducted` | decimal | 21,9 | Düşülen vergi ve masraflar (şirket para birimi) |
| `base_total_taxes_and_charges` | decimal | 21,9 | Vergi ve masraflar toplamı (şirket para birimi) |
| `taxes_and_charges_added` | decimal | 21,9 | Eklenen vergi ve masraflar |
| `taxes_and_charges_deducted` | decimal | 21,9 | Düşülen vergi ve masraflar |
| `total_taxes_and_charges` | decimal | 21,9 | Vergi ve masraflar toplamı |
| `apply_discount_on` | varchar | 140 | Ek indirimin uygulanacağı tutar (`Grand Total` Genel toplam, `Net Total` Net toplam) |
| `base_discount_amount` | decimal | 21,9 | Ek indirim tutarı (şirket para birimi) |
| `additional_discount_percentage` | decimal | 21,9 | Ek indirim yüzdesi |
| `discount_amount` | decimal | 21,9 | Ek indirim tutarı |
| `base_grand_total` | decimal | 21,9 | Genel toplam |
| `base_rounding_adjustment` | decimal | 21,9 | Yuvarlama düzeltmesi |
| `base_in_words` | varchar | 240 | Yazıyla |
| `base_rounded_total` | decimal | 21,9 | Yuvarlanmış toplam |
| `grand_total` | decimal | 21,9 | Genel toplam |
| `rounding_adjustment` | decimal | 21,9 | Yuvarlama düzeltmesi |
| `rounded_total` | decimal | 21,9 | Yuvarlanmış toplam |
| `disable_rounded_total` | tinyint |  | Yuvarlanmış toplamı kapat |
| `in_words` | varchar | 240 | Yazıyla |
| `advance_paid` | decimal | 21,9 | Ödenen avans (şirket para birimi) |
| `payment_terms_template` | varchar | 140 | Ödeme koşulu şablonu |
| `tc_name` | varchar | 140 | Koşullar |
| `terms` | longtext |  | Şartlar ve koşullar |
| `status` | varchar | 140 | Durum (`Draft` Taslak, `On Hold` Beklemede, `To Pay` Ödenecek, `To Receive and Bill` Teslim alınacak ve faturalanacak, `To Bill` Faturalanacak, `To Receive` Teslim alınacak, `Completed` Tamamlandı, `Cancelled` İptal edildi, `Closed` Kapatıldı, `Delivered` Teslim edildi) |
| `ref_sq` | varchar | 140 | Tedarikçi teklifi |
| `party_account_currency` | varchar | 140 | Cari hesabın para birimi |
| `inter_company_order_reference` | varchar | 140 | Şirketler arası sipariş bağlantısı |
| `remarks` | text |  | Açıklamalar |
| `per_received` | decimal | 21,9 | Teslim alınan yüzde |
| `per_billed` | decimal | 21,9 | Faturalanan yüzde |
| `letter_head` | varchar | 140 | Antet |
| `select_print_heading` | varchar | 140 | Baskı başlığı |
| `group_same_items` | tinyint |  | Aynı stokları grupla |
| `language` | varchar | 140 | Baskı dili |
| `from_date` | date |  | Başlangıç tarihi |
| `to_date` | date |  | Bitiş tarihi bilgisi |
| `auto_repeat` | varchar | 140 | Otomatik tekrar kaydı |
| `tax_category` | varchar | 140 | Vergi kategorisi |
| `set_reserve_warehouse` | varchar | 140 | Rezerv deposunu toplu ata |
| `billing_address` | varchar | 140 | Şirket fatura adresi |
| `billing_address_display` | longtext |  | Fatura adresinin ayrıntısı |
| `is_internal_supplier` | tinyint |  | Grup içi tedarikçi mi? |
| `represents_company` | varchar | 140 | Temsil ettiği şirket |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `project` | varchar | 140 | Proje |
| `is_old_subcontracting_flow` | tinyint |  | Eski fason yapısı mı? |
| `set_from_warehouse` | varchar | 140 | Çıkış deposunu toplu ata |
| `incoterm` | varchar | 140 | Teslim şekli (Incoterm) |
| `named_place` | varchar | 140 | Teslim yeri |
| `advance_payment_status` | varchar | 140 | Avans ödeme durumu (`Not Initiated` Başlatılmadı, `Initiated` Başlatıldı, `Partially Paid` Kısmen ödendi, `Fully Paid` Tamamen ödendi) |
| `has_unit_price_items` | tinyint |  | Yalnızca birim fiyatlı satır var |
| `dispatch_address` | varchar | 140 | Sevk adresi |
| `dispatch_address_display` | longtext |  | Sevk adresinin ayrıntısı |
| `supplier_group` | varchar | 140 | Tedarikçi grubu |
| `mps` | varchar | 140 | Ana üretim programı (MPS) |
| `transaction_time` | time | 6 | Saat bilgisi |
| `title` | varchar | 140 | Başlık |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `supplier` | [`tabSupplier`](#tabsupplier) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `amended_from` | [`tabPurchase Order`](#tabpurchase-order) | name ile eşleşir |
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | name ile eşleşir |
| `customer_contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | name ile eşleşir |
| `supplier_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | name ile eşleşir |
| `shipping_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `buying_price_list` | [`tabPrice List`](05-fiyat-iskonto.md#tabprice-list) | name ile eşleşir |
| `price_list_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `set_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `supplier_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `taxes_and_charges` | [`tabPurchase Taxes and Charges Template`](02-fatura-vergi.md#tabpurchase-taxes-and-charges-template) | name ile eşleşir |
| `shipping_rule` | [`tabShipping Rule`](05-fiyat-iskonto.md#tabshipping-rule) | name ile eşleşir |
| `payment_terms_template` | [`tabPayment Terms Template`](03-odeme-banka.md#tabpayment-terms-template) | name ile eşleşir |
| `tc_name` | [`tabTerms and Conditions`](06-satis.md#tabterms-and-conditions) | name ile eşleşir |
| `ref_sq` | [`tabSupplier Quotation`](#tabsupplier-quotation) | name ile eşleşir |
| `party_account_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `inter_company_order_reference` | [`tabSales Order`](06-satis.md#tabsales-order) | name ile eşleşir |
| `letter_head` | [`tabLetter Head`](18-adres-iletisim.md#tabletter-head) | name ile eşleşir |
| `auto_repeat` | [`tabAuto Repeat`](19-sistem.md#tabauto-repeat) | name ile eşleşir |
| `tax_category` | [`tabTax Category`](02-fatura-vergi.md#tabtax-category) | name ile eşleşir |
| `set_reserve_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `billing_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `represents_company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `set_from_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `incoterm` | [`tabIncoterm`](10-stok-hareket.md#tabincoterm) | name ile eşleşir |
| `dispatch_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `supplier_group` | [`tabSupplier Group`](#tabsupplier-group) | name ile eşleşir |
| `mps` | [`tabMaster Production Schedule`](12-uretim.md#tabmaster-production-schedule) | name ile eşleşir |
| `name` | [`tabPurchase Order Item`](#tabpurchase-order-item) | parent ile eşleşir, parentfield = 'items' |
| `name` | [`tabPricing Rule Detail`](05-fiyat-iskonto.md#tabpricing-rule-detail) | parent ile eşleşir, parentfield = 'pricing_rules' |
| `name` | [`tabPurchase Order Item Supplied`](#tabpurchase-order-item-supplied) | parent ile eşleşir, parentfield = 'supplied_items' |
| `name` | [`tabPurchase Taxes and Charges`](02-fatura-vergi.md#tabpurchase-taxes-and-charges) | parent ile eşleşir, parentfield = 'taxes' |
| `name` | [`tabPayment Schedule`](03-odeme-banka.md#tabpayment-schedule) | parent ile eşleşir, parentfield = 'payment_schedule' |
| `name` | [`tabItem Wise Tax Detail`](02-fatura-vergi.md#tabitem-wise-tax-detail) | parent ile eşleşir, parentfield = 'item_wise_tax_details' |

## tabPurchase Order Item

Satınalma siparişinin stok satırları

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

> `name` rastgele üretilir, anlam taşımaz.

> Sürüm 15 içinde olmayan alanlar: `job_card`, `subcontracted_qty`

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
| `supplier_part_no` | varchar | 140 | Tedarikçinin parça numarası |
| `item_name` | varchar | 140 | Stok adı |
| `schedule_date` | date |  | İstenen tarih |
| `expected_delivery_date` | date |  | Beklenen teslim tarihi |
| `description` | longtext |  | Açıklama |
| `image` | text |  | Resim |
| `qty` | decimal | 21,9 | Toplam miktar değeri |
| `stock_uom` | varchar | 140 | Stok birimi |
| `uom` | varchar | 140 | Birim |
| `conversion_factor` | decimal | 21,9 | Birim çevrim katsayısı |
| `price_list_rate` | decimal | 21,9 | Liste fiyatı |
| `discount_percentage` | decimal | 21,9 | Liste fiyatına uygulanan indirim yüzdesi |
| `discount_amount` | decimal | 21,9 | İndirim tutarı |
| `last_purchase_rate` | decimal | 21,9 | Son alış fiyatı |
| `base_price_list_rate` | decimal | 21,9 | Liste fiyatı (şirket para birimi) |
| `rate` | decimal | 21,9 | Birim fiyat |
| `amount` | decimal | 21,9 | Tutar |
| `base_rate` | decimal | 21,9 | Birim fiyat (şirket para birimi) |
| `base_amount` | decimal | 21,9 | Tutar (şirket para birimi) |
| `pricing_rules` | text |  | Fiyat kuralları |
| `is_free_item` | tinyint |  | Bedelsiz mi? |
| `net_rate` | decimal | 21,9 | Net fiyat |
| `net_amount` | decimal | 21,9 | Net tutar |
| `base_net_rate` | decimal | 21,9 | Net fiyat (şirket para birimi) |
| `base_net_amount` | decimal | 21,9 | Net tutar (şirket para birimi) |
| `weight_per_unit` | decimal | 21,9 | Birim başına ağırlık |
| `total_weight` | decimal | 21,9 | Toplam ağırlık |
| `weight_uom` | varchar | 140 | Ağırlık birimi |
| `warehouse` | varchar | 140 | Hedef depo |
| `project` | varchar | 140 | Proje |
| `material_request` | varchar | 140 | Malzeme talebi |
| `material_request_item` | varchar | 140 | Malzeme talebi satırı |
| `sales_order` | varchar | 140 | Satış siparişi |
| `sales_order_item` | varchar | 140 | Satış siparişi satırı |
| `supplier_quotation` | varchar | 140 | Tedarikçi teklifi |
| `supplier_quotation_item` | varchar | 140 | Tedarikçi teklifi satırı |
| `delivered_by_supplier` | tinyint |  | Müşteriye teslim edilecek |
| `blanket_order` | varchar | 140 | Çerçeve sipariş |
| `blanket_order_rate` | decimal | 21,9 | Çerçeve sipariş fiyatı |
| `item_group` | varchar | 140 | Stok grubu |
| `brand` | varchar | 140 | Marka |
| `bom` | varchar | 140 | Ürün ağacı (BOM) |
| `include_exploded_items` | tinyint |  | Alt malzemeleri açarak dahil et |
| `stock_qty` | decimal | 21,9 | Miktar (stok biriminde) |
| `received_qty` | decimal | 21,9 | Teslim alınan miktar |
| `returned_qty` | decimal | 21,9 | İade edilen miktar |
| `billed_amt` | decimal | 21,9 | Faturalanan tutar |
| `item_tax_rate` | longtext |  | Stokun vergi oranı |
| `expense_account` | varchar | 140 | Gider hesabı |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `page_break` | tinyint |  | Sayfa sonu |
| `item_tax_template` | varchar | 140 | Stok vergi şablonu |
| `manufacturer` | varchar | 140 | Üretici |
| `manufacturer_part_no` | varchar | 140 | Üretici parça numarası |
| `against_blanket_order` | tinyint |  | Çerçeve siparişe bağlı |
| `is_fixed_asset` | tinyint |  | Sabit kıymet mi? |
| `stock_uom_rate` | decimal | 21,9 | Stok birimi fiyatı |
| `actual_qty` | decimal | 21,9 | Hedef depodaki kullanılabilir miktar |
| `company_total_stock` | decimal | 21,9 | Şirketteki kullanılabilir miktar |
| `margin_type` | varchar | 140 | Marj türü (`Percentage` Yüzde, `Amount` Tutar) |
| `margin_rate_or_amount` | decimal | 21,9 | Marj oranı veya tutarı |
| `rate_with_margin` | decimal | 21,9 | Marjlı fiyat |
| `base_rate_with_margin` | decimal | 21,9 | Marjlı fiyat (şirket para birimi) |
| `production_plan` | varchar | 140 | Üretim planı |
| `production_plan_item` | varchar | 140 | Üretim planı satırı |
| `production_plan_sub_assembly_item` | varchar | 140 | Üretim planının yarı mamul satırı |
| `product_bundle` | varchar | 140 | Ürün paketi |
| `sales_order_packed_item` | varchar | 140 | Satış siparişinin paket satırı |
| `fg_item` | varchar | 140 | Mamul |
| `fg_item_qty` | decimal | 21,9 | Mamul miktarı |
| `from_warehouse` | varchar | 140 | Çıkış deposu |
| `wip_composite_asset` | varchar | 140 | Yapılmakta olan bileşik varlık |
| `job_card` | varchar | 140 | İş kartı |
| `distributed_discount_amount` | decimal | 21,9 | Satıra dağıtılan indirim |
| `mapped_additional_discount_amount` | decimal | 21,9 | Stok birimi başına ek indirim |
| `subcontracted_qty` | decimal | 21,9 | Fasona verilen toplam miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabPurchase Order`](#tabpurchase-order) | name ile eşleşir, parenttype = 'Purchase Order' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `weight_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `material_request` | [`tabMaterial Request`](10-stok-hareket.md#tabmaterial-request) | name ile eşleşir |
| `sales_order` | [`tabSales Order`](06-satis.md#tabsales-order) | name ile eşleşir |
| `supplier_quotation` | [`tabSupplier Quotation`](#tabsupplier-quotation) | name ile eşleşir |
| `supplier_quotation_item` | [`tabSupplier Quotation Item`](#tabsupplier-quotation-item) | name ile eşleşir |
| `blanket_order` | [`tabBlanket Order`](06-satis.md#tabblanket-order) | name ile eşleşir |
| `item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | name ile eşleşir |
| `brand` | [`tabBrand`](09-stok-tanim.md#tabbrand) | name ile eşleşir |
| `bom` | [`tabBOM`](12-uretim.md#tabbom) | name ile eşleşir |
| `expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `item_tax_template` | [`tabItem Tax Template`](02-fatura-vergi.md#tabitem-tax-template) | name ile eşleşir |
| `manufacturer` | [`tabManufacturer`](09-stok-tanim.md#tabmanufacturer) | name ile eşleşir |
| `production_plan` | [`tabProduction Plan`](12-uretim.md#tabproduction-plan) | name ile eşleşir |
| `product_bundle` | [`tabProduct Bundle`](06-satis.md#tabproduct-bundle) | name ile eşleşir |
| `fg_item` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `from_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `wip_composite_asset` | [`tabAsset`](14-duran-varlik.md#tabasset) | name ile eşleşir |
| `job_card` | [`tabJob Card`](12-uretim.md#tabjob-card) | name ile eşleşir |

## tabPurchase Receipt Item Supplied

Fason alımda tüketilen malzemeler (eski yapı)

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
| `required_qty` | decimal | 21,9 | Tüketilebilecek miktar |
| `consumed_qty` | decimal | 21,9 | Tüketilecek miktar |
| `stock_uom` | varchar | 140 | Stok birimi |
| `rate` | decimal | 21,9 | Birim fiyat |
| `amount` | decimal | 21,9 | Tutar |
| `conversion_factor` | decimal | 21,9 | Çevrim katsayısı |
| `current_stock` | decimal | 21,9 | Güncel stok |
| `reference_name` | varchar | 140 | Referans kaydın adı |
| `bom_detail_no` | varchar | 140 | Ürün ağacı satır numarası |
| `item_name` | varchar | 140 | Stok adı |
| `purchase_order` | varchar | 140 | Satınalma siparişi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabPurchase Invoice`](02-fatura-vergi.md#tabpurchase-invoice) | name ile eşleşir, parenttype = 'Purchase Invoice' |
| `parent` | [`tabPurchase Receipt`](10-stok-hareket.md#tabpurchase-receipt) | name ile eşleşir, parenttype = 'Purchase Receipt' |
| `main_item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `rm_item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `batch_no` | [`tabBatch`](10-stok-hareket.md#tabbatch) | name ile eşleşir |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `purchase_order` | [`tabPurchase Order`](#tabpurchase-order) | name ile eşleşir |

## tabSupplier Scorecard

Tedarikçi puan kartı

> `name` değeri `supplier` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `supplier` | varchar | 140 | Tedarikçi |
| `supplier_score` | varchar | 140 | Tedarikçi puanı |
| `indicator_color` | varchar | 140 | Gösterge rengi |
| `status` | varchar | 140 | Durum |
| `period` | varchar | 140 | Değerlendirme dönemi (`Per Week` Haftada, `Per Month` Ayda, `Per Year` Yılda) |
| `weighting_function` | text |  | Ağırlıklandırma formülü |
| `warn_rfqs` | tinyint |  | Yeni teklif isteklerinde uyar |
| `warn_pos` | tinyint |  | Yeni satınalma siparişlerinde uyar |
| `prevent_rfqs` | tinyint |  | Teklif isteğini engelle |
| `prevent_pos` | tinyint |  | Satınalma siparişini engelle |
| `notify_supplier` | tinyint |  | Tedarikçiye bildir |
| `notify_employee` | tinyint |  | Çalışana bildir |
| `employee` | varchar | 140 | Çalışan |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `supplier` | [`tabSupplier`](#tabsupplier) | name ile eşleşir |
| `employee` | [`tabEmployee`](17-sirket-personel.md#tabemployee) | name ile eşleşir |
| `name` | [`tabSupplier Scorecard Scoring Standing`](#tabsupplier-scorecard-scoring-standing) | parent ile eşleşir, parentfield = 'standings' |
| `name` | [`tabSupplier Scorecard Scoring Criteria`](#tabsupplier-scorecard-scoring-criteria) | parent ile eşleşir, parentfield = 'criteria' |

## tabSupplier Scorecard Period

Tedarikçinin dönemlik değerlendirmesi

> `name` numara serisinden gelir, örnek seri: `PU-SSP-.YYYY.-`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `supplier` | varchar | 140 | Tedarikçi |
| `naming_series` | varchar | 140 | Numara serisi |
| `total_score` | decimal | 21,9 | Dönem puanı |
| `start_date` | date |  | Başlama tarihi |
| `end_date` | date |  | Bitiş tarihi |
| `scorecard` | varchar | 140 | Tedarikçi puan kartı tanımı |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `supplier` | [`tabSupplier`](#tabsupplier) | name ile eşleşir |
| `scorecard` | [`tabSupplier Scorecard`](#tabsupplier-scorecard) | name ile eşleşir |
| `amended_from` | [`tabSupplier Scorecard Period`](#tabsupplier-scorecard-period) | name ile eşleşir |
| `name` | [`tabSupplier Scorecard Scoring Criteria`](#tabsupplier-scorecard-scoring-criteria) | parent ile eşleşir, parentfield = 'criteria' |
| `name` | [`tabSupplier Scorecard Scoring Variable`](#tabsupplier-scorecard-scoring-variable) | parent ile eşleşir, parentfield = 'variables' |

## tabSupplier Scorecard Criteria

Tedarikçi değerlendirme ölçütleri

> `name` değeri `criteria_name` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `criteria_name` | varchar | 140 | Ölçüt adı |
| `max_score` | decimal | 21,9 | En yüksek puan |
| `formula` | text |  | Ölçüt formülü |
| `weight` | decimal | 21,9 | Ölçüt ağırlığı |

## tabSupplier Scorecard Scoring Criteria

Puan kartındaki ölçütler ve puanları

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
| `criteria_name` | varchar | 140 | Ölçüt adı |
| `score` | decimal | 21,9 | Puan |
| `weight` | decimal | 21,9 | Ölçüt ağırlığı |
| `max_score` | decimal | 21,9 | En yüksek puan |
| `formula` | text |  | Ölçüt formülü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabSupplier Scorecard`](#tabsupplier-scorecard) | name ile eşleşir, parenttype = 'Supplier Scorecard' |
| `parent` | [`tabSupplier Scorecard Period`](#tabsupplier-scorecard-period) | name ile eşleşir, parenttype = 'Supplier Scorecard Period' |
| `criteria_name` | [`tabSupplier Scorecard Criteria`](#tabsupplier-scorecard-criteria) | name ile eşleşir |

## tabSupplier Scorecard Variable

Değerlendirme formüllerinde kullanılan değişkenler

> `name` değeri `variable_label` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `variable_label` | varchar | 140 | Değişken adı |
| `is_custom` | tinyint |  | Sonradan mı eklendi? |
| `param_name` | varchar | 140 | Parametre adı |
| `path` | varchar | 140 | Yol |
| `description` | text |  | Açıklama |

## tabSupplier Scorecard Scoring Variable

Dönem değerlendirmesindeki değişken değerleri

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
| `variable_label` | varchar | 140 | Değişken adı |
| `description` | text |  | Açıklama |
| `value` | decimal | 21,9 | Değer |
| `param_name` | varchar | 140 | Parametre adı |
| `path` | varchar | 140 | Yol |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabSupplier Scorecard Period`](#tabsupplier-scorecard-period) | name ile eşleşir, parenttype = 'Supplier Scorecard Period' |
| `variable_label` | [`tabSupplier Scorecard Variable`](#tabsupplier-scorecard-variable) | name ile eşleşir |

## tabSupplier Scorecard Standing

Tedarikçi dereceleri

> `name` değeri `standing_name` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `standing_name` | varchar | 140 | Derece adı |
| `standing_color` | varchar | 140 | Renk (`Blue` Mavi, `Purple` Mor, `Green` Yeşil, `Yellow` Sarı, `Orange` Turuncu, `Red` Kırmızı) |
| `min_grade` | decimal | 21,9 | En düşük not |
| `max_grade` | decimal | 21,9 | En yüksek not |
| `warn_rfqs` | tinyint |  | Teklif isteğinde uyar |
| `warn_pos` | tinyint |  | Satınalma siparişlerinde uyar |
| `prevent_rfqs` | tinyint |  | Teklif isteğini engelle |
| `prevent_pos` | tinyint |  | Satınalma siparişlerini engelle |
| `notify_supplier` | tinyint |  | Tedarikçiye bildir |
| `notify_employee` | tinyint |  | Başkasına bildir |
| `employee_link` | varchar | 140 | Diğer |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `employee_link` | [`tabEmployee`](17-sirket-personel.md#tabemployee) | name ile eşleşir |

## tabSupplier Scorecard Scoring Standing

Puan kartındaki derece aralıkları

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
| `standing_name` | varchar | 140 | Derece adı |
| `standing_color` | varchar | 140 | Renk (`Blue` Mavi, `Purple` Mor, `Green` Yeşil, `Yellow` Sarı, `Orange` Turuncu, `Red` Kırmızı) |
| `min_grade` | decimal | 21,9 | En düşük not |
| `max_grade` | decimal | 21,9 | En yüksek not |
| `warn_rfqs` | tinyint |  | Teklif isteğinde uyar |
| `warn_pos` | tinyint |  | Satınalma siparişlerinde uyar |
| `prevent_rfqs` | tinyint |  | Teklif isteğini engelle |
| `prevent_pos` | tinyint |  | Satınalma siparişlerini engelle |
| `notify_supplier` | tinyint |  | Tedarikçiye bildir |
| `notify_employee` | tinyint |  | Çalışana bildir |
| `employee_link` | varchar | 140 | Çalışan |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabSupplier Scorecard`](#tabsupplier-scorecard) | name ile eşleşir, parenttype = 'Supplier Scorecard' |
| `standing_name` | [`tabSupplier Scorecard Standing`](#tabsupplier-scorecard-standing) | name ile eşleşir |
| `employee_link` | [`tabEmployee`](17-sirket-personel.md#tabemployee) | name ile eşleşir |

## tabPurchase Order Item Supplied

Fason siparişinde verilecek malzemeler (eski yapı)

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
| `required_qty` | decimal | 21,9 | Gereken miktar |
| `rate` | decimal | 21,9 | Birim fiyat |
| `amount` | decimal | 21,9 | Tutar |
| `bom_detail_no` | varchar | 140 | Ürün ağacı satır numarası |
| `reference_name` | varchar | 140 | Referans kaydın adı |
| `conversion_factor` | decimal | 21,9 | Çevrim katsayısı |
| `stock_uom` | varchar | 140 | Stok birimi |
| `reserve_warehouse` | varchar | 140 | Rezerv deposu |
| `supplied_qty` | decimal | 21,9 | Verilen miktar |
| `consumed_qty` | decimal | 21,9 | Tüketilen miktar |
| `returned_qty` | decimal | 21,9 | İade edilen miktar |
| `total_supplied_qty` | decimal | 21,9 | Verilen toplam miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabPurchase Order`](#tabpurchase-order) | name ile eşleşir, parenttype = 'Purchase Order' |
| `main_item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `rm_item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `reserve_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
