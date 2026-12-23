# Fatura ve Vergi Modülü

[← Ana sayfa](../README.md) · 41 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`tabSales Invoice`](#tabsales-invoice) | Satış faturası | 145 |
| [`tabSales Invoice Item`](#tabsales-invoice-item) | Satış faturasının stok satırları | 90 |
| [`tabSales Invoice Advance`](#tabsales-invoice-advance) | Satış faturasına mahsup edilen avanslar | 14 |
| [`tabSales Invoice Payment`](#tabsales-invoice-payment) | Satış faturasında alınan ödemeler (POS) | 13 |
| [`tabSales Invoice Timesheet`](#tabsales-invoice-timesheet) | Satış faturasına aktarılan çalışma saatleri | 14 |
| [`tabPurchase Invoice`](#tabpurchase-invoice) | Alış faturası | 128 |
| [`tabPurchase Invoice Item`](#tabpurchase-invoice-item) | Alış faturasının stok satırları | 89 |
| [`tabPurchase Invoice Advance`](#tabpurchase-invoice-advance) | Alış faturasına mahsup edilen avanslar | 14 |
| [`tabSales Taxes and Charges`](#tabsales-taxes-and-charges) | Satış belgelerindeki vergi ve masraf satırları | 26 |
| [`tabPurchase Taxes and Charges`](#tabpurchase-taxes-and-charges) | Alış belgelerindeki vergi ve masraf satırları | 30 |
| [`tabAdvance Taxes and Charges`](#tabadvance-taxes-and-charges) | Ödeme fişindeki vergi ve masraf satırları | 23 |
| [`tabSales Taxes and Charges Template`](#tabsales-taxes-and-charges-template) | Satış vergi ve masraf şablonları | 6 |
| [`tabPurchase Taxes and Charges Template`](#tabpurchase-taxes-and-charges-template) | Alış vergi ve masraf şablonları | 6 |
| [`tabItem Tax Template`](#tabitem-tax-template) | Stoka özel vergi şablonları | 4 |
| [`tabItem Tax Template Detail`](#tabitem-tax-template-detail) | Stok vergi şablonunun hesap ve oranları | 8 |
| [`tabItem Wise Tax Detail`](#tabitem-wise-tax-detail) | Vergi satırının stok satırlarına dağılımı | 10 |
| [`tabTax Category`](#tabtax-category) | Vergi kategorileri | 3 |
| [`tabTax Rule`](#tabtax-rule) | Uygun vergi şablonunu seçen kurallar | 26 |
| [`tabTax Withholding Category`](#tabtax-withholding-category) | Stopaj (kaynakta kesinti) kategorileri | 7 |
| [`tabTax Withholding Rate`](#tabtax-withholding-rate) | Stopaj oranları ve alt sınırları | 11 |
| [`tabTax Withholding Account`](#tabtax-withholding-account) | Stopajın şirket bazındaki hesapları | 7 |
| [`tabTax Withholding Group`](#tabtax-withholding-group) | Stopaj grupları | 2 |
| [`tabTax Withholding Entry`](#tabtax-withholding-entry) | Belgelerdeki stopaj kayıtları | 26 |
| [`tabSouth Africa VAT Account`](#tabsouth-africa-vat-account) | Güney Afrika KDV hesapları | 6 |
| [`tabOpening Invoice Creation Tool Item`](#tabopening-invoice-creation-tool-item) | Açılış faturası oluşturma aracının satırları | 19 |
| [`tabInvoice Discounting`](#tabinvoice-discounting) | Faturaların bankada iskonto ettirilmesi | 17 |
| [`tabDiscounted Invoice`](#tabdiscounted-invoice) | İskonto ettirilen faturalar | 10 |
| [`tabDunning`](#tabdunning) | Gecikmiş alacak ihtarı | 36 |
| [`tabDunning Type`](#tabdunning-type) | İhtar türleri | 8 |
| [`tabDunning Letter Text`](#tabdunning-letter-text) | İhtar türünün dillere göre metinleri | 9 |
| [`tabOverdue Payment`](#taboverdue-payment) | İhtardaki gecikmiş ödemeler | 19 |
| [`tabProcess Statement Of Accounts`](#tabprocess-statement-of-accounts) | Müşterilere toplu hesap ekstresi gönderimi | 39 |
| [`tabProcess Statement Of Accounts Customer`](#tabprocess-statement-of-accounts-customer) | Ekstre gönderilecek müşteriler | 9 |
| [`tabProcess Statement Of Accounts CC`](#tabprocess-statement-of-accounts-cc) | Ekstrenin kopyasını alacak kullanıcılar | 6 |
| [`tabPSOA Cost Center`](#tabpsoa-cost-center) | Ekstre süzgecindeki masraf merkezleri | 6 |
| [`tabPSOA Project`](#tabpsoa-project) | Ekstre süzgecindeki projeler | 6 |
| [`tabSubscription`](#tabsubscription) | Yinelenen faturalama abonelikleri | 25 |
| [`tabSubscription Plan`](#tabsubscription-plan) | Abonelik planları | 12 |
| [`tabSubscription Plan Detail`](#tabsubscription-plan-detail) | Aboneliğe bağlı planlar | 7 |
| [`tabSubscription Invoice`](#tabsubscription-invoice) | Abonelikten oluşan faturalar | 7 |
| [`tabProcess Subscription`](#tabprocess-subscription) | Aboneliklerin toplu işlenmesi | 5 |

## tabSales Invoice

Satış faturası

> `name` numara serisinden gelir, örnek seri: `ACC-SINV-.YYYY.-`

> Sürüm 15 içinde olmayan alanlar: `dont_create_loyalty_points`, `coupon_code`, `utm_medium`, `utm_content`, `utm_campaign`, `utm_source`, `is_created_using_pos`, `pos_closing_entry`, `has_subcontracted`, `apply_tds`, `tax_withholding_group`, `ignore_tax_withholding_threshold`, `override_tax_withholding_entries`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `naming_series` | varchar | 140 | Belge serisi |
| `customer` | varchar | 140 | Müşteri |
| `customer_name` | text |  | Müşteri adı |
| `tax_id` | varchar | 140 | Vergi numarası |
| `project` | varchar | 140 | Proje |
| `is_pos` | tinyint |  | Ödemeyi dahil et (POS) |
| `pos_profile` | varchar | 140 | POS profili |
| `is_return` | tinyint |  | İade mi (alacak dekontu)? |
| `company` | varchar | 140 | Şirket |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `posting_date` | date |  | Kayıt tarihi |
| `posting_time` | time | 6 | Kayıt saati |
| `set_posting_time` | tinyint |  | Kayıt tarihini ve saatini elle gir |
| `due_date` | date |  | Ödeme vadesi |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `return_against` | varchar | 140 | İade edilen belge |
| `update_billed_amount_in_sales_order` | tinyint |  | Satış siparişindeki faturalanan tutarı güncelle |
| `po_no` | varchar | 140 | Müşterinin satınalma siparişi |
| `po_date` | date |  | Müşterinin satınalma siparişi tarihi |
| `customer_address` | varchar | 140 | Müşteri adresi |
| `address_display` | longtext |  | Adres |
| `contact_person` | varchar | 140 | İlgili kişi (görünen ad) |
| `contact_display` | text |  | İlgili kişi |
| `contact_mobile` | text |  | Cep numarası |
| `contact_email` | varchar | 140 | İlgili kişinin e-postası |
| `territory` | varchar | 140 | Bölge |
| `shipping_address_name` | varchar | 140 | Teslimat adresi adı |
| `shipping_address` | longtext |  | Teslimat adresi bilgisi |
| `company_address` | varchar | 140 | Şirket adresi adı |
| `company_address_display` | longtext |  | Şirket adresi |
| `currency` | varchar | 140 | Para birimi |
| `conversion_rate` | decimal | 21,9 | Döviz kuru |
| `selling_price_list` | varchar | 140 | Fiyat listesi |
| `price_list_currency` | varchar | 140 | Fiyat listesinin para birimi |
| `plc_conversion_rate` | decimal | 21,9 | Fiyat listesi kuru |
| `ignore_pricing_rule` | tinyint |  | Fiyat kuralını uygulama |
| `set_warehouse` | varchar | 140 | Kaynak depo |
| `update_stock` | tinyint |  | Stoku güncelle |
| `scan_barcode` | varchar | 140 | Barkod okutma alanı |
| `total_billing_amount` | decimal | 21,9 | Toplam fatura tutarı |
| `total_qty` | decimal | 21,9 | Toplam miktar |
| `base_total` | decimal | 21,9 | Toplam (şirket para birimi) |
| `base_net_total` | decimal | 21,9 | Net toplam (şirket para birimi) |
| `total` | decimal | 21,9 | Toplam |
| `net_total` | decimal | 21,9 | Net toplam |
| `total_net_weight` | decimal | 21,9 | Toplam net ağırlık |
| `taxes_and_charges` | varchar | 140 | Satış vergi ve masraf şablonu |
| `shipping_rule` | varchar | 140 | Kargo kuralı |
| `tax_category` | varchar | 140 | Vergi kategorisi |
| `other_charges_calculation` | longtext |  | Vergi ve masraf hesabı |
| `base_total_taxes_and_charges` | decimal | 21,9 | Vergi ve masraflar toplamı (şirket para birimi) |
| `total_taxes_and_charges` | decimal | 21,9 | Vergi ve masraflar toplamı |
| `loyalty_points` | int |  | Sadakat puanı |
| `loyalty_amount` | decimal | 21,9 | Sadakat puanı tutarı |
| `redeem_loyalty_points` | tinyint |  | Sadakat puanı kullan |
| `loyalty_program` | varchar | 140 | Sadakat programı |
| `loyalty_redemption_account` | varchar | 140 | Puan kullanım hesabı |
| `loyalty_redemption_cost_center` | varchar | 140 | Puan kullanımının masraf merkezi |
| `apply_discount_on` | varchar | 15 | Ek indirimin uygulanacağı tutar (`Grand Total` Genel toplam, `Net Total` Net toplam) |
| `base_discount_amount` | decimal | 21,9 | Ek indirim tutarı (şirket para birimi) |
| `additional_discount_percentage` | decimal | 21,9 | Ek indirim yüzdesi |
| `discount_amount` | decimal | 21,9 | Ek indirim tutarı |
| `base_grand_total` | decimal | 21,9 | Genel toplam |
| `base_rounding_adjustment` | decimal | 21,9 | Yuvarlama düzeltmesi |
| `base_rounded_total` | decimal | 21,9 | Yuvarlanmış toplam |
| `base_in_words` | text |  | Yazıyla |
| `grand_total` | decimal | 21,9 | Genel toplam |
| `rounding_adjustment` | decimal | 21,9 | Yuvarlama düzeltmesi |
| `rounded_total` | decimal | 21,9 | Yuvarlanmış toplam |
| `in_words` | text |  | Yazıyla |
| `total_advance` | decimal | 21,9 | Avans toplamı |
| `outstanding_amount` | decimal | 21,9 | Açık tutar |
| `allocate_advances_automatically` | tinyint |  | Avansları otomatik dağıt (FIFO) |
| `payment_terms_template` | varchar | 140 | Ödeme koşulu şablonu |
| `cash_bank_account` | varchar | 140 | Kasa veya banka hesabı |
| `base_paid_amount` | decimal | 21,9 | Ödenen tutar (şirket para birimi) |
| `paid_amount` | decimal | 21,9 | Ödenen tutar |
| `base_change_amount` | decimal | 21,9 | Para üstü (şirket para birimi) |
| `change_amount` | decimal | 21,9 | Para üstü |
| `account_for_change_amount` | varchar | 140 | Para üstü hesabı |
| `write_off_amount` | decimal | 21,9 | Silinen tutar |
| `base_write_off_amount` | decimal | 21,9 | Silinen tutar (şirket para birimi) |
| `write_off_outstanding_amount_automatically` | tinyint |  | Silinen açık tutar |
| `write_off_account` | varchar | 140 | Silme (zarar yazma) hesabı |
| `write_off_cost_center` | varchar | 140 | Silme masraf merkezi |
| `tc_name` | varchar | 140 | Koşullar |
| `terms` | longtext |  | Şartlar ve koşulların ayrıntısı |
| `letter_head` | varchar | 140 | Antet |
| `group_same_items` | tinyint |  | Aynı stokları grupla |
| `language` | varchar | 140 | Baskı dili |
| `select_print_heading` | varchar | 140 | Baskı başlığı |
| `inter_company_invoice_reference` | varchar | 140 | Şirketler arası fatura bağlantısı |
| `customer_group` | varchar | 140 | Müşteri grubu |
| `is_discounted` | tinyint |  | İskonto edildi mi? |
| `status` | varchar | 30 | Durum (`Draft` Taslak, `Return` İade, `Credit Note Issued` Alacak dekontu kesildi, `Submitted` Onaylandı, `Paid` Ödendi, `Partly Paid` Kısmen ödendi, `Unpaid` Ödenmedi, `Unpaid and Discounted` Ödenmedi ve iskonto edildi, `Partly Paid and Discounted` Kısmen ödendi ve iskonto edildi, `Overdue and Discounted` Gecikti ve iskonto edildi, `Overdue` Gecikti, `Cancelled` İptal edildi, `Internal Transfer` Hesaplar arası aktarım) |
| `debit_to` | varchar | 140 | Borçlandırılan hesap |
| `party_account_currency` | varchar | 140 | Cari hesabın para birimi |
| `is_opening` | varchar | 4 | Açılış fişi mi? (`No` Hayır, `Yes` Evet) |
| `remarks` | text |  | Açıklamalar |
| `sales_partner` | varchar | 140 | Satış ortağı |
| `commission_rate` | decimal | 21,9 | Komisyon yüzdesi |
| `total_commission` | decimal | 21,9 | Toplam komisyon |
| `from_date` | date |  | Başlangıç tarihi |
| `to_date` | date |  | Bitiş tarihi bilgisi |
| `auto_repeat` | varchar | 140 | Otomatik tekrar kaydı |
| `against_income_account` | text |  | Karşı gelir hesabı |
| `is_consolidated` | tinyint |  | Birleştirilmiş mi? |
| `is_internal_customer` | tinyint |  | Grup içi müşteri mi? |
| `company_tax_id` | varchar | 140 | Şirket vergi numarası |
| `unrealized_profit_loss_account` | varchar | 140 | Gerçekleşmemiş kâr veya zarar hesabı |
| `represents_company` | varchar | 140 | Temsil ettiği şirket |
| `set_target_warehouse` | varchar | 140 | Hedef depoyu toplu ata |
| `is_debit_note` | tinyint |  | Fiyat düzeltme kaydı mı (borç dekontu)? |
| `disable_rounded_total` | tinyint |  | Yuvarlanmış toplamı kapat |
| `additional_discount_account` | varchar | 140 | İndirim hesabı |
| `dispatch_address_name` | varchar | 140 | Sevk adresi adı |
| `dispatch_address` | longtext |  | Sevk adresi |
| `ignore_default_payment_terms_template` | tinyint |  | Varsayılan ödeme koşulunu kullanma |
| `total_billing_hours` | decimal | 21,9 | Toplam fatura saati |
| `amount_eligible_for_commission` | decimal | 21,9 | Komisyona esas tutar |
| `subscription` | varchar | 140 | Abonelik |
| `is_cash_or_non_trade_discount` | tinyint |  | Peşin veya ticari olmayan indirim mi? |
| `incoterm` | varchar | 140 | Teslim şekli (Incoterm) |
| `named_place` | varchar | 140 | Teslim yeri |
| `only_include_allocated_payments` | tinyint |  | Yalnızca dağıtılan ödemeleri al |
| `use_company_roundoff_cost_center` | tinyint |  | Yuvarlamada şirketin varsayılan masraf merkezini kullan |
| `update_billed_amount_in_delivery_note` | tinyint |  | İrsaliyedeki faturalanan tutarı güncelle |
| `dont_create_loyalty_points` | tinyint |  | Sadakat puanı oluşturma |
| `coupon_code` | varchar | 140 | Kupon kodu |
| `update_outstanding_for_self` | tinyint |  | Açık tutarı kendi üzerinde güncelle |
| `utm_medium` | varchar | 140 | İletişim yolu |
| `utm_content` | varchar | 140 | İçerik |
| `utm_campaign` | varchar | 140 | Kampanya |
| `utm_source` | varchar | 140 | Kaynak |
| `company_contact_person` | varchar | 140 | Şirketteki ilgili kişi |
| `is_created_using_pos` | tinyint |  | POS ile mi oluşturuldu? |
| `pos_closing_entry` | varchar | 140 | POS kapanış kaydı |
| `has_subcontracted` | tinyint |  | Fason satırı var |
| `apply_tds` | tinyint |  | Stopaj hesabına kat |
| `tax_withholding_group` | varchar | 140 | Stopaj grubu |
| `ignore_tax_withholding_threshold` | tinyint |  | Stopaj alt sınırını dikkate alma |
| `override_tax_withholding_entries` | tinyint |  | Stopaj kayıtlarını elle düzenle |
| `title` | varchar | 140 | Başlık |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `pos_profile` | [`tabPOS Profile`](04-perakende.md#tabpos-profile) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `amended_from` | [`tabSales Invoice`](#tabsales-invoice) | name ile eşleşir |
| `return_against` | [`tabSales Invoice`](#tabsales-invoice) | name ile eşleşir |
| `customer_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | name ile eşleşir |
| `territory` | [`tabTerritory`](06-satis.md#tabterritory) | name ile eşleşir |
| `shipping_address_name` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `company_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `selling_price_list` | [`tabPrice List`](05-fiyat-iskonto.md#tabprice-list) | name ile eşleşir |
| `price_list_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `set_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `taxes_and_charges` | [`tabSales Taxes and Charges Template`](#tabsales-taxes-and-charges-template) | name ile eşleşir |
| `shipping_rule` | [`tabShipping Rule`](05-fiyat-iskonto.md#tabshipping-rule) | name ile eşleşir |
| `tax_category` | [`tabTax Category`](#tabtax-category) | name ile eşleşir |
| `loyalty_program` | [`tabLoyalty Program`](04-perakende.md#tabloyalty-program) | name ile eşleşir |
| `loyalty_redemption_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `loyalty_redemption_cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `payment_terms_template` | [`tabPayment Terms Template`](03-odeme-banka.md#tabpayment-terms-template) | name ile eşleşir |
| `cash_bank_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `account_for_change_amount` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `write_off_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `write_off_cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `tc_name` | [`tabTerms and Conditions`](06-satis.md#tabterms-and-conditions) | name ile eşleşir |
| `letter_head` | [`tabLetter Head`](18-adres-iletisim.md#tabletter-head) | name ile eşleşir |
| `language` | [`tabLanguage`](18-adres-iletisim.md#tablanguage) | name ile eşleşir |
| `inter_company_invoice_reference` | [`tabPurchase Invoice`](#tabpurchase-invoice) | name ile eşleşir |
| `customer_group` | [`tabCustomer Group`](06-satis.md#tabcustomer-group) | name ile eşleşir |
| `debit_to` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `party_account_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `sales_partner` | [`tabSales Partner`](06-satis.md#tabsales-partner) | name ile eşleşir |
| `auto_repeat` | [`tabAuto Repeat`](19-sistem.md#tabauto-repeat) | name ile eşleşir |
| `unrealized_profit_loss_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `represents_company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `set_target_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `additional_discount_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `dispatch_address_name` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `subscription` | [`tabSubscription`](#tabsubscription) | name ile eşleşir |
| `incoterm` | [`tabIncoterm`](10-stok-hareket.md#tabincoterm) | name ile eşleşir |
| `coupon_code` | [`tabCoupon Code`](05-fiyat-iskonto.md#tabcoupon-code) | name ile eşleşir |
| `company_contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | name ile eşleşir |
| `pos_closing_entry` | [`tabPOS Closing Entry`](04-perakende.md#tabpos-closing-entry) | name ile eşleşir |
| `tax_withholding_group` | [`tabTax Withholding Group`](#tabtax-withholding-group) | name ile eşleşir |
| `name` | [`tabSales Invoice Item`](#tabsales-invoice-item) | parent ile eşleşir, parentfield = 'items' |
| `name` | [`tabPricing Rule Detail`](05-fiyat-iskonto.md#tabpricing-rule-detail) | parent ile eşleşir, parentfield = 'pricing_rules' |
| `name` | [`tabPacked Item`](10-stok-hareket.md#tabpacked-item) | parent ile eşleşir, parentfield = 'packed_items' |
| `name` | [`tabSales Invoice Timesheet`](#tabsales-invoice-timesheet) | parent ile eşleşir, parentfield = 'timesheets' |
| `name` | [`tabSales Taxes and Charges`](#tabsales-taxes-and-charges) | parent ile eşleşir, parentfield = 'taxes' |
| `name` | [`tabSales Invoice Advance`](#tabsales-invoice-advance) | parent ile eşleşir, parentfield = 'advances' |
| `name` | [`tabPayment Schedule`](03-odeme-banka.md#tabpayment-schedule) | parent ile eşleşir, parentfield = 'payment_schedule' |
| `name` | [`tabSales Invoice Payment`](#tabsales-invoice-payment) | parent ile eşleşir, parentfield = 'payments' |
| `name` | [`tabSales Team`](06-satis.md#tabsales-team) | parent ile eşleşir, parentfield = 'sales_team' |
| `name` | [`tabItem Wise Tax Detail`](#tabitem-wise-tax-detail) | parent ile eşleşir, parentfield = 'item_wise_tax_details' |
| `name` | [`tabTax Withholding Entry`](#tabtax-withholding-entry) | parent ile eşleşir, parentfield = 'tax_withholding_entries' |

## tabSales Invoice Item

Satış faturasının stok satırları

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

> `name` rastgele üretilir, anlam taşımaz.

> Sürüm 15 içinde olmayan alanlar: `scio_detail`, `tax_withholding_category`, `apply_tds`, `against_pick_list`, `pick_list_item`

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
| `item_code` | varchar | 140 | Stok |
| `item_name` | varchar | 140 | Stok adı |
| `customer_item_code` | varchar | 140 | Müşterinin stok kodu |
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
| `amount` | decimal | 21,9 | Tutar |
| `base_rate` | decimal | 21,9 | Birim fiyat (şirket para birimi) |
| `base_amount` | decimal | 21,9 | Tutar (şirket para birimi) |
| `pricing_rules` | text |  | Fiyat kuralları |
| `is_free_item` | tinyint |  | Bedelsiz mi? |
| `net_rate` | decimal | 21,9 | Net fiyat |
| `net_amount` | decimal | 21,9 | Net tutar |
| `base_net_rate` | decimal | 21,9 | Net fiyat (şirket para birimi) |
| `base_net_amount` | decimal | 21,9 | Net tutar (şirket para birimi) |
| `delivered_by_supplier` | tinyint |  | Tedarikçi teslim eder |
| `income_account` | varchar | 140 | Gelir hesabı |
| `expense_account` | varchar | 140 | Gider hesabı |
| `item_tax_template` | varchar | 140 | Stok vergi şablonu |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `deferred_revenue_account` | varchar | 140 | Ertelenmiş gelir hesabı |
| `service_stop_date` | date |  | Hizmetin durdurulma tarihi |
| `enable_deferred_revenue` | tinyint |  | Gelir ertelemeyi aç |
| `service_start_date` | date |  | Hizmet başlangıç tarihi |
| `service_end_date` | date |  | Hizmet bitiş tarihi |
| `weight_per_unit` | decimal | 21,9 | Birim başına ağırlık |
| `total_weight` | decimal | 21,9 | Toplam ağırlık |
| `weight_uom` | varchar | 140 | Ağırlık birimi |
| `warehouse` | varchar | 140 | Depo |
| `target_warehouse` | varchar | 140 | Hedef depo |
| `quality_inspection` | varchar | 140 | Kalite muayenesi |
| `batch_no` | varchar | 140 | Parti numarası |
| `allow_zero_valuation_rate` | tinyint |  | Sıfır değerleme fiyatına izin ver |
| `serial_no` | text |  | Seri numarası |
| `item_group` | varchar | 140 | Stok grubu |
| `brand` | varchar | 140 | Marka adı |
| `item_tax_rate` | text |  | Stokun vergi oranı |
| `actual_batch_qty` | decimal | 21,9 | Depodaki kullanılabilir parti miktarı |
| `actual_qty` | decimal | 21,9 | Miktar (depo) |
| `sales_order` | varchar | 140 | Satış siparişi |
| `so_detail` | varchar | 140 | Satış siparişi satırı |
| `delivery_note` | varchar | 140 | Satış irsaliyesi |
| `dn_detail` | varchar | 140 | Satış irsaliyesi satırı |
| `delivered_qty` | decimal | 21,9 | Teslim edilen miktar |
| `is_fixed_asset` | tinyint |  | Sabit kıymet mi? |
| `asset` | varchar | 140 | Varlık |
| `page_break` | tinyint |  | Sayfa sonu |
| `finance_book` | varchar | 140 | Mali defter |
| `asset_gross_value` | decimal | 21,9 | Varlığın brüt değeri |
| `asset_value_after_depreciation` | decimal | 21,9 | Amortisman sonrası varlık değeri |
| `project` | varchar | 140 | Proje |
| `sales_invoice_item` | varchar | 140 | Satış faturası satırı |
| `incoming_rate` | decimal | 21,9 | Giriş birim maliyeti (maliyet) |
| `stock_uom_rate` | decimal | 21,9 | Stok birimi fiyatı |
| `discount_account` | varchar | 140 | İndirim hesabı |
| `grant_commission` | tinyint |  | Komisyon ver |
| `purchase_order` | varchar | 140 | Satınalma siparişi |
| `purchase_order_item` | varchar | 140 | Satınalma siparişi satırı |
| `has_item_scanned` | tinyint |  | Stok okutuldu mu? |
| `serial_and_batch_bundle` | varchar | 140 | Seri ve parti paketi |
| `use_serial_batch_fields` | tinyint |  | Seri ve parti alanlarını kullan |
| `distributed_discount_amount` | decimal | 21,9 | Satıra dağıtılan indirim |
| `mapped_additional_discount_amount` | decimal | 21,9 | Stok birimi başına ek indirim |
| `company_total_stock` | decimal | 21,9 | Miktar (şirket) |
| `pos_invoice_item` | varchar | 140 | POS faturası satırı |
| `pos_invoice` | varchar | 140 | POS faturası |
| `scio_detail` | varchar | 140 | Fason giriş siparişi satırı |
| `tax_withholding_category` | varchar | 140 | Stopaj kategorisi |
| `apply_tds` | tinyint |  | Stopaj hesabına kat |
| `against_pick_list` | varchar | 140 | Bağlı toplama listesi |
| `pick_list_item` | varchar | 140 | Toplama listesi satırı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabSales Invoice`](#tabsales-invoice) | name ile eşleşir, parenttype = 'Sales Invoice' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `income_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `item_tax_template` | [`tabItem Tax Template`](#tabitem-tax-template) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `deferred_revenue_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `weight_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `target_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `quality_inspection` | [`tabQuality Inspection`](11-kalite.md#tabquality-inspection) | name ile eşleşir |
| `batch_no` | [`tabBatch`](10-stok-hareket.md#tabbatch) | name ile eşleşir |
| `item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | name ile eşleşir |
| `sales_order` | [`tabSales Order`](06-satis.md#tabsales-order) | name ile eşleşir |
| `delivery_note` | [`tabDelivery Note`](10-stok-hareket.md#tabdelivery-note) | name ile eşleşir |
| `asset` | [`tabAsset`](14-duran-varlik.md#tabasset) | name ile eşleşir |
| `finance_book` | [`tabFinance Book`](01-genel-muhasebe.md#tabfinance-book) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `discount_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `purchase_order` | [`tabPurchase Order`](08-satinalma.md#tabpurchase-order) | name ile eşleşir |
| `serial_and_batch_bundle` | [`tabSerial and Batch Bundle`](10-stok-hareket.md#tabserial-and-batch-bundle) | name ile eşleşir |
| `pos_invoice` | [`tabPOS Invoice`](04-perakende.md#tabpos-invoice) | name ile eşleşir |
| `tax_withholding_category` | [`tabTax Withholding Category`](#tabtax-withholding-category) | name ile eşleşir |
| `against_pick_list` | [`tabPick List`](10-stok-hareket.md#tabpick-list) | name ile eşleşir |

## tabSales Invoice Advance

Satış faturasına mahsup edilen avanslar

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
| `reference_type` | varchar | 140 | Referans türü |
| `reference_name` | varchar | 140 | Referans kaydın adı; belge türü `reference_type` alanında |
| `remarks` | text |  | Açıklamalar |
| `reference_row` | varchar | 140 | Referans satırı |
| `advance_amount` | decimal | 21,9 | Avans tutarı |
| `allocated_amount` | decimal | 21,9 | Dağıtılan tutar |
| `exchange_gain_loss` | decimal | 21,9 | Kur farkı |
| `ref_exchange_rate` | decimal | 21,9 | Referans döviz kuru |
| `difference_posting_date` | date |  | Farkın kayıt tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabPOS Invoice`](04-perakende.md#tabpos-invoice) | name ile eşleşir, parenttype = 'POS Invoice' |
| `parent` | [`tabSales Invoice`](#tabsales-invoice) | name ile eşleşir, parenttype = 'Sales Invoice' |
| `reference_type` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |

## tabSales Invoice Payment

Satış faturasında alınan ödemeler (POS)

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
| `mode_of_payment` | varchar | 140 | Ödeme şekli |
| `amount` | decimal | 21,9 | Tutar |
| `account` | varchar | 140 | Hesap |
| `type` | varchar | 140 | Tür |
| `base_amount` | decimal | 21,9 | Tutar (şirket para birimi) |
| `clearance_date` | date |  | Bankada gerçekleşme (valör) tarihi |
| `default` | tinyint |  | Varsayılan |
| `reference_no` | varchar | 140 | Referans no |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabPOS Invoice`](04-perakende.md#tabpos-invoice) | name ile eşleşir, parenttype = 'POS Invoice' |
| `parent` | [`tabSales Invoice`](#tabsales-invoice) | name ile eşleşir, parenttype = 'Sales Invoice' |
| `mode_of_payment` | [`tabMode of Payment`](03-odeme-banka.md#tabmode-of-payment) | name ile eşleşir |
| `account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |

## tabSales Invoice Timesheet

Satış faturasına aktarılan çalışma saatleri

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
| `time_sheet` | varchar | 140 | Zaman çizelgesi |
| `billing_hours` | decimal | 21,9 | Faturalanan saat |
| `billing_amount` | decimal | 21,9 | Fatura tutarı |
| `timesheet_detail` | varchar | 140 | Zaman çizelgesi satırı |
| `activity_type` | varchar | 140 | Aktivite türü |
| `description` | text |  | Açıklama |
| `from_time` | datetime | 6 | Başlangıç saati |
| `to_time` | datetime | 6 | Bitiş saati |
| `project_name` | varchar | 140 | Proje adı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabPOS Invoice`](04-perakende.md#tabpos-invoice) | name ile eşleşir, parenttype = 'POS Invoice' |
| `parent` | [`tabSales Invoice`](#tabsales-invoice) | name ile eşleşir, parenttype = 'Sales Invoice' |
| `time_sheet` | [`tabTimesheet`](15-proje.md#tabtimesheet) | name ile eşleşir |
| `activity_type` | [`tabActivity Type`](15-proje.md#tabactivity-type) | name ile eşleşir |

## tabPurchase Invoice

Alış faturası

> `name` numara serisinden gelir, örnek seri: `ACC-PINV-.YYYY.-`

> Sürüm 15 içinde olmayan alanlar: `sender`, `claimed_landed_cost_amount`, `tax_withholding_group`, `ignore_tax_withholding_threshold`, `override_tax_withholding_entries`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `naming_series` | varchar | 140 | Belge serisi |
| `supplier` | varchar | 140 | Tedarikçi |
| `supplier_name` | varchar | 140 | Tedarikçi adı |
| `tax_id` | varchar | 140 | Vergi numarası |
| `due_date` | date |  | Vade tarihi |
| `is_paid` | tinyint |  | Ödendi mi? |
| `is_return` | tinyint |  | İade mi (borç dekontu)? |
| `apply_tds` | tinyint |  | Stopaj hesabına kat |
| `company` | varchar | 140 | Şirket |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `posting_date` | date |  | Kayıt tarihi |
| `posting_time` | time | 6 | Kayıt saati |
| `set_posting_time` | tinyint |  | Kayıt tarihini ve saatini elle gir |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `on_hold` | tinyint |  | Faturayı beklet |
| `release_date` | date |  | Serbest bırakma tarihi |
| `hold_comment` | text |  | Bekletme nedeni |
| `bill_no` | varchar | 140 | Tedarikçi faturasının numarası |
| `bill_date` | date |  | Tedarikçi faturasının tarihi |
| `return_against` | varchar | 140 | İade edilen alış faturası |
| `update_billed_amount_in_purchase_order` | tinyint |  | Satınalma siparişindeki faturalanan tutarı güncelle |
| `update_billed_amount_in_purchase_receipt` | tinyint |  | Alış irsaliyesindeki faturalanan tutarı güncelle |
| `supplier_address` | varchar | 140 | Seçilen tedarikçi adresi |
| `address_display` | longtext |  | Adres |
| `contact_person` | varchar | 140 | İlgili kişi (görünen ad) |
| `contact_display` | text |  | İlgili kişi |
| `contact_mobile` | text |  | Cep numarası |
| `contact_email` | text |  | İlgili kişinin e-postası |
| `shipping_address` | varchar | 140 | Seçilen teslimat adresi |
| `shipping_address_display` | longtext |  | Teslimat adresi bilgisi |
| `currency` | varchar | 140 | Para birimi |
| `conversion_rate` | decimal | 21,9 | Döviz kuru |
| `buying_price_list` | varchar | 140 | Fiyat listesi |
| `price_list_currency` | varchar | 140 | Fiyat listesinin para birimi |
| `plc_conversion_rate` | decimal | 21,9 | Fiyat listesi kuru |
| `ignore_pricing_rule` | tinyint |  | Fiyat kuralını uygulama |
| `set_warehouse` | varchar | 140 | Kabul deposunu toplu ata |
| `rejected_warehouse` | varchar | 140 | Ret deposu |
| `is_subcontracted` | tinyint |  | Fason mu? |
| `update_stock` | tinyint |  | Stoku güncelle |
| `scan_barcode` | varchar | 140 | Barkod okutma alanı |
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
| `base_grand_total` | decimal | 21,9 | Genel toplam |
| `base_rounding_adjustment` | decimal | 21,9 | Yuvarlama düzeltmesi |
| `base_rounded_total` | decimal | 21,9 | Yuvarlanmış toplam |
| `base_in_words` | varchar | 240 | Yazıyla |
| `grand_total` | decimal | 21,9 | Genel toplam |
| `rounding_adjustment` | decimal | 21,9 | Yuvarlama düzeltmesi |
| `rounded_total` | decimal | 21,9 | Yuvarlanmış toplam |
| `in_words` | varchar | 240 | Yazıyla |
| `total_advance` | decimal | 21,9 | Avans toplamı |
| `outstanding_amount` | decimal | 21,9 | Açık tutar |
| `disable_rounded_total` | tinyint |  | Yuvarlanmış toplamı kapat |
| `mode_of_payment` | varchar | 140 | Ödeme şekli |
| `cash_bank_account` | varchar | 140 | Kasa veya banka hesabı |
| `clearance_date` | date |  | Bankada gerçekleşme (valör) tarihi |
| `paid_amount` | decimal | 21,9 | Ödenen tutar |
| `base_paid_amount` | decimal | 21,9 | Ödenen tutar (şirket para birimi) |
| `write_off_amount` | decimal | 21,9 | Silinen tutar |
| `base_write_off_amount` | decimal | 21,9 | Silinen tutar (şirket para birimi) |
| `write_off_account` | varchar | 140 | Silme (zarar yazma) hesabı |
| `write_off_cost_center` | varchar | 140 | Silme masraf merkezi |
| `allocate_advances_automatically` | tinyint |  | Avansları getir ve dağıt (FIFO) |
| `payment_terms_template` | varchar | 140 | Ödeme koşulu şablonu |
| `tc_name` | varchar | 140 | Koşullar |
| `terms` | longtext |  | Şartlar ve koşullar |
| `letter_head` | varchar | 140 | Antet |
| `group_same_items` | tinyint |  | Aynı stokları grupla |
| `select_print_heading` | varchar | 140 | Baskı başlığı |
| `language` | varchar | 140 | Baskı dili |
| `is_internal_supplier` | tinyint |  | Grup içi tedarikçi mi? |
| `credit_to` | varchar | 140 | Alacaklandırılan hesap |
| `party_account_currency` | varchar | 140 | Cari hesabın para birimi |
| `is_opening` | varchar | 140 | Açılış fişi mi? (`No` Hayır, `Yes` Evet) |
| `against_expense_account` | text |  | Karşı gider hesabı |
| `status` | varchar | 140 | Durum (`Draft` Taslak, `Return` İade, `Debit Note Issued` Borç dekontu kesildi, `Submitted` Onaylandı, `Paid` Ödendi, `Partly Paid` Kısmen ödendi, `Unpaid` Ödenmedi, `Overdue` Gecikti, `Cancelled` İptal edildi, `Internal Transfer` Hesaplar arası aktarım) |
| `inter_company_invoice_reference` | varchar | 140 | Şirketler arası fatura bağlantısı |
| `remarks` | text |  | Açıklamalar |
| `from_date` | date |  | Başlangıç tarihi |
| `to_date` | date |  | Bitiş tarihi bilgisi |
| `auto_repeat` | varchar | 140 | Otomatik tekrar kaydı |
| `billing_address` | varchar | 140 | Seçilen fatura adresi |
| `billing_address_display` | longtext |  | Fatura adresi |
| `project` | varchar | 140 | Proje |
| `unrealized_profit_loss_account` | varchar | 140 | Gerçekleşmemiş kâr veya zarar hesabı |
| `represents_company` | varchar | 140 | Temsil ettiği şirket |
| `set_from_warehouse` | varchar | 140 | Çıkış deposunu toplu ata |
| `supplier_warehouse` | varchar | 140 | Tedarikçi deposu |
| `per_received` | decimal | 21,9 | Teslim alınma yüzdesi |
| `ignore_default_payment_terms_template` | tinyint |  | Varsayılan ödeme koşulunu kullanma |
| `subscription` | varchar | 140 | Abonelik |
| `is_old_subcontracting_flow` | tinyint |  | Eski fason yapısı mı? |
| `incoterm` | varchar | 140 | Teslim şekli (Incoterm) |
| `named_place` | varchar | 140 | Teslim yeri |
| `only_include_allocated_payments` | tinyint |  | Yalnızca dağıtılan ödemeleri al |
| `use_company_roundoff_cost_center` | tinyint |  | Yuvarlamada şirketin yuvarlama masraf merkezini kullan |
| `use_transaction_date_exchange_rate` | tinyint |  | İşlem tarihindeki kuru kullan |
| `supplier_group` | varchar | 140 | Tedarikçi grubu |
| `update_outstanding_for_self` | tinyint |  | Açık tutarı kendi üzerinde güncelle |
| `sender` | varchar | 140 | Gönderen |
| `dispatch_address_display` | longtext |  | Sevk adresi |
| `dispatch_address` | varchar | 140 | Seçilen sevk adresi |
| `claimed_landed_cost_amount` | decimal | 21,9 | Dağıtılan ek alış maliyeti (şirket para birimi) |
| `tax_withholding_group` | varchar | 140 | Stopaj grubu |
| `ignore_tax_withholding_threshold` | tinyint |  | Stopaj alt sınırını dikkate alma |
| `override_tax_withholding_entries` | tinyint |  | Stopaj kayıtlarını elle düzenle |
| `title` | varchar | 140 | Başlık |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `supplier` | [`tabSupplier`](08-satinalma.md#tabsupplier) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `amended_from` | [`tabPurchase Invoice`](#tabpurchase-invoice) | name ile eşleşir |
| `return_against` | [`tabPurchase Invoice`](#tabpurchase-invoice) | name ile eşleşir |
| `supplier_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | name ile eşleşir |
| `shipping_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `buying_price_list` | [`tabPrice List`](05-fiyat-iskonto.md#tabprice-list) | name ile eşleşir |
| `price_list_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `set_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `rejected_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `tax_category` | [`tabTax Category`](#tabtax-category) | name ile eşleşir |
| `shipping_rule` | [`tabShipping Rule`](05-fiyat-iskonto.md#tabshipping-rule) | name ile eşleşir |
| `taxes_and_charges` | [`tabPurchase Taxes and Charges Template`](#tabpurchase-taxes-and-charges-template) | name ile eşleşir |
| `mode_of_payment` | [`tabMode of Payment`](03-odeme-banka.md#tabmode-of-payment) | name ile eşleşir |
| `cash_bank_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `write_off_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `write_off_cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `payment_terms_template` | [`tabPayment Terms Template`](03-odeme-banka.md#tabpayment-terms-template) | name ile eşleşir |
| `tc_name` | [`tabTerms and Conditions`](06-satis.md#tabterms-and-conditions) | name ile eşleşir |
| `letter_head` | [`tabLetter Head`](18-adres-iletisim.md#tabletter-head) | name ile eşleşir |
| `credit_to` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `party_account_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `inter_company_invoice_reference` | [`tabSales Invoice`](#tabsales-invoice) | name ile eşleşir |
| `auto_repeat` | [`tabAuto Repeat`](19-sistem.md#tabauto-repeat) | name ile eşleşir |
| `billing_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `unrealized_profit_loss_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `represents_company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `set_from_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `supplier_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `subscription` | [`tabSubscription`](#tabsubscription) | name ile eşleşir |
| `incoterm` | [`tabIncoterm`](10-stok-hareket.md#tabincoterm) | name ile eşleşir |
| `supplier_group` | [`tabSupplier Group`](08-satinalma.md#tabsupplier-group) | name ile eşleşir |
| `dispatch_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `tax_withholding_group` | [`tabTax Withholding Group`](#tabtax-withholding-group) | name ile eşleşir |
| `name` | [`tabPurchase Invoice Item`](#tabpurchase-invoice-item) | parent ile eşleşir, parentfield = 'items' |
| `name` | [`tabPricing Rule Detail`](05-fiyat-iskonto.md#tabpricing-rule-detail) | parent ile eşleşir, parentfield = 'pricing_rules' |
| `name` | [`tabPurchase Receipt Item Supplied`](08-satinalma.md#tabpurchase-receipt-item-supplied) | parent ile eşleşir, parentfield = 'supplied_items' |
| `name` | [`tabPurchase Taxes and Charges`](#tabpurchase-taxes-and-charges) | parent ile eşleşir, parentfield = 'taxes' |
| `name` | [`tabPurchase Invoice Advance`](#tabpurchase-invoice-advance) | parent ile eşleşir, parentfield = 'advances' |
| `name` | [`tabPayment Schedule`](03-odeme-banka.md#tabpayment-schedule) | parent ile eşleşir, parentfield = 'payment_schedule' |
| `name` | [`tabItem Wise Tax Detail`](#tabitem-wise-tax-detail) | parent ile eşleşir, parentfield = 'item_wise_tax_details' |
| `name` | [`tabTax Withholding Entry`](#tabtax-withholding-entry) | parent ile eşleşir, parentfield = 'tax_withholding_entries' |

## tabPurchase Invoice Item

Alış faturasının stok satırları

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

> `name` rastgele üretilir, anlam taşımaz.

> Sürüm 15 içinde olmayan alanlar: `tax_withholding_category`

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
| `item_name` | varchar | 140 | Stok adı |
| `description` | longtext |  | Açıklama |
| `image` | text |  | Resim |
| `received_qty` | decimal | 21,9 | Teslim alınan miktar |
| `qty` | decimal | 21,9 | Kabul edilen miktar |
| `rejected_qty` | decimal | 21,9 | Reddedilen miktar |
| `stock_uom` | varchar | 140 | Stok birimi |
| `uom` | varchar | 140 | Birim |
| `conversion_factor` | decimal | 21,9 | Birim çevrim katsayısı |
| `stock_qty` | decimal | 21,9 | Kabul edilen miktar (stok biriminde) |
| `price_list_rate` | decimal | 21,9 | Liste fiyatı |
| `discount_percentage` | decimal | 21,9 | Liste fiyatına uygulanan indirim yüzdesi |
| `discount_amount` | decimal | 21,9 | İndirim tutarı |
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
| `warehouse` | varchar | 140 | Kabul deposu |
| `rejected_warehouse` | varchar | 140 | Ret deposu |
| `quality_inspection` | varchar | 140 | Kalite muayenesi |
| `batch_no` | varchar | 140 | Parti numarası |
| `serial_no` | text |  | Seri numarası |
| `rejected_serial_no` | text |  | Reddedilen seri numaraları |
| `expense_account` | varchar | 140 | Gider kalemi |
| `item_tax_template` | varchar | 140 | Stok vergi şablonu |
| `project` | varchar | 140 | Proje |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `deferred_expense_account` | varchar | 140 | Ertelenmiş gider hesabı |
| `service_stop_date` | date |  | Hizmetin durdurulma tarihi |
| `enable_deferred_expense` | tinyint |  | Gider ertelemeyi aç |
| `service_start_date` | date |  | Hizmet başlangıç tarihi |
| `service_end_date` | date |  | Hizmet bitiş tarihi |
| `allow_zero_valuation_rate` | tinyint |  | Sıfır değerleme fiyatına izin ver |
| `brand` | varchar | 140 | Marka |
| `item_group` | varchar | 140 | Stok grubu |
| `item_tax_rate` | longtext |  | Stokun vergi oranı |
| `item_tax_amount` | decimal | 21,9 | Değere dahil edilen vergi tutarı |
| `purchase_order` | varchar | 140 | Satınalma siparişi |
| `bom` | varchar | 140 | Ürün ağacı (BOM) |
| `include_exploded_items` | tinyint |  | Alt malzemeleri açarak dahil et |
| `is_fixed_asset` | tinyint |  | Sabit kıymet mi? |
| `asset_location` | varchar | 140 | Varlığın yeri |
| `po_detail` | varchar | 140 | Satınalma siparişi satırı |
| `purchase_receipt` | varchar | 140 | Alış irsaliyesi |
| `page_break` | tinyint |  | Sayfa sonu |
| `pr_detail` | varchar | 140 | Alış irsaliyesi satırının kimliği |
| `valuation_rate` | decimal | 21,9 | Değerleme fiyatı |
| `rm_supp_cost` | decimal | 21,9 | Verilen hammaddenin maliyeti |
| `landed_cost_voucher_amount` | decimal | 21,9 | Ek alış maliyeti tutarı |
| `manufacturer` | varchar | 140 | Üretici |
| `manufacturer_part_no` | varchar | 140 | Üretici parça numarası |
| `asset_category` | varchar | 140 | Varlık kategorisi |
| `from_warehouse` | varchar | 140 | Çıkış deposu |
| `purchase_invoice_item` | varchar | 140 | Alış faturası satırı |
| `stock_uom_rate` | decimal | 21,9 | Stok birimi fiyatı |
| `sales_invoice_item` | varchar | 140 | Satış faturası satırı |
| `margin_type` | varchar | 140 | Marj türü (`Percentage` Yüzde, `Amount` Tutar) |
| `margin_rate_or_amount` | decimal | 21,9 | Marj oranı veya tutarı |
| `rate_with_margin` | decimal | 21,9 | Marjlı fiyat |
| `base_rate_with_margin` | decimal | 21,9 | Marjlı fiyat (şirket para birimi) |
| `product_bundle` | varchar | 140 | Ürün paketi |
| `apply_tds` | tinyint |  | Stopaj hesabına kat |
| `serial_and_batch_bundle` | varchar | 140 | Seri ve parti paketi |
| `rejected_serial_and_batch_bundle` | varchar | 140 | Reddedilen seri ve parti paketi |
| `wip_composite_asset` | varchar | 140 | Yapılmakta olan bileşik varlık |
| `use_serial_batch_fields` | tinyint |  | Seri ve parti alanlarını kullan |
| `material_request` | varchar | 140 | Malzeme talebi |
| `material_request_item` | varchar | 140 | Malzeme talebi satırı |
| `sales_incoming_rate` | decimal | 21,9 | Satışın giriş maliyeti |
| `distributed_discount_amount` | decimal | 21,9 | Satıra dağıtılan indirim |
| `mapped_additional_discount_amount` | decimal | 21,9 | Stok birimi başına ek indirim |
| `tax_withholding_category` | varchar | 140 | Stopaj kategorisi |
| `delivered_by_supplier` | tinyint |  | Tedarikçi teslim eder |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabPurchase Invoice`](#tabpurchase-invoice) | name ile eşleşir, parenttype = 'Purchase Invoice' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `weight_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `rejected_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `quality_inspection` | [`tabQuality Inspection`](11-kalite.md#tabquality-inspection) | name ile eşleşir |
| `batch_no` | [`tabBatch`](10-stok-hareket.md#tabbatch) | name ile eşleşir |
| `expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `item_tax_template` | [`tabItem Tax Template`](#tabitem-tax-template) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `deferred_expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `brand` | [`tabBrand`](09-stok-tanim.md#tabbrand) | name ile eşleşir |
| `item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | name ile eşleşir |
| `purchase_order` | [`tabPurchase Order`](08-satinalma.md#tabpurchase-order) | name ile eşleşir |
| `bom` | [`tabBOM`](12-uretim.md#tabbom) | name ile eşleşir |
| `asset_location` | [`tabLocation`](14-duran-varlik.md#tablocation) | name ile eşleşir |
| `purchase_receipt` | [`tabPurchase Receipt`](10-stok-hareket.md#tabpurchase-receipt) | name ile eşleşir |
| `manufacturer` | [`tabManufacturer`](09-stok-tanim.md#tabmanufacturer) | name ile eşleşir |
| `asset_category` | [`tabAsset Category`](14-duran-varlik.md#tabasset-category) | name ile eşleşir |
| `from_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `product_bundle` | [`tabProduct Bundle`](06-satis.md#tabproduct-bundle) | name ile eşleşir |
| `serial_and_batch_bundle` | [`tabSerial and Batch Bundle`](10-stok-hareket.md#tabserial-and-batch-bundle) | name ile eşleşir |
| `rejected_serial_and_batch_bundle` | [`tabSerial and Batch Bundle`](10-stok-hareket.md#tabserial-and-batch-bundle) | name ile eşleşir |
| `wip_composite_asset` | [`tabAsset`](14-duran-varlik.md#tabasset) | name ile eşleşir |
| `material_request` | [`tabMaterial Request`](10-stok-hareket.md#tabmaterial-request) | name ile eşleşir |
| `tax_withholding_category` | [`tabTax Withholding Category`](#tabtax-withholding-category) | name ile eşleşir |

## tabPurchase Invoice Advance

Alış faturasına mahsup edilen avanslar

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
| `reference_type` | varchar | 140 | Referans türü |
| `reference_name` | varchar | 140 | Referans kaydın adı; belge türü `reference_type` alanında |
| `remarks` | text |  | Açıklamalar |
| `reference_row` | varchar | 140 | Referans satırı |
| `advance_amount` | decimal | 21,9 | Avans tutarı |
| `allocated_amount` | decimal | 21,9 | Dağıtılan tutar |
| `exchange_gain_loss` | decimal | 21,9 | Kur farkı |
| `ref_exchange_rate` | decimal | 21,9 | Referans döviz kuru |
| `difference_posting_date` | date |  | Farkın kayıt tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabPurchase Invoice`](#tabpurchase-invoice) | name ile eşleşir, parenttype = 'Purchase Invoice' |
| `reference_type` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |

## tabSales Taxes and Charges

Satış belgelerindeki vergi ve masraf satırları

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

> Sürüm 15 içinde olmayan alanlar: `set_by_item_tax_template`, `is_tax_withholding_account`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `parent` | varchar | 140 | Bağlı olduğu kaydın adı |
| `parenttype` | varchar | 140 | Bağlı olduğu belge türü |
| `parentfield` | varchar | 140 | Üst belgedeki satır alanının adı |
| `idx` | int |  | Satır sırası |
| `charge_type` | varchar | 140 | Tür (`Actual` Gerçek tutar, `On Net Total` Net toplam üzerinden, `On Previous Row Amount` Önceki satırın tutarı üzerinden, `On Previous Row Total` Önceki satırın toplamı üzerinden, `On Item Quantity` Stok miktarı üzerinden) |
| `row_id` | varchar | 140 | Referans satır no |
| `account_head` | varchar | 140 | Hesap (vergi veya masraf satırının hesabı) |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `description` | text |  | Açıklama |
| `included_in_print_rate` | tinyint |  | Vergi birim fiyata dahil mi? |
| `rate` | decimal | 21,9 | Vergi oranı |
| `tax_amount` | decimal | 21,9 | Tutar |
| `total` | decimal | 21,9 | Toplam |
| `tax_amount_after_discount_amount` | decimal | 21,9 | İndirim sonrası vergi tutarı |
| `base_tax_amount` | decimal | 21,9 | Tutar (şirket para birimi) |
| `base_total` | decimal | 21,9 | Toplam (şirket para birimi) |
| `base_tax_amount_after_discount_amount` | decimal | 21,9 | İndirim sonrası vergi tutarı (şirket para birimi) |
| `project` | varchar | 140 | Proje |
| `included_in_paid_amount` | tinyint |  | Ödenen tutara dahil |
| `dont_recompute_tax` | tinyint |  | Vergiyi yeniden hesaplama |
| `account_currency` | varchar | 140 | Hesabın para birimi |
| `net_amount` | decimal | 21,9 | Net tutar |
| `base_net_amount` | decimal | 21,9 | Net tutar (şirket para birimi) |
| `set_by_item_tax_template` | tinyint |  | Stok vergi şablonundan geldi |
| `is_tax_withholding_account` | tinyint |  | Stopaj hesabı mı? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabPOS Invoice`](04-perakende.md#tabpos-invoice) | name ile eşleşir, parenttype = 'POS Invoice' |
| `parent` | [`tabSales Invoice`](#tabsales-invoice) | name ile eşleşir, parenttype = 'Sales Invoice' |
| `parent` | [`tabSales Taxes and Charges Template`](#tabsales-taxes-and-charges-template) | name ile eşleşir, parenttype = 'Sales Taxes and Charges Template' |
| `parent` | [`tabQuotation`](06-satis.md#tabquotation) | name ile eşleşir, parenttype = 'Quotation' |
| `parent` | [`tabSales Order`](06-satis.md#tabsales-order) | name ile eşleşir, parenttype = 'Sales Order' |
| `parent` | [`tabDelivery Note`](10-stok-hareket.md#tabdelivery-note) | name ile eşleşir, parenttype = 'Delivery Note' |
| `account_head` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `account_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |

## tabPurchase Taxes and Charges

Alış belgelerindeki vergi ve masraf satırları

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

> `name` rastgele üretilir, anlam taşımaz.

> Sürüm 15 içinde olmayan alanlar: `allocate_full_amount_to_stock_items`, `set_by_item_tax_template`, `dont_recompute_tax`, `allocate_by_item_wise_tax`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `parent` | varchar | 140 | Bağlı olduğu kaydın adı |
| `parenttype` | varchar | 140 | Bağlı olduğu belge türü |
| `parentfield` | varchar | 140 | Üst belgedeki satır alanının adı |
| `idx` | int |  | Satır sırası |
| `category` | varchar | 140 | Verginin veya masrafın yansıtılacağı yer (`Valuation and Total` Değerleme ve toplam, `Valuation` Değerleme, `Total` Toplam) |
| `add_deduct_tax` | varchar | 140 | Ekleme veya düşme (`Add` Ekle, `Deduct` Düş) |
| `charge_type` | varchar | 140 | Tür (`Actual` Gerçek tutar, `On Net Total` Net toplam üzerinden, `On Previous Row Amount` Önceki satırın tutarı üzerinden, `On Previous Row Total` Önceki satırın toplamı üzerinden, `On Item Quantity` Stok miktarı üzerinden) |
| `row_id` | varchar | 140 | Referans satır no |
| `allocate_full_amount_to_stock_items` | tinyint |  | Tutarın tamamını stok kalemlerine dağıt |
| `included_in_print_rate` | tinyint |  | Vergi birim fiyata dahil mi? |
| `account_head` | varchar | 140 | Hesap (vergi veya masraf satırının hesabı) |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `description` | text |  | Açıklama |
| `rate` | decimal | 21,9 | Vergi oranı |
| `tax_amount` | decimal | 21,9 | Tutar |
| `tax_amount_after_discount_amount` | decimal | 21,9 | İndirim sonrası vergi tutarı |
| `total` | decimal | 21,9 | Toplam |
| `base_tax_amount` | decimal | 21,9 | Tutar (şirket para birimi) |
| `base_total` | decimal | 21,9 | Toplam (şirket para birimi) |
| `base_tax_amount_after_discount_amount` | decimal | 21,9 | İndirim sonrası vergi tutarı |
| `project` | varchar | 140 | Proje |
| `included_in_paid_amount` | tinyint |  | Ödenen tutara dahil |
| `account_currency` | varchar | 140 | Hesabın para birimi |
| `is_tax_withholding_account` | tinyint |  | Stopaj hesabı mı? |
| `net_amount` | decimal | 21,9 | Net tutar |
| `base_net_amount` | decimal | 21,9 | Net tutar (şirket para birimi) |
| `set_by_item_tax_template` | tinyint |  | Stok vergi şablonundan geldi |
| `dont_recompute_tax` | tinyint |  | Vergiyi yeniden hesaplama |
| `allocate_by_item_wise_tax` | tinyint |  | Stok bazındaki vergiye göre dağıt |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabPurchase Invoice`](#tabpurchase-invoice) | name ile eşleşir, parenttype = 'Purchase Invoice' |
| `parent` | [`tabPurchase Taxes and Charges Template`](#tabpurchase-taxes-and-charges-template) | name ile eşleşir, parenttype = 'Purchase Taxes and Charges Template' |
| `parent` | [`tabPurchase Order`](08-satinalma.md#tabpurchase-order) | name ile eşleşir, parenttype = 'Purchase Order' |
| `parent` | [`tabSupplier Quotation`](08-satinalma.md#tabsupplier-quotation) | name ile eşleşir, parenttype = 'Supplier Quotation' |
| `parent` | [`tabPurchase Receipt`](10-stok-hareket.md#tabpurchase-receipt) | name ile eşleşir, parenttype = 'Purchase Receipt' |
| `account_head` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `account_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |

## tabAdvance Taxes and Charges

Ödeme fişindeki vergi ve masraf satırları

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

> Sürüm 15 içinde olmayan alanlar: `net_amount`, `base_net_amount`, `set_by_item_tax_template`, `is_tax_withholding_account`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `parent` | varchar | 140 | Bağlı olduğu kaydın adı |
| `parenttype` | varchar | 140 | Bağlı olduğu belge türü |
| `parentfield` | varchar | 140 | Üst belgedeki satır alanının adı |
| `idx` | int |  | Satır sırası |
| `charge_type` | varchar | 140 | Tür (`Actual` Gerçek tutar, `On Paid Amount` Ödenen tutar üzerinden, `On Previous Row Amount` Önceki satırın tutarı üzerinden, `On Previous Row Total` Önceki satırın toplamı üzerinden) |
| `row_id` | varchar | 140 | Referans satır no |
| `account_head` | varchar | 140 | Hesap (vergi veya masraf satırının hesabı) |
| `description` | text |  | Açıklama |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `project` | varchar | 140 | Proje |
| `rate` | decimal | 21,9 | Vergi oranı |
| `tax_amount` | decimal | 21,9 | Tutar |
| `total` | decimal | 21,9 | Toplam |
| `base_tax_amount` | decimal | 21,9 | Tutar (şirket para birimi) |
| `base_total` | decimal | 21,9 | Toplam (şirket para birimi) |
| `add_deduct_tax` | varchar | 140 | Ekleme veya düşme (`Add` Ekle, `Deduct` Düş) |
| `included_in_paid_amount` | tinyint |  | Ödenen tutara dahil |
| `currency` | varchar | 140 | Hesabın para birimi |
| `net_amount` | decimal | 21,9 | Net tutar |
| `base_net_amount` | decimal | 21,9 | Net tutar (şirket para birimi) |
| `set_by_item_tax_template` | tinyint |  | Stok vergi şablonundan geldi |
| `is_tax_withholding_account` | tinyint |  | Stopaj hesabı mı? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabPayment Entry`](03-odeme-banka.md#tabpayment-entry) | name ile eşleşir, parenttype = 'Payment Entry' |
| `account_head` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |

## tabSales Taxes and Charges Template

Satış vergi ve masraf şablonları

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `title` | varchar | 140 | Başlık |
| `is_default` | tinyint |  | Varsayılan |
| `disabled` | tinyint |  | Devre dışı |
| `company` | varchar | 140 | Şirket |
| `tax_category` | varchar | 140 | Vergi kategorisi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `tax_category` | [`tabTax Category`](#tabtax-category) | name ile eşleşir |
| `name` | [`tabSales Taxes and Charges`](#tabsales-taxes-and-charges) | parent ile eşleşir, parentfield = 'taxes' |

## tabPurchase Taxes and Charges Template

Alış vergi ve masraf şablonları

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `title` | varchar | 140 | Başlık |
| `is_default` | tinyint |  | Varsayılan |
| `disabled` | tinyint |  | Devre dışı |
| `company` | varchar | 140 | Şirket |
| `tax_category` | varchar | 140 | Vergi kategorisi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `tax_category` | [`tabTax Category`](#tabtax-category) | name ile eşleşir |
| `name` | [`tabPurchase Taxes and Charges`](#tabpurchase-taxes-and-charges) | parent ile eşleşir, parentfield = 'taxes' |

## tabItem Tax Template

Stoka özel vergi şablonları

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `title` | varchar | 140 | Başlık |
| `company` | varchar | 140 | Şirket |
| `disabled` | tinyint |  | Devre dışı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `name` | [`tabItem Tax Template Detail`](#tabitem-tax-template-detail) | parent ile eşleşir, parentfield = 'taxes' |

## tabItem Tax Template Detail

Stok vergi şablonunun hesap ve oranları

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
| `tax_type` | varchar | 140 | Vergi |
| `tax_rate` | decimal | 21,9 | Vergi oranı |
| `not_applicable` | tinyint |  | Uygulanmaz |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabItem Tax Template`](#tabitem-tax-template) | name ile eşleşir, parenttype = 'Item Tax Template' |
| `tax_type` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |

## tabItem Wise Tax Detail

Vergi satırının stok satırlarına dağılımı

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
| `item_row` | varchar | 140 | Stok satırı |
| `tax_row` | varchar | 140 | Vergi satırı |
| `rate` | decimal | 21,9 | Vergi oranı |
| `amount` | decimal | 21,9 | Vergi tutarı |
| `taxable_amount` | decimal | 21,9 | Vergi matrahı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabPOS Invoice`](04-perakende.md#tabpos-invoice) | name ile eşleşir, parenttype = 'POS Invoice' |
| `parent` | [`tabPurchase Invoice`](#tabpurchase-invoice) | name ile eşleşir, parenttype = 'Purchase Invoice' |
| `parent` | [`tabSales Invoice`](#tabsales-invoice) | name ile eşleşir, parenttype = 'Sales Invoice' |
| `parent` | [`tabPurchase Order`](08-satinalma.md#tabpurchase-order) | name ile eşleşir, parenttype = 'Purchase Order' |
| `parent` | [`tabSupplier Quotation`](08-satinalma.md#tabsupplier-quotation) | name ile eşleşir, parenttype = 'Supplier Quotation' |
| `parent` | [`tabQuotation`](06-satis.md#tabquotation) | name ile eşleşir, parenttype = 'Quotation' |
| `parent` | [`tabSales Order`](06-satis.md#tabsales-order) | name ile eşleşir, parenttype = 'Sales Order' |
| `parent` | [`tabDelivery Note`](10-stok-hareket.md#tabdelivery-note) | name ile eşleşir, parenttype = 'Delivery Note' |
| `parent` | [`tabPurchase Receipt`](10-stok-hareket.md#tabpurchase-receipt) | name ile eşleşir, parenttype = 'Purchase Receipt' |

## tabTax Category

Vergi kategorileri

> `name` değeri `title` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `title` | varchar | 140 | Başlık |
| `disabled` | tinyint |  | Devre dışı |

## tabTax Rule

Uygun vergi şablonunu seçen kurallar

> `name` numara serisinden gelir, örnek seri: `ACC-TAX-RULE-.YYYY.-.#####`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `tax_type` | varchar | 140 | Vergi türü (`Sales` Satış, `Purchase` Alış) |
| `use_for_shopping_cart` | tinyint |  | Alışveriş sepetinde kullan |
| `sales_tax_template` | varchar | 140 | Satış vergi şablonu |
| `purchase_tax_template` | varchar | 140 | Alış vergi şablonu |
| `customer` | varchar | 140 | Müşteri |
| `supplier` | varchar | 140 | Tedarikçi |
| `item` | varchar | 140 | Stok |
| `billing_city` | varchar | 140 | Fatura şehri |
| `billing_county` | varchar | 140 | Fatura ilçesi |
| `billing_state` | varchar | 140 | Fatura ili (eyalet) |
| `billing_zipcode` | varchar | 140 | Fatura posta kodu |
| `billing_country` | varchar | 140 | Fatura ülkesi |
| `tax_category` | varchar | 140 | Vergi kategorisi |
| `customer_group` | varchar | 140 | Müşteri grubu |
| `supplier_group` | varchar | 140 | Tedarikçi grubu |
| `item_group` | varchar | 140 | Stok grubu |
| `shipping_city` | varchar | 140 | Teslimat şehri |
| `shipping_county` | varchar | 140 | Teslimat ilçesi |
| `shipping_state` | varchar | 140 | Teslimat ili (eyalet) |
| `shipping_zipcode` | varchar | 140 | Teslimat posta kodu |
| `shipping_country` | varchar | 140 | Teslimat ülkesi |
| `from_date` | date |  | Başlangıç tarihi |
| `to_date` | date |  | Bitiş tarihi bilgisi |
| `priority` | int |  | Öncelik |
| `company` | varchar | 140 | Şirket |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `sales_tax_template` | [`tabSales Taxes and Charges Template`](#tabsales-taxes-and-charges-template) | name ile eşleşir |
| `purchase_tax_template` | [`tabPurchase Taxes and Charges Template`](#tabpurchase-taxes-and-charges-template) | name ile eşleşir |
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | name ile eşleşir |
| `supplier` | [`tabSupplier`](08-satinalma.md#tabsupplier) | name ile eşleşir |
| `item` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `billing_country` | [`tabCountry`](18-adres-iletisim.md#tabcountry) | name ile eşleşir |
| `tax_category` | [`tabTax Category`](#tabtax-category) | name ile eşleşir |
| `customer_group` | [`tabCustomer Group`](06-satis.md#tabcustomer-group) | name ile eşleşir |
| `supplier_group` | [`tabSupplier Group`](08-satinalma.md#tabsupplier-group) | name ile eşleşir |
| `item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | name ile eşleşir |
| `shipping_country` | [`tabCountry`](18-adres-iletisim.md#tabcountry) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |

## tabTax Withholding Category

Stopaj (kaynakta kesinti) kategorileri

> `name` değerini kullanıcı yazar.

> Sürüm 15 içinde olmayan alanlar: `tax_deduction_basis`, `disable_cumulative_threshold`, `disable_transaction_threshold`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `category_name` | varchar | 140 | Kategori adı |
| `tax_on_excess_amount` | tinyint |  | Yalnızca sınırı aşan tutardan kes |
| `round_off_tax_amount` | tinyint |  | Vergi tutarını yuvarla |
| `tax_deduction_basis` | varchar | 140 | Kesintinin esası (`Gross Total` Brüt toplam, `Net Total` Net toplam) |
| `disable_cumulative_threshold` | tinyint |  | Birikimli sınırı kapat |
| `disable_transaction_threshold` | tinyint |  | İşlem sınırını kapat |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `name` | [`tabTax Withholding Rate`](#tabtax-withholding-rate) | parent ile eşleşir, parentfield = 'rates' |
| `name` | [`tabTax Withholding Account`](#tabtax-withholding-account) | parent ile eşleşir, parentfield = 'accounts' |

## tabTax Withholding Rate

Stopaj oranları ve alt sınırları

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

> Sürüm 15 içinde olmayan alanlar: `tax_withholding_group`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `parent` | varchar | 140 | Bağlı olduğu kaydın adı |
| `parenttype` | varchar | 140 | Bağlı olduğu belge türü |
| `parentfield` | varchar | 140 | Üst belgedeki satır alanının adı |
| `idx` | int |  | Satır sırası |
| `tax_withholding_rate` | decimal | 21,9 | Stopaj oranı |
| `single_threshold` | decimal | 21,9 | İşlem başına alt sınır |
| `cumulative_threshold` | decimal | 21,9 | Birikimli alt sınır |
| `from_date` | date |  | Başlangıç tarihi |
| `to_date` | date |  | Bitiş tarihi bilgisi |
| `tax_withholding_group` | varchar | 140 | Stopaj grubu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabTax Withholding Category`](#tabtax-withholding-category) | name ile eşleşir, parenttype = 'Tax Withholding Category' |
| `tax_withholding_group` | [`tabTax Withholding Group`](#tabtax-withholding-group) | name ile eşleşir |

## tabTax Withholding Account

Stopajın şirket bazındaki hesapları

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
| `account` | varchar | 140 | Hesap |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabTax Withholding Category`](#tabtax-withholding-category) | name ile eşleşir, parenttype = 'Tax Withholding Category' |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |

## tabTax Withholding Group

Stopaj grupları

> `name` değeri `group_name` alanından gelir.

> Sürüm 15 içinde yok, 16 ile geldi.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `group_name` | varchar | 140 | Grup adı |

## tabTax Withholding Entry

Belgelerdeki stopaj kayıtları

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
| `party_type` | varchar | 140 | Cari türü |
| `party` | varchar | 140 | Cari; belge türü `party_type` alanında |
| `tax_id` | varchar | 140 | Vergi numarası |
| `tax_withholding_category` | varchar | 140 | Stopaj kategorisi |
| `tax_rate` | decimal | 21,9 | Vergi oranı |
| `taxable_amount` | decimal | 21,9 | Vergi matrahı (şirket para birimi) |
| `lower_deduction_certificate` | varchar | 140 | İndirimli stopaj belgesi |
| `status` | varchar | 140 | Durum (`Settled` Kapandı, `Under Withheld` Eksik kesildi, `Over Withheld` Fazla kesildi, `Duplicate` Yinelenen, `Cancelled` İptal edildi) |
| `currency` | varchar | 140 | Para birimi |
| `conversion_rate` | decimal | 21,9 | Döviz kuru |
| `withholding_doctype` | varchar | 140 | Stopaj belgesinin türü |
| `withholding_name` | varchar | 140 | Stopaj belgesinin adı; belge türü `withholding_doctype` alanında |
| `taxable_doctype` | varchar | 140 | Vergiye tabi belgenin türü |
| `taxable_name` | varchar | 140 | Vergiye tabi belgenin adı; belge türü `taxable_doctype` alanında |
| `taxable_date` | date |  | Vergiyi doğuran olayın tarihi |
| `withholding_date` | date |  | Stopaj tarihi |
| `under_withheld_reason` | varchar | 140 | Eksik stopaj nedeni (`Threshold Exemption` Alt sınır istisnası, `Lower Deduction Certificate` İndirimli stopaj belgesi) |
| `withholding_amount` | decimal | 21,9 | Kesilen vergi (şirket para birimi) |
| `tax_withholding_group` | varchar | 140 | Stopaj grubu |
| `company` | varchar | 140 | Şirket |
| `created_by_migration` | tinyint |  | Veri geçişinde oluşturuldu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabJournal Entry`](01-genel-muhasebe.md#tabjournal-entry) | name ile eşleşir, parenttype = 'Journal Entry' |
| `parent` | [`tabPayment Entry`](03-odeme-banka.md#tabpayment-entry) | name ile eşleşir, parenttype = 'Payment Entry' |
| `parent` | [`tabPurchase Invoice`](#tabpurchase-invoice) | name ile eşleşir, parenttype = 'Purchase Invoice' |
| `parent` | [`tabSales Invoice`](#tabsales-invoice) | name ile eşleşir, parenttype = 'Sales Invoice' |
| `party_type` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |
| `tax_withholding_category` | [`tabTax Withholding Category`](#tabtax-withholding-category) | name ile eşleşir |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `withholding_doctype` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |
| `taxable_doctype` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |
| `tax_withholding_group` | [`tabTax Withholding Group`](#tabtax-withholding-group) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |

## tabSouth Africa VAT Account

Güney Afrika KDV hesapları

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
| `account` | varchar | 140 | Hesap |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |

## tabOpening Invoice Creation Tool Item

Açılış faturası oluşturma aracının satırları

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

> Sürüm 15 içinde olmayan alanlar: `currency`, `supplier_invoice_date`, `party_name`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `parent` | varchar | 140 | Bağlı olduğu kaydın adı |
| `parenttype` | varchar | 140 | Bağlı olduğu belge türü |
| `parentfield` | varchar | 140 | Üst belgedeki satır alanının adı |
| `idx` | int |  | Satır sırası |
| `party_type` | varchar | 140 | Cari türü |
| `party` | varchar | 140 | Cari kimliği; belge türü `party_type` alanında |
| `temporary_opening_account` | varchar | 140 | Geçici açılış hesabı |
| `posting_date` | date |  | Kayıt tarihi |
| `due_date` | date |  | Vade tarihi |
| `item_name` | varchar | 140 | Stok adı |
| `currency` | varchar | 140 | Para birimi |
| `outstanding_amount` | decimal | 21,9 | Açık tutar |
| `qty` | varchar | 140 | Toplam miktar değeri |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `invoice_number` | varchar | 140 | Fatura no |
| `supplier_invoice_date` | date |  | Tedarikçi faturasının tarihi |
| `party_name` | varchar | 140 | Cari adı |
| `project` | varchar | 140 | Proje |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `party_type` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |
| `temporary_opening_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |

## tabInvoice Discounting

Faturaların bankada iskonto ettirilmesi

> `name` numara serisinden gelir, örnek seri: `ACC-INV-DISC-.YYYY.-.#####`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `posting_date` | date |  | Kayıt tarihi |
| `loan_start_date` | date |  | Kredi başlangıç tarihi |
| `loan_period` | int |  | Kredi süresi (gün) |
| `loan_end_date` | date |  | Kredi bitiş tarihi |
| `status` | varchar | 140 | Durum (`Draft` Taslak, `Sanctioned` Onaylandı, `Disbursed` Kullandırıldı, `Settled` Kapandı, `Cancelled` İptal edildi) |
| `company` | varchar | 140 | Şirket |
| `total_amount` | decimal | 21,9 | Toplam tutar |
| `bank_charges` | decimal | 21,9 | Banka masrafları |
| `short_term_loan` | varchar | 140 | Kısa vadeli kredi hesabı |
| `bank_account` | varchar | 140 | Banka hesabı |
| `bank_charges_account` | varchar | 140 | Banka masrafları hesabı |
| `accounts_receivable_credit` | varchar | 140 | Alacak hesabının karşı hesabı |
| `accounts_receivable_discounted` | varchar | 140 | İskonto edilen alacaklar hesabı |
| `accounts_receivable_unpaid` | varchar | 140 | Ödenmeyen iskontolu alacaklar hesabı |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `short_term_loan` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `bank_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `bank_charges_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `accounts_receivable_credit` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `accounts_receivable_discounted` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `accounts_receivable_unpaid` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `amended_from` | [`tabInvoice Discounting`](#tabinvoice-discounting) | name ile eşleşir |
| `name` | [`tabDiscounted Invoice`](#tabdiscounted-invoice) | parent ile eşleşir, parentfield = 'invoices' |

## tabDiscounted Invoice

İskonto ettirilen faturalar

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
| `sales_invoice` | varchar | 140 | Fatura |
| `customer` | varchar | 140 | Müşteri |
| `posting_date` | date |  | Tarih |
| `outstanding_amount` | decimal | 21,9 | Açık tutar |
| `debit_to` | varchar | 140 | Borçlandırılan hesap |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabInvoice Discounting`](#tabinvoice-discounting) | name ile eşleşir, parenttype = 'Invoice Discounting' |
| `sales_invoice` | [`tabSales Invoice`](#tabsales-invoice) | name ile eşleşir |
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | name ile eşleşir |
| `debit_to` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |

## tabDunning

Gecikmiş alacak ihtarı

> `name` numara serisinden gelir, örnek seri: `DUNN-.MM.-.YY.-`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `company` | varchar | 140 | Şirket |
| `naming_series` | varchar | 140 | Belge serisi |
| `customer_name` | varchar | 140 | Müşteri adı |
| `posting_date` | date |  | Tarih |
| `dunning_type` | varchar | 140 | İhtar türü |
| `dunning_fee` | decimal | 21,9 | İhtar masrafı |
| `language` | varchar | 140 | Baskı dili |
| `letter_head` | varchar | 140 | Antet |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `body_text` | longtext |  | Gövde metni |
| `closing_text` | longtext |  | Kapanış metni |
| `posting_time` | time | 6 | Kayıt saati |
| `rate_of_interest` | decimal | 21,9 | Yıllık faiz oranı (%) |
| `address_display` | longtext |  | Adres |
| `contact_display` | text |  | İlgili kişi |
| `contact_mobile` | text |  | Cep numarası |
| `company_address_display` | longtext |  | Şirket adresinin metni |
| `contact_email` | varchar | 140 | İlgili kişinin e-postası |
| `customer` | varchar | 140 | Müşteri |
| `grand_total` | decimal | 21,9 | Genel toplam |
| `status` | varchar | 140 | Durum (`Draft` Taslak, `Resolved` Çözüldü, `Unresolved` Çözülmedi, `Cancelled` İptal edildi) |
| `superseded_by` | varchar | 140 | Yerine geçen kayıt |
| `income_account` | varchar | 140 | Gelir hesabı |
| `total_interest` | decimal | 21,9 | Toplam faiz |
| `total_outstanding` | decimal | 21,9 | Toplam açık tutar |
| `customer_address` | varchar | 140 | Müşteri adresi |
| `contact_person` | varchar | 140 | İlgili kişi (görünen ad) |
| `dunning_amount` | decimal | 21,9 | İhtar tutarı |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `spacer` | varchar | 140 | Boşluk satırı |
| `company_address` | varchar | 140 | Şirket adresi |
| `currency` | varchar | 140 | Para birimi |
| `conversion_rate` | decimal | 21,9 | Çevrim kuru |
| `base_dunning_amount` | decimal | 21,9 | İhtar tutarı (şirket para birimi) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `dunning_type` | [`tabDunning Type`](#tabdunning-type) | name ile eşleşir |
| `language` | [`tabLanguage`](18-adres-iletisim.md#tablanguage) | name ile eşleşir |
| `letter_head` | [`tabLetter Head`](18-adres-iletisim.md#tabletter-head) | name ile eşleşir |
| `amended_from` | [`tabDunning`](#tabdunning) | name ile eşleşir |
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | name ile eşleşir |
| `superseded_by` | [`tabDunning`](#tabdunning) | name ile eşleşir |
| `income_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `customer_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `company_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `name` | [`tabOverdue Payment`](#taboverdue-payment) | parent ile eşleşir, parentfield = 'overdue_payments' |

## tabDunning Type

İhtar türleri

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `dunning_type` | varchar | 140 | İhtar türü |
| `dunning_fee` | decimal | 21,9 | İhtar masrafı |
| `rate_of_interest` | decimal | 21,9 | Yıllık faiz oranı (%) |
| `is_default` | tinyint |  | Varsayılan mı? |
| `income_account` | varchar | 140 | Gelir hesabı |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `company` | varchar | 140 | Şirket |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `income_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `name` | [`tabDunning Letter Text`](#tabdunning-letter-text) | parent ile eşleşir, parentfield = 'dunning_letter_text' |

## tabDunning Letter Text

İhtar türünün dillere göre metinleri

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
| `language` | varchar | 140 | Dil |
| `is_default_language` | tinyint |  | Varsayılan dil mi? |
| `body_text` | longtext |  | Gövde metni |
| `closing_text` | longtext |  | Kapanış metni |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabDunning Type`](#tabdunning-type) | name ile eşleşir, parenttype = 'Dunning Type' |
| `language` | [`tabLanguage`](18-adres-iletisim.md#tablanguage) | name ile eşleşir |

## tabOverdue Payment

İhtardaki gecikmiş ödemeler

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
| `payment_term` | varchar | 140 | Ödeme koşulu |
| `description` | text |  | Açıklama |
| `due_date` | date |  | Vade tarihi |
| `mode_of_payment` | varchar | 140 | Ödeme şekli |
| `invoice_portion` | decimal | 21,9 | Fatura payı |
| `payment_amount` | decimal | 21,9 | Ödeme tutarı |
| `outstanding` | decimal | 21,9 | Açık bakiye |
| `paid_amount` | decimal | 21,9 | Ödenen tutar |
| `discounted_amount` | decimal | 21,9 | İndirimli tutar |
| `sales_invoice` | varchar | 140 | Satış faturası |
| `payment_schedule` | varchar | 140 | Ödeme planı |
| `overdue_days` | varchar | 140 | Geciken gün |
| `dunning_level` | int |  | İhtar düzeyi |
| `interest` | decimal | 21,9 | Faiz tutarı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabDunning`](#tabdunning) | name ile eşleşir, parenttype = 'Dunning' |
| `payment_term` | [`tabPayment Term`](03-odeme-banka.md#tabpayment-term) | name ile eşleşir |
| `mode_of_payment` | [`tabMode of Payment`](03-odeme-banka.md#tabmode-of-payment) | name ile eşleşir |
| `sales_invoice` | [`tabSales Invoice`](#tabsales-invoice) | name ile eşleşir |

## tabProcess Statement Of Accounts

Müşterilere toplu hesap ekstresi gönderimi

> `name` değerini kullanıcı yazar.

> Sürüm 15 içinde olmayan alanlar: `show_future_payments`, `print_format`, `show_opening_entries`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `frequency` | varchar | 140 | Sıklık (`Daily` Günlük, `Weekly` Haftalık, `Biweekly` İki haftada bir, `Monthly` Aylık, `Quarterly` Üç aylık) |
| `company` | varchar | 140 | Şirket |
| `from_date` | date |  | Başlangıç tarihi |
| `to_date` | date |  | Bitiş tarihi bilgisi |
| `customer_collection` | varchar | 140 | Müşteri seçme ölçütü (`Customer Group` Müşteri grubu, `Territory` Bölge, `Sales Partner` Satış ortağı, `Sales Person` Satış elemanı) |
| `collection_name` | varchar | 140 | Alıcı; belge türü `customer_collection` alanında |
| `account` | varchar | 140 | Hesap |
| `finance_book` | varchar | 140 | Mali defter |
| `orientation` | varchar | 140 | Sayfa yönü (`Landscape` Yatay, `Portrait` Dikey) |
| `start_date` | date |  | Başlama tarihi |
| `currency` | varchar | 140 | Para birimi |
| `include_ageing` | tinyint |  | Yaşlandırma özetini ekle |
| `ageing_based_on` | varchar | 140 | Yaşlandırmanın esası (`Due Date` Vade tarihi, `Posting Date` Kayıt tarihi) |
| `enable_auto_email` | tinyint |  | Otomatik e-postayı aç |
| `primary_mandatory` | tinyint |  | Ana ilgili kişiye gönder |
| `filter_duration` | int |  | Süzgeç süresi (ay) |
| `subject` | varchar | 140 | Konu |
| `body` | longtext |  | Gövde |
| `letter_head` | varchar | 140 | Antet |
| `terms_and_conditions` | varchar | 140 | Şartlar ve koşullar |
| `include_break` | tinyint |  | Her ekstreden sonra sayfa sonu |
| `show_net_values_in_party_account` | tinyint |  | Cari hesapta net değerleri göster |
| `sender` | varchar | 140 | Gönderen |
| `report` | varchar | 140 | Rapor (`General Ledger` Muhasebe defteri, `Accounts Receivable` Alıcılar) |
| `posting_date` | date |  | Kayıt tarihi |
| `payment_terms_template` | varchar | 140 | Ödeme koşulu şablonu |
| `sales_partner` | varchar | 140 | Satış ortağı |
| `sales_person` | varchar | 140 | Satış elemanı |
| `territory` | varchar | 140 | Bölge |
| `based_on_payment_terms` | tinyint |  | Ödeme koşullarına göre |
| `pdf_name` | varchar | 140 | PDF adı |
| `ignore_exchange_rate_revaluation_journals` | tinyint |  | Kur değerleme fişlerini gösterme |
| `ignore_cr_dr_notes` | tinyint |  | Sistemin oluşturduğu dekontları gösterme |
| `show_remarks` | tinyint |  | Açıklamaları göster |
| `categorize_by` | varchar | 140 | Gruplama ölçütü (`Categorize by Voucher` Fişe göre grupla, `Categorize by Voucher (Consolidated)` Fişe göre grupla (birleştirilmiş)) |
| `show_future_payments` | tinyint |  | İleri tarihli ödemeleri göster |
| `print_format` | varchar | 140 | Baskı biçimi |
| `show_opening_entries` | tinyint |  | Açılış kayıtlarını göster |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `finance_book` | [`tabFinance Book`](01-genel-muhasebe.md#tabfinance-book) | name ile eşleşir |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `letter_head` | [`tabLetter Head`](18-adres-iletisim.md#tabletter-head) | name ile eşleşir |
| `terms_and_conditions` | [`tabTerms and Conditions`](06-satis.md#tabterms-and-conditions) | name ile eşleşir |
| `payment_terms_template` | [`tabPayment Terms Template`](03-odeme-banka.md#tabpayment-terms-template) | name ile eşleşir |
| `sales_partner` | [`tabSales Partner`](06-satis.md#tabsales-partner) | name ile eşleşir |
| `sales_person` | [`tabSales Person`](06-satis.md#tabsales-person) | name ile eşleşir |
| `territory` | [`tabTerritory`](06-satis.md#tabterritory) | name ile eşleşir |
| `name` | [`tabPSOA Cost Center`](#tabpsoa-cost-center) | parent ile eşleşir, parentfield = 'cost_center' |
| `name` | [`tabPSOA Project`](#tabpsoa-project) | parent ile eşleşir, parentfield = 'project' |
| `name` | [`tabProcess Statement Of Accounts CC`](#tabprocess-statement-of-accounts-cc) | parent ile eşleşir, parentfield = 'cc_to' |
| `name` | [`tabProcess Statement Of Accounts Customer`](#tabprocess-statement-of-accounts-customer) | parent ile eşleşir, parentfield = 'customers' |

## tabProcess Statement Of Accounts Customer

Ekstre gönderilecek müşteriler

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
| `primary_email` | varchar | 140 | Ana ilgili kişinin e-postası |
| `billing_email` | varchar | 140 | Fatura e-postası |
| `customer_name` | varchar | 140 | Müşteri adı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabProcess Statement Of Accounts`](#tabprocess-statement-of-accounts) | name ile eşleşir, parenttype = 'Process Statement Of Accounts' |
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | name ile eşleşir |

## tabProcess Statement Of Accounts CC

Ekstrenin kopyasını alacak kullanıcılar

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
| `cc` | varchar | 140 | Kopya (CC) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabProcess Statement Of Accounts`](#tabprocess-statement-of-accounts) | name ile eşleşir, parenttype = 'Process Statement Of Accounts' |
| `cc` | [`tabUser`](19-sistem.md#tabuser) | name ile eşleşir |

## tabPSOA Cost Center

Ekstre süzgecindeki masraf merkezleri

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
| `cost_center_name` | varchar | 140 | Masraf merkezi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabProcess Statement Of Accounts`](#tabprocess-statement-of-accounts) | name ile eşleşir, parenttype = 'Process Statement Of Accounts' |
| `cost_center_name` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |

## tabPSOA Project

Ekstre süzgecindeki projeler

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
| `project_name` | varchar | 140 | Proje |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabProcess Statement Of Accounts`](#tabprocess-statement-of-accounts) | name ile eşleşir, parenttype = 'Process Statement Of Accounts' |
| `project_name` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |

## tabSubscription

Yinelenen faturalama abonelikleri

> `name` numara serisinden gelir, örnek seri: `ACC-SUB-.YYYY.-.#####`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `status` | varchar | 140 | Durum (`Trialing` Deneme süresinde, `Active` Etkin, `Grace Period` Ek süre içinde, `Cancelled` İptal edildi, `Unpaid` Ödenmedi, `Completed` Tamamlandı) |
| `cancelation_date` | date |  | İptal tarihi |
| `trial_period_start` | date |  | Deneme süresinin başlangıç tarihi |
| `trial_period_end` | date |  | Deneme süresinin bitiş tarihi |
| `current_invoice_start` | date |  | Geçerli fatura döneminin başlangıç tarihi |
| `current_invoice_end` | date |  | Geçerli fatura döneminin bitiş tarihi |
| `days_until_due` | int |  | Vadeye kalan gün |
| `cancel_at_period_end` | tinyint |  | Dönem sonunda iptal et |
| `apply_additional_discount` | varchar | 140 | Ek indirimin uygulanacağı tutar (`Grand Total` Genel toplam, `Net Total` Net toplam) |
| `additional_discount_percentage` | decimal | 21,9 | Ek indirim yüzdesi |
| `additional_discount_amount` | decimal | 21,9 | Ek indirim tutarı |
| `party_type` | varchar | 140 | Cari türü |
| `party` | varchar | 140 | Cari; belge türü `party_type` alanında |
| `sales_tax_template` | varchar | 140 | Satış vergi ve masraf şablonu |
| `purchase_tax_template` | varchar | 140 | Alış vergi ve masraf şablonu |
| `follow_calendar_months` | tinyint |  | Takvim ayını izle |
| `generate_new_invoices_past_due_date` | tinyint |  | Vadesi geçse de yeni fatura oluştur |
| `end_date` | date |  | Abonelik bitiş tarihi |
| `start_date` | date |  | Abonelik başlangıç tarihi |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `company` | varchar | 140 | Şirket |
| `submit_invoice` | tinyint |  | Oluşan faturaları onayla |
| `generate_invoice_at` | varchar | 140 | Faturanın oluşturulma zamanı (`End of the current subscription period` Geçerli dönemin sonunda, `Beginning of the current subscription period` Geçerli dönemin başında, `Days before the current subscription period` Dönem başından belirli gün önce) |
| `number_of_days` | int |  | Gün sayısı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `party_type` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |
| `sales_tax_template` | [`tabSales Taxes and Charges Template`](#tabsales-taxes-and-charges-template) | name ile eşleşir |
| `purchase_tax_template` | [`tabPurchase Taxes and Charges Template`](#tabpurchase-taxes-and-charges-template) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `name` | [`tabSubscription Plan Detail`](#tabsubscription-plan-detail) | parent ile eşleşir, parentfield = 'plans' |

## tabSubscription Plan

Abonelik planları

> `name` değeri `plan_name` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `plan_name` | varchar | 140 | Plan adı |
| `currency` | varchar | 140 | Para birimi |
| `item` | varchar | 140 | Stok |
| `price_determination` | varchar | 140 | Abonelik fiyatının esası (`Fixed Rate` Sabit fiyat, `Based On Price List` Fiyat listesine göre, `Monthly Rate` Aylık fiyat) |
| `cost` | decimal | 21,9 | Maliyet |
| `price_list` | varchar | 140 | Fiyat listesi |
| `billing_interval` | varchar | 140 | Faturalama aralığının birimi (`Day` Gün, `Week` Hafta, `Month` Ay, `Year` Yıl) |
| `billing_interval_count` | int |  | Faturalama aralığının sayısı |
| `payment_gateway` | varchar | 140 | Ödeme sağlayıcısı |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `product_price_id` | varchar | 140 | Ürün fiyatı kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `item` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `price_list` | [`tabPrice List`](05-fiyat-iskonto.md#tabprice-list) | name ile eşleşir |
| `payment_gateway` | [`tabPayment Gateway Account`](03-odeme-banka.md#tabpayment-gateway-account) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |

## tabSubscription Plan Detail

Aboneliğe bağlı planlar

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
| `qty` | int |  | Toplam miktar değeri |
| `plan` | varchar | 140 | Abonelik planı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabPayment Request`](03-odeme-banka.md#tabpayment-request) | name ile eşleşir, parenttype = 'Payment Request' |
| `parent` | [`tabSubscription`](#tabsubscription) | name ile eşleşir, parenttype = 'Subscription' |
| `plan` | [`tabSubscription Plan`](#tabsubscription-plan) | name ile eşleşir |

## tabSubscription Invoice

Abonelikten oluşan faturalar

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
| `document_type` | varchar | 140 | Belge türü |
| `invoice` | varchar | 140 | Fatura; belge türü `document_type` alanında |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `document_type` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |

## tabProcess Subscription

Aboneliklerin toplu işlenmesi

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `posting_date` | date |  | Kayıt tarihi |
| `subscription` | varchar | 140 | Abonelik |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `amended_from` | [`tabProcess Subscription`](#tabprocess-subscription) | name ile eşleşir |
| `subscription` | [`tabSubscription`](#tabsubscription) | name ile eşleşir |
