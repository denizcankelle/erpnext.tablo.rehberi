# General Ledger

[← Home](../README.md) · [Türkçe](../../moduller/01-genel-muhasebe.md) · 50 tables

| Table | Description |
|---|---|
| [`tabAccount`](#tabaccount) | Chart of accounts |
| [`tabAccount Category`](#tabaccount-category) | Account categories used in financial statements |
| [`tabGL Entry`](#tabgl-entry) | General ledger entries (debit and credit movements) |
| [`tabJournal Entry`](#tabjournal-entry) | Journal entry (accounting voucher) |
| [`tabJournal Entry Account`](#tabjournal-entry-account) | Account lines of a journal entry |
| [`tabJournal Entry Template`](#tabjournal-entry-template) | Journal entry templates |
| [`tabJournal Entry Template Account`](#tabjournal-entry-template-account) | Accounts in a journal entry template |
| [`tabPayment Ledger Entry`](#tabpayment-ledger-entry) | Receivable and payable ledger; outstanding amounts are calculated from it |
| [`tabAdvance Payment Ledger Entry`](#tabadvance-payment-ledger-entry) | Movements of advances paid against orders |
| [`tabAccount Closing Balance`](#tabaccount-closing-balance) | Account balances at period closing |
| [`tabPeriod Closing Voucher`](#tabperiod-closing-voucher) | Period (year-end) closing voucher |
| [`tabProcess Period Closing Voucher`](#tabprocess-period-closing-voucher) | Background run of a period closing |
| [`tabProcess Period Closing Voucher Detail`](#tabprocess-period-closing-voucher-detail) | Daily steps of a period closing run |
| [`tabAccounting Period`](#tabaccounting-period) | Accounting periods that can be closed for posting |
| [`tabClosed Document`](#tabclosed-document) | Document types closed in an accounting period |
| [`tabFiscal Year`](#tabfiscal-year) | Fiscal years |
| [`tabFiscal Year Company`](#tabfiscal-year-company) | Companies a fiscal year applies to |
| [`tabFinance Book`](#tabfinance-book) | Parallel finance books for one company |
| [`tabCost Center`](#tabcost-center) | Cost centers |
| [`tabCost Center Allocation`](#tabcost-center-allocation) | Cost center allocation rule |
| [`tabCost Center Allocation Percentage`](#tabcost-center-allocation-percentage) | Allocation percentages by cost center |
| [`tabAccounting Dimension`](#tabaccounting-dimension) | User-defined accounting dimensions |
| [`tabAccounting Dimension Detail`](#tabaccounting-dimension-detail) | Company defaults of a dimension |
| [`tabAccounting Dimension Filter`](#tabaccounting-dimension-filter) | Restriction of dimension values by account |
| [`tabAllowed Dimension`](#taballowed-dimension) | Dimension values allowed in a filter |
| [`tabApplicable On Account`](#tabapplicable-on-account) | Accounts a dimension filter applies to |
| [`tabExchange Rate Revaluation`](#tabexchange-rate-revaluation) | Exchange rate revaluation |
| [`tabExchange Rate Revaluation Account`](#tabexchange-rate-revaluation-account) | Accounts in an exchange rate revaluation |
| [`tabProcess Deferred Accounting`](#tabprocess-deferred-accounting) | Posting of deferred revenue and expense |
| [`tabLedger Merge`](#tabledger-merge) | Merging of accounts into one |
| [`tabLedger Merge Accounts`](#tabledger-merge-accounts) | Accounts being merged |
| [`tabLedger Health`](#tabledger-health) | Inconsistencies found in ledger entries |
| [`tabLedger Health Monitor Company`](#tabledger-health-monitor-company) | Companies monitored for ledger inconsistencies |
| [`tabBisect Nodes`](#tabbisect-nodes) | Steps for locating a ledger difference by splitting the date range |
| [`tabRepost Accounting Ledger`](#tabrepost-accounting-ledger) | Reposting of accounting entries of documents |
| [`tabRepost Accounting Ledger Items`](#tabrepost-accounting-ledger-items) | Documents whose accounting entries are reposted |
| [`tabRepost Allowed Types`](#tabrepost-allowed-types) | Document types allowed for reposting |
| [`tabRepost Payment Ledger`](#tabrepost-payment-ledger) | Reposting of the payment ledger |
| [`tabRepost Payment Ledger Items`](#tabrepost-payment-ledger-items) | Documents whose payment ledger is reposted |
| [`tabFinancial Report Template`](#tabfinancial-report-template) | Financial statement templates |
| [`tabFinancial Report Row`](#tabfinancial-report-row) | Rows of a financial statement template |
| [`tabBudget`](#tabbudget) | Budget |
| [`tabBudget Account`](#tabbudget-account) | Account lines of a budget |
| [`tabBudget Distribution`](#tabbudget-distribution) | Distribution of a budget over periods |
| [`tabMonthly Distribution`](#tabmonthly-distribution) | Monthly distribution (seasonality) definition |
| [`tabMonthly Distribution Percentage`](#tabmonthly-distribution-percentage) | Percentages by month |
| [`tabShare Type`](#tabshare-type) | Share types |
| [`tabShareholder`](#tabshareholder) | Shareholders |
| [`tabShare Balance`](#tabshare-balance) | Share balances of shareholders |
| [`tabShare Transfer`](#tabshare-transfer) | Issue, transfer and purchase of shares |

## tabAccount

Chart of accounts

> Fields not in version 15: `account_category`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `account_name` | varchar | 140 | Account Name |
| `account_number` | varchar | 140 | Account Number |
| `is_group` | tinyint |  | Is Group |
| `company` | varchar | 140 | Company |
| `root_type` | varchar | 140 | Root Type (`Asset`, `Liability`, `Income`, `Expense`, `Equity`) |
| `report_type` | varchar | 140 | Report Type (`Balance Sheet`, `Profit and Loss`) |
| `account_currency` | varchar | 140 | Currency |
| `parent_account` | varchar | 140 | Parent Account |
| `account_type` | varchar | 140 | Account Type (`Accumulated Depreciation`, `Asset Received But Not Billed`, `Bank`, `Cash`, `Chargeable`, `Capital Work in Progress`, `Cost of Goods Sold`, `Current Asset`, `Current Liability`, `Depreciation`, `Direct Expense`, `Direct Income` and 19 more) |
| `tax_rate` | decimal | 21,9 | Tax Rate |
| `freeze_account` | varchar | 140 | Frozen (`No`, `Yes`) |
| `balance_must_be` | varchar | 140 | Balance must be (`Debit`, `Credit`) |
| `lft` | int |  | Left value in the tree |
| `rgt` | int |  | Right value in the tree |
| `old_parent` | varchar | 140 | Previous parent |
| `include_in_gross` | tinyint |  | Include in gross |
| `disabled` | tinyint |  | Disable |
| `account_category` | varchar | 140 | Account Category |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `account_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `parent_account` | [`tabAccount`](#tabaccount) | matches name |
| `account_category` | [`tabAccount Category`](#tabaccount-category) | matches name |

## tabAccount Category

Account categories used in financial statements

> `name` is taken from the `account_category_name` field.

> Not in version 15, new in version 16.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `account_category_name` | varchar | 140 | Account Category Name |
| `description` | text |  | Description |
| `root_type` | varchar | 140 | Root Type (`Asset`, `Liability`, `Income`, `Expense`, `Equity`) |

## tabGL Entry

General ledger entries (debit and credit movements)

> `name` is random and has no meaning.

> Fields not in version 15: `debit_in_reporting_currency`, `credit_in_reporting_currency`, `reporting_currency_exchange_rate`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `posting_date` | date |  | Posting Date |
| `transaction_date` | date |  | Transaction Date |
| `account` | varchar | 140 | Account |
| `party_type` | varchar | 140 | Party Type |
| `party` | varchar | 140 | Party; document type is in `party_type` |
| `cost_center` | varchar | 140 | Cost Center |
| `debit` | decimal | 21,9 | Debit Amount |
| `credit` | decimal | 21,9 | Credit Amount |
| `account_currency` | varchar | 140 | Account Currency |
| `debit_in_account_currency` | decimal | 21,9 | Debit Amount in Account Currency |
| `credit_in_account_currency` | decimal | 21,9 | Credit Amount in Account Currency |
| `against` | text |  | Opposite account or party |
| `against_voucher_type` | varchar | 140 | Against Voucher Type |
| `against_voucher` | varchar | 140 | Against Voucher; document type is in `against_voucher_type` |
| `voucher_type` | varchar | 140 | Voucher type (Sales Invoice, Payment Entry, Journal Entry and so on) |
| `voucher_no` | varchar | 140 | Voucher No; document type is in `voucher_type` |
| `voucher_detail_no` | varchar | 140 | Voucher Detail No |
| `project` | varchar | 140 | Project |
| `remarks` | text |  | Remarks |
| `is_opening` | varchar | 140 | Is Opening (`No`, `Yes`) |
| `is_advance` | varchar | 140 | Is Advance (`No`, `Yes`) |
| `fiscal_year` | varchar | 140 | Fiscal Year |
| `company` | varchar | 140 | Company |
| `finance_book` | varchar | 140 | Finance Book |
| `due_date` | date |  | Due Date |
| `is_cancelled` | tinyint |  | Is cancelled? Filter with `is_cancelled = 0` in reports |
| `transaction_currency` | varchar | 140 | Transaction Currency |
| `transaction_exchange_rate` | decimal | 21,9 | Transaction Exchange Rate |
| `debit_in_transaction_currency` | decimal | 21,9 | Debit Amount in Transaction Currency |
| `credit_in_transaction_currency` | decimal | 21,9 | Credit Amount in Transaction Currency |
| `voucher_subtype` | text |  | Voucher Subtype |
| `debit_in_reporting_currency` | decimal | 21,9 | Debit Amount in Reporting Currency |
| `credit_in_reporting_currency` | decimal | 21,9 | Credit Amount in Reporting Currency |
| `reporting_currency_exchange_rate` | decimal | 21,9 | Reporting Currency Exchange Rate |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `account` | [`tabAccount`](#tabaccount) | matches name |
| `party_type` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |
| `cost_center` | [`tabCost Center`](#tabcost-center) | matches name |
| `account_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `against_voucher_type` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `fiscal_year` | [`tabFiscal Year`](#tabfiscal-year) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `finance_book` | [`tabFinance Book`](#tabfinance-book) | matches name |
| `transaction_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |

## tabJournal Entry

Journal entry (accounting voucher)

> `name` comes from a naming series, for example `ACC-JV-.YYYY.-`

> Fields not in version 15: `periodic_entry_difference_account`, `for_all_stock_asset_accounts`, `stock_asset_account`, `tax_withholding_group`, `ignore_tax_withholding_threshold`, `override_tax_withholding_entries`, `custom_remark`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `title` | varchar | 140 | Title |
| `voucher_type` | varchar | 140 | Entry Type (`Journal Entry`, `Inter Company Journal Entry`, `Bank Entry`, `Cash Entry`, `Credit Card Entry`, `Debit Note`, `Credit Note`, `Contra Entry`, `Excise Entry`, `Write Off Entry`, `Opening Entry`, `Depreciation Entry` and 6 more) |
| `naming_series` | varchar | 140 | Series |
| `posting_date` | date |  | Posting Date |
| `company` | varchar | 140 | Company |
| `finance_book` | varchar | 140 | Finance Book |
| `cheque_no` | varchar | 140 | Reference Number |
| `cheque_date` | date |  | Reference Date |
| `user_remark` | text |  | User Remark |
| `total_debit` | decimal | 21,9 | Total Debit |
| `total_credit` | decimal | 21,9 | Total Credit |
| `difference` | decimal | 21,9 | Difference (Dr - Cr) |
| `multi_currency` | tinyint |  | Multi Currency |
| `total_amount_currency` | varchar | 140 | Total Amount Currency |
| `total_amount` | decimal | 21,9 | Total Amount |
| `total_amount_in_words` | varchar | 140 | Total Amount in Words |
| `clearance_date` | date |  | Clearance Date |
| `remark` | text |  | Remark |
| `inter_company_journal_entry_reference` | varchar | 140 | Inter Company Journal Entry Reference |
| `bill_no` | varchar | 140 | Bill No |
| `bill_date` | date |  | Bill Date |
| `due_date` | date |  | Due Date |
| `write_off_based_on` | varchar | 140 | Write Off Based On (`Accounts Receivable`, `Accounts Payable`) |
| `write_off_amount` | decimal | 21,9 | Write Off Amount |
| `pay_to_recd_from` | varchar | 140 | Pay To / Recd From |
| `letter_head` | varchar | 140 | Letter Head |
| `select_print_heading` | varchar | 140 | Print Heading |
| `mode_of_payment` | varchar | 140 | Mode of payment |
| `payment_order` | varchar | 140 | Payment Order |
| `is_opening` | varchar | 140 | Is Opening (`No`, `Yes`) |
| `stock_entry` | varchar | 140 | Stock Entry |
| `auto_repeat` | varchar | 140 | Auto Repeat |
| `amended_from` | varchar | 140 | Amended From |
| `from_template` | varchar | 140 | From Template |
| `tax_withholding_category` | varchar | 140 | Tax Withholding Category |
| `apply_tds` | tinyint |  | Consider for Tax Withholding |
| `reversal_of` | varchar | 140 | Reversal Of |
| `process_deferred_accounting` | varchar | 140 | Process Deferred Accounting |
| `is_system_generated` | tinyint |  | Is System Generated |
| `periodic_entry_difference_account` | varchar | 140 | Periodic Entry Difference Account |
| `for_all_stock_asset_accounts` | tinyint |  | For All Stock Asset Accounts |
| `stock_asset_account` | varchar | 140 | Stock Asset Account |
| `party_not_required` | tinyint |  | Party Not Required |
| `tax_withholding_group` | varchar | 140 | Tax Withholding Group |
| `ignore_tax_withholding_threshold` | tinyint |  | Ignore Tax Withholding Threshold |
| `override_tax_withholding_entries` | tinyint |  | Edit Tax Withholding Entries |
| `custom_remark` | tinyint |  | Custom Remark |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `finance_book` | [`tabFinance Book`](#tabfinance-book) | matches name |
| `total_amount_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `inter_company_journal_entry_reference` | [`tabJournal Entry`](#tabjournal-entry) | matches name |
| `letter_head` | [`tabLetter Head`](18-adres-iletisim.md#tabletter-head) | matches name |
| `mode_of_payment` | [`tabMode of Payment`](03-odeme-banka.md#tabmode-of-payment) | matches name |
| `payment_order` | [`tabPayment Order`](03-odeme-banka.md#tabpayment-order) | matches name |
| `stock_entry` | [`tabStock Entry`](10-stok-hareket.md#tabstock-entry) | matches name |
| `auto_repeat` | [`tabAuto Repeat`](19-sistem.md#tabauto-repeat) | matches name |
| `amended_from` | [`tabJournal Entry`](#tabjournal-entry) | matches name |
| `from_template` | [`tabJournal Entry Template`](#tabjournal-entry-template) | matches name |
| `tax_withholding_category` | [`tabTax Withholding Category`](02-fatura-vergi.md#tabtax-withholding-category) | matches name |
| `reversal_of` | [`tabJournal Entry`](#tabjournal-entry) | matches name |
| `process_deferred_accounting` | [`tabProcess Deferred Accounting`](#tabprocess-deferred-accounting) | matches name |
| `periodic_entry_difference_account` | [`tabAccount`](#tabaccount) | matches name |
| `stock_asset_account` | [`tabAccount`](#tabaccount) | matches name |
| `tax_withholding_group` | [`tabTax Withholding Group`](02-fatura-vergi.md#tabtax-withholding-group) | matches name |
| `name` | [`tabJournal Entry Account`](#tabjournal-entry-account) | matches parent, parentfield = 'accounts' |
| `name` | [`tabTax Withholding Entry`](02-fatura-vergi.md#tabtax-withholding-entry) | matches parent, parentfield = 'tax_withholding_entries' |

## tabJournal Entry Account

Account lines of a journal entry

> Child table; it is linked to its parent document by the `parent` field.

> `name` is random and has no meaning.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `parent` | varchar | 140 | Name of the parent record |
| `parenttype` | varchar | 140 | Document type of the parent record |
| `parentfield` | varchar | 140 | Name of the child table field on the parent |
| `idx` | int |  | Line number |
| `account` | varchar | 140 | Account |
| `account_type` | varchar | 140 | Account Type |
| `cost_center` | varchar | 140 | Cost Center |
| `party_type` | varchar | 140 | Party Type |
| `party` | varchar | 140 | Party; document type is in `party_type` |
| `account_currency` | varchar | 140 | Account Currency |
| `exchange_rate` | decimal | 21,9 | Exchange Rate |
| `debit_in_account_currency` | decimal | 21,9 | Debit |
| `debit` | decimal | 21,9 | Debit in Company Currency |
| `credit_in_account_currency` | decimal | 21,9 | Credit |
| `credit` | decimal | 21,9 | Credit in Company Currency |
| `reference_type` | varchar | 140 | Reference Type (`Sales Invoice`, `Purchase Invoice`, `Journal Entry`, `Sales Order`, `Purchase Order`, `Expense Claim`, `Asset`, `Loan`, `Payroll Entry`, `Employee Advance`, `Exchange Rate Revaluation`, `Invoice Discounting`, `Fees`, `Full and Final Statement`, `Payment Entry`, `Bank Transaction`) |
| `reference_name` | varchar | 140 | Reference Name; document type is in `reference_type` |
| `reference_due_date` | date |  | Reference Due Date |
| `project` | varchar | 140 | Project |
| `is_advance` | varchar | 140 | Is Advance (`No`, `Yes`) |
| `user_remark` | text |  | User Remark |
| `against_account` | text |  | Against Account |
| `bank_account` | varchar | 140 | Bank Account |
| `reference_detail_no` | varchar | 140 | Reference Detail No |
| `advance_voucher_type` | varchar | 140 | Advance Voucher Type |
| `advance_voucher_no` | varchar | 140 | Advance Voucher No; document type is in `advance_voucher_type` |
| `is_tax_withholding_account` | tinyint |  | Is Tax Withholding Account |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabJournal Entry`](#tabjournal-entry) | matches name, parenttype = 'Journal Entry' |
| `account` | [`tabAccount`](#tabaccount) | matches name |
| `cost_center` | [`tabCost Center`](#tabcost-center) | matches name |
| `party_type` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |
| `account_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `bank_account` | [`tabBank Account`](03-odeme-banka.md#tabbank-account) | matches name |
| `advance_voucher_type` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |

## tabJournal Entry Template

Journal entry templates

> `name` is taken from the `template_title` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `voucher_type` | varchar | 140 | Journal Entry Type (`Journal Entry`, `Inter Company Journal Entry`, `Bank Entry`, `Cash Entry`, `Credit Card Entry`, `Debit Note`, `Credit Note`, `Contra Entry`, `Excise Entry`, `Write Off Entry`, `Opening Entry`, `Depreciation Entry`, `Exchange Rate Revaluation`) |
| `company` | varchar | 140 | Company |
| `is_opening` | varchar | 140 | Is Opening (`No`, `Yes`) |
| `naming_series` | varchar | 140 | Series |
| `template_title` | varchar | 140 | Template Title |
| `multi_currency` | tinyint |  | Multi Currency |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `name` | [`tabJournal Entry Template Account`](#tabjournal-entry-template-account) | matches parent, parentfield = 'accounts' |

## tabJournal Entry Template Account

Accounts in a journal entry template

> Child table; it is linked to its parent document by the `parent` field.

> Fields not in version 15: `party_type`, `party`, `cost_center`, `project`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `parent` | varchar | 140 | Name of the parent record |
| `parenttype` | varchar | 140 | Document type of the parent record |
| `parentfield` | varchar | 140 | Name of the child table field on the parent |
| `idx` | int |  | Line number |
| `account` | varchar | 140 | Account |
| `party_type` | varchar | 140 | Party Type |
| `party` | varchar | 140 | Party; document type is in `party_type` |
| `cost_center` | varchar | 140 | Cost Center |
| `project` | varchar | 140 | Project |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabJournal Entry Template`](#tabjournal-entry-template) | matches name, parenttype = 'Journal Entry Template' |
| `account` | [`tabAccount`](#tabaccount) | matches name |
| `party_type` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |
| `cost_center` | [`tabCost Center`](#tabcost-center) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |

## tabPayment Ledger Entry

Receivable and payable ledger; outstanding amounts are calculated from it

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `posting_date` | date |  | Posting Date |
| `account_type` | varchar | 140 | Account Type (`Receivable`, `Payable`) |
| `account` | varchar | 140 | Account |
| `party_type` | varchar | 140 | Party Type |
| `party` | varchar | 140 | Party; document type is in `party_type` |
| `voucher_type` | varchar | 140 | Voucher Type |
| `voucher_no` | varchar | 140 | Voucher No; document type is in `voucher_type` |
| `against_voucher_type` | varchar | 140 | Against Voucher Type |
| `against_voucher_no` | varchar | 140 | Against Voucher No; document type is in `against_voucher_type` |
| `amount` | decimal | 21,9 | Amount |
| `account_currency` | varchar | 140 | Currency |
| `amount_in_account_currency` | decimal | 21,9 | Amount in Account Currency |
| `delinked` | tinyint |  | Delinked (invalid movement); filter with `delinked = 0` in reports |
| `company` | varchar | 140 | Company |
| `cost_center` | varchar | 140 | Cost Center |
| `project` | varchar | 140 | Project |
| `due_date` | date |  | Due Date |
| `finance_book` | varchar | 140 | Finance Book |
| `remarks` | text |  | Remarks |
| `voucher_detail_no` | varchar | 140 | Voucher Detail No |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `account` | [`tabAccount`](#tabaccount) | matches name |
| `party_type` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |
| `voucher_type` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |
| `against_voucher_type` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |
| `account_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `cost_center` | [`tabCost Center`](#tabcost-center) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `finance_book` | [`tabFinance Book`](#tabfinance-book) | matches name |

## tabAdvance Payment Ledger Entry

Movements of advances paid against orders

> Fields not in version 15: `base_amount`, `exchange_rate`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `voucher_type` | varchar | 140 | Voucher Type |
| `voucher_no` | varchar | 140 | Voucher No; document type is in `voucher_type` |
| `against_voucher_type` | varchar | 140 | Against Voucher Type |
| `against_voucher_no` | varchar | 140 | Against Voucher No; document type is in `against_voucher_type` |
| `amount` | decimal | 21,9 | Amount |
| `currency` | varchar | 140 | Currency |
| `event` | varchar | 140 | Event |
| `company` | varchar | 140 | Company |
| `delinked` | tinyint |  | DeLinked |
| `base_amount` | decimal | 21,9 | Amount (Company Currency) |
| `exchange_rate` | decimal | 21,9 | Exchange Rate |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `voucher_type` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |
| `against_voucher_type` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |

## tabAccount Closing Balance

Account balances at period closing

> Fields not in version 15: `debit_in_reporting_currency`, `credit_in_reporting_currency`, `reporting_currency_exchange_rate`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `closing_date` | date |  | Closing Date |
| `account` | varchar | 140 | Account |
| `cost_center` | varchar | 140 | Cost Center |
| `debit` | decimal | 21,9 | Debit Amount |
| `credit` | decimal | 21,9 | Credit Amount |
| `account_currency` | varchar | 140 | Account Currency |
| `debit_in_account_currency` | decimal | 21,9 | Debit Amount in Account Currency |
| `credit_in_account_currency` | decimal | 21,9 | Credit Amount in Account Currency |
| `project` | varchar | 140 | Project |
| `company` | varchar | 140 | Company |
| `finance_book` | varchar | 140 | Finance Book |
| `period_closing_voucher` | varchar | 140 | Period Closing Voucher |
| `is_period_closing_voucher_entry` | tinyint |  | Is Period Closing Voucher Entry |
| `debit_in_reporting_currency` | decimal | 21,9 | Debit Amount in Reporting Currency |
| `credit_in_reporting_currency` | decimal | 21,9 | Credit Amount in Reporting Currency |
| `reporting_currency_exchange_rate` | decimal | 21,9 | Reporting Currency Exchange Rate |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `account` | [`tabAccount`](#tabaccount) | matches name |
| `cost_center` | [`tabCost Center`](#tabcost-center) | matches name |
| `account_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `finance_book` | [`tabFinance Book`](#tabfinance-book) | matches name |
| `period_closing_voucher` | [`tabPeriod Closing Voucher`](#tabperiod-closing-voucher) | matches name |

## tabPeriod Closing Voucher

Period (year-end) closing voucher

> `name` comes from a naming series, for example `ACC-PCV-.YYYY.-.#####`

> Fields not in version 15: `stock_value_difference`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `transaction_date` | date |  | Transaction Date |
| `fiscal_year` | varchar | 140 | Fiscal Year |
| `amended_from` | varchar | 140 | Amended From |
| `company` | varchar | 140 | Company |
| `closing_account_head` | varchar | 140 | Closing Account Head |
| `stock_value_difference` | decimal | 21,9 | Accepted Stock Value Difference |
| `remarks` | text |  | Remarks |
| `gle_processing_status` | varchar | 140 | GL Entry Processing Status (`In Progress`, `Completed`, `Failed`) |
| `error_message` | text |  | Error Message |
| `period_end_date` | date |  | Period End Date |
| `period_start_date` | date |  | Period Start Date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fiscal_year` | [`tabFiscal Year`](#tabfiscal-year) | matches name |
| `amended_from` | [`tabPeriod Closing Voucher`](#tabperiod-closing-voucher) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `closing_account_head` | [`tabAccount`](#tabaccount) | matches name |

## tabProcess Period Closing Voucher

Background run of a period closing

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `parent_pcv` | varchar | 140 | Period closing voucher |
| `status` | varchar | 140 | Status (`Queued`, `Running`, `Paused`, `Completed`, `Cancelled`) |
| `amended_from` | varchar | 140 | Amended From |
| `p_l_closing_balance` | longtext |  | P&L Closing Balance |
| `bs_closing_balance` | longtext |  | Balance Sheet Closing Balance |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent_pcv` | [`tabPeriod Closing Voucher`](#tabperiod-closing-voucher) | matches name |
| `amended_from` | [`tabProcess Period Closing Voucher`](#tabprocess-period-closing-voucher) | matches name |
| `name` | [`tabProcess Period Closing Voucher Detail`](#tabprocess-period-closing-voucher-detail) | matches parent, parentfield = 'normal_balances' |
| `name` | [`tabProcess Period Closing Voucher Detail`](#tabprocess-period-closing-voucher-detail) | matches parent, parentfield = 'z_opening_balances' |

## tabProcess Period Closing Voucher Detail

Daily steps of a period closing run

> Child table; it is linked to its parent document by the `parent` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `parent` | varchar | 140 | Name of the parent record |
| `parenttype` | varchar | 140 | Document type of the parent record |
| `parentfield` | varchar | 140 | Name of the child table field on the parent |
| `idx` | int |  | Line number |
| `processing_date` | date |  | Processing Date |
| `status` | varchar | 140 | Status (`Queued`, `Running`, `Paused`, `Completed`, `Cancelled`) |
| `closing_balance` | longtext |  | Closing Balance |
| `report_type` | varchar | 140 | Report Type (`Profit and Loss`, `Balance Sheet`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabProcess Period Closing Voucher`](#tabprocess-period-closing-voucher) | matches name, parenttype = 'Process Period Closing Voucher' |
| `parent` | [`tabProcess Period Closing Voucher`](#tabprocess-period-closing-voucher) | matches name, parenttype = 'Process Period Closing Voucher' |

## tabAccounting Period

Accounting periods that can be closed for posting

> `name` is taken from the `period_name` field.

> Fields not in version 15: `disabled`, `exempted_role`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `period_name` | varchar | 140 | Period Name |
| `start_date` | date |  | Start Date |
| `end_date` | date |  | End Date |
| `company` | varchar | 140 | Company |
| `disabled` | tinyint |  | Disabled |
| `exempted_role` | varchar | 140 | Exempted Role |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `exempted_role` | [`tabRole`](19-sistem.md#tabrole) | matches name |
| `name` | [`tabClosed Document`](#tabclosed-document) | matches parent, parentfield = 'closed_documents' |

## tabClosed Document

Document types closed in an accounting period

> Child table; it is linked to its parent document by the `parent` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `parent` | varchar | 140 | Name of the parent record |
| `parenttype` | varchar | 140 | Document type of the parent record |
| `parentfield` | varchar | 140 | Name of the child table field on the parent |
| `idx` | int |  | Line number |
| `document_type` | varchar | 140 | Document Type |
| `closed` | tinyint |  | Closed |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabAccounting Period`](#tabaccounting-period) | matches name, parenttype = 'Accounting Period' |
| `document_type` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |

## tabFiscal Year

Fiscal years

> `name` is taken from the `year` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `year` | varchar | 140 | Year Name |
| `disabled` | tinyint |  | Disabled |
| `year_start_date` | date |  | Year Start Date |
| `year_end_date` | date |  | Year End Date |
| `auto_created` | tinyint |  | Auto Created |
| `is_short_year` | tinyint |  | Is Short/Long Year |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `name` | [`tabFiscal Year Company`](#tabfiscal-year-company) | matches parent, parentfield = 'companies' |

## tabFiscal Year Company

Companies a fiscal year applies to

> Child table; it is linked to its parent document by the `parent` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `parent` | varchar | 140 | Name of the parent record |
| `parenttype` | varchar | 140 | Document type of the parent record |
| `parentfield` | varchar | 140 | Name of the child table field on the parent |
| `idx` | int |  | Line number |
| `company` | varchar | 140 | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabFiscal Year`](#tabfiscal-year) | matches name, parenttype = 'Fiscal Year' |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |

## tabFinance Book

Parallel finance books for one company

> `name` is taken from the `finance_book_name` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `finance_book_name` | varchar | 140 | Name |

## tabCost Center

Cost centers

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `cost_center_name` | varchar | 140 | Cost Center Name |
| `cost_center_number` | varchar | 140 | Cost Center Number |
| `parent_cost_center` | varchar | 140 | Parent Cost Center |
| `company` | varchar | 140 | Company |
| `is_group` | tinyint |  | Is Group |
| `lft` | int |  | Left value in the tree |
| `rgt` | int |  | Right value in the tree |
| `old_parent` | varchar | 140 | Previous parent (system) |
| `disabled` | tinyint |  | Disabled |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent_cost_center` | [`tabCost Center`](#tabcost-center) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `old_parent` | [`tabCost Center`](#tabcost-center) | matches name |

## tabCost Center Allocation

Cost center allocation rule

> `name` comes from a naming series, for example `CC-ALLOC-.#####`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `main_cost_center` | varchar | 140 | Main Cost Center |
| `valid_from` | date |  | Valid From |
| `company` | varchar | 140 | Company |
| `amended_from` | varchar | 140 | Amended From |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `main_cost_center` | [`tabCost Center`](#tabcost-center) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `amended_from` | [`tabCost Center Allocation`](#tabcost-center-allocation) | matches name |
| `name` | [`tabCost Center Allocation Percentage`](#tabcost-center-allocation-percentage) | matches parent, parentfield = 'allocation_percentages' |

## tabCost Center Allocation Percentage

Allocation percentages by cost center

> Child table; it is linked to its parent document by the `parent` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `parent` | varchar | 140 | Name of the parent record |
| `parenttype` | varchar | 140 | Document type of the parent record |
| `parentfield` | varchar | 140 | Name of the child table field on the parent |
| `idx` | int |  | Line number |
| `cost_center` | varchar | 140 | Cost Center |
| `percentage` | decimal | 21,9 | Percentage (%) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabCost Center Allocation`](#tabcost-center-allocation) | matches name, parenttype = 'Cost Center Allocation' |
| `cost_center` | [`tabCost Center`](#tabcost-center) | matches name |

## tabAccounting Dimension

User-defined accounting dimensions

> `name` is taken from the `label` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `label` | varchar | 140 | Dimension Name |
| `fieldname` | varchar | 140 | Fieldname |
| `document_type` | varchar | 140 | Reference Document Type |
| `disabled` | tinyint |  | Disable |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `document_type` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |
| `name` | [`tabAccounting Dimension Detail`](#tabaccounting-dimension-detail) | matches parent, parentfield = 'dimension_defaults' |

## tabAccounting Dimension Detail

Company defaults of a dimension

> Child table; it is linked to its parent document by the `parent` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `parent` | varchar | 140 | Name of the parent record |
| `parenttype` | varchar | 140 | Document type of the parent record |
| `parentfield` | varchar | 140 | Name of the child table field on the parent |
| `idx` | int |  | Line number |
| `company` | varchar | 140 | Company |
| `reference_document` | varchar | 140 | Reference Document |
| `default_dimension` | varchar | 140 | Default Dimension; document type is in `reference_document` |
| `mandatory_for_bs` | tinyint |  | Mandatory For Balance Sheet |
| `mandatory_for_pl` | tinyint |  | Mandatory For Profit and Loss Account |
| `automatically_post_balancing_accounting_entry` | tinyint |  | Automatically post balancing accounting entry |
| `offsetting_account` | varchar | 140 | Offsetting Account |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabAccounting Dimension`](#tabaccounting-dimension) | matches name, parenttype = 'Accounting Dimension' |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `reference_document` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |
| `offsetting_account` | [`tabAccount`](#tabaccount) | matches name |

## tabAccounting Dimension Filter

Restriction of dimension values by account

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `accounting_dimension` | varchar | 140 | Accounting Dimension (`Cost Center`, `Project`) |
| `allow_or_restrict` | varchar | 140 | Allow Or Restrict Dimension (`Allow`, `Restrict`) |
| `disabled` | tinyint |  | Disabled |
| `company` | varchar | 140 | Company |
| `apply_restriction_on_values` | tinyint |  | Apply restriction on dimension values |
| `fieldname` | varchar | 140 | Fieldname |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `name` | [`tabApplicable On Account`](#tabapplicable-on-account) | matches parent, parentfield = 'accounts' |
| `name` | [`tabAllowed Dimension`](#taballowed-dimension) | matches parent, parentfield = 'dimensions' |

## tabAllowed Dimension

Dimension values allowed in a filter

> Child table; it is linked to its parent document by the `parent` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `parent` | varchar | 140 | Name of the parent record |
| `parenttype` | varchar | 140 | Document type of the parent record |
| `parentfield` | varchar | 140 | Name of the child table field on the parent |
| `idx` | int |  | Line number |
| `accounting_dimension` | varchar | 140 | Accounting Dimension |
| `dimension_value` | varchar | 140 | Dimension Value; document type is in `accounting_dimension` |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabAccounting Dimension Filter`](#tabaccounting-dimension-filter) | matches name, parenttype = 'Accounting Dimension Filter' |
| `accounting_dimension` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |

## tabApplicable On Account

Accounts a dimension filter applies to

> Child table; it is linked to its parent document by the `parent` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `parent` | varchar | 140 | Name of the parent record |
| `parenttype` | varchar | 140 | Document type of the parent record |
| `parentfield` | varchar | 140 | Name of the child table field on the parent |
| `idx` | int |  | Line number |
| `applicable_on_account` | varchar | 140 | Accounts |
| `is_mandatory` | tinyint |  | Is Mandatory |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabAccounting Dimension Filter`](#tabaccounting-dimension-filter) | matches name, parenttype = 'Accounting Dimension Filter' |
| `applicable_on_account` | [`tabAccount`](#tabaccount) | matches name |

## tabExchange Rate Revaluation

Exchange rate revaluation

> `name` comes from a naming series, for example `ACC-ERR-.YYYY.-.#####`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `posting_date` | date |  | Posting Date |
| `company` | varchar | 140 | Company |
| `amended_from` | varchar | 140 | Amended From |
| `gain_loss_unbooked` | decimal | 21,9 | Gain/Loss from Revaluation |
| `gain_loss_booked` | decimal | 21,9 | Gain/Loss already booked |
| `total_gain_loss` | decimal | 21,9 | Total Gain/Loss |
| `rounding_loss_allowance` | decimal | 21,9 | Rounding Loss Allowance |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `amended_from` | [`tabExchange Rate Revaluation`](#tabexchange-rate-revaluation) | matches name |
| `name` | [`tabExchange Rate Revaluation Account`](#tabexchange-rate-revaluation-account) | matches parent, parentfield = 'accounts' |

## tabExchange Rate Revaluation Account

Accounts in an exchange rate revaluation

> Child table; it is linked to its parent document by the `parent` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `parent` | varchar | 140 | Name of the parent record |
| `parenttype` | varchar | 140 | Document type of the parent record |
| `parentfield` | varchar | 140 | Name of the child table field on the parent |
| `idx` | int |  | Line number |
| `account` | varchar | 140 | Account |
| `party_type` | varchar | 140 | Party Type |
| `party` | varchar | 140 | Party; document type is in `party_type` |
| `account_currency` | varchar | 140 | Account Currency |
| `balance_in_account_currency` | decimal | 21,9 | Balance In Account Currency |
| `current_exchange_rate` | decimal | 21,9 | Current Exchange Rate |
| `balance_in_base_currency` | decimal | 21,9 | Balance In Base Currency |
| `new_exchange_rate` | decimal | 21,9 | New Exchange Rate |
| `new_balance_in_base_currency` | decimal | 21,9 | New Balance In Base Currency |
| `gain_loss` | decimal | 21,9 | Gain/Loss |
| `zero_balance` | tinyint |  | Zero Balance |
| `new_balance_in_account_currency` | decimal | 21,9 | New Balance In Account Currency |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabExchange Rate Revaluation`](#tabexchange-rate-revaluation) | matches name, parenttype = 'Exchange Rate Revaluation' |
| `account` | [`tabAccount`](#tabaccount) | matches name |
| `party_type` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |
| `account_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |

## tabProcess Deferred Accounting

Posting of deferred revenue and expense

> `name` comes from a naming series, for example `ACC-PDA-.#####`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `type` | varchar | 140 | Type (`Income`, `Expense`) |
| `amended_from` | varchar | 140 | Amended From |
| `start_date` | date |  | Service Start Date |
| `end_date` | date |  | Service End Date |
| `posting_date` | date |  | Posting Date |
| `account` | varchar | 140 | Account |
| `company` | varchar | 140 | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `amended_from` | [`tabProcess Deferred Accounting`](#tabprocess-deferred-accounting) | matches name |
| `account` | [`tabAccount`](#tabaccount) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |

## tabLedger Merge

Merging of accounts into one

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `account` | varchar | 140 | Account |
| `company` | varchar | 140 | Company |
| `status` | varchar | 140 | Status (`Pending`, `Success`, `Partial Success`, `Error`) |
| `root_type` | varchar | 140 | Root Type (`Asset`, `Liability`, `Income`, `Expense`, `Equity`) |
| `account_name` | varchar | 140 | Account Name |
| `is_group` | tinyint |  | Is Group |
| `account_type` | varchar | 140 | Account Type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `account` | [`tabAccount`](#tabaccount) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `name` | [`tabLedger Merge Accounts`](#tabledger-merge-accounts) | matches parent, parentfield = 'merge_accounts' |

## tabLedger Merge Accounts

Accounts being merged

> Child table; it is linked to its parent document by the `parent` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `parent` | varchar | 140 | Name of the parent record |
| `parenttype` | varchar | 140 | Document type of the parent record |
| `parentfield` | varchar | 140 | Name of the child table field on the parent |
| `idx` | int |  | Line number |
| `account` | varchar | 140 | Account |
| `merged` | tinyint |  | Merged |
| `account_name` | varchar | 140 | Account Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabLedger Merge`](#tabledger-merge) | matches name, parenttype = 'Ledger Merge' |
| `account` | [`tabAccount`](#tabaccount) | matches name |

## tabLedger Health

Inconsistencies found in ledger entries

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | bigint |  | Record name (primary key) |
| `voucher_type` | varchar | 140 | Voucher Type |
| `voucher_no` | varchar | 140 | Voucher No |
| `debit_credit_mismatch` | tinyint |  | Debit-Credit mismatch |
| `checked_on` | datetime | 6 | Checked On |
| `general_and_payment_ledger_mismatch` | tinyint |  | General and Payment Ledger mismatch |

## tabLedger Health Monitor Company

Companies monitored for ledger inconsistencies

> Child table; it is linked to its parent document by the `parent` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `parent` | varchar | 140 | Name of the parent record |
| `parenttype` | varchar | 140 | Document type of the parent record |
| `parentfield` | varchar | 140 | Name of the child table field on the parent |
| `idx` | int |  | Line number |
| `company` | varchar | 140 | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |

## tabBisect Nodes

Steps for locating a ledger difference by splitting the date range

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | bigint |  | Record name (primary key) |
| `root` | varchar | 140 | Root |
| `left_child` | varchar | 140 | Left Child |
| `right_child` | varchar | 140 | Right Child |
| `period_from_date` | datetime | 6 | Period start |
| `period_to_date` | datetime | 6 | Period end |
| `difference` | decimal | 21,9 | Difference |
| `balance_sheet_summary` | decimal | 21,9 | Balance Sheet Summary |
| `profit_loss_summary` | decimal | 21,9 | Profit and Loss Summary |
| `generated` | tinyint |  | Generated |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `root` | [`tabBisect Nodes`](#tabbisect-nodes) | matches name |
| `left_child` | [`tabBisect Nodes`](#tabbisect-nodes) | matches name |
| `right_child` | [`tabBisect Nodes`](#tabbisect-nodes) | matches name |

## tabRepost Accounting Ledger

Reposting of accounting entries of documents

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `company` | varchar | 140 | Company |
| `amended_from` | varchar | 140 | Amended From |
| `delete_cancelled_entries` | tinyint |  | Delete Cancelled Ledger Entries |
| `error_log` | longtext |  | Error Log |
| `status` | varchar | 140 | Status (`Queued`, `In Progress`, `Partially Reposted`, `Completed`, `Failed`, `Cancelled`) |
| `scheduled_job` | varchar | 140 | Scheduled Job |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `amended_from` | [`tabRepost Accounting Ledger`](#tabrepost-accounting-ledger) | matches name |
| `name` | [`tabRepost Accounting Ledger Items`](#tabrepost-accounting-ledger-items) | matches parent, parentfield = 'vouchers' |

## tabRepost Accounting Ledger Items

Documents whose accounting entries are reposted

> Child table; it is linked to its parent document by the `parent` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `parent` | varchar | 140 | Name of the parent record |
| `parenttype` | varchar | 140 | Document type of the parent record |
| `parentfield` | varchar | 140 | Name of the child table field on the parent |
| `idx` | int |  | Line number |
| `voucher_type` | varchar | 140 | Voucher Type |
| `voucher_no` | varchar | 140 | Voucher No; document type is in `voucher_type` |
| `status` | varchar | 140 | Status (`Pending`, `Reposted`, `Skipped`, `Failed`) |
| `traceback` | longtext |  | Traceback |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabRepost Accounting Ledger`](#tabrepost-accounting-ledger) | matches name, parenttype = 'Repost Accounting Ledger' |
| `voucher_type` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |

## tabRepost Allowed Types

Document types allowed for reposting

> Child table; it is linked to its parent document by the `parent` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `parent` | varchar | 140 | Name of the parent record |
| `parenttype` | varchar | 140 | Document type of the parent record |
| `parentfield` | varchar | 140 | Name of the child table field on the parent |
| `idx` | int |  | Line number |
| `document_type` | varchar | 140 | DocType |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `document_type` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |

## tabRepost Payment Ledger

Reposting of the payment ledger

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `posting_date` | date |  | Posting Date |
| `voucher_type` | varchar | 140 | Voucher Type |
| `amended_from` | varchar | 140 | Amended From |
| `company` | varchar | 140 | Company |
| `repost_status` | varchar | 140 | Repost Status (`Queued`, `Failed`, `Completed`) |
| `add_manually` | tinyint |  | Add Manually |
| `repost_error_log` | longtext |  | Repost Error Log |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `voucher_type` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |
| `amended_from` | [`tabRepost Payment Ledger`](#tabrepost-payment-ledger) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `name` | [`tabRepost Payment Ledger Items`](#tabrepost-payment-ledger-items) | matches parent, parentfield = 'repost_vouchers' |

## tabRepost Payment Ledger Items

Documents whose payment ledger is reposted

> Child table; it is linked to its parent document by the `parent` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `parent` | varchar | 140 | Name of the parent record |
| `parenttype` | varchar | 140 | Document type of the parent record |
| `parentfield` | varchar | 140 | Name of the child table field on the parent |
| `idx` | int |  | Line number |
| `voucher_type` | varchar | 140 | Voucher Type |
| `voucher_no` | varchar | 140 | Voucher No; document type is in `voucher_type` |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabRepost Payment Ledger`](#tabrepost-payment-ledger) | matches name, parenttype = 'Repost Payment Ledger' |
| `voucher_type` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |

## tabFinancial Report Template

Financial statement templates

> `name` is taken from the `template_name` field.

> Not in version 15, new in version 16.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `template_name` | varchar | 140 | Template Name |
| `report_type` | varchar | 140 | Report Type (`Profit and Loss Statement`, `Balance Sheet`, `Cash Flow`, `Custom Financial Statement`) |
| `module` | varchar | 140 | Module (for Export) |
| `disabled` | tinyint |  | Disabled |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `module` | [`tabModule Def`](19-sistem.md#tabmodule-def) | matches name |
| `name` | [`tabFinancial Report Row`](#tabfinancial-report-row) | matches parent, parentfield = 'rows' |

## tabFinancial Report Row

Rows of a financial statement template

> Child table; it is linked to its parent document by the `parent` field.

> Not in version 15, new in version 16.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `parent` | varchar | 140 | Name of the parent record |
| `parenttype` | varchar | 140 | Document type of the parent record |
| `parentfield` | varchar | 140 | Name of the child table field on the parent |
| `idx` | int |  | Line number |
| `reference_code` | varchar | 140 | Line Reference |
| `display_name` | varchar | 140 | Display Name |
| `indentation_level` | int |  | Indent Level |
| `data_source` | varchar | 140 | Data Source (`Account Data`, `Calculated Amount`, `Custom API`, `Blank Line`, `Column Break`, `Section Break`) |
| `balance_type` | varchar | 140 | Balance Type (`Opening Balance`, `Closing Balance`, `Period Movement (Debits - Credits)`) |
| `bold_text` | tinyint |  | Bold Text |
| `italic_text` | tinyint |  | Italic Text |
| `hidden_calculation` | tinyint |  | Hidden Line (Internal Use Only) |
| `hide_when_empty` | tinyint |  | Hide If Zero |
| `reverse_sign` | tinyint |  | Reverse Sign |
| `calculation_formula` | longtext |  | Formula or Account Filter |
| `include_in_charts` | tinyint |  | Include in Charts |
| `color` | varchar | 140 | Color |
| `fieldtype` | varchar | 140 | Value Type (`Currency`, `Float`, `Int`, `Percent`) |
| `advanced_filtering` | tinyint |  | Advanced Filtering |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabFinancial Report Template`](#tabfinancial-report-template) | matches name, parenttype = 'Financial Report Template' |

## tabBudget

Budget

> `name` comes from a naming series, for example `BUDGET-.########`

> Fields not in version 15: `applicable_on_cumulative_expense`, `action_if_annual_exceeded_on_cumulative_expense`, `action_if_accumulated_monthly_exceeded_on_cumulative_expense`, `account`, `budget_amount`, `revision_of`, `distribute_equally`, `from_fiscal_year`, `to_fiscal_year`, `budget_start_date`, `budget_end_date`, `distribution_frequency`, `budget_distribution_total`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `budget_against` | varchar | 140 | Budget Against (`Cost Center`, `Project`) |
| `company` | varchar | 140 | Company |
| `cost_center` | varchar | 140 | Cost Center |
| `project` | varchar | 140 | Project |
| `amended_from` | varchar | 140 | Amended From |
| `applicable_on_material_request` | tinyint |  | Applicable on Material Request |
| `action_if_annual_budget_exceeded_on_mr` | varchar | 140 | Action if Annual Budget Exceeded on MR (`Stop`, `Warn`, `Ignore`) |
| `action_if_accumulated_monthly_budget_exceeded_on_mr` | varchar | 140 | Action if Accumulated Monthly Budget Exceeded on MR (`Stop`, `Warn`, `Ignore`) |
| `applicable_on_purchase_order` | tinyint |  | Applicable on Purchase Order |
| `action_if_annual_budget_exceeded_on_po` | varchar | 140 | Action if Annual Budget Exceeded on PO (`Stop`, `Warn`, `Ignore`) |
| `action_if_accumulated_monthly_budget_exceeded_on_po` | varchar | 140 | Action if Accumulated Monthly Budget Exceeded on PO (`Stop`, `Warn`, `Ignore`) |
| `applicable_on_booking_actual_expenses` | tinyint |  | Applicable on booking actual expenses |
| `action_if_annual_budget_exceeded` | varchar | 140 | Action if Annual Budget Exceeded on Actual (`Stop`, `Warn`, `Ignore`) |
| `action_if_accumulated_monthly_budget_exceeded` | varchar | 140 | Action if Accumulated Monthly Budget Exceeded on Actual (`Stop`, `Warn`, `Ignore`) |
| `naming_series` | varchar | 140 | Series |
| `applicable_on_cumulative_expense` | tinyint |  | Applicable on Cumulative Expense |
| `action_if_annual_exceeded_on_cumulative_expense` | varchar | 140 | Action if Anual Budget Exceeded on Cumulative Expense (`Stop`, `Warn`, `Ignore`) |
| `action_if_accumulated_monthly_exceeded_on_cumulative_expense` | varchar | 140 | Action if Accumulative Monthly Budget Exceeded on Cumulative Expense (`Stop`, `Warn`, `Ignore`) |
| `account` | varchar | 140 | Account |
| `budget_amount` | decimal | 21,9 | Budget Amount |
| `revision_of` | varchar | 140 | Revision Of |
| `commitment_version` | int |  | Commitment Version |
| `distribute_equally` | tinyint |  | Distribute Equally |
| `from_fiscal_year` | varchar | 140 | From Fiscal Year |
| `to_fiscal_year` | varchar | 140 | To Fiscal Year |
| `budget_start_date` | date |  | Budget Start Date |
| `budget_end_date` | date |  | Budget End Date |
| `distribution_frequency` | varchar | 140 | Distribution Frequency (`Monthly`, `Quarterly`, `Half-Yearly`, `Yearly`) |
| `budget_distribution_total` | decimal | 21,9 | Budget Distribution Total |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `cost_center` | [`tabCost Center`](#tabcost-center) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `amended_from` | [`tabBudget`](#tabbudget) | matches name |
| `account` | [`tabAccount`](#tabaccount) | matches name |
| `from_fiscal_year` | [`tabFiscal Year`](#tabfiscal-year) | matches name |
| `to_fiscal_year` | [`tabFiscal Year`](#tabfiscal-year) | matches name |
| `name` | [`tabBudget Distribution`](#tabbudget-distribution) | matches parent, parentfield = 'budget_distribution' |

## tabBudget Account

Account lines of a budget

> Child table; it is linked to its parent document by the `parent` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `parent` | varchar | 140 | Name of the parent record |
| `parenttype` | varchar | 140 | Document type of the parent record |
| `parentfield` | varchar | 140 | Name of the child table field on the parent |
| `idx` | int |  | Line number |
| `account` | varchar | 140 | Account |
| `budget_amount` | decimal | 21,9 | Budget Amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `account` | [`tabAccount`](#tabaccount) | matches name |

## tabBudget Distribution

Distribution of a budget over periods

> Child table; it is linked to its parent document by the `parent` field.

> Not in version 15, new in version 16.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `parent` | varchar | 140 | Name of the parent record |
| `parenttype` | varchar | 140 | Document type of the parent record |
| `parentfield` | varchar | 140 | Name of the child table field on the parent |
| `idx` | int |  | Line number |
| `start_date` | date |  | Start Date |
| `end_date` | date |  | End Date |
| `amount` | decimal | 21,9 | Amount |
| `percent` | decimal | 21,9 | Percent |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabBudget`](#tabbudget) | matches name, parenttype = 'Budget' |

## tabMonthly Distribution

Monthly distribution (seasonality) definition

> `name` is taken from the `distribution_id` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `distribution_id` | varchar | 140 | Distribution Name |
| `fiscal_year` | varchar | 140 | Fiscal Year |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fiscal_year` | [`tabFiscal Year`](#tabfiscal-year) | matches name |
| `name` | [`tabMonthly Distribution Percentage`](#tabmonthly-distribution-percentage) | matches parent, parentfield = 'percentages' |

## tabMonthly Distribution Percentage

Percentages by month

> Child table; it is linked to its parent document by the `parent` field.

> `name` is random and has no meaning.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `parent` | varchar | 140 | Name of the parent record |
| `parenttype` | varchar | 140 | Document type of the parent record |
| `parentfield` | varchar | 140 | Name of the child table field on the parent |
| `idx` | int |  | Line number |
| `month` | varchar | 140 | Month |
| `percentage_allocation` | decimal | 21,9 | Percentage Allocation |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabMonthly Distribution`](#tabmonthly-distribution) | matches name, parenttype = 'Monthly Distribution' |

## tabShare Type

Share types

> `name` is taken from the `title` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `title` | varchar | 140 | Title |
| `description` | longtext |  | Description |

## tabShareholder

Shareholders

> `name` comes from a naming series, for example `ACC-SH-.YYYY.-`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `title` | varchar | 140 | Title |
| `naming_series` | varchar | 140 | Naming Series |
| `folio_no` | varchar | 140 | Folio no. |
| `company` | varchar | 140 | Company |
| `is_company` | tinyint |  | Is Company |
| `contact_list` | longtext |  | Contact List |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `name` | [`tabShare Balance`](#tabshare-balance) | matches parent, parentfield = 'share_balance' |

## tabShare Balance

Share balances of shareholders

> Child table; it is linked to its parent document by the `parent` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `parent` | varchar | 140 | Name of the parent record |
| `parenttype` | varchar | 140 | Document type of the parent record |
| `parentfield` | varchar | 140 | Name of the child table field on the parent |
| `idx` | int |  | Line number |
| `share_type` | varchar | 140 | Share Type |
| `from_no` | int |  | From No |
| `rate` | decimal | 21,9 | Rate |
| `no_of_shares` | int |  | No of Shares |
| `to_no` | int |  | To No |
| `amount` | decimal | 21,9 | Amount |
| `is_company` | tinyint |  | Is Company |
| `current_state` | varchar | 140 | Current State (`Issued`, `Purchased`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabShareholder`](#tabshareholder) | matches name, parenttype = 'Shareholder' |
| `share_type` | [`tabShare Type`](#tabshare-type) | matches name |

## tabShare Transfer

Issue, transfer and purchase of shares

> `name` comes from a naming series, for example `ACC-SHT-.YYYY.-.#####`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `transfer_type` | varchar | 140 | Transfer Type (`Issue`, `Purchase`, `Transfer`) |
| `date` | date |  | Date |
| `from_shareholder` | varchar | 140 | From Shareholder |
| `from_folio_no` | varchar | 140 | From Folio No |
| `equity_or_liability_account` | varchar | 140 | Equity/Liability Account |
| `asset_account` | varchar | 140 | Asset Account |
| `to_shareholder` | varchar | 140 | To Shareholder |
| `to_folio_no` | varchar | 140 | To Folio No |
| `share_type` | varchar | 140 | Share Type |
| `from_no` | int |  | From No |
| `rate` | decimal | 21,9 | Rate |
| `no_of_shares` | int |  | No of Shares |
| `to_no` | int |  | To No |
| `amount` | decimal | 21,9 | Amount |
| `company` | varchar | 140 | Company |
| `remarks` | longtext |  | Remarks |
| `amended_from` | varchar | 140 | Amended From |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `from_shareholder` | [`tabShareholder`](#tabshareholder) | matches name |
| `equity_or_liability_account` | [`tabAccount`](#tabaccount) | matches name |
| `asset_account` | [`tabAccount`](#tabaccount) | matches name |
| `to_shareholder` | [`tabShareholder`](#tabshareholder) | matches name |
| `share_type` | [`tabShare Type`](#tabshare-type) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `amended_from` | [`tabShare Transfer`](#tabshare-transfer) | matches name |
