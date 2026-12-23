# Genel Muhasebe Modülü

[← Ana sayfa](../README.md) · 50 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`tabAccount`](#tabaccount) | Hesap planı | 19 |
| [`tabAccount Category`](#tabaccount-category) | Mali tablolarda kullanılan hesap kategorileri | 4 |
| [`tabGL Entry`](#tabgl-entry) | Muhasebe defteri kayıtları (borç ve alacak hareketleri) | 35 |
| [`tabJournal Entry`](#tabjournal-entry) | Yevmiye (muhasebe) fişi | 49 |
| [`tabJournal Entry Account`](#tabjournal-entry-account) | Yevmiye fişinin hesap satırları | 28 |
| [`tabJournal Entry Template`](#tabjournal-entry-template) | Yevmiye fişi şablonları | 7 |
| [`tabJournal Entry Template Account`](#tabjournal-entry-template-account) | Yevmiye şablonundaki hesaplar | 10 |
| [`tabPayment Ledger Entry`](#tabpayment-ledger-entry) | Alıcı ve satıcı hesaplarının cari hareketleri; açık tutar buradan hesaplanır | 21 |
| [`tabAdvance Payment Ledger Entry`](#tabadvance-payment-ledger-entry) | Sipariş avanslarının hareketleri | 12 |
| [`tabAccount Closing Balance`](#tabaccount-closing-balance) | Dönem kapanışındaki hesap bakiyeleri | 17 |
| [`tabPeriod Closing Voucher`](#tabperiod-closing-voucher) | Dönem (yıl sonu) kapanış fişi | 13 |
| [`tabProcess Period Closing Voucher`](#tabprocess-period-closing-voucher) | Dönem kapanışının arka planda çalıştırılması | 7 |
| [`tabProcess Period Closing Voucher Detail`](#tabprocess-period-closing-voucher-detail) | Dönem kapanışı işleminin günlük adımları | 9 |
| [`tabAccounting Period`](#tabaccounting-period) | Kayda kapatılabilen muhasebe dönemleri | 7 |
| [`tabClosed Document`](#tabclosed-document) | Muhasebe döneminde kapatılan belge türleri | 7 |
| [`tabFiscal Year`](#tabfiscal-year) | Mali yıllar | 7 |
| [`tabFiscal Year Company`](#tabfiscal-year-company) | Mali yılın geçerli olduğu şirketler | 6 |
| [`tabFinance Book`](#tabfinance-book) | Aynı şirket için paralel mali defterler | 2 |
| [`tabCost Center`](#tabcost-center) | Masraf merkezleri | 10 |
| [`tabCost Center Allocation`](#tabcost-center-allocation) | Masraf merkezi dağıtım tanımı | 6 |
| [`tabCost Center Allocation Percentage`](#tabcost-center-allocation-percentage) | Dağıtımın masraf merkezlerine göre yüzdeleri | 7 |
| [`tabAccounting Dimension`](#tabaccounting-dimension) | Kullanıcının eklediği muhasebe boyutları | 5 |
| [`tabAccounting Dimension Detail`](#tabaccounting-dimension-detail) | Boyutun şirket bazındaki varsayılanları | 12 |
| [`tabAccounting Dimension Filter`](#tabaccounting-dimension-filter) | Boyut değerlerinin hesaplara göre kısıtlanması | 7 |
| [`tabAllowed Dimension`](#taballowed-dimension) | Süzgeçte izin verilen boyut değerleri | 7 |
| [`tabApplicable On Account`](#tabapplicable-on-account) | Boyut süzgecinin uygulandığı hesaplar | 7 |
| [`tabExchange Rate Revaluation`](#tabexchange-rate-revaluation) | Kur değerlemesi | 9 |
| [`tabExchange Rate Revaluation Account`](#tabexchange-rate-revaluation-account) | Kur değerlemesindeki hesaplar | 17 |
| [`tabProcess Deferred Accounting`](#tabprocess-deferred-accounting) | Ertelenmiş gelir ve giderin dönemlere işlenmesi | 9 |
| [`tabLedger Merge`](#tabledger-merge) | Hesapların tek hesapta birleştirilmesi | 8 |
| [`tabLedger Merge Accounts`](#tabledger-merge-accounts) | Birleştirilen hesaplar | 8 |
| [`tabLedger Health`](#tabledger-health) | Muhasebe kayıtlarında bulunan tutarsızlıklar | 6 |
| [`tabLedger Health Monitor Company`](#tabledger-health-monitor-company) | Tutarsızlık denetimi yapılan şirketler | 6 |
| [`tabBisect Nodes`](#tabbisect-nodes) | Muhasebe farkını tarih aralığını bölerek arama adımları | 10 |
| [`tabRepost Accounting Ledger`](#tabrepost-accounting-ledger) | Belgelerin muhasebe kayıtlarının yeniden oluşturulması | 8 |
| [`tabRepost Accounting Ledger Items`](#tabrepost-accounting-ledger-items) | Muhasebesi yeniden oluşturulan belgeler | 9 |
| [`tabRepost Allowed Types`](#tabrepost-allowed-types) | Muhasebesi yeniden oluşturulabilen belge türleri | 6 |
| [`tabRepost Payment Ledger`](#tabrepost-payment-ledger) | Cari hareketlerin yeniden oluşturulması | 9 |
| [`tabRepost Payment Ledger Items`](#tabrepost-payment-ledger-items) | Cari hareketi yeniden oluşturulan belgeler | 7 |
| [`tabFinancial Report Template`](#tabfinancial-report-template) | Mali tablo şablonları | 5 |
| [`tabFinancial Report Row`](#tabfinancial-report-row) | Mali tablo şablonunun satırları | 20 |
| [`tabBudget`](#tabbudget) | Bütçe | 31 |
| [`tabBudget Account`](#tabbudget-account) | Bütçenin hesap satırları | 7 |
| [`tabBudget Distribution`](#tabbudget-distribution) | Bütçenin dönemlere dağılımı | 9 |
| [`tabMonthly Distribution`](#tabmonthly-distribution) | Aylık dağılım (mevsimsellik) tanımı | 3 |
| [`tabMonthly Distribution Percentage`](#tabmonthly-distribution-percentage) | Ayların dağılım yüzdeleri | 7 |
| [`tabShare Type`](#tabshare-type) | Hisse türleri | 3 |
| [`tabShareholder`](#tabshareholder) | Şirket ortakları | 7 |
| [`tabShare Balance`](#tabshare-balance) | Ortakların hisse bakiyeleri | 13 |
| [`tabShare Transfer`](#tabshare-transfer) | Hisse ihracı, devri ve geri alımı | 19 |

## tabAccount

Hesap planı

> Sürüm 15 içinde olmayan alanlar: `account_category`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `account_name` | varchar | 140 | Hesap adı |
| `account_number` | varchar | 140 | Hesap numarası |
| `is_group` | tinyint |  | Üst (grup) kayıt mı? |
| `company` | varchar | 140 | Şirket |
| `root_type` | varchar | 140 | Kök hesap türü (`Asset` Varlık, `Liability` Borç (yükümlülük), `Income` Gelir, `Expense` Gider, `Equity` Özkaynak) |
| `report_type` | varchar | 140 | Rapor türü (`Balance Sheet` Bilanço, `Profit and Loss` Gelir tablosu) |
| `account_currency` | varchar | 140 | Para birimi |
| `parent_account` | varchar | 140 | Üst hesap |
| `account_type` | varchar | 140 | Hesap türü (`Accumulated Depreciation` Birikmiş amortisman, `Asset Received But Not Billed` Teslim alınan, faturalanmayan varlık, `Bank` Banka, `Cash` Nakit, `Chargeable` Yansıtılan masraf, `Capital Work in Progress` Yapılmakta olan yatırım, `Cost of Goods Sold` Satılan malın maliyeti, `Current Asset` Dönen varlık, `Current Liability` Kısa vadeli borç, `Depreciation` Amortisman, `Direct Expense` Doğrudan gider, `Direct Income` Doğrudan gelir ve 19 kod daha) |
| `tax_rate` | decimal | 21,9 | Vergi oranı |
| `freeze_account` | varchar | 140 | Dondurulmuş (`No` Hayır, `Yes` Evet) |
| `balance_must_be` | varchar | 140 | Bakiyenin olması gereken yönü (`Debit` Borç, `Credit` Alacak) |
| `lft` | int |  | Ağaçtaki sol sıra değeri |
| `rgt` | int |  | Ağaçtaki sağ sıra değeri |
| `old_parent` | varchar | 140 | Önceki üst kayıt |
| `include_in_gross` | tinyint |  | Brüt toplama dahil et |
| `disabled` | tinyint |  | Devre dışı bırak |
| `account_category` | varchar | 140 | Hesap kategorisi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `account_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `parent_account` | [`tabAccount`](#tabaccount) | name ile eşleşir |
| `account_category` | [`tabAccount Category`](#tabaccount-category) | name ile eşleşir |

## tabAccount Category

Mali tablolarda kullanılan hesap kategorileri

> `name` değeri `account_category_name` alanından gelir.

> Sürüm 15 içinde yok, 16 ile geldi.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `account_category_name` | varchar | 140 | Hesap kategorisi adı |
| `description` | text |  | Açıklama |
| `root_type` | varchar | 140 | Kök hesap türü (`Asset` Varlık, `Liability` Borç (yükümlülük), `Income` Gelir, `Expense` Gider, `Equity` Özkaynak) |

## tabGL Entry

Muhasebe defteri kayıtları (borç ve alacak hareketleri)

> `name` rastgele üretilir, anlam taşımaz.

> Sürüm 15 içinde olmayan alanlar: `debit_in_reporting_currency`, `credit_in_reporting_currency`, `reporting_currency_exchange_rate`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `posting_date` | date |  | Kayıt tarihi |
| `transaction_date` | date |  | İşlem tarihi |
| `account` | varchar | 140 | Hesap |
| `party_type` | varchar | 140 | Cari türü |
| `party` | varchar | 140 | Cari; belge türü `party_type` alanında |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `debit` | decimal | 21,9 | Borç tutarı |
| `credit` | decimal | 21,9 | Alacak tutarı |
| `account_currency` | varchar | 140 | Hesabın para birimi |
| `debit_in_account_currency` | decimal | 21,9 | Hesabın para birimiyle borç |
| `credit_in_account_currency` | decimal | 21,9 | Hesabın para birimiyle alacak |
| `against` | text |  | Karşı hesap veya cari |
| `against_voucher_type` | varchar | 140 | Bağlı fişin türü |
| `against_voucher` | varchar | 140 | Bağlı fiş; belge türü `against_voucher_type` alanında |
| `voucher_type` | varchar | 140 | Fişin türü (Sales Invoice, Payment Entry, Journal Entry gibi) |
| `voucher_no` | varchar | 140 | Fiş numarası; belge türü `voucher_type` alanında |
| `voucher_detail_no` | varchar | 140 | Fiş satırının numarası |
| `project` | varchar | 140 | Proje |
| `remarks` | text |  | Açıklamalar |
| `is_opening` | varchar | 140 | Açılış kaydı mı? (`No` Hayır, `Yes` Evet) |
| `is_advance` | varchar | 140 | Avans mı? (`No` Hayır, `Yes` Evet) |
| `fiscal_year` | varchar | 140 | Mali yıl |
| `company` | varchar | 140 | Şirket |
| `finance_book` | varchar | 140 | Mali defter |
| `due_date` | date |  | Vade tarihi |
| `is_cancelled` | tinyint |  | İptal edildi mi? Raporda `is_cancelled = 0` süzün |
| `transaction_currency` | varchar | 140 | İşlem para birimi |
| `transaction_exchange_rate` | decimal | 21,9 | İşlem kuru |
| `debit_in_transaction_currency` | decimal | 21,9 | İşlem para birimiyle borç |
| `credit_in_transaction_currency` | decimal | 21,9 | İşlem para birimiyle alacak |
| `voucher_subtype` | text |  | Fiş alt türü |
| `debit_in_reporting_currency` | decimal | 21,9 | Raporlama para birimiyle borç |
| `credit_in_reporting_currency` | decimal | 21,9 | Raporlama para birimiyle alacak |
| `reporting_currency_exchange_rate` | decimal | 21,9 | Raporlama para birimi kuru |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `account` | [`tabAccount`](#tabaccount) | name ile eşleşir |
| `party_type` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](#tabcost-center) | name ile eşleşir |
| `account_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `against_voucher_type` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `fiscal_year` | [`tabFiscal Year`](#tabfiscal-year) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `finance_book` | [`tabFinance Book`](#tabfinance-book) | name ile eşleşir |
| `transaction_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |

## tabJournal Entry

Yevmiye (muhasebe) fişi

> `name` numara serisinden gelir, örnek seri: `ACC-JV-.YYYY.-`

> Sürüm 15 içinde olmayan alanlar: `periodic_entry_difference_account`, `for_all_stock_asset_accounts`, `stock_asset_account`, `tax_withholding_group`, `ignore_tax_withholding_threshold`, `override_tax_withholding_entries`, `custom_remark`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `title` | varchar | 140 | Başlık |
| `voucher_type` | varchar | 140 | Kayıt türü (`Journal Entry` Yevmiye fişi, `Inter Company Journal Entry` Şirketler arası yevmiye fişi, `Bank Entry` Banka fişi, `Cash Entry` Kasa fişi, `Credit Card Entry` Kredi kartı fişi, `Debit Note` Borç dekontu, `Credit Note` Alacak dekontu, `Contra Entry` Kasa ve banka virmanı, `Excise Entry` Özel tüketim vergisi fişi, `Write Off Entry` Silme fişi, `Opening Entry` Açılış fişi, `Depreciation Entry` Amortisman fişi ve 6 kod daha) |
| `naming_series` | varchar | 140 | Belge serisi |
| `posting_date` | date |  | Kayıt tarihi |
| `company` | varchar | 140 | Şirket |
| `finance_book` | varchar | 140 | Mali defter |
| `cheque_no` | varchar | 140 | Referans numarası |
| `cheque_date` | date |  | Referans tarihi |
| `user_remark` | text |  | Kullanıcı açıklaması |
| `total_debit` | decimal | 21,9 | Toplam borç |
| `total_credit` | decimal | 21,9 | Toplam alacak |
| `difference` | decimal | 21,9 | Fark (borç - alacak) |
| `multi_currency` | tinyint |  | Çok para birimli |
| `total_amount_currency` | varchar | 140 | Toplam tutarın para birimi |
| `total_amount` | decimal | 21,9 | Toplam tutar |
| `total_amount_in_words` | varchar | 140 | Toplam tutar yazıyla |
| `clearance_date` | date |  | Bankada gerçekleşme (valör) tarihi |
| `remark` | text |  | Açıklama notu |
| `inter_company_journal_entry_reference` | varchar | 140 | Şirketler arası yevmiye bağlantısı |
| `bill_no` | varchar | 140 | Fatura numarası |
| `bill_date` | date |  | Fatura tarihi |
| `due_date` | date |  | Vade tarihi |
| `write_off_based_on` | varchar | 140 | Silmenin esası (`Accounts Receivable` Alıcılar, `Accounts Payable` Satıcılar) |
| `write_off_amount` | decimal | 21,9 | Silinen tutar |
| `pay_to_recd_from` | varchar | 140 | Ödenen veya tahsil edilen kişi |
| `letter_head` | varchar | 140 | Antet |
| `select_print_heading` | varchar | 140 | Baskı başlığı |
| `mode_of_payment` | varchar | 140 | Ödeme şekli |
| `payment_order` | varchar | 140 | Ödeme emri |
| `is_opening` | varchar | 140 | Açılış kaydı mı? (`No` Hayır, `Yes` Evet) |
| `stock_entry` | varchar | 140 | Stok fişi |
| `auto_repeat` | varchar | 140 | Otomatik tekrar kaydı |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `from_template` | varchar | 140 | Kaynak şablon |
| `tax_withholding_category` | varchar | 140 | Stopaj kategorisi |
| `apply_tds` | tinyint |  | Stopaj hesabına kat |
| `reversal_of` | varchar | 140 | Ters kaydı olduğu fiş |
| `process_deferred_accounting` | varchar | 140 | Ertelenmiş muhasebe işlemi |
| `is_system_generated` | tinyint |  | Sistem mi oluşturdu? |
| `periodic_entry_difference_account` | varchar | 140 | Dönemsel kayıt farkı hesabı |
| `for_all_stock_asset_accounts` | tinyint |  | Bütün stok hesapları için |
| `stock_asset_account` | varchar | 140 | Stok varlık hesabı |
| `party_not_required` | tinyint |  | Cari zorunlu değil |
| `tax_withholding_group` | varchar | 140 | Stopaj grubu |
| `ignore_tax_withholding_threshold` | tinyint |  | Stopaj alt sınırını dikkate alma |
| `override_tax_withholding_entries` | tinyint |  | Stopaj kayıtlarını elle düzenle |
| `custom_remark` | tinyint |  | Özel açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `finance_book` | [`tabFinance Book`](#tabfinance-book) | name ile eşleşir |
| `total_amount_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `inter_company_journal_entry_reference` | [`tabJournal Entry`](#tabjournal-entry) | name ile eşleşir |
| `letter_head` | [`tabLetter Head`](18-adres-iletisim.md#tabletter-head) | name ile eşleşir |
| `mode_of_payment` | [`tabMode of Payment`](03-odeme-banka.md#tabmode-of-payment) | name ile eşleşir |
| `payment_order` | [`tabPayment Order`](03-odeme-banka.md#tabpayment-order) | name ile eşleşir |
| `stock_entry` | [`tabStock Entry`](10-stok-hareket.md#tabstock-entry) | name ile eşleşir |
| `auto_repeat` | [`tabAuto Repeat`](19-sistem.md#tabauto-repeat) | name ile eşleşir |
| `amended_from` | [`tabJournal Entry`](#tabjournal-entry) | name ile eşleşir |
| `from_template` | [`tabJournal Entry Template`](#tabjournal-entry-template) | name ile eşleşir |
| `tax_withholding_category` | [`tabTax Withholding Category`](02-fatura-vergi.md#tabtax-withholding-category) | name ile eşleşir |
| `reversal_of` | [`tabJournal Entry`](#tabjournal-entry) | name ile eşleşir |
| `process_deferred_accounting` | [`tabProcess Deferred Accounting`](#tabprocess-deferred-accounting) | name ile eşleşir |
| `periodic_entry_difference_account` | [`tabAccount`](#tabaccount) | name ile eşleşir |
| `stock_asset_account` | [`tabAccount`](#tabaccount) | name ile eşleşir |
| `tax_withholding_group` | [`tabTax Withholding Group`](02-fatura-vergi.md#tabtax-withholding-group) | name ile eşleşir |
| `name` | [`tabJournal Entry Account`](#tabjournal-entry-account) | parent ile eşleşir, parentfield = 'accounts' |
| `name` | [`tabTax Withholding Entry`](02-fatura-vergi.md#tabtax-withholding-entry) | parent ile eşleşir, parentfield = 'tax_withholding_entries' |

## tabJournal Entry Account

Yevmiye fişinin hesap satırları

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
| `account` | varchar | 140 | Hesap |
| `account_type` | varchar | 140 | Hesap türü |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `party_type` | varchar | 140 | Cari türü |
| `party` | varchar | 140 | Cari; belge türü `party_type` alanında |
| `account_currency` | varchar | 140 | Hesabın para birimi |
| `exchange_rate` | decimal | 21,9 | Döviz kuru |
| `debit_in_account_currency` | decimal | 21,9 | Borç |
| `debit` | decimal | 21,9 | Şirket para birimiyle borç |
| `credit_in_account_currency` | decimal | 21,9 | Alacak |
| `credit` | decimal | 21,9 | Şirket para birimiyle alacak |
| `reference_type` | varchar | 140 | Referans türü (`Sales Invoice` Satış faturası, `Purchase Invoice` Alış faturası, `Journal Entry` Yevmiye fişi, `Sales Order` Satış siparişi, `Purchase Order` Satınalma siparişi, `Expense Claim` Masraf talebi, `Asset` Varlık, `Loan` Kredi, `Payroll Entry` Bordro kaydı, `Employee Advance` Çalışan avansı, `Exchange Rate Revaluation` Kur değerlemesi, `Invoice Discounting` Fatura iskontosu, `Fees` Ücretler, `Full and Final Statement` İşten çıkış hesap kesimi, `Payment Entry` Ödeme fişi, `Bank Transaction` Banka hareketi) |
| `reference_name` | varchar | 140 | Referans kaydın adı; belge türü `reference_type` alanında |
| `reference_due_date` | date |  | Referans belgenin vadesi |
| `project` | varchar | 140 | Proje |
| `is_advance` | varchar | 140 | Avans mı? (`No` Hayır, `Yes` Evet) |
| `user_remark` | text |  | Kullanıcı açıklaması |
| `against_account` | text |  | Karşı hesap |
| `bank_account` | varchar | 140 | Banka hesabı |
| `reference_detail_no` | varchar | 140 | Referans satır numarası |
| `advance_voucher_type` | varchar | 140 | Avans fişinin türü |
| `advance_voucher_no` | varchar | 140 | Avans fişinin numarası; belge türü `advance_voucher_type` alanında |
| `is_tax_withholding_account` | tinyint |  | Stopaj hesabı mı? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabJournal Entry`](#tabjournal-entry) | name ile eşleşir, parenttype = 'Journal Entry' |
| `account` | [`tabAccount`](#tabaccount) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](#tabcost-center) | name ile eşleşir |
| `party_type` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |
| `account_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `bank_account` | [`tabBank Account`](03-odeme-banka.md#tabbank-account) | name ile eşleşir |
| `advance_voucher_type` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |

## tabJournal Entry Template

Yevmiye fişi şablonları

> `name` değeri `template_title` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `voucher_type` | varchar | 140 | Yevmiye fişi türü (`Journal Entry` Yevmiye fişi, `Inter Company Journal Entry` Şirketler arası yevmiye fişi, `Bank Entry` Banka fişi, `Cash Entry` Kasa fişi, `Credit Card Entry` Kredi kartı fişi, `Debit Note` Borç dekontu, `Credit Note` Alacak dekontu, `Contra Entry` Kasa ve banka virmanı, `Excise Entry` Özel tüketim vergisi fişi, `Write Off Entry` Silme fişi, `Opening Entry` Açılış fişi, `Depreciation Entry` Amortisman fişi, `Exchange Rate Revaluation` Kur değerlemesi) |
| `company` | varchar | 140 | Şirket |
| `is_opening` | varchar | 140 | Açılış kaydı mı? (`No` Hayır, `Yes` Evet) |
| `naming_series` | varchar | 140 | Belge serisi |
| `template_title` | varchar | 140 | Şablon başlığı |
| `multi_currency` | tinyint |  | Çok para birimli |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `name` | [`tabJournal Entry Template Account`](#tabjournal-entry-template-account) | parent ile eşleşir, parentfield = 'accounts' |

## tabJournal Entry Template Account

Yevmiye şablonundaki hesaplar

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

> Sürüm 15 içinde olmayan alanlar: `party_type`, `party`, `cost_center`, `project`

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
| `cost_center` | varchar | 140 | Masraf merkezi |
| `project` | varchar | 140 | Proje |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabJournal Entry Template`](#tabjournal-entry-template) | name ile eşleşir, parenttype = 'Journal Entry Template' |
| `account` | [`tabAccount`](#tabaccount) | name ile eşleşir |
| `party_type` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](#tabcost-center) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |

## tabPayment Ledger Entry

Alıcı ve satıcı hesaplarının cari hareketleri; açık tutar buradan hesaplanır

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `posting_date` | date |  | Kayıt tarihi |
| `account_type` | varchar | 140 | Hesap türü (`Receivable` Alacak (alıcılar), `Payable` Borç (satıcılar)) |
| `account` | varchar | 140 | Hesap |
| `party_type` | varchar | 140 | Cari türü |
| `party` | varchar | 140 | Cari; belge türü `party_type` alanında |
| `voucher_type` | varchar | 140 | Fiş türü |
| `voucher_no` | varchar | 140 | Fiş numarası; belge türü `voucher_type` alanında |
| `against_voucher_type` | varchar | 140 | Bağlı fişin türü |
| `against_voucher_no` | varchar | 140 | Bağlı fişin numarası; belge türü `against_voucher_type` alanında |
| `amount` | decimal | 21,9 | Tutar |
| `account_currency` | varchar | 140 | Para birimi |
| `amount_in_account_currency` | decimal | 21,9 | Hesabın para birimiyle tutar |
| `delinked` | tinyint |  | Bağı kaldırıldı (geçersiz hareket); raporda `delinked = 0` süzün |
| `company` | varchar | 140 | Şirket |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `project` | varchar | 140 | Proje |
| `due_date` | date |  | Vade tarihi |
| `finance_book` | varchar | 140 | Mali defter |
| `remarks` | text |  | Açıklamalar |
| `voucher_detail_no` | varchar | 140 | Fiş satırının numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `account` | [`tabAccount`](#tabaccount) | name ile eşleşir |
| `party_type` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |
| `voucher_type` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |
| `against_voucher_type` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |
| `account_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](#tabcost-center) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `finance_book` | [`tabFinance Book`](#tabfinance-book) | name ile eşleşir |

## tabAdvance Payment Ledger Entry

Sipariş avanslarının hareketleri

> Sürüm 15 içinde olmayan alanlar: `base_amount`, `exchange_rate`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `voucher_type` | varchar | 140 | Fiş türü |
| `voucher_no` | varchar | 140 | Fiş numarası; belge türü `voucher_type` alanında |
| `against_voucher_type` | varchar | 140 | Bağlı fişin türü |
| `against_voucher_no` | varchar | 140 | Bağlı fişin numarası; belge türü `against_voucher_type` alanında |
| `amount` | decimal | 21,9 | Tutar |
| `currency` | varchar | 140 | Para birimi |
| `event` | varchar | 140 | Olay |
| `company` | varchar | 140 | Şirket |
| `delinked` | tinyint |  | Bağlantısı kaldırıldı |
| `base_amount` | decimal | 21,9 | Tutar (şirket para birimi) |
| `exchange_rate` | decimal | 21,9 | Döviz kuru |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `voucher_type` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |
| `against_voucher_type` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |

## tabAccount Closing Balance

Dönem kapanışındaki hesap bakiyeleri

> Sürüm 15 içinde olmayan alanlar: `debit_in_reporting_currency`, `credit_in_reporting_currency`, `reporting_currency_exchange_rate`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `closing_date` | date |  | Kapanış tarihi |
| `account` | varchar | 140 | Hesap |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `debit` | decimal | 21,9 | Borç tutarı |
| `credit` | decimal | 21,9 | Alacak tutarı |
| `account_currency` | varchar | 140 | Hesabın para birimi |
| `debit_in_account_currency` | decimal | 21,9 | Hesabın para birimiyle borç |
| `credit_in_account_currency` | decimal | 21,9 | Hesabın para birimiyle alacak |
| `project` | varchar | 140 | Proje |
| `company` | varchar | 140 | Şirket |
| `finance_book` | varchar | 140 | Mali defter |
| `period_closing_voucher` | varchar | 140 | Bağlı dönem kapanış fişi |
| `is_period_closing_voucher_entry` | tinyint |  | Dönem kapanış kaydı mı? |
| `debit_in_reporting_currency` | decimal | 21,9 | Raporlama para birimiyle borç |
| `credit_in_reporting_currency` | decimal | 21,9 | Raporlama para birimiyle alacak |
| `reporting_currency_exchange_rate` | decimal | 21,9 | Raporlama para birimi kuru |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `account` | [`tabAccount`](#tabaccount) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](#tabcost-center) | name ile eşleşir |
| `account_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `finance_book` | [`tabFinance Book`](#tabfinance-book) | name ile eşleşir |
| `period_closing_voucher` | [`tabPeriod Closing Voucher`](#tabperiod-closing-voucher) | name ile eşleşir |

## tabPeriod Closing Voucher

Dönem (yıl sonu) kapanış fişi

> `name` numara serisinden gelir, örnek seri: `ACC-PCV-.YYYY.-.#####`

> Sürüm 15 içinde olmayan alanlar: `stock_value_difference`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `transaction_date` | date |  | İşlem tarihi |
| `fiscal_year` | varchar | 140 | Mali yıl |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `company` | varchar | 140 | Şirket |
| `closing_account_head` | varchar | 140 | Kapanış hesabı |
| `stock_value_difference` | decimal | 21,9 | Kabul edilen stokun değer farkı |
| `remarks` | text |  | Açıklamalar |
| `gle_processing_status` | varchar | 140 | Muhasebe kaydının işlenme durumu (`In Progress` Sürüyor, `Completed` Tamamlandı, `Failed` Başarısız) |
| `error_message` | text |  | Hata mesajı |
| `period_end_date` | date |  | Dönem bitiş tarihi |
| `period_start_date` | date |  | Dönem başlangıç tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fiscal_year` | [`tabFiscal Year`](#tabfiscal-year) | name ile eşleşir |
| `amended_from` | [`tabPeriod Closing Voucher`](#tabperiod-closing-voucher) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `closing_account_head` | [`tabAccount`](#tabaccount) | name ile eşleşir |

## tabProcess Period Closing Voucher

Dönem kapanışının arka planda çalıştırılması

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `parent_pcv` | varchar | 140 | Dönem kapanış fişi |
| `status` | varchar | 140 | Durum (`Queued` Kuyrukta, `Running` Çalışıyor, `Paused` Duraklatıldı, `Completed` Tamamlandı, `Cancelled` İptal edildi) |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `p_l_closing_balance` | longtext |  | Gelir tablosu kapanış bakiyesi |
| `bs_closing_balance` | longtext |  | Bilanço kapanış bakiyesi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent_pcv` | [`tabPeriod Closing Voucher`](#tabperiod-closing-voucher) | name ile eşleşir |
| `amended_from` | [`tabProcess Period Closing Voucher`](#tabprocess-period-closing-voucher) | name ile eşleşir |
| `name` | [`tabProcess Period Closing Voucher Detail`](#tabprocess-period-closing-voucher-detail) | parent ile eşleşir, parentfield = 'normal_balances' |
| `name` | [`tabProcess Period Closing Voucher Detail`](#tabprocess-period-closing-voucher-detail) | parent ile eşleşir, parentfield = 'z_opening_balances' |

## tabProcess Period Closing Voucher Detail

Dönem kapanışı işleminin günlük adımları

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
| `processing_date` | date |  | İşlenen tarih |
| `status` | varchar | 140 | Durum (`Queued` Kuyrukta, `Running` Çalışıyor, `Paused` Duraklatıldı, `Completed` Tamamlandı, `Cancelled` İptal edildi) |
| `closing_balance` | longtext |  | Kapanış bakiyesi |
| `report_type` | varchar | 140 | Rapor türü (`Profit and Loss` Gelir tablosu, `Balance Sheet` Bilanço) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabProcess Period Closing Voucher`](#tabprocess-period-closing-voucher) | name ile eşleşir, parenttype = 'Process Period Closing Voucher' |
| `parent` | [`tabProcess Period Closing Voucher`](#tabprocess-period-closing-voucher) | name ile eşleşir, parenttype = 'Process Period Closing Voucher' |

## tabAccounting Period

Kayda kapatılabilen muhasebe dönemleri

> `name` değeri `period_name` alanından gelir.

> Sürüm 15 içinde olmayan alanlar: `disabled`, `exempted_role`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `period_name` | varchar | 140 | Dönem adı |
| `start_date` | date |  | Başlama tarihi |
| `end_date` | date |  | Bitiş tarihi |
| `company` | varchar | 140 | Şirket |
| `disabled` | tinyint |  | Devre dışı |
| `exempted_role` | varchar | 140 | Muaf rol |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `exempted_role` | [`tabRole`](19-sistem.md#tabrole) | name ile eşleşir |
| `name` | [`tabClosed Document`](#tabclosed-document) | parent ile eşleşir, parentfield = 'closed_documents' |

## tabClosed Document

Muhasebe döneminde kapatılan belge türleri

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
| `closed` | tinyint |  | Kapalı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabAccounting Period`](#tabaccounting-period) | name ile eşleşir, parenttype = 'Accounting Period' |
| `document_type` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |

## tabFiscal Year

Mali yıllar

> `name` değeri `year` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `year` | varchar | 140 | Yıl adı |
| `disabled` | tinyint |  | Devre dışı |
| `year_start_date` | date |  | Yılın başlangıç tarihi |
| `year_end_date` | date |  | Yılın bitiş tarihi |
| `auto_created` | tinyint |  | Otomatik oluşturuldu |
| `is_short_year` | tinyint |  | Kısa veya uzun yıl mı? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `name` | [`tabFiscal Year Company`](#tabfiscal-year-company) | parent ile eşleşir, parentfield = 'companies' |

## tabFiscal Year Company

Mali yılın geçerli olduğu şirketler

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
| `parent` | [`tabFiscal Year`](#tabfiscal-year) | name ile eşleşir, parenttype = 'Fiscal Year' |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |

## tabFinance Book

Aynı şirket için paralel mali defterler

> `name` değeri `finance_book_name` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `finance_book_name` | varchar | 140 | Adı |

## tabCost Center

Masraf merkezleri

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `cost_center_name` | varchar | 140 | Masraf merkezi adı |
| `cost_center_number` | varchar | 140 | Masraf merkezi numarası |
| `parent_cost_center` | varchar | 140 | Üst masraf merkezi |
| `company` | varchar | 140 | Şirket |
| `is_group` | tinyint |  | Üst (grup) kayıt mı? |
| `lft` | int |  | Ağaçtaki sol sıra değeri |
| `rgt` | int |  | Ağaçtaki sağ sıra değeri |
| `old_parent` | varchar | 140 | Önceki üst kayıt (sistem) |
| `disabled` | tinyint |  | Devre dışı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent_cost_center` | [`tabCost Center`](#tabcost-center) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `old_parent` | [`tabCost Center`](#tabcost-center) | name ile eşleşir |

## tabCost Center Allocation

Masraf merkezi dağıtım tanımı

> `name` numara serisinden gelir, örnek seri: `CC-ALLOC-.#####`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `main_cost_center` | varchar | 140 | Ana masraf merkezi |
| `valid_from` | date |  | Geçerlilik başlangıcı |
| `company` | varchar | 140 | Şirket |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `main_cost_center` | [`tabCost Center`](#tabcost-center) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `amended_from` | [`tabCost Center Allocation`](#tabcost-center-allocation) | name ile eşleşir |
| `name` | [`tabCost Center Allocation Percentage`](#tabcost-center-allocation-percentage) | parent ile eşleşir, parentfield = 'allocation_percentages' |

## tabCost Center Allocation Percentage

Dağıtımın masraf merkezlerine göre yüzdeleri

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
| `cost_center` | varchar | 140 | Masraf merkezi |
| `percentage` | decimal | 21,9 | Yüzde |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabCost Center Allocation`](#tabcost-center-allocation) | name ile eşleşir, parenttype = 'Cost Center Allocation' |
| `cost_center` | [`tabCost Center`](#tabcost-center) | name ile eşleşir |

## tabAccounting Dimension

Kullanıcının eklediği muhasebe boyutları

> `name` değeri `label` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `label` | varchar | 140 | Boyut adı |
| `fieldname` | varchar | 140 | Alan adı |
| `document_type` | varchar | 140 | Referans belgenin türü |
| `disabled` | tinyint |  | Devre dışı bırak |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `document_type` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |
| `name` | [`tabAccounting Dimension Detail`](#tabaccounting-dimension-detail) | parent ile eşleşir, parentfield = 'dimension_defaults' |

## tabAccounting Dimension Detail

Boyutun şirket bazındaki varsayılanları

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
| `reference_document` | varchar | 140 | Referans belgesi |
| `default_dimension` | varchar | 140 | Varsayılan boyut; belge türü `reference_document` alanında |
| `mandatory_for_bs` | tinyint |  | Bilanço hesabında zorunlu |
| `mandatory_for_pl` | tinyint |  | Gelir tablosu hesabında zorunlu |
| `automatically_post_balancing_accounting_entry` | tinyint |  | Dengeleyen muhasebe kaydını otomatik oluştur |
| `offsetting_account` | varchar | 140 | Dengeleme hesabı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabAccounting Dimension`](#tabaccounting-dimension) | name ile eşleşir, parenttype = 'Accounting Dimension' |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `reference_document` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |
| `offsetting_account` | [`tabAccount`](#tabaccount) | name ile eşleşir |

## tabAccounting Dimension Filter

Boyut değerlerinin hesaplara göre kısıtlanması

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `accounting_dimension` | varchar | 140 | Muhasebe boyutu (`Cost Center` Masraf merkezi, `Project` Proje) |
| `allow_or_restrict` | varchar | 140 | Boyutta izin veya kısıt (`Allow` İzin ver, `Restrict` Kısıtla) |
| `disabled` | tinyint |  | Devre dışı |
| `company` | varchar | 140 | Şirket |
| `apply_restriction_on_values` | tinyint |  | Boyut değerlerini kısıtla |
| `fieldname` | varchar | 140 | Alan adı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `name` | [`tabApplicable On Account`](#tabapplicable-on-account) | parent ile eşleşir, parentfield = 'accounts' |
| `name` | [`tabAllowed Dimension`](#taballowed-dimension) | parent ile eşleşir, parentfield = 'dimensions' |

## tabAllowed Dimension

Süzgeçte izin verilen boyut değerleri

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
| `accounting_dimension` | varchar | 140 | Muhasebe boyutu |
| `dimension_value` | varchar | 140 | Boyut değeri; belge türü `accounting_dimension` alanında |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabAccounting Dimension Filter`](#tabaccounting-dimension-filter) | name ile eşleşir, parenttype = 'Accounting Dimension Filter' |
| `accounting_dimension` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |

## tabApplicable On Account

Boyut süzgecinin uygulandığı hesaplar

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
| `applicable_on_account` | varchar | 140 | Hesap bilgisi |
| `is_mandatory` | tinyint |  | Zorunlu mu? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabAccounting Dimension Filter`](#tabaccounting-dimension-filter) | name ile eşleşir, parenttype = 'Accounting Dimension Filter' |
| `applicable_on_account` | [`tabAccount`](#tabaccount) | name ile eşleşir |

## tabExchange Rate Revaluation

Kur değerlemesi

> `name` numara serisinden gelir, örnek seri: `ACC-ERR-.YYYY.-.#####`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `posting_date` | date |  | Kayıt tarihi |
| `company` | varchar | 140 | Şirket |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `gain_loss_unbooked` | decimal | 21,9 | Değerlemeden doğan kâr veya zarar |
| `gain_loss_booked` | decimal | 21,9 | Kaydedilmiş kâr veya zarar |
| `total_gain_loss` | decimal | 21,9 | Toplam kâr veya zarar |
| `rounding_loss_allowance` | decimal | 21,9 | Yuvarlama farkı payı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `amended_from` | [`tabExchange Rate Revaluation`](#tabexchange-rate-revaluation) | name ile eşleşir |
| `name` | [`tabExchange Rate Revaluation Account`](#tabexchange-rate-revaluation-account) | parent ile eşleşir, parentfield = 'accounts' |

## tabExchange Rate Revaluation Account

Kur değerlemesindeki hesaplar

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
| `party_type` | varchar | 140 | Cari türü |
| `party` | varchar | 140 | Cari; belge türü `party_type` alanında |
| `account_currency` | varchar | 140 | Hesabın para birimi |
| `balance_in_account_currency` | decimal | 21,9 | Hesabın para birimiyle bakiye |
| `current_exchange_rate` | decimal | 21,9 | Güncel döviz kuru |
| `balance_in_base_currency` | decimal | 21,9 | Şirket para birimiyle bakiye |
| `new_exchange_rate` | decimal | 21,9 | Yeni döviz kuru |
| `new_balance_in_base_currency` | decimal | 21,9 | Şirket para birimiyle yeni bakiye |
| `gain_loss` | decimal | 21,9 | Kâr veya zarar |
| `zero_balance` | tinyint |  | Sıfır bakiye |
| `new_balance_in_account_currency` | decimal | 21,9 | Hesabın para birimiyle yeni bakiye |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabExchange Rate Revaluation`](#tabexchange-rate-revaluation) | name ile eşleşir, parenttype = 'Exchange Rate Revaluation' |
| `account` | [`tabAccount`](#tabaccount) | name ile eşleşir |
| `party_type` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |
| `account_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |

## tabProcess Deferred Accounting

Ertelenmiş gelir ve giderin dönemlere işlenmesi

> `name` numara serisinden gelir, örnek seri: `ACC-PDA-.#####`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `type` | varchar | 140 | Tür (`Income` Gelir, `Expense` Gider) |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `start_date` | date |  | Hizmet başlangıç tarihi |
| `end_date` | date |  | Hizmet bitiş tarihi |
| `posting_date` | date |  | Kayıt tarihi |
| `account` | varchar | 140 | Hesap |
| `company` | varchar | 140 | Şirket |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `amended_from` | [`tabProcess Deferred Accounting`](#tabprocess-deferred-accounting) | name ile eşleşir |
| `account` | [`tabAccount`](#tabaccount) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |

## tabLedger Merge

Hesapların tek hesapta birleştirilmesi

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `account` | varchar | 140 | Hesap |
| `company` | varchar | 140 | Şirket |
| `status` | varchar | 140 | Durum (`Pending` Bekliyor, `Success` Başarılı, `Partial Success` Kısmen başarılı, `Error` Hata) |
| `root_type` | varchar | 140 | Kök hesap türü (`Asset` Varlık, `Liability` Borç (yükümlülük), `Income` Gelir, `Expense` Gider, `Equity` Özkaynak) |
| `account_name` | varchar | 140 | Hesap adı |
| `is_group` | tinyint |  | Üst (grup) kayıt mı? |
| `account_type` | varchar | 140 | Hesap türü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `account` | [`tabAccount`](#tabaccount) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `name` | [`tabLedger Merge Accounts`](#tabledger-merge-accounts) | parent ile eşleşir, parentfield = 'merge_accounts' |

## tabLedger Merge Accounts

Birleştirilen hesaplar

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
| `merged` | tinyint |  | Birleştirildi |
| `account_name` | varchar | 140 | Hesap adı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabLedger Merge`](#tabledger-merge) | name ile eşleşir, parenttype = 'Ledger Merge' |
| `account` | [`tabAccount`](#tabaccount) | name ile eşleşir |

## tabLedger Health

Muhasebe kayıtlarında bulunan tutarsızlıklar

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | bigint |  | Kaydın adı (birincil anahtar) |
| `voucher_type` | varchar | 140 | Fiş türü |
| `voucher_no` | varchar | 140 | Fiş numarası |
| `debit_credit_mismatch` | tinyint |  | Borç ve alacak uyuşmazlığı |
| `checked_on` | datetime | 6 | Denetlenme tarihi |
| `general_and_payment_ledger_mismatch` | tinyint |  | Muhasebe ve cari hareket uyuşmazlığı |

## tabLedger Health Monitor Company

Tutarsızlık denetimi yapılan şirketler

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
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |

## tabBisect Nodes

Muhasebe farkını tarih aralığını bölerek arama adımları

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | bigint |  | Kaydın adı (birincil anahtar) |
| `root` | varchar | 140 | Kök düğüm |
| `left_child` | varchar | 140 | Sol alt düğüm |
| `right_child` | varchar | 140 | Sağ alt düğüm |
| `period_from_date` | datetime | 6 | Dönem başı |
| `period_to_date` | datetime | 6 | Dönem sonu |
| `difference` | decimal | 21,9 | Fark |
| `balance_sheet_summary` | decimal | 21,9 | Bilanço özeti |
| `profit_loss_summary` | decimal | 21,9 | Gelir tablosu özeti |
| `generated` | tinyint |  | Üretildi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `root` | [`tabBisect Nodes`](#tabbisect-nodes) | name ile eşleşir |
| `left_child` | [`tabBisect Nodes`](#tabbisect-nodes) | name ile eşleşir |
| `right_child` | [`tabBisect Nodes`](#tabbisect-nodes) | name ile eşleşir |

## tabRepost Accounting Ledger

Belgelerin muhasebe kayıtlarının yeniden oluşturulması

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `company` | varchar | 140 | Şirket |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `delete_cancelled_entries` | tinyint |  | İptal edilen muhasebe kayıtlarını sil |
| `error_log` | longtext |  | Hata kaydı |
| `status` | varchar | 140 | Durum (`Queued` Kuyrukta, `In Progress` Sürüyor, `Partially Reposted` Kısmen yeniden oluşturuldu, `Completed` Tamamlandı, `Failed` Başarısız, `Cancelled` İptal edildi) |
| `scheduled_job` | varchar | 140 | Zamanlanmış iş |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `amended_from` | [`tabRepost Accounting Ledger`](#tabrepost-accounting-ledger) | name ile eşleşir |
| `name` | [`tabRepost Accounting Ledger Items`](#tabrepost-accounting-ledger-items) | parent ile eşleşir, parentfield = 'vouchers' |

## tabRepost Accounting Ledger Items

Muhasebesi yeniden oluşturulan belgeler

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
| `voucher_type` | varchar | 140 | Fiş türü |
| `voucher_no` | varchar | 140 | Fiş numarası; belge türü `voucher_type` alanında |
| `status` | varchar | 140 | Durum (`Pending` Bekliyor, `Reposted` Yeniden oluşturuldu, `Skipped` Atlandı, `Failed` Başarısız) |
| `traceback` | longtext |  | Hata izi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabRepost Accounting Ledger`](#tabrepost-accounting-ledger) | name ile eşleşir, parenttype = 'Repost Accounting Ledger' |
| `voucher_type` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |

## tabRepost Allowed Types

Muhasebesi yeniden oluşturulabilen belge türleri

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
| `document_type` | varchar | 140 | Belge türü (DocType) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `document_type` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |

## tabRepost Payment Ledger

Cari hareketlerin yeniden oluşturulması

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `posting_date` | date |  | Kayıt tarihi |
| `voucher_type` | varchar | 140 | Fiş türü |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `company` | varchar | 140 | Şirket |
| `repost_status` | varchar | 140 | Yeniden oluşturma durumu (`Queued` Kuyrukta, `Failed` Başarısız, `Completed` Tamamlandı) |
| `add_manually` | tinyint |  | Elle ekle |
| `repost_error_log` | longtext |  | Yeniden oluşturma hata günlüğü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `voucher_type` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |
| `amended_from` | [`tabRepost Payment Ledger`](#tabrepost-payment-ledger) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `name` | [`tabRepost Payment Ledger Items`](#tabrepost-payment-ledger-items) | parent ile eşleşir, parentfield = 'repost_vouchers' |

## tabRepost Payment Ledger Items

Cari hareketi yeniden oluşturulan belgeler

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
| `voucher_type` | varchar | 140 | Fiş türü |
| `voucher_no` | varchar | 140 | Fiş numarası; belge türü `voucher_type` alanında |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabRepost Payment Ledger`](#tabrepost-payment-ledger) | name ile eşleşir, parenttype = 'Repost Payment Ledger' |
| `voucher_type` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |

## tabFinancial Report Template

Mali tablo şablonları

> `name` değeri `template_name` alanından gelir.

> Sürüm 15 içinde yok, 16 ile geldi.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `template_name` | varchar | 140 | Şablon adı |
| `report_type` | varchar | 140 | Rapor türü (`Profit and Loss Statement` Gelir tablosu, `Balance Sheet` Bilanço, `Cash Flow` Nakit akışı, `Custom Financial Statement` Özel mali tablo) |
| `module` | varchar | 140 | Modül (dışa aktarma için) |
| `disabled` | tinyint |  | Devre dışı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `module` | [`tabModule Def`](19-sistem.md#tabmodule-def) | name ile eşleşir |
| `name` | [`tabFinancial Report Row`](#tabfinancial-report-row) | parent ile eşleşir, parentfield = 'rows' |

## tabFinancial Report Row

Mali tablo şablonunun satırları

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
| `reference_code` | varchar | 140 | Satır kodu |
| `display_name` | varchar | 140 | Görünen ad |
| `indentation_level` | int |  | Girinti düzeyi |
| `data_source` | varchar | 140 | Veri kaynağı (`Account Data` Hesap verisi, `Calculated Amount` Hesaplanan tutar, `Custom API` Özel API, `Blank Line` Boş satır, `Column Break` Sütun sonu, `Section Break` Bölüm sonu) |
| `balance_type` | varchar | 140 | Bakiye türü (`Opening Balance` Açılış bakiyesi, `Closing Balance` Kapanış bakiyesi, `Period Movement (Debits - Credits)` Dönem hareketi (borç - alacak)) |
| `bold_text` | tinyint |  | Kalın yazı |
| `italic_text` | tinyint |  | Eğik yazı |
| `hidden_calculation` | tinyint |  | Gizli satır (yalnızca hesapta) |
| `hide_when_empty` | tinyint |  | Sıfırsa gizle |
| `reverse_sign` | tinyint |  | İşareti ters çevir |
| `calculation_formula` | longtext |  | Formül veya hesap süzgeci |
| `include_in_charts` | tinyint |  | Grafiklerde göster |
| `color` | varchar | 140 | Renk |
| `fieldtype` | varchar | 140 | Değer türü (`Currency` Para tutarı, `Float` Ondalıklı sayı, `Int` Tam sayı, `Percent` Yüzde) |
| `advanced_filtering` | tinyint |  | Gelişmiş süzme |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabFinancial Report Template`](#tabfinancial-report-template) | name ile eşleşir, parenttype = 'Financial Report Template' |

## tabBudget

Bütçe

> `name` numara serisinden gelir, örnek seri: `BUDGET-.########`

> Sürüm 15 içinde olmayan alanlar: `applicable_on_cumulative_expense`, `action_if_annual_exceeded_on_cumulative_expense`, `action_if_accumulated_monthly_exceeded_on_cumulative_expense`, `account`, `budget_amount`, `revision_of`, `distribute_equally`, `from_fiscal_year`, `to_fiscal_year`, `budget_start_date`, `budget_end_date`, `distribution_frequency`, `budget_distribution_total`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `budget_against` | varchar | 140 | Bütçenin bağlı olduğu boyut (`Cost Center` Masraf merkezi, `Project` Proje) |
| `company` | varchar | 140 | Şirket |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `project` | varchar | 140 | Proje |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `applicable_on_material_request` | tinyint |  | Malzeme talebinde uygulanır |
| `action_if_annual_budget_exceeded_on_mr` | varchar | 140 | Malzeme talebi, yıllık bütçeyi aşınca yapılacak işlem (`Stop` Durdur, `Warn` Uyar, `Ignore` Yok say) |
| `action_if_accumulated_monthly_budget_exceeded_on_mr` | varchar | 140 | Malzeme talebi, birikimli aylık bütçeyi aşınca yapılacak işlem (`Stop` Durdur, `Warn` Uyar, `Ignore` Yok say) |
| `applicable_on_purchase_order` | tinyint |  | Satınalma siparişinde uygulanır |
| `action_if_annual_budget_exceeded_on_po` | varchar | 140 | Satınalma siparişi, yıllık bütçeyi aşınca yapılacak işlem (`Stop` Durdur, `Warn` Uyar, `Ignore` Yok say) |
| `action_if_accumulated_monthly_budget_exceeded_on_po` | varchar | 140 | Satınalma siparişi, birikimli aylık bütçeyi aşınca yapılacak işlem (`Stop` Durdur, `Warn` Uyar, `Ignore` Yok say) |
| `applicable_on_booking_actual_expenses` | tinyint |  | Gerçekleşen gider kaydında uygulanır |
| `action_if_annual_budget_exceeded` | varchar | 140 | Gerçekleşen, yıllık bütçeyi aşınca yapılacak işlem (`Stop` Durdur, `Warn` Uyar, `Ignore` Yok say) |
| `action_if_accumulated_monthly_budget_exceeded` | varchar | 140 | Gerçekleşen, birikimli aylık bütçeyi aşınca yapılacak işlem (`Stop` Durdur, `Warn` Uyar, `Ignore` Yok say) |
| `naming_series` | varchar | 140 | Belge serisi |
| `applicable_on_cumulative_expense` | tinyint |  | Birikimli giderde uygulanır |
| `action_if_annual_exceeded_on_cumulative_expense` | varchar | 140 | Toplam gider, yıllık bütçeyi aşınca yapılacak işlem (`Stop` Durdur, `Warn` Uyar, `Ignore` Yok say) |
| `action_if_accumulated_monthly_exceeded_on_cumulative_expense` | varchar | 140 | Toplam gider, birikimli aylık bütçeyi aşınca yapılacak işlem (`Stop` Durdur, `Warn` Uyar, `Ignore` Yok say) |
| `account` | varchar | 140 | Hesap |
| `budget_amount` | decimal | 21,9 | Bütçe tutarı |
| `revision_of` | varchar | 140 | Revizyonu olduğu kayıt |
| `commitment_version` | int |  | Taahhüt sürümü |
| `distribute_equally` | tinyint |  | Eşit dağıt |
| `from_fiscal_year` | varchar | 140 | Başlangıç mali yılı |
| `to_fiscal_year` | varchar | 140 | Bitiş mali yılı |
| `budget_start_date` | date |  | Bütçe başlangıç tarihi |
| `budget_end_date` | date |  | Bütçe bitiş tarihi |
| `distribution_frequency` | varchar | 140 | Dağıtım sıklığı (`Monthly` Aylık, `Quarterly` Üç aylık, `Half-Yearly` Altı aylık, `Yearly` Yıllık) |
| `budget_distribution_total` | decimal | 21,9 | Dağıtılan bütçe toplamı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](#tabcost-center) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `amended_from` | [`tabBudget`](#tabbudget) | name ile eşleşir |
| `account` | [`tabAccount`](#tabaccount) | name ile eşleşir |
| `from_fiscal_year` | [`tabFiscal Year`](#tabfiscal-year) | name ile eşleşir |
| `to_fiscal_year` | [`tabFiscal Year`](#tabfiscal-year) | name ile eşleşir |
| `name` | [`tabBudget Distribution`](#tabbudget-distribution) | parent ile eşleşir, parentfield = 'budget_distribution' |

## tabBudget Account

Bütçenin hesap satırları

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
| `budget_amount` | decimal | 21,9 | Bütçe tutarı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `account` | [`tabAccount`](#tabaccount) | name ile eşleşir |

## tabBudget Distribution

Bütçenin dönemlere dağılımı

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
| `start_date` | date |  | Başlama tarihi |
| `end_date` | date |  | Bitiş tarihi |
| `amount` | decimal | 21,9 | Tutar |
| `percent` | decimal | 21,9 | Yüzde oranı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabBudget`](#tabbudget) | name ile eşleşir, parenttype = 'Budget' |

## tabMonthly Distribution

Aylık dağılım (mevsimsellik) tanımı

> `name` değeri `distribution_id` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `distribution_id` | varchar | 140 | Dağılım adı |
| `fiscal_year` | varchar | 140 | Mali yıl |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `fiscal_year` | [`tabFiscal Year`](#tabfiscal-year) | name ile eşleşir |
| `name` | [`tabMonthly Distribution Percentage`](#tabmonthly-distribution-percentage) | parent ile eşleşir, parentfield = 'percentages' |

## tabMonthly Distribution Percentage

Ayların dağılım yüzdeleri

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
| `month` | varchar | 140 | Ay |
| `percentage_allocation` | decimal | 21,9 | Dağılım yüzdesi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabMonthly Distribution`](#tabmonthly-distribution) | name ile eşleşir, parenttype = 'Monthly Distribution' |

## tabShare Type

Hisse türleri

> `name` değeri `title` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `title` | varchar | 140 | Başlık |
| `description` | longtext |  | Açıklama |

## tabShareholder

Şirket ortakları

> `name` numara serisinden gelir, örnek seri: `ACC-SH-.YYYY.-`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `title` | varchar | 140 | Başlık |
| `naming_series` | varchar | 140 | Numara serisi |
| `folio_no` | varchar | 140 | Hisse defteri (folyo) numarası |
| `company` | varchar | 140 | Şirket |
| `is_company` | tinyint |  | Şirket mi? |
| `contact_list` | longtext |  | İlgili kişi listesi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `name` | [`tabShare Balance`](#tabshare-balance) | parent ile eşleşir, parentfield = 'share_balance' |

## tabShare Balance

Ortakların hisse bakiyeleri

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
| `share_type` | varchar | 140 | Hisse türü |
| `from_no` | int |  | İlk numara |
| `rate` | decimal | 21,9 | Birim fiyat |
| `no_of_shares` | int |  | Hisse adedi |
| `to_no` | int |  | Son numara |
| `amount` | decimal | 21,9 | Tutar |
| `is_company` | tinyint |  | Şirket mi? |
| `current_state` | varchar | 140 | Geçerli durum (`Issued` Verildi, `Purchased` Satın alındı) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabShareholder`](#tabshareholder) | name ile eşleşir, parenttype = 'Shareholder' |
| `share_type` | [`tabShare Type`](#tabshare-type) | name ile eşleşir |

## tabShare Transfer

Hisse ihracı, devri ve geri alımı

> `name` numara serisinden gelir, örnek seri: `ACC-SHT-.YYYY.-.#####`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `transfer_type` | varchar | 140 | Aktarım türü (`Issue` Verme, `Purchase` Alış, `Transfer` Aktarım) |
| `date` | date |  | Tarih |
| `from_shareholder` | varchar | 140 | Devreden ortak |
| `from_folio_no` | varchar | 140 | Devredenin folyo numarası |
| `equity_or_liability_account` | varchar | 140 | Özkaynak veya borç hesabı |
| `asset_account` | varchar | 140 | Varlık hesabı |
| `to_shareholder` | varchar | 140 | Devralan ortak |
| `to_folio_no` | varchar | 140 | Devralanın folyo numarası |
| `share_type` | varchar | 140 | Hisse türü |
| `from_no` | int |  | İlk numara |
| `rate` | decimal | 21,9 | Birim fiyat |
| `no_of_shares` | int |  | Hisse adedi |
| `to_no` | int |  | Son numara |
| `amount` | decimal | 21,9 | Tutar |
| `company` | varchar | 140 | Şirket |
| `remarks` | longtext |  | Açıklamalar |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `from_shareholder` | [`tabShareholder`](#tabshareholder) | name ile eşleşir |
| `equity_or_liability_account` | [`tabAccount`](#tabaccount) | name ile eşleşir |
| `asset_account` | [`tabAccount`](#tabaccount) | name ile eşleşir |
| `to_shareholder` | [`tabShareholder`](#tabshareholder) | name ile eşleşir |
| `share_type` | [`tabShare Type`](#tabshare-type) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `amended_from` | [`tabShare Transfer`](#tabshare-transfer) | name ile eşleşir |
