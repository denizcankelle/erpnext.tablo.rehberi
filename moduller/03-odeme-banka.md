# Ödeme ve Banka Modülü

[← Ana sayfa](../README.md) · 44 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`tabPayment Entry`](#tabpayment-entry) | Tahsilat, ödeme ve hesaplar arası aktarım fişi | 66 |
| [`tabPayment Entry Reference`](#tabpayment-entry-reference) | Ödeme fişinin kapattığı belgeler | 24 |
| [`tabPayment Entry Deduction`](#tabpayment-entry-deduction) | Ödeme fişindeki kesinti ve farklar | 11 |
| [`tabPayment Request`](#tabpayment-request) | Ödeme talebi | 42 |
| [`tabPayment Reference`](#tabpayment-reference) | Ödeme talebinin ödeme planı satırları | 11 |
| [`tabPayment Order`](#tabpayment-order) | Bankaya verilen ödeme emri | 11 |
| [`tabPayment Order Reference`](#tabpayment-order-reference) | Ödeme emrindeki belgeler | 14 |
| [`tabPayment Schedule`](#tabpayment-schedule) | Belgenin ödeme planı (taksit ve vadeler) | 25 |
| [`tabPayment Term`](#tabpayment-term) | Ödeme koşulları | 12 |
| [`tabPayment Terms Template`](#tabpayment-terms-template) | Ödeme koşulu şablonları | 3 |
| [`tabPayment Terms Template Detail`](#tabpayment-terms-template-detail) | Ödeme koşulu şablonunun satırları | 16 |
| [`tabMode of Payment`](#tabmode-of-payment) | Ödeme şekilleri | 4 |
| [`tabMode of Payment Account`](#tabmode-of-payment-account) | Ödeme şeklinin şirket bazındaki hesapları | 7 |
| [`tabUnreconcile Payment`](#tabunreconcile-payment) | Ödeme eşleştirmesinin geri alınması | 6 |
| [`tabUnreconcile Payment Entries`](#tabunreconcile-payment-entries) | Eşleştirmesi geri alınan belgeler | 13 |
| [`tabProcess Payment Reconciliation`](#tabprocess-payment-reconciliation) | Ödemelerin arka planda faturalarla eşleştirilmesi | 16 |
| [`tabProcess Payment Reconciliation Log`](#tabprocess-payment-reconciliation-log) | Ödeme eşleştirme işleminin günlüğü | 8 |
| [`tabProcess Payment Reconciliation Log Allocations`](#tabprocess-payment-reconciliation-log-allocations) | Eşleştirme işleminde dağıtılan tutarlar | 20 |
| [`tabBank`](#tabbank) | Bankalar | 5 |
| [`tabBank Account`](#tabbank-account) | Şirketin ve carilerin banka hesapları | 20 |
| [`tabBank Account Type`](#tabbank-account-type) | Banka hesabı türleri | 2 |
| [`tabBank Account Subtype`](#tabbank-account-subtype) | Banka hesabı alt türleri | 2 |
| [`tabBank Account Balance`](#tabbank-account-balance) | Banka hesaplarının günlük bakiyeleri | 5 |
| [`tabBank Transaction`](#tabbank-transaction) | Banka ekstresi hareketleri | 26 |
| [`tabBank Transaction Payments`](#tabbank-transaction-payments) | Banka hareketiyle eşleşen fişler | 10 |
| [`tabBank Transaction Mapping`](#tabbank-transaction-mapping) | Banka dosyası sütunlarının alan karşılıkları | 7 |
| [`tabBank Transaction Rule`](#tabbank-transaction-rule) | Banka hareketlerini sınıflandıran kurallar | 13 |
| [`tabBank Transaction Rule Accounts`](#tabbank-transaction-rule-accounts) | Banka hareketi kuralının hesap satırları | 11 |
| [`tabBank Transaction Rule Description Conditions`](#tabbank-transaction-rule-description-conditions) | Kuralın açıklama metni koşulları | 7 |
| [`tabBank Statement Import`](#tabbank-statement-import) | Banka ekstresi yükleme | 18 |
| [`tabBank Statement Import Log`](#tabbank-statement-import-log) | Banka ekstresi yükleme günlüğü | 19 |
| [`tabBank Statement Import Log Column Map`](#tabbank-statement-import-log-column-map) | Yüklenen ekstrenin sütun eşlemeleri | 9 |
| [`tabBank Clearance Detail`](#tabbank-clearance-detail) | Bankada gerçekleşme tarihi girilen fişler | 13 |
| [`tabBank Guarantee`](#tabbank-guarantee) | Teminat mektupları | 26 |
| [`tabCheque Print Template`](#tabcheque-print-template) | Çek baskı şablonları | 27 |
| [`tabParty Link`](#tabparty-link) | Aynı firmanın müşteri ve tedarikçi kaydı arasındaki bağ | 5 |
| [`tabParty Account`](#tabparty-account) | Carinin şirket bazındaki muhasebe hesapları | 8 |
| [`tabParty Type`](#tabparty-type) | Cari türleri | 3 |
| [`tabCurrency Exchange`](#tabcurrency-exchange) | Döviz kurları | 7 |
| [`tabCurrency Exchange Settings Details`](#tabcurrency-exchange-settings-details) | Kur servisine gönderilen parametreler | 7 |
| [`tabCurrency Exchange Settings Result`](#tabcurrency-exchange-settings-result) | Kur servisinin yanıtında okunan anahtarlar | 6 |
| [`tabPegged Currency Details`](#tabpegged-currency-details) | Kuru sabitlenmiş para birimleri | 8 |
| [`tabCurrency`](#tabcurrency) | Para birimleri | 9 |
| [`tabPayment Gateway Account`](#tabpayment-gateway-account) | Çevrim içi ödeme sağlayıcısı hesapları | 8 |

## tabPayment Entry

Tahsilat, ödeme ve hesaplar arası aktarım fişi

> `name` numara serisinden gelir, örnek seri: `ACC-PAY-.YYYY.-`

> Sürüm 15 içinde olmayan alanlar: `apply_tds`, `tax_withholding_group`, `ignore_tax_withholding_threshold`, `override_tax_withholding_entries`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `naming_series` | varchar | 140 | Belge serisi |
| `payment_type` | varchar | 140 | Ödeme türü (`Receive` Tahsilat, `Pay` Ödeme, `Internal Transfer` Hesaplar arası aktarım) |
| `posting_date` | date |  | Kayıt tarihi |
| `company` | varchar | 140 | Şirket |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `mode_of_payment` | varchar | 140 | Ödeme şekli |
| `party_type` | varchar | 140 | Cari türü |
| `party` | varchar | 140 | Cari; belge türü `party_type` alanında |
| `party_name` | varchar | 140 | Cari adı |
| `contact_person` | varchar | 140 | İlgili kişi |
| `contact_email` | varchar | 140 | E-posta |
| `paid_from` | varchar | 140 | Ödemenin çıktığı hesap |
| `paid_from_account_currency` | varchar | 140 | Çıkış hesabının para birimi |
| `paid_to` | varchar | 140 | Ödemenin girdiği hesap |
| `paid_to_account_currency` | varchar | 140 | Giriş hesabının para birimi |
| `paid_amount` | decimal | 21,9 | Ödenen tutar |
| `source_exchange_rate` | decimal | 21,9 | Kaynak döviz kuru |
| `base_paid_amount` | decimal | 21,9 | Ödenen tutar (şirket para birimi) |
| `received_amount` | decimal | 21,9 | Alınan tutar |
| `target_exchange_rate` | decimal | 21,9 | Hedef döviz kuru |
| `base_received_amount` | decimal | 21,9 | Alınan tutar (şirket para birimi) |
| `total_allocated_amount` | decimal | 21,9 | Dağıtılan toplam tutar |
| `base_total_allocated_amount` | decimal | 21,9 | Dağıtılan toplam tutar (şirket para birimi) |
| `unallocated_amount` | decimal | 21,9 | Dağıtılmamış tutar |
| `difference_amount` | decimal | 21,9 | Fark tutarı (şirket para birimi) |
| `reference_no` | varchar | 140 | Çek veya dekont numarası |
| `reference_date` | date |  | Çek veya dekont tarihi |
| `clearance_date` | date |  | Bankada gerçekleşme (valör) tarihi |
| `project` | varchar | 140 | Proje |
| `remarks` | text |  | Açıklamalar |
| `letter_head` | varchar | 140 | Antet |
| `print_heading` | varchar | 140 | Baskı başlığı |
| `bank` | varchar | 140 | Banka |
| `bank_account_no` | varchar | 140 | Banka hesabı numarası |
| `payment_order` | varchar | 140 | Ödeme emri |
| `auto_repeat` | varchar | 140 | Otomatik tekrar kaydı |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `title` | varchar | 140 | Başlık |
| `bank_account` | varchar | 140 | Şirket banka hesabı |
| `party_bank_account` | varchar | 140 | Carinin banka hesabı |
| `payment_order_status` | varchar | 140 | Ödeme emri durumu (`Initiated` Başlatıldı, `Payment Ordered` Ödeme emri verildi) |
| `status` | varchar | 140 | Durum (`Draft` Taslak, `Submitted` Onaylandı, `Cancelled` İptal edildi) |
| `custom_remarks` | tinyint |  | Özel açıklamalar |
| `tax_withholding_category` | varchar | 140 | Stopaj kategorisi |
| `purchase_taxes_and_charges_template` | varchar | 140 | Alış vergi ve masraf şablonu |
| `sales_taxes_and_charges_template` | varchar | 140 | Satış vergi ve masraf şablonu |
| `base_total_taxes_and_charges` | decimal | 21,9 | Vergi ve masraflar toplamı (şirket para birimi) |
| `total_taxes_and_charges` | decimal | 21,9 | Vergi ve masraflar toplamı |
| `paid_amount_after_tax` | decimal | 21,9 | Vergi sonrası ödenen tutar |
| `base_paid_amount_after_tax` | decimal | 21,9 | Vergi sonrası ödenen tutar (şirket para birimi) |
| `received_amount_after_tax` | decimal | 21,9 | Vergi sonrası alınan tutar |
| `base_received_amount_after_tax` | decimal | 21,9 | Vergi sonrası alınan tutar (şirket para birimi) |
| `paid_from_account_type` | varchar | 140 | Çıkış hesabının türü |
| `paid_to_account_type` | varchar | 140 | Giriş hesabının türü |
| `book_advance_payments_in_separate_party_account` | tinyint |  | Avansları ayrı cari hesapta izle |
| `base_in_words` | text |  | Yazıyla (şirket para birimi) |
| `in_words` | text |  | Yazıyla |
| `reconcile_on_advance_payment_date` | tinyint |  | Avans tarihinde mutabakat yap |
| `is_opening` | varchar | 140 | Açılış kaydı mı? (`No` Hayır, `Yes` Evet) |
| `apply_tds` | tinyint |  | Stopaj hesabına kat |
| `tax_withholding_group` | varchar | 140 | Stopaj grubu |
| `ignore_tax_withholding_threshold` | tinyint |  | Stopaj alt sınırını dikkate alma |
| `override_tax_withholding_entries` | tinyint |  | Stopaj kayıtlarını elle düzenle |
| `payment_term_discounts_calculated` | tinyint |  | Ödeme koşulu indirimleri hesaplandı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `mode_of_payment` | [`tabMode of Payment`](#tabmode-of-payment) | name ile eşleşir |
| `party_type` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |
| `contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | name ile eşleşir |
| `paid_from` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `paid_from_account_currency` | [`tabCurrency`](#tabcurrency) | name ile eşleşir |
| `paid_to` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `paid_to_account_currency` | [`tabCurrency`](#tabcurrency) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `letter_head` | [`tabLetter Head`](18-adres-iletisim.md#tabletter-head) | name ile eşleşir |
| `payment_order` | [`tabPayment Order`](#tabpayment-order) | name ile eşleşir |
| `auto_repeat` | [`tabAuto Repeat`](19-sistem.md#tabauto-repeat) | name ile eşleşir |
| `amended_from` | [`tabPayment Entry`](#tabpayment-entry) | name ile eşleşir |
| `bank_account` | [`tabBank Account`](#tabbank-account) | name ile eşleşir |
| `party_bank_account` | [`tabBank Account`](#tabbank-account) | name ile eşleşir |
| `tax_withholding_category` | [`tabTax Withholding Category`](02-fatura-vergi.md#tabtax-withholding-category) | name ile eşleşir |
| `purchase_taxes_and_charges_template` | [`tabPurchase Taxes and Charges Template`](02-fatura-vergi.md#tabpurchase-taxes-and-charges-template) | name ile eşleşir |
| `sales_taxes_and_charges_template` | [`tabSales Taxes and Charges Template`](02-fatura-vergi.md#tabsales-taxes-and-charges-template) | name ile eşleşir |
| `tax_withholding_group` | [`tabTax Withholding Group`](02-fatura-vergi.md#tabtax-withholding-group) | name ile eşleşir |
| `name` | [`tabPayment Entry Reference`](#tabpayment-entry-reference) | parent ile eşleşir, parentfield = 'references' |
| `name` | [`tabPayment Entry Deduction`](#tabpayment-entry-deduction) | parent ile eşleşir, parentfield = 'deductions' |
| `name` | [`tabAdvance Taxes and Charges`](02-fatura-vergi.md#tabadvance-taxes-and-charges) | parent ile eşleşir, parentfield = 'taxes' |
| `name` | [`tabTax Withholding Entry`](02-fatura-vergi.md#tabtax-withholding-entry) | parent ile eşleşir, parentfield = 'tax_withholding_entries' |

## tabPayment Entry Reference

Ödeme fişinin kapattığı belgeler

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
| `reference_doctype` | varchar | 140 | Tür |
| `reference_name` | varchar | 140 | Adı; belge türü `reference_doctype` alanında |
| `due_date` | date |  | Vade tarihi |
| `bill_no` | varchar | 140 | Tedarikçi faturasının numarası |
| `total_amount` | decimal | 21,9 | Genel toplam |
| `outstanding_amount` | decimal | 21,9 | Açık bakiye |
| `allocated_amount` | decimal | 21,9 | Dağıtıldı |
| `exchange_rate` | decimal | 21,9 | Döviz kuru |
| `payment_term` | varchar | 140 | Ödeme koşulu |
| `exchange_gain_loss` | decimal | 21,9 | Kur farkı |
| `account` | varchar | 140 | Hesap |
| `account_type` | varchar | 140 | Hesap türü |
| `payment_type` | varchar | 140 | Ödeme türü |
| `payment_request` | varchar | 140 | Ödeme talebi |
| `payment_term_outstanding` | decimal | 21,9 | Ödeme koşulunda kalan tutar |
| `reconcile_effect_on` | date |  | Mutabakatın geçerli olduğu tarih |
| `advance_voucher_type` | varchar | 140 | Avans fişinin türü |
| `advance_voucher_no` | varchar | 140 | Avans fişinin numarası; belge türü `advance_voucher_type` alanında |
| `payment_term_discount` | decimal | 21,9 | Ödeme koşulu indirimi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabPayment Entry`](#tabpayment-entry) | name ile eşleşir, parenttype = 'Payment Entry' |
| `reference_doctype` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |
| `payment_term` | [`tabPayment Term`](#tabpayment-term) | name ile eşleşir |
| `account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `payment_request` | [`tabPayment Request`](#tabpayment-request) | name ile eşleşir |
| `advance_voucher_type` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |

## tabPayment Entry Deduction

Ödeme fişindeki kesinti ve farklar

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
| `cost_center` | varchar | 140 | Masraf merkezi |
| `amount` | decimal | 21,9 | Tutar (şirket para birimi) |
| `description` | text |  | Açıklama |
| `is_exchange_gain_loss` | tinyint |  | Kur farkı satırı mı? |
| `dunning` | varchar | 140 | İhtar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabPayment Entry`](#tabpayment-entry) | name ile eşleşir, parenttype = 'Payment Entry' |
| `account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `dunning` | [`tabDunning`](02-fatura-vergi.md#tabdunning) | name ile eşleşir |

## tabPayment Request

Ödeme talebi

> `name` numara serisinden gelir, örnek seri: `ACC-PRQ-.YYYY.-`

> Sürüm 15 içinde olmayan alanlar: `failed_reason`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `payment_request_type` | varchar | 140 | Ödeme talebi türü (`Outward` Çıkış, `Inward` Giriş) |
| `transaction_date` | date |  | İşlem tarihi |
| `naming_series` | varchar | 140 | Belge serisi |
| `mode_of_payment` | varchar | 140 | Ödeme şekli |
| `party_type` | varchar | 140 | Cari türü |
| `party` | varchar | 140 | Cari; belge türü `party_type` alanında |
| `reference_doctype` | varchar | 140 | Referans belge türü (DocType) |
| `reference_name` | varchar | 140 | Referans kaydın adı; belge türü `reference_doctype` alanında |
| `grand_total` | decimal | 21,9 | Tutar |
| `is_a_subscription` | tinyint |  | Abonelik mi? |
| `currency` | varchar | 140 | İşlem para birimi |
| `bank_account` | varchar | 140 | Banka hesabı |
| `bank` | varchar | 140 | Banka |
| `bank_account_no` | varchar | 140 | Banka hesabı numarası |
| `account` | varchar | 140 | Hesap |
| `iban` | varchar | 140 | IBAN |
| `branch_code` | varchar | 140 | Şube kodu |
| `swift_number` | varchar | 140 | SWIFT kodu |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `project` | varchar | 140 | Proje |
| `print_format` | varchar | 140 | Baskı biçimi |
| `email_to` | varchar | 140 | Bitiş |
| `subject` | varchar | 140 | Konu |
| `payment_gateway_account` | varchar | 140 | Ödeme sağlayıcı hesabı |
| `status` | varchar | 140 | Durum (`Draft` Taslak, `Requested` İstendi, `Initiated` Başlatıldı, `Partially Paid` Kısmen ödendi, `Payment Ordered` Ödeme emri verildi, `Paid` Ödendi, `Failed` Başarısız, `Cancelled` İptal edildi) |
| `make_sales_invoice` | tinyint |  | Satış faturası oluştur |
| `message` | text |  | Mesaj |
| `mute_email` | tinyint |  | E-postayı sustur |
| `payment_url` | varchar | 500 | Ödeme bağlantısı |
| `payment_gateway` | varchar | 140 | Ödeme sağlayıcısı |
| `payment_account` | varchar | 140 | Ödeme hesabı |
| `payment_channel` | varchar | 140 | Ödeme kanalı (`Email` E-posta, `Phone` Telefon, `Other` Diğer) |
| `payment_order` | varchar | 140 | Ödeme emri |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `failed_reason` | varchar | 140 | Arıza nedeni |
| `outstanding_amount` | decimal | 21,9 | Açık tutar |
| `company` | varchar | 140 | Şirket |
| `party_account_currency` | varchar | 140 | Cari hesabın para birimi |
| `party_name` | varchar | 140 | Cari adı |
| `phone_number` | varchar | 140 | Telefon numarası bilgisi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `mode_of_payment` | [`tabMode of Payment`](#tabmode-of-payment) | name ile eşleşir |
| `party_type` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |
| `reference_doctype` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |
| `currency` | [`tabCurrency`](#tabcurrency) | name ile eşleşir |
| `bank_account` | [`tabBank Account`](#tabbank-account) | name ile eşleşir |
| `bank` | [`tabBank`](#tabbank) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `payment_gateway_account` | [`tabPayment Gateway Account`](#tabpayment-gateway-account) | name ile eşleşir |
| `payment_order` | [`tabPayment Order`](#tabpayment-order) | name ile eşleşir |
| `amended_from` | [`tabPayment Request`](#tabpayment-request) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `party_account_currency` | [`tabCurrency`](#tabcurrency) | name ile eşleşir |
| `name` | [`tabSubscription Plan Detail`](02-fatura-vergi.md#tabsubscription-plan-detail) | parent ile eşleşir, parentfield = 'subscription_plans' |
| `name` | [`tabPayment Reference`](#tabpayment-reference) | parent ile eşleşir, parentfield = 'payment_reference' |

## tabPayment Reference

Ödeme talebinin ödeme planı satırları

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
| `payment_term` | varchar | 140 | Ödeme koşulu |
| `description` | text |  | Açıklama |
| `due_date` | date |  | Vade tarihi |
| `amount` | decimal | 21,9 | Tutar |
| `currency` | varchar | 140 | Para birimi |
| `payment_schedule` | varchar | 140 | Ödeme planı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabPayment Request`](#tabpayment-request) | name ile eşleşir, parenttype = 'Payment Request' |
| `payment_term` | [`tabPayment Term`](#tabpayment-term) | name ile eşleşir |
| `currency` | [`tabCurrency`](#tabcurrency) | name ile eşleşir |
| `payment_schedule` | [`tabPayment Schedule`](#tabpayment-schedule) | name ile eşleşir |

## tabPayment Order

Bankaya verilen ödeme emri

> `name` numara serisinden gelir, örnek seri: `PMO-`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `naming_series` | varchar | 140 | Belge serisi |
| `company` | varchar | 140 | Şirket |
| `party` | varchar | 140 | Tedarikçi |
| `posting_date` | date |  | Kayıt tarihi |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `payment_order_type` | varchar | 140 | Ödeme emri türü (`Payment Request` Ödeme talebi, `Payment Entry` Ödeme fişi) |
| `company_bank_account` | varchar | 140 | Şirket banka hesabı |
| `company_bank` | varchar | 140 | Banka |
| `account` | varchar | 140 | Hesap |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `party` | [`tabSupplier`](08-satinalma.md#tabsupplier) | name ile eşleşir |
| `amended_from` | [`tabPayment Order`](#tabpayment-order) | name ile eşleşir |
| `company_bank_account` | [`tabBank Account`](#tabbank-account) | name ile eşleşir |
| `company_bank` | [`tabBank`](#tabbank) | name ile eşleşir |
| `name` | [`tabPayment Order Reference`](#tabpayment-order-reference) | parent ile eşleşir, parentfield = 'references' |

## tabPayment Order Reference

Ödeme emrindeki belgeler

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
| `reference_doctype` | varchar | 140 | Tür |
| `reference_name` | varchar | 140 | Adı; belge türü `reference_doctype` alanında |
| `amount` | decimal | 21,9 | Tutar |
| `supplier` | varchar | 140 | Tedarikçi |
| `payment_request` | varchar | 140 | Ödeme talebi |
| `mode_of_payment` | varchar | 140 | Ödeme şekli |
| `bank_account` | varchar | 140 | Banka hesabı |
| `account` | varchar | 140 | Hesap |
| `payment_reference` | varchar | 140 | Ödeme referansı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabPayment Order`](#tabpayment-order) | name ile eşleşir, parenttype = 'Payment Order' |
| `reference_doctype` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |
| `supplier` | [`tabSupplier`](08-satinalma.md#tabsupplier) | name ile eşleşir |
| `payment_request` | [`tabPayment Request`](#tabpayment-request) | name ile eşleşir |
| `mode_of_payment` | [`tabMode of Payment`](#tabmode-of-payment) | name ile eşleşir |
| `bank_account` | [`tabBank Account`](#tabbank-account) | name ile eşleşir |
| `account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |

## tabPayment Schedule

Belgenin ödeme planı (taksit ve vadeler)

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
| `invoice_portion` | decimal | 21,9 | Fatura payı |
| `payment_amount` | decimal | 21,9 | Ödeme tutarı |
| `mode_of_payment` | varchar | 140 | Ödeme şekli |
| `paid_amount` | decimal | 21,9 | Ödenen tutar |
| `discounted_amount` | decimal | 21,9 | İndirimli tutar |
| `outstanding` | decimal | 21,9 | Açık bakiye |
| `discount_date` | date |  | İndirimin son tarihi |
| `discount_type` | varchar | 140 | İndirim türü (`Percentage` Yüzde, `Amount` Tutar) |
| `discount` | decimal | 21,9 | İndirim |
| `base_payment_amount` | decimal | 21,9 | Ödeme tutarı (şirket para birimi) |
| `base_outstanding` | decimal | 21,9 | Açık bakiye (şirket para birimi) |
| `base_paid_amount` | decimal | 21,9 | Ödenen tutar (şirket para birimi) |
| `due_date_based_on` | varchar | 140 | Vadede esas alınan (`Day(s) after invoice date` Fatura tarihinden sonra gün, `Day(s) after the end of the invoice month` Fatura ayının sonundan sonra gün, `Month(s) after the end of the invoice month` Fatura ayının sonundan sonra ay) |
| `credit_days` | int |  | Vade (gün) |
| `credit_months` | int |  | Vade (ay) |
| `discount_validity_based_on` | varchar | 140 | İndirim süresinde esas alınan (`Day(s) after invoice date` Fatura tarihinden sonra gün, `Day(s) after the end of the invoice month` Fatura ayının sonundan sonra gün, `Month(s) after the end of the invoice month` Fatura ayının sonundan sonra ay) |
| `discount_validity` | int |  | İndirimin geçerlilik süresi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabPOS Invoice`](04-perakende.md#tabpos-invoice) | name ile eşleşir, parenttype = 'POS Invoice' |
| `parent` | [`tabPurchase Invoice`](02-fatura-vergi.md#tabpurchase-invoice) | name ile eşleşir, parenttype = 'Purchase Invoice' |
| `parent` | [`tabSales Invoice`](02-fatura-vergi.md#tabsales-invoice) | name ile eşleşir, parenttype = 'Sales Invoice' |
| `parent` | [`tabPurchase Order`](08-satinalma.md#tabpurchase-order) | name ile eşleşir, parenttype = 'Purchase Order' |
| `parent` | [`tabQuotation`](06-satis.md#tabquotation) | name ile eşleşir, parenttype = 'Quotation' |
| `parent` | [`tabSales Order`](06-satis.md#tabsales-order) | name ile eşleşir, parenttype = 'Sales Order' |
| `payment_term` | [`tabPayment Term`](#tabpayment-term) | name ile eşleşir |
| `mode_of_payment` | [`tabMode of Payment`](#tabmode-of-payment) | name ile eşleşir |

## tabPayment Term

Ödeme koşulları

> `name` değeri `payment_term_name` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `payment_term_name` | varchar | 140 | Ödeme koşulu adı |
| `invoice_portion` | decimal | 21,9 | Fatura payı (%) |
| `mode_of_payment` | varchar | 140 | Ödeme şekli |
| `due_date_based_on` | varchar | 140 | Vadede esas alınan (`Day(s) after invoice date` Fatura tarihinden sonra gün, `Day(s) after the end of the invoice month` Fatura ayının sonundan sonra gün, `Month(s) after the end of the invoice month` Fatura ayının sonundan sonra ay) |
| `credit_days` | int |  | Vade (gün) |
| `credit_months` | int |  | Vade (ay) |
| `description` | text |  | Açıklama |
| `discount_type` | varchar | 140 | İndirim türü (`Percentage` Yüzde, `Amount` Tutar) |
| `discount` | decimal | 21,9 | İndirim |
| `discount_validity_based_on` | varchar | 140 | İndirim süresinde esas alınan (`Day(s) after invoice date` Fatura tarihinden sonra gün, `Day(s) after the end of the invoice month` Fatura ayının sonundan sonra gün, `Month(s) after the end of the invoice month` Fatura ayının sonundan sonra ay) |
| `discount_validity` | int |  | İndirimin geçerlilik süresi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `mode_of_payment` | [`tabMode of Payment`](#tabmode-of-payment) | name ile eşleşir |

## tabPayment Terms Template

Ödeme koşulu şablonları

> `name` değeri `template_name` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `template_name` | varchar | 140 | Şablon adı |
| `allocate_payment_based_on_payment_terms` | tinyint |  | Ödemeyi ödeme koşullarına göre dağıt |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `name` | [`tabPayment Terms Template Detail`](#tabpayment-terms-template-detail) | parent ile eşleşir, parentfield = 'terms' |

## tabPayment Terms Template Detail

Ödeme koşulu şablonunun satırları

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
| `invoice_portion` | decimal | 21,9 | Fatura payı (%) |
| `due_date_based_on` | varchar | 140 | Vadede esas alınan (`Day(s) after invoice date` Fatura tarihinden sonra gün, `Day(s) after the end of the invoice month` Fatura ayının sonundan sonra gün, `Month(s) after the end of the invoice month` Fatura ayının sonundan sonra ay) |
| `credit_days` | int |  | Vade (gün) |
| `credit_months` | int |  | Vade (ay) |
| `mode_of_payment` | varchar | 140 | Ödeme şekli |
| `discount_type` | varchar | 140 | İndirim türü (`Percentage` Yüzde, `Amount` Tutar) |
| `discount` | decimal | 21,9 | İndirim |
| `discount_validity_based_on` | varchar | 140 | İndirim süresinde esas alınan (`Day(s) after invoice date` Fatura tarihinden sonra gün, `Day(s) after the end of the invoice month` Fatura ayının sonundan sonra gün, `Month(s) after the end of the invoice month` Fatura ayının sonundan sonra ay) |
| `discount_validity` | int |  | İndirimin geçerlilik süresi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabPayment Terms Template`](#tabpayment-terms-template) | name ile eşleşir, parenttype = 'Payment Terms Template' |
| `payment_term` | [`tabPayment Term`](#tabpayment-term) | name ile eşleşir |
| `mode_of_payment` | [`tabMode of Payment`](#tabmode-of-payment) | name ile eşleşir |

## tabMode of Payment

Ödeme şekilleri

> `name` değeri `mode_of_payment` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `mode_of_payment` | varchar | 140 | Ödeme şekli |
| `type` | varchar | 140 | Tür (`Cash` Nakit, `Bank` Banka, `General` Genel, `Phone` Telefon) |
| `enabled` | tinyint |  | Etkin |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `name` | [`tabMode of Payment Account`](#tabmode-of-payment-account) | parent ile eşleşir, parentfield = 'accounts' |

## tabMode of Payment Account

Ödeme şeklinin şirket bazındaki hesapları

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
| `default_account` | varchar | 140 | Varsayılan hesap |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabMode of Payment`](#tabmode-of-payment) | name ile eşleşir, parenttype = 'Mode of Payment' |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `default_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |

## tabUnreconcile Payment

Ödeme eşleştirmesinin geri alınması

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `company` | varchar | 140 | Şirket |
| `voucher_type` | varchar | 140 | Fiş türü |
| `voucher_no` | varchar | 140 | Fiş numarası; belge türü `voucher_type` alanında |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `amended_from` | [`tabUnreconcile Payment`](#tabunreconcile-payment) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `voucher_type` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |
| `name` | [`tabUnreconcile Payment Entries`](#tabunreconcile-payment-entries) | parent ile eşleşir, parentfield = 'allocations' |

## tabUnreconcile Payment Entries

Eşleştirmesi geri alınan belgeler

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
| `reference_name` | varchar | 140 | Referans kaydın adı; belge türü `reference_doctype` alanında |
| `allocated_amount` | decimal | 21,9 | Dağıtılan tutar |
| `unlinked` | tinyint |  | Bağı kaldırıldı |
| `reference_doctype` | varchar | 140 | Referans türü |
| `account` | varchar | 140 | Hesap |
| `party_type` | varchar | 140 | Cari türü |
| `party` | varchar | 140 | Cari |
| `account_currency` | varchar | 140 | Hesabın para birimi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabUnreconcile Payment`](#tabunreconcile-payment) | name ile eşleşir, parenttype = 'Unreconcile Payment' |
| `reference_doctype` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |
| `account_currency` | [`tabCurrency`](#tabcurrency) | name ile eşleşir |

## tabProcess Payment Reconciliation

Ödemelerin arka planda faturalarla eşleştirilmesi

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `status` | varchar | 140 | Durum (`Queued` Kuyrukta, `Running` Çalışıyor, `Paused` Duraklatıldı, `Completed` Tamamlandı, `Partially Reconciled` Kısmen mutabık, `Failed` Başarısız, `Cancelled` İptal edildi) |
| `company` | varchar | 140 | Şirket |
| `party_type` | varchar | 140 | Cari türü |
| `party` | varchar | 140 | Cari; belge türü `party_type` alanında |
| `receivable_payable_account` | varchar | 140 | Alıcı veya satıcı hesabı |
| `from_invoice_date` | date |  | Fatura tarihi başlangıcı |
| `to_invoice_date` | date |  | Fatura tarihi bitişi |
| `from_payment_date` | date |  | Ödeme tarihi başlangıcı |
| `to_payment_date` | date |  | Ödeme tarihi bitişi |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `bank_cash_account` | varchar | 140 | Banka veya kasa hesabı |
| `error_log` | longtext |  | Hata kaydı |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `default_advance_account` | varchar | 140 | Varsayılan avans hesabı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `party_type` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |
| `receivable_payable_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `bank_cash_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `amended_from` | [`tabProcess Payment Reconciliation`](#tabprocess-payment-reconciliation) | name ile eşleşir |
| `default_advance_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |

## tabProcess Payment Reconciliation Log

Ödeme eşleştirme işleminin günlüğü

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `reconciled` | tinyint |  | Mutabık |
| `total_allocations` | int |  | Toplam dağıtım sayısı |
| `allocated` | tinyint |  | Dağıtıldı |
| `reconciled_entries` | int |  | Mutabık kayıt sayısı |
| `error_log` | longtext |  | Mutabakat hata günlüğü |
| `process_pr` | varchar | 140 | Üst belge |
| `status` | varchar | 140 | Durum (`Running` Çalışıyor, `Paused` Duraklatıldı, `Reconciled` Mutabık, `Partially Reconciled` Kısmen mutabık, `Failed` Başarısız, `Cancelled` İptal edildi) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `process_pr` | [`tabProcess Payment Reconciliation`](#tabprocess-payment-reconciliation) | name ile eşleşir |
| `name` | [`tabProcess Payment Reconciliation Log Allocations`](#tabprocess-payment-reconciliation-log-allocations) | parent ile eşleşir, parentfield = 'allocations' |

## tabProcess Payment Reconciliation Log Allocations

Eşleştirme işleminde dağıtılan tutarlar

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
| `reference_row` | varchar | 140 | Referans satırı |
| `invoice_type` | varchar | 140 | Fatura türü |
| `invoice_number` | varchar | 140 | Fatura no; belge türü `invoice_type` alanında |
| `allocated_amount` | decimal | 21,9 | Dağıtılan tutar |
| `unreconciled_amount` | decimal | 21,9 | Mutabık olmayan tutar |
| `amount` | decimal | 21,9 | Tutar |
| `is_advance` | varchar | 140 | Avans mı? |
| `difference_amount` | decimal | 21,9 | Fark tutarı |
| `difference_account` | varchar | 140 | Fark hesabı |
| `exchange_rate` | decimal | 21,9 | Döviz kuru |
| `currency` | varchar | 140 | Para birimi |
| `reconciled` | tinyint |  | Mutabık |
| `gain_loss_posting_date` | date |  | Farkın kayıt tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabProcess Payment Reconciliation Log`](#tabprocess-payment-reconciliation-log) | name ile eşleşir, parenttype = 'Process Payment Reconciliation Log' |
| `reference_type` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |
| `invoice_type` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |
| `difference_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `currency` | [`tabCurrency`](#tabcurrency) | name ile eşleşir |

## tabBank

Bankalar

> `name` değeri `bank_name` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `bank_name` | varchar | 140 | Banka adı |
| `swift_number` | varchar | 140 | SWIFT kodu |
| `website` | varchar | 140 | Web sitesi |
| `plaid_access_token` | text |  | Plaid erişim anahtarı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `name` | [`tabBank Transaction Mapping`](#tabbank-transaction-mapping) | parent ile eşleşir, parentfield = 'bank_transaction_mapping' |

## tabBank Account

Şirketin ve carilerin banka hesapları

> Sürüm 15 içinde olmayan alanlar: `statement_password`, `is_credit_card`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `account_name` | varchar | 140 | Hesap adı |
| `account` | varchar | 140 | Şirket hesabı |
| `bank` | varchar | 140 | Banka |
| `account_type` | varchar | 140 | Hesap türü |
| `account_subtype` | varchar | 140 | Hesap alt türü |
| `is_default` | tinyint |  | Varsayılan hesap mı? |
| `is_company_account` | tinyint |  | Şirket hesabı mı? |
| `company` | varchar | 140 | Şirket |
| `party_type` | varchar | 140 | Cari türü |
| `party` | varchar | 140 | Cari; belge türü `party_type` alanında |
| `iban` | varchar | 34 | IBAN |
| `bank_account_no` | varchar | 30 | Banka hesabı numarası |
| `statement_password` | text |  | Ekstre PDF parolası |
| `integration_id` | varchar | 140 | Entegrasyon kimliği |
| `last_integration_date` | date |  | Son eşitleme tarihi |
| `mask` | varchar | 140 | Maske |
| `branch_code` | varchar | 140 | Şube kodu |
| `disabled` | tinyint |  | Devre dışı |
| `is_credit_card` | tinyint |  | Kredi kartı mı? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `bank` | [`tabBank`](#tabbank) | name ile eşleşir |
| `account_type` | [`tabBank Account Type`](#tabbank-account-type) | name ile eşleşir |
| `account_subtype` | [`tabBank Account Subtype`](#tabbank-account-subtype) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `party_type` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |

## tabBank Account Type

Banka hesabı türleri

> `name` değeri `account_type` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `account_type` | varchar | 140 | Hesap türü |

## tabBank Account Subtype

Banka hesabı alt türleri

> `name` değeri `account_subtype` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `account_subtype` | varchar | 140 | Hesap alt türü |

## tabBank Account Balance

Banka hesaplarının günlük bakiyeleri

> Sürüm 15 içinde yok, 16 ile geldi.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `bank_account` | varchar | 140 | Banka hesabı |
| `date` | date |  | Tarih |
| `balance` | decimal | 21,9 | Bakiye |
| `company` | varchar | 140 | Şirket |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `bank_account` | [`tabBank Account`](#tabbank-account) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |

## tabBank Transaction

Banka ekstresi hareketleri

> `name` numara serisinden gelir, örnek seri: `ACC-BTN-.YYYY.-`

> Sürüm 15 içinde olmayan alanlar: `is_rule_evaluated`, `matched_transaction_rule`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `naming_series` | varchar | 140 | Belge serisi |
| `date` | date |  | Tarih |
| `status` | varchar | 140 | Durum (`Pending` Bekliyor, `Settled` Kapandı, `Unreconciled` Mutabık değil, `Reconciled` Mutabık, `Cancelled` İptal edildi) |
| `bank_account` | varchar | 140 | Banka hesabı |
| `company` | varchar | 140 | Şirket |
| `currency` | varchar | 140 | Para birimi |
| `description` | text |  | Açıklama |
| `reference_number` | text |  | Referans numarası |
| `transaction_id` | varchar | 140 | İşlem kimliği |
| `allocated_amount` | decimal | 21,9 | Dağıtılan tutar |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `unallocated_amount` | decimal | 21,9 | Dağıtılmamış tutar |
| `party_type` | varchar | 140 | Cari türü |
| `party` | varchar | 140 | Cari; belge türü `party_type` alanında |
| `deposit` | decimal | 21,9 | Yatan tutar |
| `withdrawal` | decimal | 21,9 | Çekilen tutar |
| `transaction_type` | varchar | 50 | İşlem türü |
| `bank_party_name` | varchar | 140 | Cari adı veya hesap sahibi (banka ekstresi) |
| `bank_party_iban` | varchar | 140 | Carinin IBAN'ı (banka ekstresi) |
| `bank_party_account_number` | varchar | 140 | Cari hesap numarası (banka ekstresi) |
| `included_fee` | decimal | 21,9 | Dahil edilen ücret |
| `excluded_fee` | decimal | 21,9 | Hariç tutulan ücret |
| `is_rule_evaluated` | tinyint |  | Kural değerlendirildi mi? |
| `matched_transaction_rule` | varchar | 140 | Eşleşen işlem kuralı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `bank_account` | [`tabBank Account`](#tabbank-account) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `currency` | [`tabCurrency`](#tabcurrency) | name ile eşleşir |
| `amended_from` | [`tabBank Transaction`](#tabbank-transaction) | name ile eşleşir |
| `party_type` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |
| `matched_transaction_rule` | [`tabBank Transaction Rule`](#tabbank-transaction-rule) | name ile eşleşir |
| `name` | [`tabBank Transaction Payments`](#tabbank-transaction-payments) | parent ile eşleşir, parentfield = 'payment_entries' |

## tabBank Transaction Payments

Banka hareketiyle eşleşen fişler

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

> Sürüm 15 içinde olmayan alanlar: `reconciliation_type`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `parent` | varchar | 140 | Bağlı olduğu kaydın adı |
| `parenttype` | varchar | 140 | Bağlı olduğu belge türü |
| `parentfield` | varchar | 140 | Üst belgedeki satır alanının adı |
| `idx` | int |  | Satır sırası |
| `payment_document` | varchar | 140 | Ödeme belgesi |
| `payment_entry` | varchar | 140 | Ödeme fişi; belge türü `payment_document` alanında |
| `allocated_amount` | decimal | 21,9 | Dağıtılan tutar |
| `clearance_date` | date |  | Bankada gerçekleşme (valör) tarihi |
| `reconciliation_type` | varchar | 140 | Mutabakat türü (`Matched` Eşleşti, `Voucher Created` Fiş oluşturuldu) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabBank Transaction`](#tabbank-transaction) | name ile eşleşir, parenttype = 'Bank Transaction' |
| `payment_document` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |

## tabBank Transaction Mapping

Banka dosyası sütunlarının alan karşılıkları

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
| `bank_transaction_field` | varchar | 140 | Banka hareketindeki alan |
| `file_field` | varchar | 140 | Banka dosyasındaki sütun |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabBank`](#tabbank) | name ile eşleşir, parenttype = 'Bank' |

## tabBank Transaction Rule

Banka hareketlerini sınıflandıran kurallar

> `name` değeri `rule_name` alanından gelir.

> Sürüm 15 içinde yok, 16 ile geldi.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `rule_name` | varchar | 140 | Kural adı |
| `transaction_type` | varchar | 140 | İşlem türü (`Any` Herhangi biri, `Withdrawal` Para çekme, `Deposit` Para yatırma) |
| `min_amount` | decimal | 21,9 | En düşük tutar |
| `max_amount` | decimal | 21,9 | En yüksek tutar |
| `rule_description` | text |  | Kural açıklaması |
| `classify_as` | varchar | 140 | Sınıflandırma (`Bank Entry` Banka fişi, `Payment Entry` Ödeme fişi, `Transfer` Aktarım) |
| `account` | varchar | 140 | Hesap |
| `party_type` | varchar | 140 | Cari türü |
| `party` | varchar | 140 | Cari; belge türü `party_type` alanında |
| `priority` | int |  | Öncelik |
| `company` | varchar | 140 | Şirket |
| `bank_entry_type` | varchar | 140 | Banka fişi türü (`Single Account` Tek hesap, `Multiple Accounts` Birden çok hesap) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `party_type` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `name` | [`tabBank Transaction Rule Description Conditions`](#tabbank-transaction-rule-description-conditions) | parent ile eşleşir, parentfield = 'description_rules' |
| `name` | [`tabBank Transaction Rule Accounts`](#tabbank-transaction-rule-accounts) | parent ile eşleşir, parentfield = 'accounts' |

## tabBank Transaction Rule Accounts

Banka hareketi kuralının hesap satırları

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
| `account` | varchar | 140 | Hesap |
| `party_type` | varchar | 140 | Cari türü |
| `party` | varchar | 140 | Cari; belge türü `party_type` alanında |
| `debit` | varchar | 140 | Borç |
| `credit` | varchar | 140 | Alacak |
| `user_remark` | text |  | Kullanıcı açıklaması |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabBank Transaction Rule`](#tabbank-transaction-rule) | name ile eşleşir, parenttype = 'Bank Transaction Rule' |
| `account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `party_type` | [`tabParty Type`](#tabparty-type) | name ile eşleşir |

## tabBank Transaction Rule Description Conditions

Kuralın açıklama metni koşulları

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
| `check` | varchar | 140 | Denetim (`Contains` İçerir, `Starts With` İle başlar, `Ends With` İle biter, `Regex` Düzenli ifade) |
| `value` | text |  | Değer |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabBank Transaction Rule`](#tabbank-transaction-rule) | name ile eşleşir, parenttype = 'Bank Transaction Rule' |

## tabBank Statement Import

Banka ekstresi yükleme

> Sürüm 15 içinde olmayan alanlar: `use_csv_sniffer`, `import_mt940_fromat`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `company` | varchar | 140 | Şirket |
| `bank_account` | varchar | 140 | Banka hesabı |
| `bank` | varchar | 140 | Banka |
| `import_file` | text |  | Yüklenen dosya |
| `template_options` | longtext |  | Şablon seçenekleri |
| `status` | varchar | 140 | Durum (`Pending` Bekliyor, `Success` Başarılı, `Partial Success` Kısmen başarılı, `Error` Hata) |
| `template_warnings` | longtext |  | Şablon uyarıları |
| `show_failed_logs` | tinyint |  | Hatalı kayıtları göster |
| `google_sheets_url` | varchar | 140 | Google E-Tablolar'dan al |
| `reference_doctype` | varchar | 140 | Belge türü |
| `import_type` | varchar | 140 | Yükleme türü (`Insert New Records` Yeni kayıt ekle, `Update Existing Records` Var olan kayıtları güncelle) |
| `submit_after_import` | tinyint |  | Yükledikten sonra onayla |
| `mute_emails` | tinyint |  | E-posta gönderme |
| `custom_delimiters` | tinyint |  | Özel ayırıcı kullan |
| `delimiter_options` | varchar | 140 | Ayırıcı seçenekleri |
| `use_csv_sniffer` | tinyint |  | CSV biçimini otomatik algıla |
| `import_mt940_fromat` | tinyint |  | MT940 dosyası olarak al |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `bank_account` | [`tabBank Account`](#tabbank-account) | name ile eşleşir |
| `bank` | [`tabBank`](#tabbank) | name ile eşleşir |
| `reference_doctype` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |

## tabBank Statement Import Log

Banka ekstresi yükleme günlüğü

> `name` rastgele üretilir, anlam taşımaz.

> Sürüm 15 içinde yok, 16 ile geldi.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `bank_account` | varchar | 140 | Banka hesabı |
| `number_of_transactions` | int |  | Hareket sayısı |
| `closing_balance` | decimal | 21,9 | Kapanış bakiyesi |
| `start_date` | date |  | Başlama tarihi |
| `end_date` | date |  | Bitiş tarihi |
| `file` | text |  | Dosya |
| `detected_date_format` | varchar | 140 | Algılanan tarih biçimi |
| `detected_amount_format` | varchar | 140 | Algılanan tutar biçimi (`Separate columns for withdrawal and deposit` Çekilen ve yatan için ayrı sütunlar, `Amount column has "CR"/"DR" values` Tutar sütununda CR/DR değerleri, `Amount column has positive/negative values` Tutar sütununda artı ve eksi değerler, `Transaction type column has "CR"/"DR" values` İşlem türü sütununda CR/DR değerleri, `Transaction type column has "Deposit"/"Withdrawal" values` İşlem türü sütununda Deposit/Withdrawal değerleri, `Transaction type column has "C"/"D" values` İşlem türü sütununda C/D değerleri) |
| `detected_header_index` | int |  | Algılanan başlık satırı |
| `detected_transaction_starting_index` | int |  | Algılanan ilk hareket satırı |
| `detected_transaction_ending_index` | int |  | Algılanan son hareket satırı |
| `pdf_tables` | longtext |  | PDF tabloları |
| `status` | varchar | 140 | Durum (`Not Started` Başlamadı, `Completed` Tamamlandı) |
| `currency` | varchar | 140 | Para birimi |
| `total_debits` | decimal | 21,9 | Borç toplamı |
| `total_credits` | decimal | 21,9 | Alacak toplamı |
| `total_debit_transactions` | int |  | Borç hareketi sayısı |
| `total_credit_transactions` | int |  | Alacak hareketi sayısı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `bank_account` | [`tabBank Account`](#tabbank-account) | name ile eşleşir |
| `currency` | [`tabCurrency`](#tabcurrency) | name ile eşleşir |
| `name` | [`tabBank Statement Import Log Column Map`](#tabbank-statement-import-log-column-map) | parent ile eşleşir, parentfield = 'column_mapping' |

## tabBank Statement Import Log Column Map

Yüklenen ekstrenin sütun eşlemeleri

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
| `header_text` | varchar | 140 | Başlık metni |
| `maps_to` | varchar | 140 | Karşılık geldiği alan (`Do not import` Alma, `Date` Tarih, `Withdrawal` Para çekme, `Deposit` Para yatırma, `Amount` Tutar, `Description` Açıklama, `Reference` Referans, `Transaction Type` İşlem türü, `Debit/Credit` Borç/alacak, `Balance` Bakiye, `Included Fee` Dahil ücret, `Excluded Fee` Hariç ücret, `Party Name/Account Holder` Cari adı veya hesap sahibi, `Party Account No.` Cari hesap numarası, `Party IBAN` Cari IBAN) |
| `index` | int |  | Sıra |
| `variable` | varchar | 140 | Değişken |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabBank Statement Import Log`](#tabbank-statement-import-log) | name ile eşleşir, parenttype = 'Bank Statement Import Log' |

## tabBank Clearance Detail

Bankada gerçekleşme tarihi girilen fişler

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
| `payment_document` | varchar | 140 | Ödeme belgesi |
| `payment_entry` | varchar | 140 | Ödeme fişi; belge türü `payment_document` alanında |
| `against_account` | varchar | 140 | Karşı hesap |
| `amount` | varchar | 140 | Tutar |
| `posting_date` | date |  | Kayıt tarihi |
| `cheque_number` | varchar | 140 | Çek numarası |
| `cheque_date` | date |  | Çek tarihi |
| `clearance_date` | date |  | Bankada gerçekleşme (valör) tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `payment_document` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |

## tabBank Guarantee

Teminat mektupları

> `name` numara serisinden gelir, örnek seri: `ACC-BG-.YYYY.-.#####`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `bg_type` | varchar | 140 | Teminat mektubu türü (`Receiving` Alınan, `Providing` Verilen) |
| `reference_doctype` | varchar | 140 | Referans belgenin türü |
| `reference_docname` | varchar | 140 | Referans belgenin kimliği; belge türü `reference_doctype` alanında |
| `customer` | varchar | 140 | Müşteri |
| `supplier` | varchar | 140 | Tedarikçi |
| `project` | varchar | 140 | Proje |
| `amount` | decimal | 21,9 | Tutar |
| `start_date` | date |  | Başlama tarihi |
| `validity` | int |  | Geçerlilik (gün) |
| `end_date` | date |  | Bitiş tarihi |
| `bank` | varchar | 140 | Banka |
| `bank_account` | varchar | 140 | Banka hesabı |
| `account` | varchar | 140 | Hesap |
| `bank_account_no` | varchar | 140 | Banka hesabı numarası |
| `iban` | varchar | 140 | IBAN |
| `branch_code` | varchar | 140 | Şube kodu |
| `swift_number` | varchar | 140 | SWIFT kodu |
| `more_information` | longtext |  | Madde ve koşullar |
| `bank_guarantee_number` | varchar | 140 | Teminat mektubu numarası |
| `name_of_beneficiary` | varchar | 140 | Lehtarın adı |
| `margin_money` | decimal | 21,9 | Teminat tutarı |
| `charges` | decimal | 21,9 | Oluşan masraflar |
| `fixed_deposit_number` | varchar | 140 | Vadeli hesap numarası |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `reference_doctype` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | name ile eşleşir |
| `supplier` | [`tabSupplier`](08-satinalma.md#tabsupplier) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `bank` | [`tabBank`](#tabbank) | name ile eşleşir |
| `bank_account` | [`tabBank Account`](#tabbank-account) | name ile eşleşir |
| `account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `amended_from` | [`tabBank Guarantee`](#tabbank-guarantee) | name ile eşleşir |

## tabCheque Print Template

Çek baskı şablonları

> `name` değeri `bank_name` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `has_print_format` | tinyint |  | Baskı biçimi var |
| `print_format_creation` | datetime | 6 | Baskı biçimi oluştur |
| `bank_name` | varchar | 140 | Banka adı |
| `cheque_size` | varchar | 140 | Çek boyutu (`Regular` Normal boyut, `A4`) |
| `starting_position_from_top_edge` | decimal | 21,9 | Üst kenardan başlangıç konumu |
| `cheque_width` | decimal | 21,9 | Çek genişliği |
| `cheque_height` | decimal | 21,9 | Çek yüksekliği |
| `scanned_cheque` | text |  | Taranmış çek |
| `is_account_payable` | tinyint |  | Hesaba ödenir ibaresi var mı? |
| `acc_pay_dist_from_top_edge` | decimal | 21,9 | Üst kenara uzaklık |
| `acc_pay_dist_from_left_edge` | decimal | 21,9 | Sol kenara uzaklık |
| `message_to_show` | varchar | 140 | Gösterilecek metin |
| `date_dist_from_top_edge` | decimal | 21,9 | Üst kenara uzaklık |
| `date_dist_from_left_edge` | decimal | 21,9 | Sol kenardan başlangıç konumu |
| `payer_name_from_top_edge` | decimal | 21,9 | Üst kenara uzaklık |
| `payer_name_from_left_edge` | decimal | 21,9 | Sol kenardan başlangıç konumu |
| `amt_in_words_from_top_edge` | decimal | 21,9 | Üst kenara uzaklık |
| `amt_in_words_from_left_edge` | decimal | 21,9 | Sol kenardan başlangıç konumu |
| `amt_in_word_width` | decimal | 21,9 | Yazıyla tutarın genişliği |
| `amt_in_words_line_spacing` | decimal | 21,9 | Yazıyla tutarın satır aralığı |
| `amt_in_figures_from_top_edge` | decimal | 21,9 | Üst kenara uzaklık |
| `amt_in_figures_from_left_edge` | decimal | 21,9 | Sol kenardan başlangıç konumu |
| `acc_no_dist_from_top_edge` | decimal | 21,9 | Üst kenara uzaklık |
| `acc_no_dist_from_left_edge` | decimal | 21,9 | Sol kenardan başlangıç konumu |
| `signatory_from_top_edge` | decimal | 21,9 | Üst kenara uzaklık |
| `signatory_from_left_edge` | decimal | 21,9 | Sol kenardan başlangıç konumu |

## tabParty Link

Aynı firmanın müşteri ve tedarikçi kaydı arasındaki bağ

> `name` numara serisinden gelir, örnek seri: `ACC-PT-LNK-.###.`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `primary_role` | varchar | 140 | Birinci rol |
| `secondary_role` | varchar | 140 | İkinci rol |
| `primary_party` | varchar | 140 | Birinci cari; belge türü `primary_role` alanında |
| `secondary_party` | varchar | 140 | İkinci cari; belge türü `secondary_role` alanında |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `primary_role` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |
| `secondary_role` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |

## tabParty Account

Carinin şirket bazındaki muhasebe hesapları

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
| `account` | varchar | 140 | Varsayılan hesap |
| `advance_account` | varchar | 140 | Avans hesabı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabSupplier`](08-satinalma.md#tabsupplier) | name ile eşleşir, parenttype = 'Supplier' |
| `parent` | [`tabCustomer`](06-satis.md#tabcustomer) | name ile eşleşir, parenttype = 'Customer' |
| `parent` | [`tabCustomer Group`](06-satis.md#tabcustomer-group) | name ile eşleşir, parenttype = 'Customer Group' |
| `parent` | [`tabSupplier Group`](08-satinalma.md#tabsupplier-group) | name ile eşleşir, parenttype = 'Supplier Group' |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `advance_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |

## tabParty Type

Cari türleri

> `name` değeri `party_type` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `party_type` | varchar | 140 | Cari türü |
| `account_type` | varchar | 140 | Hesap türü (`Payable` Borç (satıcılar), `Receivable` Alacak (alıcılar)) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `party_type` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |

## tabCurrency Exchange

Döviz kurları

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `date` | date |  | Tarih |
| `from_currency` | varchar | 140 | Kaynak para birimi |
| `to_currency` | varchar | 140 | Hedef para birimi |
| `exchange_rate` | decimal | 21,9 | Döviz kuru |
| `for_buying` | tinyint |  | Alışta geçerli |
| `for_selling` | tinyint |  | Satışta geçerli |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `from_currency` | [`tabCurrency`](#tabcurrency) | name ile eşleşir |
| `to_currency` | [`tabCurrency`](#tabcurrency) | name ile eşleşir |

## tabCurrency Exchange Settings Details

Kur servisine gönderilen parametreler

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
| `key` | varchar | 140 | Anahtar |
| `value` | varchar | 140 | Değer |

## tabCurrency Exchange Settings Result

Kur servisinin yanıtında okunan anahtarlar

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
| `key` | varchar | 140 | Anahtar |

## tabPegged Currency Details

Kuru sabitlenmiş para birimleri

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
| `source_currency` | varchar | 140 | Para birimi |
| `pegged_exchange_rate` | varchar | 140 | Döviz kuru |
| `pegged_against` | varchar | 140 | Sabitlendiği para birimi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `source_currency` | [`tabCurrency`](#tabcurrency) | name ile eşleşir |
| `pegged_against` | [`tabCurrency`](#tabcurrency) | name ile eşleşir |

## tabCurrency

Para birimleri

> `name` değeri `currency_name` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `currency_name` | varchar | 140 | Para birimi adı |
| `enabled` | tinyint |  | Etkin |
| `fraction` | varchar | 140 | Kesirli birim |
| `fraction_units` | int |  | Ana birimdeki kesir sayısı |
| `smallest_currency_fraction_value` | decimal | 21,9 | En küçük para birimi değeri |
| `symbol` | varchar | 140 | Simge |
| `number_format` | varchar | 140 | Sayı biçimi |
| `symbol_on_right` | tinyint |  | Para simgesini sağda göster |

## tabPayment Gateway Account

Çevrim içi ödeme sağlayıcısı hesapları

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `payment_gateway` | varchar | 140 | Ödeme sağlayıcısı |
| `is_default` | tinyint |  | Varsayılan mı? |
| `payment_account` | varchar | 140 | Ödeme hesabı |
| `currency` | varchar | 140 | Para birimi |
| `message` | text |  | Varsayılan ödeme talebi mesajı |
| `payment_channel` | varchar | 140 | Ödeme kanalı (`Email` E-posta, `Phone` Telefon, `Other` Diğer) |
| `company` | varchar | 140 | Şirket |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `payment_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
