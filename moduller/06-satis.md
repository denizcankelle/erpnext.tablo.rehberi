# Satış Modülü

[← Ana sayfa](../README.md) · 30 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`tabCustomer`](#tabcustomer) | Müşteriler | 47 |
| [`tabCustomer Group`](#tabcustomer-group) | Müşteri grupları | 9 |
| [`tabCustomer Credit Limit`](#tabcustomer-credit-limit) | Müşterinin şirket bazındaki kredi limitleri | 9 |
| [`tabSupplier Number At Customer`](#tabsupplier-number-at-customer) | Müşterinin bize verdiği tedarikçi numaraları | 7 |
| [`tabAllowed To Transact With`](#taballowed-to-transact-with) | Grup içi carinin işlem yapabildiği şirketler | 6 |
| [`tabParty Specific Item`](#tabparty-specific-item) | Cariye özel stok kısıtları | 5 |
| [`tabQuotation`](#tabquotation) | Satış teklifi | 79 |
| [`tabQuotation Item`](#tabquotation-item) | Satış teklifinin stok satırları | 59 |
| [`tabQuotation Lost Reason`](#tabquotation-lost-reason) | Teklifin kaybedilme nedenleri | 2 |
| [`tabQuotation Lost Reason Detail`](#tabquotation-lost-reason-detail) | Teklifte seçilen kaybedilme nedenleri | 6 |
| [`tabSales Order`](#tabsales-order) | Satış siparişi | 106 |
| [`tabSales Order Item`](#tabsales-order-item) | Satış siparişinin stok satırları | 86 |
| [`tabDelivery Schedule Item`](#tabdelivery-schedule-item) | Satış siparişinin teslimat takvimi | 11 |
| [`tabProforma Invoice`](#tabproforma-invoice) | Proforma fatura | 20 |
| [`tabProforma Invoice Item`](#tabproforma-invoice-item) | Proforma faturanın stok satırları | 13 |
| [`tabProduct Bundle`](#tabproduct-bundle) | Ürün paketleri (set) | 4 |
| [`tabProduct Bundle Item`](#tabproduct-bundle-item) | Ürün paketinin içindeki stoklar | 10 |
| [`tabInstallation Note`](#tabinstallation-note) | Kurulum tutanağı | 20 |
| [`tabInstallation Note Item`](#tabinstallation-note-item) | Kurulumu yapılan stoklar | 13 |
| [`tabSales Person`](#tabsales-person) | Satış elemanları | 11 |
| [`tabSales Team`](#tabsales-team) | Belgedeki satış ekibi ve prim payları | 11 |
| [`tabSales Partner`](#tabsales-partner) | Satış ortakları (bayi, komisyoncu) | 12 |
| [`tabSales Partner Type`](#tabsales-partner-type) | Satış ortağı türleri | 2 |
| [`tabTarget Detail`](#tabtarget-detail) | Satış hedefleri | 10 |
| [`tabTerritory`](#tabterritory) | Satış bölgeleri | 8 |
| [`tabIndustry Type`](#tabindustry-type) | Sektörler | 2 |
| [`tabBlanket Order`](#tabblanket-order) | Çerçeve sipariş (satış veya alış) | 22 |
| [`tabBlanket Order Item`](#tabblanket-order-item) | Çerçeve siparişin stok satırları | 15 |
| [`tabAuthorization Rule`](#tabauthorization-rule) | Tutar veya indirime göre onay yetkileri | 13 |
| [`tabTerms and Conditions`](#tabterms-and-conditions) | Şart ve koşul metinleri | 7 |

## tabCustomer

Müşteriler

> `name` numara serisinden gelir, örnek seri: `CUST-.YYYY.-`

> Sürüm 15 içinde olmayan alanlar: `alias`, `on_hold`, `release_date`, `restrict_to_companies`, `tax_withholding_group`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `naming_series` | varchar | 140 | Belge serisi |
| `customer_name` | varchar | 140 | Müşteri adı |
| `alias` | varchar | 140 | Takma ad |
| `gender` | varchar | 140 | Cinsiyet |
| `customer_type` | varchar | 140 | Müşteri türü (`Company` Şirket, `Individual` Şahıs, `Partnership` Ortaklık) |
| `default_bank_account` | varchar | 140 | Şirket banka hesabı |
| `lead_name` | varchar | 140 | Aday müşteri |
| `image` | text |  | Resim |
| `account_manager` | varchar | 140 | Müşteri yöneticisi |
| `customer_group` | varchar | 140 | Müşteri grubu |
| `territory` | varchar | 140 | Bölge |
| `tax_id` | varchar | 140 | Vergi numarası |
| `tax_category` | varchar | 140 | Vergi kategorisi |
| `disabled` | tinyint |  | Devre dışı |
| `is_internal_customer` | tinyint |  | Grup içi müşteri mi? |
| `represents_company` | varchar | 140 | Temsil ettiği şirket |
| `default_currency` | varchar | 140 | Fatura para birimi |
| `default_price_list` | varchar | 140 | Fiyat listesi |
| `language` | varchar | 140 | Baskı dili |
| `website` | varchar | 140 | Web sitesi |
| `customer_primary_contact` | varchar | 140 | Müşterinin ana ilgili kişisi |
| `mobile_no` | varchar | 140 | Cep numarası |
| `email_id` | varchar | 140 | E-posta kimliği |
| `customer_primary_address` | varchar | 140 | Müşterinin ana adresi |
| `primary_address` | longtext |  | Ana adres |
| `payment_terms` | varchar | 140 | Ödeme koşulu şablonu |
| `customer_details` | text |  | Müşteri ayrıntıları |
| `market_segment` | varchar | 140 | Pazar bölümü |
| `industry` | varchar | 140 | Sektör |
| `is_frozen` | tinyint |  | Dondurulmuş mu? |
| `on_hold` | tinyint |  | Müşteriyi engelle |
| `release_date` | date |  | Serbest bırakma tarihi |
| `loyalty_program` | varchar | 140 | Sadakat programı |
| `loyalty_program_tier` | varchar | 140 | Sadakat programı seviyesi |
| `default_sales_partner` | varchar | 140 | Satış ortağı |
| `default_commission_rate` | decimal | 21,9 | Komisyon oranı |
| `customer_pos_id` | varchar | 140 | Müşterinin POS numarası |
| `so_required` | tinyint |  | Siparişsiz satış faturasına izin ver |
| `dn_required` | tinyint |  | İrsaliyesiz satış faturasına izin ver |
| `tax_withholding_category` | varchar | 140 | Stopaj kategorisi |
| `opportunity_name` | varchar | 140 | Satış fırsatı |
| `restrict_to_companies` | tinyint |  | Şirketlerle sınırla |
| `prospect_name` | varchar | 140 | Potansiyel müşteri |
| `first_name` | varchar | 140 | Ad |
| `last_name` | varchar | 140 | Soyadı |
| `tax_withholding_group` | varchar | 140 | Stopaj grubu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `gender` | [`tabGender`](18-adres-iletisim.md#tabgender) | name ile eşleşir |
| `default_bank_account` | [`tabBank Account`](03-odeme-banka.md#tabbank-account) | name ile eşleşir |
| `lead_name` | [`tabLead`](07-crm.md#tablead) | name ile eşleşir |
| `account_manager` | [`tabUser`](19-sistem.md#tabuser) | name ile eşleşir |
| `customer_group` | [`tabCustomer Group`](#tabcustomer-group) | name ile eşleşir |
| `territory` | [`tabTerritory`](#tabterritory) | name ile eşleşir |
| `tax_category` | [`tabTax Category`](02-fatura-vergi.md#tabtax-category) | name ile eşleşir |
| `represents_company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `default_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `default_price_list` | [`tabPrice List`](05-fiyat-iskonto.md#tabprice-list) | name ile eşleşir |
| `language` | [`tabLanguage`](18-adres-iletisim.md#tablanguage) | name ile eşleşir |
| `customer_primary_contact` | [`tabContact`](18-adres-iletisim.md#tabcontact) | name ile eşleşir |
| `customer_primary_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `payment_terms` | [`tabPayment Terms Template`](03-odeme-banka.md#tabpayment-terms-template) | name ile eşleşir |
| `market_segment` | [`tabMarket Segment`](07-crm.md#tabmarket-segment) | name ile eşleşir |
| `industry` | [`tabIndustry Type`](#tabindustry-type) | name ile eşleşir |
| `loyalty_program` | [`tabLoyalty Program`](04-perakende.md#tabloyalty-program) | name ile eşleşir |
| `default_sales_partner` | [`tabSales Partner`](#tabsales-partner) | name ile eşleşir |
| `tax_withholding_category` | [`tabTax Withholding Category`](02-fatura-vergi.md#tabtax-withholding-category) | name ile eşleşir |
| `opportunity_name` | [`tabOpportunity`](07-crm.md#tabopportunity) | name ile eşleşir |
| `prospect_name` | [`tabProspect`](07-crm.md#tabprospect) | name ile eşleşir |
| `tax_withholding_group` | [`tabTax Withholding Group`](02-fatura-vergi.md#tabtax-withholding-group) | name ile eşleşir |
| `name` | [`tabAllowed To Transact With`](#taballowed-to-transact-with) | parent ile eşleşir, parentfield = 'companies' |
| `name` | [`tabParty Account`](03-odeme-banka.md#tabparty-account) | parent ile eşleşir, parentfield = 'accounts' |
| `name` | [`tabSales Team`](#tabsales-team) | parent ile eşleşir, parentfield = 'sales_team' |
| `name` | [`tabCustomer Credit Limit`](#tabcustomer-credit-limit) | parent ile eşleşir, parentfield = 'credit_limits' |
| `name` | [`tabCompany Restriction`](09-stok-tanim.md#tabcompany-restriction) | parent ile eşleşir, parentfield = 'allowed_companies' |
| `name` | [`tabSupplier Number At Customer`](#tabsupplier-number-at-customer) | parent ile eşleşir, parentfield = 'supplier_numbers' |

## tabCustomer Group

Müşteri grupları

> `name` değeri `customer_group_name` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `customer_group_name` | varchar | 140 | Müşteri grubu adı |
| `parent_customer_group` | varchar | 140 | Üst müşteri grubu |
| `is_group` | tinyint |  | Üst (grup) kayıt mı? |
| `default_price_list` | varchar | 140 | Varsayılan fiyat listesi |
| `payment_terms` | varchar | 140 | Varsayılan ödeme koşulu şablonu |
| `lft` | int |  | Ağaçtaki sol sıra değeri |
| `rgt` | int |  | Ağaçtaki sağ sıra değeri |
| `old_parent` | varchar | 140 | Önceki üst kayıt (sistem) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent_customer_group` | [`tabCustomer Group`](#tabcustomer-group) | name ile eşleşir |
| `default_price_list` | [`tabPrice List`](05-fiyat-iskonto.md#tabprice-list) | name ile eşleşir |
| `payment_terms` | [`tabPayment Terms Template`](03-odeme-banka.md#tabpayment-terms-template) | name ile eşleşir |
| `old_parent` | [`tabCustomer Group`](#tabcustomer-group) | name ile eşleşir |
| `name` | [`tabParty Account`](03-odeme-banka.md#tabparty-account) | parent ile eşleşir, parentfield = 'accounts' |
| `name` | [`tabCustomer Credit Limit`](#tabcustomer-credit-limit) | parent ile eşleşir, parentfield = 'credit_limits' |

## tabCustomer Credit Limit

Müşterinin şirket bazındaki kredi limitleri

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

> Sürüm 15 içinde olmayan alanlar: `overdue_billing_threshold`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `parent` | varchar | 140 | Bağlı olduğu kaydın adı |
| `parenttype` | varchar | 140 | Bağlı olduğu belge türü |
| `parentfield` | varchar | 140 | Üst belgedeki satır alanının adı |
| `idx` | int |  | Satır sırası |
| `credit_limit` | decimal | 21,9 | Kredi limiti |
| `overdue_billing_threshold` | decimal | 21,9 | Gecikme sınırı |
| `company` | varchar | 140 | Şirket |
| `bypass_credit_limit_check` | tinyint |  | Satış siparişinde kredi limiti denetimini atla |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabCustomer`](#tabcustomer) | name ile eşleşir, parenttype = 'Customer' |
| `parent` | [`tabCustomer Group`](#tabcustomer-group) | name ile eşleşir, parenttype = 'Customer Group' |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |

## tabSupplier Number At Customer

Müşterinin bize verdiği tedarikçi numaraları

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
| `supplier_number` | varchar | 140 | Tedarikçi numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabCustomer`](#tabcustomer) | name ile eşleşir, parenttype = 'Customer' |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |

## tabAllowed To Transact With

Grup içi carinin işlem yapabildiği şirketler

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
| `company` | varchar | 140 | Şirket |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabSupplier`](08-satinalma.md#tabsupplier) | name ile eşleşir, parenttype = 'Supplier' |
| `parent` | [`tabCustomer`](#tabcustomer) | name ile eşleşir, parenttype = 'Customer' |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |

## tabParty Specific Item

Cariye özel stok kısıtları

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `party_type` | varchar | 140 | Cari türü (`Customer` Müşteri, `Customer Group` Müşteri grubu, `Supplier` Tedarikçi, `Supplier Group` Tedarikçi grubu) |
| `party` | varchar | 140 | Cari adı; belge türü `party_type` alanında |
| `restrict_based_on` | varchar | 140 | Stok kısıtında esas alınan (`Item` Stok, `Item Group` Stok grubu, `Brand` Marka) |
| `based_on_value` | varchar | 140 | Esas alınan değer; belge türü `restrict_based_on` alanında |

## tabQuotation

Satış teklifi

> `name` numara serisinden gelir, örnek seri: `SAL-QTN-.YYYY.-`

> Sürüm 15 içinde olmayan alanlar: `utm_campaign`, `utm_source`, `utm_medium`, `utm_content`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `naming_series` | varchar | 140 | Belge serisi |
| `quotation_to` | varchar | 140 | Teklifin verildiği taraf |
| `party_name` | varchar | 140 | Cari; belge türü `quotation_to` alanında |
| `customer_name` | varchar | 140 | Müşteri adı |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `company` | varchar | 140 | Şirket |
| `transaction_date` | date |  | Tarih |
| `valid_till` | date |  | Geçerlilik sonu |
| `order_type` | varchar | 140 | Sipariş türü (`Sales` Satış, `Maintenance` Bakım, `Shopping Cart` Alışveriş sepeti) |
| `customer_address` | varchar | 140 | Müşteri adresi |
| `address_display` | longtext |  | Adres |
| `contact_person` | varchar | 140 | İlgili kişi (görünen ad) |
| `contact_display` | text |  | İlgili kişi |
| `contact_mobile` | text |  | Cep numarası |
| `contact_email` | varchar | 140 | İlgili kişinin e-postası |
| `shipping_address_name` | varchar | 140 | Teslimat adresi bilgisi |
| `shipping_address` | longtext |  | Teslimat adresi bilgisi |
| `customer_group` | varchar | 140 | Müşteri grubu |
| `territory` | varchar | 140 | Bölge |
| `currency` | varchar | 140 | Para birimi |
| `conversion_rate` | decimal | 21,9 | Döviz kuru |
| `selling_price_list` | varchar | 140 | Fiyat listesi |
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
| `taxes_and_charges` | varchar | 140 | Satış vergi ve masraf şablonu |
| `other_charges_calculation` | longtext |  | Vergi ve masraf hesabı |
| `base_total_taxes_and_charges` | decimal | 21,9 | Vergi ve masraflar toplamı (şirket para birimi) |
| `total_taxes_and_charges` | decimal | 21,9 | Vergi ve masraflar toplamı |
| `coupon_code` | varchar | 140 | Kupon kodu |
| `referral_sales_partner` | varchar | 140 | Yönlendiren satış ortağı |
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
| `payment_terms_template` | varchar | 140 | Ödeme koşulu şablonu |
| `tc_name` | varchar | 140 | Koşullar |
| `terms` | longtext |  | Koşulların ayrıntısı |
| `letter_head` | varchar | 140 | Antet |
| `group_same_items` | tinyint |  | Aynı stokları grupla |
| `select_print_heading` | varchar | 140 | Baskı başlığı |
| `language` | varchar | 140 | Baskı dili |
| `auto_repeat` | varchar | 140 | Otomatik tekrar kaydı |
| `order_lost_reason` | text |  | Ayrıntılı neden |
| `status` | varchar | 140 | Durum (`Draft` Taslak, `Open` Açık, `Replied` Yanıtlandı, `Partially Ordered` Kısmen sipariş edildi, `Ordered` Sipariş edildi, `Lost` Kaybedildi, `Cancelled` İptal edildi, `Expired` Süresi doldu) |
| `enq_det` | text |  | Fırsat satırı |
| `supplier_quotation` | varchar | 140 | Tedarikçi teklifi |
| `opportunity` | varchar | 140 | Satış fırsatı |
| `company_address` | varchar | 140 | Şirket adresi adı |
| `company_address_display` | longtext |  | Şirket adresi |
| `scan_barcode` | varchar | 140 | Barkod okutma alanı |
| `incoterm` | varchar | 140 | Teslim şekli (Incoterm) |
| `named_place` | varchar | 140 | Teslim yeri |
| `utm_campaign` | varchar | 140 | Kampanya |
| `utm_source` | varchar | 140 | Kaynak |
| `utm_medium` | varchar | 140 | İletişim yolu |
| `utm_content` | varchar | 140 | İçerik |
| `disable_rounded_total` | tinyint |  | Yuvarlanmış toplamı kapat |
| `company_contact_person` | varchar | 140 | Şirketteki ilgili kişi |
| `has_unit_price_items` | tinyint |  | Yalnızca birim fiyatlı satır var |
| `title` | varchar | 140 | Başlık |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `quotation_to` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |
| `amended_from` | [`tabQuotation`](#tabquotation) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `customer_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | name ile eşleşir |
| `shipping_address_name` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `customer_group` | [`tabCustomer Group`](#tabcustomer-group) | name ile eşleşir |
| `territory` | [`tabTerritory`](#tabterritory) | name ile eşleşir |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `selling_price_list` | [`tabPrice List`](05-fiyat-iskonto.md#tabprice-list) | name ile eşleşir |
| `price_list_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `tax_category` | [`tabTax Category`](02-fatura-vergi.md#tabtax-category) | name ile eşleşir |
| `shipping_rule` | [`tabShipping Rule`](05-fiyat-iskonto.md#tabshipping-rule) | name ile eşleşir |
| `taxes_and_charges` | [`tabSales Taxes and Charges Template`](02-fatura-vergi.md#tabsales-taxes-and-charges-template) | name ile eşleşir |
| `coupon_code` | [`tabCoupon Code`](05-fiyat-iskonto.md#tabcoupon-code) | name ile eşleşir |
| `referral_sales_partner` | [`tabSales Partner`](#tabsales-partner) | name ile eşleşir |
| `payment_terms_template` | [`tabPayment Terms Template`](03-odeme-banka.md#tabpayment-terms-template) | name ile eşleşir |
| `tc_name` | [`tabTerms and Conditions`](#tabterms-and-conditions) | name ile eşleşir |
| `letter_head` | [`tabLetter Head`](18-adres-iletisim.md#tabletter-head) | name ile eşleşir |
| `language` | [`tabLanguage`](18-adres-iletisim.md#tablanguage) | name ile eşleşir |
| `auto_repeat` | [`tabAuto Repeat`](19-sistem.md#tabauto-repeat) | name ile eşleşir |
| `supplier_quotation` | [`tabSupplier Quotation`](08-satinalma.md#tabsupplier-quotation) | name ile eşleşir |
| `opportunity` | [`tabOpportunity`](07-crm.md#tabopportunity) | name ile eşleşir |
| `company_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `incoterm` | [`tabIncoterm`](10-stok-hareket.md#tabincoterm) | name ile eşleşir |
| `company_contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | name ile eşleşir |
| `name` | [`tabQuotation Item`](#tabquotation-item) | parent ile eşleşir, parentfield = 'items' |
| `name` | [`tabPricing Rule Detail`](05-fiyat-iskonto.md#tabpricing-rule-detail) | parent ile eşleşir, parentfield = 'pricing_rules' |
| `name` | [`tabSales Taxes and Charges`](02-fatura-vergi.md#tabsales-taxes-and-charges) | parent ile eşleşir, parentfield = 'taxes' |
| `name` | [`tabPayment Schedule`](03-odeme-banka.md#tabpayment-schedule) | parent ile eşleşir, parentfield = 'payment_schedule' |
| `name` | [`tabQuotation Lost Reason Detail`](#tabquotation-lost-reason-detail) | parent ile eşleşir, parentfield = 'lost_reasons' |
| `name` | [`tabPacked Item`](10-stok-hareket.md#tabpacked-item) | parent ile eşleşir, parentfield = 'packed_items' |
| `name` | [`tabCompetitor Detail`](07-crm.md#tabcompetitor-detail) | parent ile eşleşir, parentfield = 'competitors' |
| `name` | [`tabItem Wise Tax Detail`](02-fatura-vergi.md#tabitem-wise-tax-detail) | parent ile eşleşir, parentfield = 'item_wise_tax_details' |

## tabQuotation Item

Satış teklifinin stok satırları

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
| `customer_item_code` | varchar | 140 | Müşterinin stok kodu |
| `item_name` | varchar | 140 | Stok adı |
| `description` | longtext |  | Açıklama |
| `image` | text |  | Resim |
| `qty` | decimal | 21,9 | Toplam miktar değeri |
| `stock_uom` | varchar | 140 | Stok birimi |
| `uom` | varchar | 140 | Birim |
| `conversion_factor` | decimal | 21,9 | Birim çevrim katsayısı |
| `stock_qty` | decimal | 21,9 | Stok birimiyle miktar |
| `price_list_rate` | decimal | 21,9 | Liste fiyatı |
| `base_price_list_rate` | decimal | 21,9 | Liste fiyatı (şirket para birimi) |
| `margin_type` | varchar | 140 | Marj türü (`Percentage` Yüzde, `Amount` Tutar) |
| `margin_rate_or_amount` | decimal | 21,9 | Marj oranı veya tutarı |
| `rate_with_margin` | decimal | 21,9 | Marjlı fiyat |
| `discount_percentage` | decimal | 21,9 | Marjlı liste fiyatına uygulanan indirim yüzdesi |
| `discount_amount` | decimal | 21,9 | İndirim tutarı |
| `base_rate_with_margin` | decimal | 21,9 | Marjlı fiyat (şirket para birimi) |
| `rate` | decimal | 21,9 | Birim fiyat |
| `net_rate` | decimal | 21,9 | Net fiyat |
| `amount` | decimal | 21,9 | Tutar |
| `net_amount` | decimal | 21,9 | Net tutar |
| `base_rate` | decimal | 21,9 | Birim fiyat (şirket para birimi) |
| `base_net_rate` | decimal | 21,9 | Net fiyat (şirket para birimi) |
| `base_amount` | decimal | 21,9 | Tutar (şirket para birimi) |
| `base_net_amount` | decimal | 21,9 | Net tutar (şirket para birimi) |
| `pricing_rules` | text |  | Fiyat kuralları |
| `is_free_item` | tinyint |  | Bedelsiz mi? |
| `weight_per_unit` | decimal | 21,9 | Birim başına ağırlık |
| `total_weight` | decimal | 21,9 | Toplam ağırlık |
| `weight_uom` | varchar | 140 | Ağırlık birimi |
| `warehouse` | varchar | 140 | Depo |
| `projected_qty` | decimal | 21,9 | Öngörülen miktar |
| `actual_qty` | decimal | 21,9 | Miktar (depo) |
| `prevdoc_doctype` | varchar | 140 | Bağlı belgenin türü |
| `prevdoc_docname` | varchar | 140 | Bağlı belgenin adı; belge türü `prevdoc_doctype` alanında |
| `item_tax_rate` | longtext |  | Stokun vergi oranı |
| `item_tax_template` | varchar | 140 | Stok vergi şablonu |
| `page_break` | tinyint |  | Sayfa sonu |
| `item_group` | varchar | 140 | Stok grubu |
| `brand` | varchar | 140 | Marka |
| `additional_notes` | text |  | Ek notlar |
| `blanket_order` | varchar | 140 | Çerçeve sipariş |
| `blanket_order_rate` | decimal | 21,9 | Çerçeve sipariş fiyatı |
| `against_blanket_order` | tinyint |  | Çerçeve siparişe bağlı |
| `valuation_rate` | decimal | 21,9 | Değerleme fiyatı |
| `gross_profit` | decimal | 21,9 | Brüt kazanç |
| `stock_uom_rate` | decimal | 21,9 | Stok birimi fiyatı |
| `is_alternative` | tinyint |  | Alternatif mi? |
| `has_alternative_item` | tinyint |  | Alternatif stoku var |
| `distributed_discount_amount` | decimal | 21,9 | Satıra dağıtılan indirim |
| `mapped_additional_discount_amount` | decimal | 21,9 | Stok birimi başına ek indirim |
| `company_total_stock` | decimal | 21,9 | Miktar (şirket) |
| `ordered_qty` | decimal | 21,9 | Sipariş edilen miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabQuotation`](#tabquotation) | name ile eşleşir, parenttype = 'Quotation' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `weight_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `prevdoc_doctype` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |
| `item_tax_template` | [`tabItem Tax Template`](02-fatura-vergi.md#tabitem-tax-template) | name ile eşleşir |
| `item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | name ile eşleşir |
| `brand` | [`tabBrand`](09-stok-tanim.md#tabbrand) | name ile eşleşir |
| `blanket_order` | [`tabBlanket Order`](#tabblanket-order) | name ile eşleşir |

## tabQuotation Lost Reason

Teklifin kaybedilme nedenleri

> `name` değeri `order_lost_reason` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `order_lost_reason` | varchar | 140 | Teklifin kaybedilme nedeni |

## tabQuotation Lost Reason Detail

Teklifte seçilen kaybedilme nedenleri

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
| `lost_reason` | varchar | 140 | Teklifin kaybedilme nedeni |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabQuotation`](#tabquotation) | name ile eşleşir, parenttype = 'Quotation' |
| `lost_reason` | [`tabQuotation Lost Reason`](#tabquotation-lost-reason) | name ile eşleşir |

## tabSales Order

Satış siparişi

> `name` numara serisinden gelir, örnek seri: `SAL-ORD-.YYYY.-`

> Sürüm 15 içinde olmayan alanlar: `advance_payment_status`, `utm_medium`, `utm_content`, `utm_source`, `utm_campaign`, `is_subcontracted`, `transaction_time`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `naming_series` | varchar | 140 | Belge serisi |
| `customer` | varchar | 140 | Müşteri |
| `customer_name` | varchar | 140 | Müşteri adı |
| `order_type` | varchar | 140 | Sipariş türü (`Sales` Satış, `Maintenance` Bakım, `Shopping Cart` Alışveriş sepeti) |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `company` | varchar | 140 | Şirket |
| `transaction_date` | date |  | Tarih |
| `delivery_date` | date |  | Teslim tarihi |
| `po_no` | varchar | 140 | Müşterinin satınalma siparişi |
| `po_date` | date |  | Müşterinin satınalma siparişi tarihi |
| `tax_id` | varchar | 140 | Vergi numarası |
| `customer_address` | varchar | 140 | Müşteri adresi |
| `address_display` | longtext |  | Adres |
| `contact_person` | varchar | 140 | İlgili kişi (görünen ad) |
| `contact_display` | text |  | İlgili kişi |
| `contact_mobile` | text |  | Cep numarası |
| `contact_email` | varchar | 140 | İlgili kişinin e-postası |
| `company_address_display` | longtext |  | Şirket adresi |
| `company_address` | varchar | 140 | Şirket adresi adı |
| `shipping_address_name` | varchar | 140 | Teslimat adresi adı |
| `shipping_address` | longtext |  | Teslimat adresi bilgisi |
| `customer_group` | varchar | 140 | Müşteri grubu |
| `territory` | varchar | 140 | Bölge |
| `currency` | varchar | 140 | Para birimi |
| `conversion_rate` | decimal | 21,9 | Döviz kuru |
| `selling_price_list` | varchar | 140 | Fiyat listesi |
| `price_list_currency` | varchar | 140 | Fiyat listesinin para birimi |
| `plc_conversion_rate` | decimal | 21,9 | Fiyat listesi kuru |
| `ignore_pricing_rule` | tinyint |  | Fiyat kuralını uygulama |
| `set_warehouse` | varchar | 140 | Kaynak depoyu toplu ata |
| `scan_barcode` | varchar | 140 | Barkod okutma alanı |
| `total_qty` | decimal | 21,9 | Toplam miktar |
| `base_total` | decimal | 21,9 | Toplam (şirket para birimi) |
| `base_net_total` | decimal | 21,9 | Net toplam (şirket para birimi) |
| `total` | decimal | 21,9 | Toplam |
| `net_total` | decimal | 21,9 | Net toplam |
| `total_net_weight` | decimal | 21,9 | Toplam net ağırlık |
| `tax_category` | varchar | 140 | Vergi kategorisi |
| `shipping_rule` | varchar | 140 | Kargo kuralı |
| `taxes_and_charges` | varchar | 140 | Satış vergi ve masraf şablonu |
| `other_charges_calculation` | longtext |  | Vergi ve masraf hesabı |
| `base_total_taxes_and_charges` | decimal | 21,9 | Vergi ve masraflar toplamı (şirket para birimi) |
| `total_taxes_and_charges` | decimal | 21,9 | Vergi ve masraflar toplamı |
| `loyalty_points` | int |  | Sadakat puanı |
| `loyalty_amount` | decimal | 21,9 | Sadakat puanı tutarı |
| `coupon_code` | varchar | 140 | Kupon kodu |
| `apply_discount_on` | varchar | 140 | Ek indirimin uygulanacağı tutar (`Grand Total` Genel toplam, `Net Total` Net toplam) |
| `base_discount_amount` | decimal | 21,9 | Ek indirim tutarı |
| `additional_discount_percentage` | decimal | 21,9 | Ek indirim yüzdesi |
| `discount_amount` | decimal | 21,9 | Ek indirim tutarı |
| `base_grand_total` | decimal | 21,9 | Genel toplam |
| `base_rounding_adjustment` | decimal | 21,9 | Yuvarlama düzeltmesi |
| `base_rounded_total` | decimal | 21,9 | Yuvarlanmış toplam |
| `base_in_words` | varchar | 240 | Yazıyla |
| `grand_total` | decimal | 21,9 | Genel toplam |
| `rounding_adjustment` | decimal | 21,9 | Yuvarlama düzeltmesi |
| `rounded_total` | decimal | 21,9 | Yuvarlanmış toplam |
| `in_words` | varchar | 240 | Yazıyla |
| `advance_paid` | decimal | 21,9 | Ödenen avans |
| `payment_terms_template` | varchar | 140 | Ödeme koşulu şablonu |
| `tc_name` | varchar | 140 | Koşullar |
| `terms` | longtext |  | Şartlar ve koşulların ayrıntısı |
| `inter_company_order_reference` | varchar | 140 | Şirketler arası sipariş bağlantısı |
| `project` | varchar | 140 | Proje |
| `party_account_currency` | varchar | 140 | Cari hesabın para birimi |
| `language` | varchar | 140 | Baskı dili |
| `letter_head` | varchar | 140 | Antet |
| `select_print_heading` | varchar | 140 | Baskı başlığı |
| `group_same_items` | tinyint |  | Aynı stokları grupla |
| `status` | varchar | 140 | Durum (`Draft` Taslak, `On Hold` Beklemede, `To Pay` Ödenecek, `To Deliver and Bill` Teslim edilecek ve faturalanacak, `To Bill` Faturalanacak, `To Deliver` Teslim edilecek, `Completed` Tamamlandı, `Cancelled` İptal edildi, `Closed` Kapatıldı) |
| `delivery_status` | varchar | 140 | Teslimat durumu (`Not Delivered` Teslim edilmedi, `Fully Delivered` Tamamen teslim edildi, `Partly Delivered` Kısmen teslim edildi, `Closed` Kapatıldı, `Not Applicable` Uygulanmaz) |
| `per_delivered` | decimal | 21,9 | Teslim edilen yüzde |
| `per_billed` | decimal | 21,9 | Faturalanan tutar yüzdesi |
| `billing_status` | varchar | 140 | Faturalama durumu (`Not Billed` Faturalanmadı, `Fully Billed` Tamamen faturalandı, `Partly Billed` Kısmen faturalandı, `Closed` Kapatıldı) |
| `sales_partner` | varchar | 140 | Satış ortağı |
| `commission_rate` | decimal | 21,9 | Komisyon oranı |
| `total_commission` | decimal | 21,9 | Toplam komisyon |
| `from_date` | date |  | Başlangıç tarihi |
| `to_date` | date |  | Bitiş tarihi bilgisi |
| `auto_repeat` | varchar | 140 | Otomatik tekrar kaydı |
| `contact_phone` | varchar | 140 | Telefon |
| `skip_delivery_note` | tinyint |  | İrsaliyeyi atla |
| `is_internal_customer` | tinyint |  | Grup içi müşteri mi? |
| `represents_company` | varchar | 140 | Temsil ettiği şirket |
| `disable_rounded_total` | tinyint |  | Yuvarlanmış toplamı kapat |
| `dispatch_address_name` | varchar | 140 | Sevk adresi adı |
| `dispatch_address` | longtext |  | Sevk adresi |
| `amount_eligible_for_commission` | decimal | 21,9 | Komisyona esas tutar |
| `per_picked` | decimal | 21,9 | Toplanan yüzde |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `incoterm` | varchar | 140 | Teslim şekli (Incoterm) |
| `named_place` | varchar | 140 | Teslim yeri |
| `reserve_stock` | tinyint |  | Stoku rezerve et |
| `advance_payment_status` | varchar | 140 | Avans ödeme durumu (`Not Requested` İstenmedi, `Requested` İstendi, `Partially Paid` Kısmen ödendi, `Fully Paid` Tamamen ödendi) |
| `utm_medium` | varchar | 140 | İletişim yolu |
| `utm_content` | varchar | 140 | İçerik |
| `utm_source` | varchar | 140 | Kaynak |
| `utm_campaign` | varchar | 140 | Kampanya |
| `company_contact_person` | varchar | 140 | Şirketteki ilgili kişi |
| `has_unit_price_items` | tinyint |  | Yalnızca birim fiyatlı satır var |
| `is_subcontracted` | tinyint |  | Fason mu? |
| `transaction_time` | time | 6 | Saat bilgisi |
| `ignore_default_payment_terms_template` | tinyint |  | Varsayılan ödeme koşulunu kullanma |
| `title` | varchar | 140 | Başlık |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `customer` | [`tabCustomer`](#tabcustomer) | name ile eşleşir |
| `amended_from` | [`tabSales Order`](#tabsales-order) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `customer_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | name ile eşleşir |
| `company_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `shipping_address_name` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `customer_group` | [`tabCustomer Group`](#tabcustomer-group) | name ile eşleşir |
| `territory` | [`tabTerritory`](#tabterritory) | name ile eşleşir |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `selling_price_list` | [`tabPrice List`](05-fiyat-iskonto.md#tabprice-list) | name ile eşleşir |
| `price_list_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `set_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `tax_category` | [`tabTax Category`](02-fatura-vergi.md#tabtax-category) | name ile eşleşir |
| `shipping_rule` | [`tabShipping Rule`](05-fiyat-iskonto.md#tabshipping-rule) | name ile eşleşir |
| `taxes_and_charges` | [`tabSales Taxes and Charges Template`](02-fatura-vergi.md#tabsales-taxes-and-charges-template) | name ile eşleşir |
| `coupon_code` | [`tabCoupon Code`](05-fiyat-iskonto.md#tabcoupon-code) | name ile eşleşir |
| `payment_terms_template` | [`tabPayment Terms Template`](03-odeme-banka.md#tabpayment-terms-template) | name ile eşleşir |
| `tc_name` | [`tabTerms and Conditions`](#tabterms-and-conditions) | name ile eşleşir |
| `inter_company_order_reference` | [`tabPurchase Order`](08-satinalma.md#tabpurchase-order) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `party_account_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `language` | [`tabLanguage`](18-adres-iletisim.md#tablanguage) | name ile eşleşir |
| `letter_head` | [`tabLetter Head`](18-adres-iletisim.md#tabletter-head) | name ile eşleşir |
| `sales_partner` | [`tabSales Partner`](#tabsales-partner) | name ile eşleşir |
| `auto_repeat` | [`tabAuto Repeat`](19-sistem.md#tabauto-repeat) | name ile eşleşir |
| `represents_company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `dispatch_address_name` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `incoterm` | [`tabIncoterm`](10-stok-hareket.md#tabincoterm) | name ile eşleşir |
| `company_contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | name ile eşleşir |
| `name` | [`tabSales Order Item`](#tabsales-order-item) | parent ile eşleşir, parentfield = 'items' |
| `name` | [`tabPricing Rule Detail`](05-fiyat-iskonto.md#tabpricing-rule-detail) | parent ile eşleşir, parentfield = 'pricing_rules' |
| `name` | [`tabSales Taxes and Charges`](02-fatura-vergi.md#tabsales-taxes-and-charges) | parent ile eşleşir, parentfield = 'taxes' |
| `name` | [`tabPacked Item`](10-stok-hareket.md#tabpacked-item) | parent ile eşleşir, parentfield = 'packed_items' |
| `name` | [`tabPayment Schedule`](03-odeme-banka.md#tabpayment-schedule) | parent ile eşleşir, parentfield = 'payment_schedule' |
| `name` | [`tabSales Team`](#tabsales-team) | parent ile eşleşir, parentfield = 'sales_team' |
| `name` | [`tabItem Wise Tax Detail`](02-fatura-vergi.md#tabitem-wise-tax-detail) | parent ile eşleşir, parentfield = 'item_wise_tax_details' |

## tabSales Order Item

Satış siparişinin stok satırları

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
| `customer_item_code` | varchar | 140 | Müşterinin stok kodu |
| `ensure_delivery_based_on_produced_serial_no` | tinyint |  | Teslimatı üretilen seri numarasına göre yap |
| `item_name` | varchar | 140 | Stok adı |
| `description` | longtext |  | Açıklama |
| `delivery_date` | date |  | Teslim tarihi |
| `image` | text |  | Resim |
| `qty` | decimal | 21,9 | Toplam miktar değeri |
| `stock_uom` | varchar | 140 | Stok birimi |
| `uom` | varchar | 140 | Birim |
| `conversion_factor` | decimal | 21,9 | Birim çevrim katsayısı |
| `stock_qty` | decimal | 21,9 | Stok birimiyle miktar |
| `price_list_rate` | decimal | 21,9 | Liste fiyatı |
| `base_price_list_rate` | decimal | 21,9 | Liste fiyatı (şirket para birimi) |
| `margin_type` | varchar | 140 | Marj türü (`Percentage` Yüzde, `Amount` Tutar) |
| `margin_rate_or_amount` | decimal | 21,9 | Marj oranı veya tutarı |
| `rate_with_margin` | decimal | 21,9 | Marjlı fiyat |
| `discount_percentage` | decimal | 21,9 | Marjlı liste fiyatına uygulanan indirim yüzdesi |
| `discount_amount` | decimal | 21,9 | İndirim tutarı |
| `base_rate_with_margin` | decimal | 21,9 | Marjlı fiyat (şirket para birimi) |
| `rate` | decimal | 21,9 | Birim fiyat |
| `amount` | decimal | 21,9 | Tutar |
| `base_rate` | decimal | 21,9 | Temel fiyat (şirket para birimi) |
| `base_amount` | decimal | 21,9 | Tutar (şirket para birimi) |
| `pricing_rules` | text |  | Fiyat kuralları |
| `is_free_item` | tinyint |  | Bedelsiz mi? |
| `net_rate` | decimal | 21,9 | Net fiyat |
| `net_amount` | decimal | 21,9 | Net tutar |
| `base_net_rate` | decimal | 21,9 | Net fiyat (şirket para birimi) |
| `base_net_amount` | decimal | 21,9 | Net tutar (şirket para birimi) |
| `delivered_by_supplier` | tinyint |  | Tedarikçi müşteriye teslim ediyor |
| `supplier` | varchar | 140 | Tedarikçi |
| `weight_per_unit` | decimal | 21,9 | Birim başına ağırlık |
| `total_weight` | decimal | 21,9 | Toplam ağırlık |
| `weight_uom` | varchar | 140 | Ağırlık birimi |
| `warehouse` | varchar | 140 | Kaynak depo |
| `target_warehouse` | varchar | 140 | Müşteri deposu (isteğe bağlı) |
| `prevdoc_docname` | varchar | 140 | Satış teklifi |
| `brand` | varchar | 140 | Marka adı |
| `item_group` | varchar | 140 | Stok grubu |
| `billed_amt` | decimal | 21,9 | Fatura edilen tutar |
| `valuation_rate` | decimal | 21,9 | Değerleme fiyatı |
| `gross_profit` | decimal | 21,9 | Brüt kazanç |
| `blanket_order` | varchar | 140 | Çerçeve sipariş |
| `blanket_order_rate` | decimal | 21,9 | Çerçeve sipariş fiyatı |
| `projected_qty` | decimal | 21,9 | Öngörülen miktar |
| `actual_qty` | decimal | 21,9 | Miktar (depo) |
| `ordered_qty` | decimal | 21,9 | Sipariş edilen miktar |
| `delivered_qty` | decimal | 21,9 | Teslim edilen miktar |
| `work_order_qty` | decimal | 21,9 | İş emri miktarı |
| `returned_qty` | decimal | 21,9 | İade edilen miktar |
| `item_tax_template` | varchar | 140 | Stok vergi şablonu |
| `page_break` | tinyint |  | Sayfa sonu |
| `planned_qty` | decimal | 21,9 | Planlanan toplam miktar |
| `produced_qty` | decimal | 21,9 | Üretilen toplam miktar |
| `item_tax_rate` | longtext |  | Stokun vergi oranı |
| `transaction_date` | date |  | Satış siparişi tarihi |
| `additional_notes` | text |  | Ek notlar |
| `against_blanket_order` | tinyint |  | Çerçeve siparişe bağlı |
| `bom_no` | varchar | 140 | Ürün ağacı numarası |
| `stock_uom_rate` | decimal | 21,9 | Stok birimi fiyatı |
| `grant_commission` | tinyint |  | Komisyon ver |
| `picked_qty` | decimal | 21,9 | Toplanan miktar (stok biriminde) |
| `purchase_order` | varchar | 140 | Satınalma siparişi |
| `purchase_order_item` | varchar | 140 | Satınalma siparişi satırı |
| `quotation_item` | varchar | 140 | Teklif satırı |
| `material_request` | varchar | 140 | Malzeme talebi |
| `material_request_item` | varchar | 140 | Malzeme talebi satırı |
| `reserve_stock` | tinyint |  | Stoku rezerve et |
| `stock_reserved_qty` | decimal | 21,9 | Rezerve edilen stok miktarı (stok biriminde) |
| `production_plan_qty` | decimal | 21,9 | Üretim planı miktarı |
| `is_stock_item` | tinyint |  | Stoklu ürün mü? |
| `distributed_discount_amount` | decimal | 21,9 | Satıra dağıtılan indirim |
| `mapped_additional_discount_amount` | decimal | 21,9 | Stok birimi başına ek indirim |
| `company_total_stock` | decimal | 21,9 | Miktar (şirket) |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `project` | varchar | 140 | Proje |
| `subcontracted_qty` | decimal | 21,9 | Fasona verilen toplam miktar |
| `fg_item` | varchar | 140 | Mamul |
| `fg_item_qty` | decimal | 21,9 | Mamul miktarı |
| `requested_qty` | decimal | 21,9 | Talep edilen miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabSales Order`](#tabsales-order) | name ile eşleşir, parenttype = 'Sales Order' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `supplier` | [`tabSupplier`](08-satinalma.md#tabsupplier) | name ile eşleşir |
| `weight_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `target_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `prevdoc_docname` | [`tabQuotation`](#tabquotation) | name ile eşleşir |
| `brand` | [`tabBrand`](09-stok-tanim.md#tabbrand) | name ile eşleşir |
| `item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | name ile eşleşir |
| `blanket_order` | [`tabBlanket Order`](#tabblanket-order) | name ile eşleşir |
| `item_tax_template` | [`tabItem Tax Template`](02-fatura-vergi.md#tabitem-tax-template) | name ile eşleşir |
| `bom_no` | [`tabBOM`](12-uretim.md#tabbom) | name ile eşleşir |
| `purchase_order` | [`tabPurchase Order`](08-satinalma.md#tabpurchase-order) | name ile eşleşir |
| `material_request` | [`tabMaterial Request`](10-stok-hareket.md#tabmaterial-request) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `fg_item` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |

## tabDelivery Schedule Item

Satış siparişinin teslimat takvimi

> Sürüm 15 içinde yok, 16 ile geldi.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `item_code` | varchar | 140 | Stok kodu |
| `qty` | decimal | 21,9 | Miktar |
| `conversion_factor` | decimal | 21,9 | Çevrim katsayısı |
| `stock_qty` | decimal | 21,9 | Stok miktarı |
| `delivery_date` | date |  | Teslim tarihi |
| `sales_order` | varchar | 140 | Satış siparişi |
| `sales_order_item` | varchar | 140 | Satış siparişi satırı |
| `warehouse` | varchar | 140 | Depo |
| `uom` | varchar | 140 | Birim |
| `stock_uom` | varchar | 140 | Stok birimi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `sales_order` | [`tabSales Order`](#tabsales-order) | name ile eşleşir |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |

## tabProforma Invoice

Proforma fatura

> `name` numara serisinden gelir, örnek seri: `PRO-.YYYY.-`

> Sürüm 15 içinde yok, 16 ile geldi.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `naming_series` | varchar | 140 | Belge serisi |
| `sales_order` | varchar | 140 | Satış siparişi |
| `customer` | varchar | 140 | Müşteri |
| `customer_name` | varchar | 140 | Müşteri adı |
| `proforma_date` | date |  | Tarih |
| `company` | varchar | 140 | Şirket |
| `currency` | varchar | 140 | Para birimi |
| `based_on` | varchar | 140 | Esas alınan (`Quantity` Miktar, `Amount` Tutar) |
| `hide_item_qty` | tinyint |  | Baskıda stok miktarını gizle |
| `total_qty` | decimal | 21,9 | Toplam miktar |
| `grand_total` | decimal | 21,9 | Genel toplam |
| `print_format` | varchar | 140 | Baskı biçimi |
| `letter_head` | varchar | 140 | Antet |
| `proforma_pdf` | text |  | Proforma PDF dosyası |
| `status` | varchar | 140 | Durum (`Draft` Taslak, `Issued` Verildi, `Cancelled` İptal edildi) |
| `sent_on` | datetime | 6 | Gönderilme zamanı |
| `emailed_to` | text |  | Gönderildiği e-posta |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `sales_order` | [`tabSales Order`](#tabsales-order) | name ile eşleşir |
| `customer` | [`tabCustomer`](#tabcustomer) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `letter_head` | [`tabLetter Head`](18-adres-iletisim.md#tabletter-head) | name ile eşleşir |
| `amended_from` | [`tabProforma Invoice`](#tabproforma-invoice) | name ile eşleşir |
| `name` | [`tabProforma Invoice Item`](#tabproforma-invoice-item) | parent ile eşleşir, parentfield = 'items' |

## tabProforma Invoice Item

Proforma faturanın stok satırları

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
| `description` | longtext |  | Açıklama |
| `qty` | decimal | 21,9 | Toplam miktar değeri |
| `uom` | varchar | 140 | Birim |
| `rate` | decimal | 21,9 | Birim fiyat |
| `amount` | decimal | 21,9 | Tutar |
| `so_detail` | varchar | 140 | Satış siparişi satırı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabProforma Invoice`](#tabproforma-invoice) | name ile eşleşir, parenttype = 'Proforma Invoice' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |

## tabProduct Bundle

Ürün paketleri (set)

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `new_item_code` | varchar | 140 | Üst stok |
| `description` | varchar | 140 | Açıklama |
| `disabled` | tinyint |  | Devre dışı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `new_item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `name` | [`tabProduct Bundle Item`](#tabproduct-bundle-item) | parent ile eşleşir, parentfield = 'items' |

## tabProduct Bundle Item

Ürün paketinin içindeki stoklar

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
| `item_code` | varchar | 140 | Stok |
| `qty` | decimal | 21,9 | Miktar |
| `description` | longtext |  | Açıklama |
| `rate` | decimal | 21,9 | Birim fiyat |
| `uom` | varchar | 140 | Birim |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabProduct Bundle`](#tabproduct-bundle) | name ile eşleşir, parenttype = 'Product Bundle' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |

## tabInstallation Note

Kurulum tutanağı

> `name` numara serisinden gelir, örnek seri: `MAT-INS-.YYYY.-`

> Sürüm 15 içinde olmayan alanlar: `project`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `naming_series` | varchar | 140 | Belge serisi |
| `customer` | varchar | 140 | Müşteri |
| `customer_address` | varchar | 140 | Müşteri adresi |
| `contact_person` | varchar | 140 | İlgili kişi (görünen ad) |
| `customer_name` | varchar | 140 | Adı |
| `address_display` | longtext |  | Adres |
| `contact_display` | text |  | İlgili kişi |
| `contact_mobile` | text |  | Cep numarası |
| `contact_email` | varchar | 140 | İlgili kişinin e-postası |
| `territory` | varchar | 140 | Bölge |
| `customer_group` | varchar | 140 | Müşteri grubu |
| `inst_date` | date |  | Kurulum tarihi |
| `inst_time` | time | 6 | Kurulum saati |
| `status` | varchar | 140 | Durum (`Draft` Taslak, `Submitted` Onaylandı, `Cancelled` İptal edildi) |
| `company` | varchar | 140 | Şirket |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `remarks` | text |  | Açıklamalar |
| `project` | varchar | 140 | Proje |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `customer` | [`tabCustomer`](#tabcustomer) | name ile eşleşir |
| `customer_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | name ile eşleşir |
| `territory` | [`tabTerritory`](#tabterritory) | name ile eşleşir |
| `customer_group` | [`tabCustomer Group`](#tabcustomer-group) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `amended_from` | [`tabInstallation Note`](#tabinstallation-note) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `name` | [`tabInstallation Note Item`](#tabinstallation-note-item) | parent ile eşleşir, parentfield = 'items' |

## tabInstallation Note Item

Kurulumu yapılan stoklar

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
| `serial_no` | text |  | Seri numarası |
| `qty` | decimal | 21,9 | Kurulan miktar |
| `description` | longtext |  | Açıklama |
| `prevdoc_detail_docname` | varchar | 140 | Bağlı belgenin satır numarası |
| `prevdoc_docname` | varchar | 140 | Bağlı belge numarası |
| `prevdoc_doctype` | varchar | 140 | Belge türü |
| `serial_and_batch_bundle` | varchar | 140 | Seri ve parti paketi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabInstallation Note`](#tabinstallation-note) | name ile eşleşir, parenttype = 'Installation Note' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `serial_and_batch_bundle` | [`tabSerial and Batch Bundle`](10-stok-hareket.md#tabserial-and-batch-bundle) | name ile eşleşir |

## tabSales Person

Satış elemanları

> `name` değeri `sales_person_name` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `sales_person_name` | varchar | 140 | Satış elemanı adı |
| `parent_sales_person` | varchar | 140 | Üst satış elemanı |
| `commission_rate` | varchar | 140 | Komisyon oranı |
| `is_group` | tinyint |  | Üst (grup) kayıt mı? |
| `enabled` | tinyint |  | Etkin |
| `employee` | varchar | 140 | Çalışan |
| `department` | varchar | 140 | Departman |
| `lft` | int |  | Ağaçtaki sol sıra değeri |
| `rgt` | int |  | Ağaçtaki sağ sıra değeri |
| `old_parent` | varchar | 140 | Önceki üst kayıt (sistem) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent_sales_person` | [`tabSales Person`](#tabsales-person) | name ile eşleşir |
| `employee` | [`tabEmployee`](17-sirket-personel.md#tabemployee) | name ile eşleşir |
| `department` | [`tabDepartment`](17-sirket-personel.md#tabdepartment) | name ile eşleşir |
| `name` | [`tabTarget Detail`](#tabtarget-detail) | parent ile eşleşir, parentfield = 'targets' |

## tabSales Team

Belgedeki satış ekibi ve prim payları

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
| `sales_person` | varchar | 140 | Satış elemanı |
| `contact_no` | varchar | 140 | İrtibat numarası |
| `allocated_percentage` | decimal | 21,9 | Katkı payı (%) |
| `allocated_amount` | decimal | 21,9 | Net toplama katkı |
| `commission_rate` | varchar | 140 | Komisyon oranı |
| `incentives` | decimal | 21,9 | Primler |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabPOS Invoice`](04-perakende.md#tabpos-invoice) | name ile eşleşir, parenttype = 'POS Invoice' |
| `parent` | [`tabSales Invoice`](02-fatura-vergi.md#tabsales-invoice) | name ile eşleşir, parenttype = 'Sales Invoice' |
| `parent` | [`tabCustomer`](#tabcustomer) | name ile eşleşir, parenttype = 'Customer' |
| `parent` | [`tabSales Order`](#tabsales-order) | name ile eşleşir, parenttype = 'Sales Order' |
| `parent` | [`tabDelivery Note`](10-stok-hareket.md#tabdelivery-note) | name ile eşleşir, parenttype = 'Delivery Note' |
| `sales_person` | [`tabSales Person`](#tabsales-person) | name ile eşleşir |

## tabSales Partner

Satış ortakları (bayi, komisyoncu)

> `name` değeri `partner_name` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `partner_name` | varchar | 140 | Satış ortağı adı |
| `partner_type` | varchar | 140 | Ortak türü |
| `territory` | varchar | 140 | Bölge |
| `commission_rate` | decimal | 21,9 | Komisyon oranı |
| `show_in_website` | tinyint |  | Web sitesinde göster |
| `referral_code` | varchar | 8 | Yönlendirme kodu |
| `route` | varchar | 140 | Adres yolu |
| `logo` | text |  | Logo |
| `partner_website` | varchar | 140 | Ortağın web sitesi |
| `introduction` | text |  | Giriş metni |
| `description` | longtext |  | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `partner_type` | [`tabSales Partner Type`](#tabsales-partner-type) | name ile eşleşir |
| `territory` | [`tabTerritory`](#tabterritory) | name ile eşleşir |
| `name` | [`tabTarget Detail`](#tabtarget-detail) | parent ile eşleşir, parentfield = 'targets' |

## tabSales Partner Type

Satış ortağı türleri

> `name` değeri `sales_partner_type` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `sales_partner_type` | varchar | 140 | Satış ortağı türü |

## tabTarget Detail

Satış hedefleri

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
| `fiscal_year` | varchar | 140 | Mali yıl |
| `target_qty` | decimal | 21,9 | Hedef miktar |
| `target_amount` | decimal | 21,9 | Hedef tutar |
| `distribution_id` | varchar | 140 | Hedef dağılımı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabSales Partner`](#tabsales-partner) | name ile eşleşir, parenttype = 'Sales Partner' |
| `parent` | [`tabSales Person`](#tabsales-person) | name ile eşleşir, parenttype = 'Sales Person' |
| `parent` | [`tabTerritory`](#tabterritory) | name ile eşleşir, parenttype = 'Territory' |
| `item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | name ile eşleşir |
| `fiscal_year` | [`tabFiscal Year`](01-genel-muhasebe.md#tabfiscal-year) | name ile eşleşir |
| `distribution_id` | [`tabMonthly Distribution`](01-genel-muhasebe.md#tabmonthly-distribution) | name ile eşleşir |

## tabTerritory

Satış bölgeleri

> `name` değeri `territory_name` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `territory_name` | varchar | 140 | Bölge adı |
| `parent_territory` | varchar | 140 | Üst bölge |
| `is_group` | tinyint |  | Üst (grup) kayıt mı? |
| `territory_manager` | varchar | 140 | Bölge yöneticisi |
| `lft` | int |  | Ağaçtaki sol sıra değeri |
| `rgt` | int |  | Ağaçtaki sağ sıra değeri |
| `old_parent` | varchar | 140 | Önceki üst kayıt (sistem) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent_territory` | [`tabTerritory`](#tabterritory) | name ile eşleşir |
| `territory_manager` | [`tabSales Person`](#tabsales-person) | name ile eşleşir |
| `old_parent` | [`tabTerritory`](#tabterritory) | name ile eşleşir |
| `name` | [`tabTarget Detail`](#tabtarget-detail) | parent ile eşleşir, parentfield = 'targets' |

## tabIndustry Type

Sektörler

> `name` değeri `industry` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `industry` | varchar | 140 | Sektör |

## tabBlanket Order

Çerçeve sipariş (satış veya alış)

> `name` numara serisinden gelir, örnek seri: `MFG-BLR-.YYYY.-`

> Sürüm 15 içinde olmayan alanlar: `currency`, `conversion_rate`, `selling_price_list`, `buying_price_list`, `price_list_currency`, `plc_conversion_rate`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `naming_series` | varchar | 140 | Belge serisi |
| `blanket_order_type` | varchar | 140 | Sipariş türü (`Selling` Satış, `Purchasing` Satın alma) |
| `customer` | varchar | 140 | Müşteri |
| `customer_name` | varchar | 140 | Müşteri adı |
| `supplier` | varchar | 140 | Tedarikçi |
| `supplier_name` | varchar | 140 | Tedarikçi adı |
| `from_date` | date |  | Başlangıç tarihi |
| `to_date` | date |  | Bitiş tarihi bilgisi |
| `company` | varchar | 140 | Şirket |
| `currency` | varchar | 140 | Para birimi |
| `conversion_rate` | decimal | 21,9 | Döviz kuru |
| `selling_price_list` | varchar | 140 | Fiyat listesi |
| `buying_price_list` | varchar | 140 | Fiyat listesi |
| `price_list_currency` | varchar | 140 | Fiyat listesinin para birimi |
| `plc_conversion_rate` | decimal | 21,9 | Fiyat listesi kuru |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `tc_name` | varchar | 140 | Koşullar |
| `terms` | longtext |  | Şartlar ve koşulların ayrıntısı |
| `order_no` | varchar | 140 | Sipariş numarası |
| `order_date` | date |  | Sipariş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `customer` | [`tabCustomer`](#tabcustomer) | name ile eşleşir |
| `supplier` | [`tabSupplier`](08-satinalma.md#tabsupplier) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `selling_price_list` | [`tabPrice List`](05-fiyat-iskonto.md#tabprice-list) | name ile eşleşir |
| `buying_price_list` | [`tabPrice List`](05-fiyat-iskonto.md#tabprice-list) | name ile eşleşir |
| `price_list_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `amended_from` | [`tabBlanket Order`](#tabblanket-order) | name ile eşleşir |
| `tc_name` | [`tabTerms and Conditions`](#tabterms-and-conditions) | name ile eşleşir |
| `name` | [`tabBlanket Order Item`](#tabblanket-order-item) | parent ile eşleşir, parentfield = 'items' |

## tabBlanket Order Item

Çerçeve siparişin stok satırları

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

> Sürüm 15 içinde olmayan alanlar: `price_list_rate`, `base_price_list_rate`, `base_rate`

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
| `price_list_rate` | decimal | 21,9 | Liste fiyatı |
| `base_price_list_rate` | decimal | 21,9 | Liste fiyatı (şirket para birimi) |
| `rate` | decimal | 21,9 | Birim fiyat |
| `base_rate` | decimal | 21,9 | Birim fiyat (şirket para birimi) |
| `ordered_qty` | decimal | 21,9 | Sipariş edilen adet |
| `terms_and_conditions` | text |  | Şartlar ve koşullar |
| `party_item_code` | varchar | 140 | Carinin stok kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabBlanket Order`](#tabblanket-order) | name ile eşleşir, parenttype = 'Blanket Order' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |

## tabAuthorization Rule

Tutar veya indirime göre onay yetkileri

> `name` numara serisinden gelir, örnek seri: `HR-ARU-.#####`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `transaction` | varchar | 140 | İşlem (`Sales Order` Satış siparişi, `Purchase Order` Satınalma siparişi, `Quotation` Teklif, `Delivery Note` Satış irsaliyesi, `Sales Invoice` Satış faturası, `Purchase Invoice` Alış faturası, `Purchase Receipt` Alış irsaliyesi) |
| `based_on` | varchar | 140 | Esas alınan (`Grand Total` Genel toplam, `Average Discount` Ortalama indirim, `Customerwise Discount` Müşteri bazında indirim, `Itemwise Discount` Stok bazında indirim, `Item Group wise Discount` Stok grubu bazında indirim, `Not Applicable` Uygulanmaz) |
| `customer_or_item` | varchar | 140 | Müşteri veya stok (`Customer` Müşteri, `Item` Stok, `Item Group` Stok grubu) |
| `master_name` | varchar | 140 | Müşteri, stok veya stok grubu; belge türü `customer_or_item` alanında |
| `company` | varchar | 140 | Şirket |
| `value` | decimal | 21,9 | Yetki sınırı |
| `system_role` | varchar | 140 | Uygulanacağı rol |
| `to_emp` | varchar | 140 | Uygulanacağı çalışan |
| `system_user` | varchar | 140 | Uygulanacağı kullanıcı |
| `to_designation` | varchar | 140 | Uygulanacağı unvan |
| `approving_role` | varchar | 140 | Onaylayan rol (sınır aşılınca) |
| `approving_user` | varchar | 140 | Onaylayan kullanıcı (sınır aşılınca) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `system_role` | [`tabRole`](19-sistem.md#tabrole) | name ile eşleşir |
| `to_emp` | [`tabEmployee`](17-sirket-personel.md#tabemployee) | name ile eşleşir |
| `system_user` | [`tabUser`](19-sistem.md#tabuser) | name ile eşleşir |
| `to_designation` | [`tabDesignation`](17-sirket-personel.md#tabdesignation) | name ile eşleşir |
| `approving_role` | [`tabRole`](19-sistem.md#tabrole) | name ile eşleşir |
| `approving_user` | [`tabUser`](19-sistem.md#tabuser) | name ile eşleşir |

## tabTerms and Conditions

Şart ve koşul metinleri

> `name` değeri `title` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `title` | varchar | 140 | Başlık |
| `disabled` | tinyint |  | Devre dışı |
| `terms` | longtext |  | Şartlar ve koşullar |
| `selling` | tinyint |  | Satış |
| `buying` | tinyint |  | Alış |
| `copy_attachments_to_transaction` | tinyint |  | Ekleri belgeye kopyala |
