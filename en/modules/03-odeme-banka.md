# Payments and Banking

[← Home](../README.md) · [Türkçe](../../moduller/03-odeme-banka.md) · 44 tables

| Table | Description |
|---|---|
| [`tabPayment Entry`](#tabpayment-entry) | Receipt, payment and internal transfer entry |
| [`tabPayment Entry Reference`](#tabpayment-entry-reference) | Documents settled by a payment entry |
| [`tabPayment Entry Deduction`](#tabpayment-entry-deduction) | Deductions and differences on a payment entry |
| [`tabPayment Request`](#tabpayment-request) | Payment Request |
| [`tabPayment Reference`](#tabpayment-reference) | Payment schedule lines of a payment request |
| [`tabPayment Order`](#tabpayment-order) | Payment order sent to the bank |
| [`tabPayment Order Reference`](#tabpayment-order-reference) | Documents in a payment order |
| [`tabPayment Schedule`](#tabpayment-schedule) | Payment schedule of a document (instalments and due dates) |
| [`tabPayment Term`](#tabpayment-term) | Payment terms |
| [`tabPayment Terms Template`](#tabpayment-terms-template) | Payment terms templates |
| [`tabPayment Terms Template Detail`](#tabpayment-terms-template-detail) | Lines of a payment terms template |
| [`tabMode of Payment`](#tabmode-of-payment) | Modes of payment |
| [`tabMode of Payment Account`](#tabmode-of-payment-account) | Accounts of a mode of payment by company |
| [`tabUnreconcile Payment`](#tabunreconcile-payment) | Undoing of a payment reconciliation |
| [`tabUnreconcile Payment Entries`](#tabunreconcile-payment-entries) | Documents being unreconciled |
| [`tabProcess Payment Reconciliation`](#tabprocess-payment-reconciliation) | Background reconciliation of payments with invoices |
| [`tabProcess Payment Reconciliation Log`](#tabprocess-payment-reconciliation-log) | Log of a payment reconciliation run |
| [`tabProcess Payment Reconciliation Log Allocations`](#tabprocess-payment-reconciliation-log-allocations) | Amounts allocated in a reconciliation run |
| [`tabBank`](#tabbank) | Banks |
| [`tabBank Account`](#tabbank-account) | Bank accounts of the company and parties |
| [`tabBank Account Type`](#tabbank-account-type) | Bank account types |
| [`tabBank Account Subtype`](#tabbank-account-subtype) | Bank account subtypes |
| [`tabBank Account Balance`](#tabbank-account-balance) | Daily balances of bank accounts |
| [`tabBank Transaction`](#tabbank-transaction) | Bank statement transactions |
| [`tabBank Transaction Payments`](#tabbank-transaction-payments) | Vouchers matched with a bank transaction |
| [`tabBank Transaction Mapping`](#tabbank-transaction-mapping) | Mapping of bank file columns to fields |
| [`tabBank Transaction Rule`](#tabbank-transaction-rule) | Rules that classify bank transactions |
| [`tabBank Transaction Rule Accounts`](#tabbank-transaction-rule-accounts) | Account lines of a bank transaction rule |
| [`tabBank Transaction Rule Description Conditions`](#tabbank-transaction-rule-description-conditions) | Description conditions of a rule |
| [`tabBank Statement Import`](#tabbank-statement-import) | Bank statement import |
| [`tabBank Statement Import Log`](#tabbank-statement-import-log) | Bank statement import log |
| [`tabBank Statement Import Log Column Map`](#tabbank-statement-import-log-column-map) | Column mapping of an imported statement |
| [`tabBank Clearance Detail`](#tabbank-clearance-detail) | Vouchers given a bank clearance date |
| [`tabBank Guarantee`](#tabbank-guarantee) | Bank guarantees |
| [`tabCheque Print Template`](#tabcheque-print-template) | Cheque print templates |
| [`tabParty Link`](#tabparty-link) | Link between the customer and supplier record of the same party |
| [`tabParty Account`](#tabparty-account) | Accounting accounts of a party by company |
| [`tabParty Type`](#tabparty-type) | Party types |
| [`tabCurrency Exchange`](#tabcurrency-exchange) | Exchange rates |
| [`tabCurrency Exchange Settings Details`](#tabcurrency-exchange-settings-details) | Parameters sent to the exchange rate service |
| [`tabCurrency Exchange Settings Result`](#tabcurrency-exchange-settings-result) | Keys read from the exchange rate service response |
| [`tabPegged Currency Details`](#tabpegged-currency-details) | Pegged currencies |
| [`tabCurrency`](#tabcurrency) | Currencies |
| [`tabPayment Gateway Account`](#tabpayment-gateway-account) | Online payment gateway accounts |

## tabPayment Entry

Receipt, payment and internal transfer entry

> `name` comes from a naming series, for example `ACC-PAY-.YYYY.-`

> Fields not in version 15: `apply_tds`, `tax_withholding_group`, `ignore_tax_withholding_threshold`, `override_tax_withholding_entries`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `naming_series` | varchar | 140 | Series |
| `payment_type` | varchar | 140 | Payment Type (`Receive`, `Pay`, `Internal Transfer`) |
| `posting_date` | date |  | Posting Date |
| `company` | varchar | 140 | Company |
| `cost_center` | varchar | 140 | Cost Center |
| `mode_of_payment` | varchar | 140 | Mode of payment |
| `party_type` | varchar | 140 | Party Type |
| `party` | varchar | 140 | Party; document type is in `party_type` |
| `party_name` | varchar | 140 | Party Name |
| `contact_person` | varchar | 140 | Contact |
| `contact_email` | varchar | 140 | Email |
| `paid_from` | varchar | 140 | Account Paid From |
| `paid_from_account_currency` | varchar | 140 | Account Currency (From) |
| `paid_to` | varchar | 140 | Account Paid To |
| `paid_to_account_currency` | varchar | 140 | Account Currency (To) |
| `paid_amount` | decimal | 21,9 | Paid Amount |
| `source_exchange_rate` | decimal | 21,9 | Source Exchange Rate |
| `base_paid_amount` | decimal | 21,9 | Paid Amount (Company Currency) |
| `received_amount` | decimal | 21,9 | Received Amount |
| `target_exchange_rate` | decimal | 21,9 | Target Exchange Rate |
| `base_received_amount` | decimal | 21,9 | Received Amount (Company Currency) |
| `total_allocated_amount` | decimal | 21,9 | Total Allocated Amount |
| `base_total_allocated_amount` | decimal | 21,9 | Total Allocated Amount (Company Currency) |
| `unallocated_amount` | decimal | 21,9 | Unallocated Amount |
| `difference_amount` | decimal | 21,9 | Difference Amount (Company Currency) |
| `reference_no` | varchar | 140 | Cheque/Reference No |
| `reference_date` | date |  | Cheque/Reference Date |
| `clearance_date` | date |  | Clearance Date |
| `project` | varchar | 140 | Project |
| `remarks` | text |  | Remarks |
| `letter_head` | varchar | 140 | Letter Head |
| `print_heading` | varchar | 140 | Print Heading |
| `bank` | varchar | 140 | Bank |
| `bank_account_no` | varchar | 140 | Bank Account No |
| `payment_order` | varchar | 140 | Payment Order |
| `auto_repeat` | varchar | 140 | Auto Repeat |
| `amended_from` | varchar | 140 | Amended From |
| `title` | varchar | 140 | Title |
| `bank_account` | varchar | 140 | Company Bank Account |
| `party_bank_account` | varchar | 140 | Party Bank Account |
| `payment_order_status` | varchar | 140 | Payment Order Status (`Initiated`, `Payment Ordered`) |
| `status` | varchar | 140 | Status (`Draft`, `Submitted`, `Cancelled`) |
| `custom_remarks` | tinyint |  | Custom Remarks |
| `tax_withholding_category` | varchar | 140 | Tax Withholding Category |
| `purchase_taxes_and_charges_template` | varchar | 140 | Purchase Taxes and Charges Template |
| `sales_taxes_and_charges_template` | varchar | 140 | Sales Taxes and Charges Template |
| `base_total_taxes_and_charges` | decimal | 21,9 | Total Taxes and Charges (Company Currency) |
| `total_taxes_and_charges` | decimal | 21,9 | Total Taxes and Charges |
| `paid_amount_after_tax` | decimal | 21,9 | Paid Amount After Tax |
| `base_paid_amount_after_tax` | decimal | 21,9 | Paid Amount After Tax (Company Currency) |
| `received_amount_after_tax` | decimal | 21,9 | Received Amount After Tax |
| `base_received_amount_after_tax` | decimal | 21,9 | Received Amount After Tax (Company Currency) |
| `paid_from_account_type` | varchar | 140 | Paid From Account Type |
| `paid_to_account_type` | varchar | 140 | Paid To Account Type |
| `book_advance_payments_in_separate_party_account` | tinyint |  | Book Advance Payments in Separate Party Account |
| `base_in_words` | text |  | In Words (Company Currency) |
| `in_words` | text |  | In Words |
| `reconcile_on_advance_payment_date` | tinyint |  | Reconcile on Advance Payment Date |
| `is_opening` | varchar | 140 | Is Opening (`No`, `Yes`) |
| `apply_tds` | tinyint |  | Consider for Tax Withholding |
| `tax_withholding_group` | varchar | 140 | Tax Withholding Group |
| `ignore_tax_withholding_threshold` | tinyint |  | Ignore Tax Withholding Threshold |
| `override_tax_withholding_entries` | tinyint |  | Edit Tax Withholding Entries |
| `payment_term_discounts_calculated` | tinyint |  | Payment Term Discounts Calculated |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `mode_of_payment` | [`tabMode of Payment`](#tabmode-of-payment) | matches name |
| `party_type` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |
| `contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | matches name |
| `paid_from` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `paid_from_account_currency` | [`tabCurrency`](#tabcurrency) | matches name |
| `paid_to` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `paid_to_account_currency` | [`tabCurrency`](#tabcurrency) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `letter_head` | [`tabLetter Head`](18-adres-iletisim.md#tabletter-head) | matches name |
| `payment_order` | [`tabPayment Order`](#tabpayment-order) | matches name |
| `auto_repeat` | [`tabAuto Repeat`](19-sistem.md#tabauto-repeat) | matches name |
| `amended_from` | [`tabPayment Entry`](#tabpayment-entry) | matches name |
| `bank_account` | [`tabBank Account`](#tabbank-account) | matches name |
| `party_bank_account` | [`tabBank Account`](#tabbank-account) | matches name |
| `tax_withholding_category` | [`tabTax Withholding Category`](02-fatura-vergi.md#tabtax-withholding-category) | matches name |
| `purchase_taxes_and_charges_template` | [`tabPurchase Taxes and Charges Template`](02-fatura-vergi.md#tabpurchase-taxes-and-charges-template) | matches name |
| `sales_taxes_and_charges_template` | [`tabSales Taxes and Charges Template`](02-fatura-vergi.md#tabsales-taxes-and-charges-template) | matches name |
| `tax_withholding_group` | [`tabTax Withholding Group`](02-fatura-vergi.md#tabtax-withholding-group) | matches name |
| `name` | [`tabPayment Entry Reference`](#tabpayment-entry-reference) | matches parent, parentfield = 'references' |
| `name` | [`tabPayment Entry Deduction`](#tabpayment-entry-deduction) | matches parent, parentfield = 'deductions' |
| `name` | [`tabAdvance Taxes and Charges`](02-fatura-vergi.md#tabadvance-taxes-and-charges) | matches parent, parentfield = 'taxes' |
| `name` | [`tabTax Withholding Entry`](02-fatura-vergi.md#tabtax-withholding-entry) | matches parent, parentfield = 'tax_withholding_entries' |

## tabPayment Entry Reference

Documents settled by a payment entry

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
| `reference_doctype` | varchar | 140 | Type |
| `reference_name` | varchar | 140 | Name; document type is in `reference_doctype` |
| `due_date` | date |  | Due Date |
| `bill_no` | varchar | 140 | Supplier Invoice No |
| `total_amount` | decimal | 21,9 | Grand Total |
| `outstanding_amount` | decimal | 21,9 | Outstanding |
| `allocated_amount` | decimal | 21,9 | Allocated |
| `exchange_rate` | decimal | 21,9 | Exchange Rate |
| `payment_term` | varchar | 140 | Payment Term |
| `exchange_gain_loss` | decimal | 21,9 | Exchange Gain/Loss |
| `account` | varchar | 140 | Account |
| `account_type` | varchar | 140 | Account Type |
| `payment_type` | varchar | 140 | Payment Type |
| `payment_request` | varchar | 140 | Payment Request |
| `payment_term_outstanding` | decimal | 21,9 | Payment Term Outstanding |
| `reconcile_effect_on` | date |  | Reconcile Effect On |
| `advance_voucher_type` | varchar | 140 | Advance Voucher Type |
| `advance_voucher_no` | varchar | 140 | Advance Voucher No; document type is in `advance_voucher_type` |
| `payment_term_discount` | decimal | 21,9 | Payment Term Discount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabPayment Entry`](#tabpayment-entry) | matches name, parenttype = 'Payment Entry' |
| `reference_doctype` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |
| `payment_term` | [`tabPayment Term`](#tabpayment-term) | matches name |
| `account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `payment_request` | [`tabPayment Request`](#tabpayment-request) | matches name |
| `advance_voucher_type` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |

## tabPayment Entry Deduction

Deductions and differences on a payment entry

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
| `cost_center` | varchar | 140 | Cost Center |
| `amount` | decimal | 21,9 | Amount (Company Currency) |
| `description` | text |  | Description |
| `is_exchange_gain_loss` | tinyint |  | Is Exchange Gain / Loss? |
| `dunning` | varchar | 140 | Dunning |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabPayment Entry`](#tabpayment-entry) | matches name, parenttype = 'Payment Entry' |
| `account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `dunning` | [`tabDunning`](02-fatura-vergi.md#tabdunning) | matches name |

## tabPayment Request

Payment Request

> `name` comes from a naming series, for example `ACC-PRQ-.YYYY.-`

> Fields not in version 15: `failed_reason`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `payment_request_type` | varchar | 140 | Payment Request Type (`Outward`, `Inward`) |
| `transaction_date` | date |  | Transaction Date |
| `naming_series` | varchar | 140 | Series |
| `mode_of_payment` | varchar | 140 | Mode of payment |
| `party_type` | varchar | 140 | Party Type |
| `party` | varchar | 140 | Party; document type is in `party_type` |
| `reference_doctype` | varchar | 140 | Reference Doctype |
| `reference_name` | varchar | 140 | Reference Name; document type is in `reference_doctype` |
| `grand_total` | decimal | 21,9 | Amount |
| `is_a_subscription` | tinyint |  | Is a Subscription |
| `currency` | varchar | 140 | Transaction Currency |
| `bank_account` | varchar | 140 | Bank Account |
| `bank` | varchar | 140 | Bank |
| `bank_account_no` | varchar | 140 | Bank Account No |
| `account` | varchar | 140 | Account |
| `iban` | varchar | 140 | IBAN |
| `branch_code` | varchar | 140 | Branch Code |
| `swift_number` | varchar | 140 | SWIFT number |
| `cost_center` | varchar | 140 | Cost Center |
| `project` | varchar | 140 | Project |
| `print_format` | varchar | 140 | Print Format |
| `email_to` | varchar | 140 | To |
| `subject` | varchar | 140 | Subject |
| `payment_gateway_account` | varchar | 140 | Payment Gateway Account |
| `status` | varchar | 140 | Status (`Draft`, `Requested`, `Initiated`, `Partially Paid`, `Payment Ordered`, `Paid`, `Failed`, `Cancelled`) |
| `make_sales_invoice` | tinyint |  | Make Sales Invoice |
| `message` | text |  | Message |
| `mute_email` | tinyint |  | Mute Email |
| `payment_url` | varchar | 500 | Payment URL |
| `payment_gateway` | varchar | 140 | Payment Gateway |
| `payment_account` | varchar | 140 | Payment Account |
| `payment_channel` | varchar | 140 | Payment Channel (`Email`, `Phone`, `Other`) |
| `payment_order` | varchar | 140 | Payment Order |
| `amended_from` | varchar | 140 | Amended From |
| `failed_reason` | varchar | 140 | Reason for Failure |
| `outstanding_amount` | decimal | 21,9 | Outstanding Amount |
| `company` | varchar | 140 | Company |
| `party_account_currency` | varchar | 140 | Party Account Currency |
| `party_name` | varchar | 140 | Party Name |
| `phone_number` | varchar | 140 | Phone Number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `mode_of_payment` | [`tabMode of Payment`](#tabmode-of-payment) | matches name |
| `party_type` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |
| `reference_doctype` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |
| `currency` | [`tabCurrency`](#tabcurrency) | matches name |
| `bank_account` | [`tabBank Account`](#tabbank-account) | matches name |
| `bank` | [`tabBank`](#tabbank) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `payment_gateway_account` | [`tabPayment Gateway Account`](#tabpayment-gateway-account) | matches name |
| `payment_order` | [`tabPayment Order`](#tabpayment-order) | matches name |
| `amended_from` | [`tabPayment Request`](#tabpayment-request) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `party_account_currency` | [`tabCurrency`](#tabcurrency) | matches name |
| `name` | [`tabSubscription Plan Detail`](02-fatura-vergi.md#tabsubscription-plan-detail) | matches parent, parentfield = 'subscription_plans' |
| `name` | [`tabPayment Reference`](#tabpayment-reference) | matches parent, parentfield = 'payment_reference' |

## tabPayment Reference

Payment schedule lines of a payment request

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
| `payment_term` | varchar | 140 | Payment Term |
| `description` | text |  | Description |
| `due_date` | date |  | Due Date |
| `amount` | decimal | 21,9 | Amount |
| `currency` | varchar | 140 | Currency |
| `payment_schedule` | varchar | 140 | Payment Schedule |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabPayment Request`](#tabpayment-request) | matches name, parenttype = 'Payment Request' |
| `payment_term` | [`tabPayment Term`](#tabpayment-term) | matches name |
| `currency` | [`tabCurrency`](#tabcurrency) | matches name |
| `payment_schedule` | [`tabPayment Schedule`](#tabpayment-schedule) | matches name |

## tabPayment Order

Payment order sent to the bank

> `name` comes from a naming series, for example `PMO-`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `naming_series` | varchar | 140 | Series |
| `company` | varchar | 140 | Company |
| `party` | varchar | 140 | Supplier |
| `posting_date` | date |  | Posting Date |
| `amended_from` | varchar | 140 | Amended From |
| `payment_order_type` | varchar | 140 | Payment Order Type (`Payment Request`, `Payment Entry`) |
| `company_bank_account` | varchar | 140 | Company Bank Account |
| `company_bank` | varchar | 140 | Bank |
| `account` | varchar | 140 | Account |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `party` | [`tabSupplier`](08-satinalma.md#tabsupplier) | matches name |
| `amended_from` | [`tabPayment Order`](#tabpayment-order) | matches name |
| `company_bank_account` | [`tabBank Account`](#tabbank-account) | matches name |
| `company_bank` | [`tabBank`](#tabbank) | matches name |
| `name` | [`tabPayment Order Reference`](#tabpayment-order-reference) | matches parent, parentfield = 'references' |

## tabPayment Order Reference

Documents in a payment order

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
| `reference_doctype` | varchar | 140 | Type |
| `reference_name` | varchar | 140 | Name; document type is in `reference_doctype` |
| `amount` | decimal | 21,9 | Amount |
| `supplier` | varchar | 140 | Supplier |
| `payment_request` | varchar | 140 | Payment Request |
| `mode_of_payment` | varchar | 140 | Mode of payment |
| `bank_account` | varchar | 140 | Bank Account |
| `account` | varchar | 140 | Account |
| `payment_reference` | varchar | 140 | Payment Reference |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabPayment Order`](#tabpayment-order) | matches name, parenttype = 'Payment Order' |
| `reference_doctype` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |
| `supplier` | [`tabSupplier`](08-satinalma.md#tabsupplier) | matches name |
| `payment_request` | [`tabPayment Request`](#tabpayment-request) | matches name |
| `mode_of_payment` | [`tabMode of Payment`](#tabmode-of-payment) | matches name |
| `bank_account` | [`tabBank Account`](#tabbank-account) | matches name |
| `account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |

## tabPayment Schedule

Payment schedule of a document (instalments and due dates)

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
| `payment_term` | varchar | 140 | Payment Term |
| `description` | text |  | Description |
| `due_date` | date |  | Due Date |
| `invoice_portion` | decimal | 21,9 | Invoice Portion |
| `payment_amount` | decimal | 21,9 | Payment Amount |
| `mode_of_payment` | varchar | 140 | Mode of payment |
| `paid_amount` | decimal | 21,9 | Paid Amount |
| `discounted_amount` | decimal | 21,9 | Discounted Amount |
| `outstanding` | decimal | 21,9 | Outstanding |
| `discount_date` | date |  | Discount Date |
| `discount_type` | varchar | 140 | Discount Type (`Percentage`, `Amount`) |
| `discount` | decimal | 21,9 | Discount |
| `base_payment_amount` | decimal | 21,9 | Payment Amount (Company Currency) |
| `base_outstanding` | decimal | 21,9 | Outstanding (Company Currency) |
| `base_paid_amount` | decimal | 21,9 | Paid Amount (Company Currency) |
| `due_date_based_on` | varchar | 140 | Due Date Based On (`Day(s) after invoice date`, `Day(s) after the end of the invoice month`, `Month(s) after the end of the invoice month`) |
| `credit_days` | int |  | Credit Days |
| `credit_months` | int |  | Credit Months |
| `discount_validity_based_on` | varchar | 140 | Discount Validity Based On (`Day(s) after invoice date`, `Day(s) after the end of the invoice month`, `Month(s) after the end of the invoice month`) |
| `discount_validity` | int |  | Discount Validity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabPOS Invoice`](04-perakende.md#tabpos-invoice) | matches name, parenttype = 'POS Invoice' |
| `parent` | [`tabPurchase Invoice`](02-fatura-vergi.md#tabpurchase-invoice) | matches name, parenttype = 'Purchase Invoice' |
| `parent` | [`tabSales Invoice`](02-fatura-vergi.md#tabsales-invoice) | matches name, parenttype = 'Sales Invoice' |
| `parent` | [`tabPurchase Order`](08-satinalma.md#tabpurchase-order) | matches name, parenttype = 'Purchase Order' |
| `parent` | [`tabQuotation`](06-satis.md#tabquotation) | matches name, parenttype = 'Quotation' |
| `parent` | [`tabSales Order`](06-satis.md#tabsales-order) | matches name, parenttype = 'Sales Order' |
| `payment_term` | [`tabPayment Term`](#tabpayment-term) | matches name |
| `mode_of_payment` | [`tabMode of Payment`](#tabmode-of-payment) | matches name |

## tabPayment Term

Payment terms

> `name` is taken from the `payment_term_name` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `payment_term_name` | varchar | 140 | Payment Term Name |
| `invoice_portion` | decimal | 21,9 | Invoice Portion (%) |
| `mode_of_payment` | varchar | 140 | Mode of payment |
| `due_date_based_on` | varchar | 140 | Due Date Based On (`Day(s) after invoice date`, `Day(s) after the end of the invoice month`, `Month(s) after the end of the invoice month`) |
| `credit_days` | int |  | Credit Days |
| `credit_months` | int |  | Credit Months |
| `description` | text |  | Description |
| `discount_type` | varchar | 140 | Discount Type (`Percentage`, `Amount`) |
| `discount` | decimal | 21,9 | Discount |
| `discount_validity_based_on` | varchar | 140 | Discount Validity Based On (`Day(s) after invoice date`, `Day(s) after the end of the invoice month`, `Month(s) after the end of the invoice month`) |
| `discount_validity` | int |  | Discount Validity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `mode_of_payment` | [`tabMode of Payment`](#tabmode-of-payment) | matches name |

## tabPayment Terms Template

Payment terms templates

> `name` is taken from the `template_name` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `template_name` | varchar | 140 | Template Name |
| `allocate_payment_based_on_payment_terms` | tinyint |  | Allocate Payment Based On Payment Terms |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `name` | [`tabPayment Terms Template Detail`](#tabpayment-terms-template-detail) | matches parent, parentfield = 'terms' |

## tabPayment Terms Template Detail

Lines of a payment terms template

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
| `payment_term` | varchar | 140 | Payment Term |
| `description` | text |  | Description |
| `invoice_portion` | decimal | 21,9 | Invoice Portion (%) |
| `due_date_based_on` | varchar | 140 | Due Date Based On (`Day(s) after invoice date`, `Day(s) after the end of the invoice month`, `Month(s) after the end of the invoice month`) |
| `credit_days` | int |  | Credit Days |
| `credit_months` | int |  | Credit Months |
| `mode_of_payment` | varchar | 140 | Mode of payment |
| `discount_type` | varchar | 140 | Discount Type (`Percentage`, `Amount`) |
| `discount` | decimal | 21,9 | Discount |
| `discount_validity_based_on` | varchar | 140 | Discount Validity Based On (`Day(s) after invoice date`, `Day(s) after the end of the invoice month`, `Month(s) after the end of the invoice month`) |
| `discount_validity` | int |  | Discount Validity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabPayment Terms Template`](#tabpayment-terms-template) | matches name, parenttype = 'Payment Terms Template' |
| `payment_term` | [`tabPayment Term`](#tabpayment-term) | matches name |
| `mode_of_payment` | [`tabMode of Payment`](#tabmode-of-payment) | matches name |

## tabMode of Payment

Modes of payment

> `name` is taken from the `mode_of_payment` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `mode_of_payment` | varchar | 140 | Mode of payment |
| `type` | varchar | 140 | Type (`Cash`, `Bank`, `General`, `Phone`) |
| `enabled` | tinyint |  | Enabled |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `name` | [`tabMode of Payment Account`](#tabmode-of-payment-account) | matches parent, parentfield = 'accounts' |

## tabMode of Payment Account

Accounts of a mode of payment by company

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
| `default_account` | varchar | 140 | Default Account |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabMode of Payment`](#tabmode-of-payment) | matches name, parenttype = 'Mode of Payment' |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `default_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |

## tabUnreconcile Payment

Undoing of a payment reconciliation

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `amended_from` | varchar | 140 | Amended From |
| `company` | varchar | 140 | Company |
| `voucher_type` | varchar | 140 | Voucher Type |
| `voucher_no` | varchar | 140 | Voucher No; document type is in `voucher_type` |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `amended_from` | [`tabUnreconcile Payment`](#tabunreconcile-payment) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `voucher_type` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |
| `name` | [`tabUnreconcile Payment Entries`](#tabunreconcile-payment-entries) | matches parent, parentfield = 'allocations' |

## tabUnreconcile Payment Entries

Documents being unreconciled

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
| `reference_name` | varchar | 140 | Reference Name; document type is in `reference_doctype` |
| `allocated_amount` | decimal | 21,9 | Allocated Amount |
| `unlinked` | tinyint |  | Unlinked |
| `reference_doctype` | varchar | 140 | Reference Type |
| `account` | varchar | 140 | Account |
| `party_type` | varchar | 140 | Party Type |
| `party` | varchar | 140 | Party |
| `account_currency` | varchar | 140 | Account Currency |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabUnreconcile Payment`](#tabunreconcile-payment) | matches name, parenttype = 'Unreconcile Payment' |
| `reference_doctype` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |
| `account_currency` | [`tabCurrency`](#tabcurrency) | matches name |

## tabProcess Payment Reconciliation

Background reconciliation of payments with invoices

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `status` | varchar | 140 | Status (`Queued`, `Running`, `Paused`, `Completed`, `Partially Reconciled`, `Failed`, `Cancelled`) |
| `company` | varchar | 140 | Company |
| `party_type` | varchar | 140 | Party Type |
| `party` | varchar | 140 | Party; document type is in `party_type` |
| `receivable_payable_account` | varchar | 140 | Receivable/Payable Account |
| `from_invoice_date` | date |  | From Invoice Date |
| `to_invoice_date` | date |  | To Invoice Date |
| `from_payment_date` | date |  | From Payment Date |
| `to_payment_date` | date |  | To Payment Date |
| `cost_center` | varchar | 140 | Cost Center |
| `bank_cash_account` | varchar | 140 | Bank/Cash Account |
| `error_log` | longtext |  | Error Log |
| `amended_from` | varchar | 140 | Amended From |
| `default_advance_account` | varchar | 140 | Default Advance Account |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `party_type` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |
| `receivable_payable_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `bank_cash_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `amended_from` | [`tabProcess Payment Reconciliation`](#tabprocess-payment-reconciliation) | matches name |
| `default_advance_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |

## tabProcess Payment Reconciliation Log

Log of a payment reconciliation run

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `reconciled` | tinyint |  | Reconciled |
| `total_allocations` | int |  | Total Allocations |
| `allocated` | tinyint |  | Allocated |
| `reconciled_entries` | int |  | Reconciled Entries |
| `error_log` | longtext |  | Reconciliation Error Log |
| `process_pr` | varchar | 140 | Parent Document |
| `status` | varchar | 140 | Status (`Running`, `Paused`, `Reconciled`, `Partially Reconciled`, `Failed`, `Cancelled`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `process_pr` | [`tabProcess Payment Reconciliation`](#tabprocess-payment-reconciliation) | matches name |
| `name` | [`tabProcess Payment Reconciliation Log Allocations`](#tabprocess-payment-reconciliation-log-allocations) | matches parent, parentfield = 'allocations' |

## tabProcess Payment Reconciliation Log Allocations

Amounts allocated in a reconciliation run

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
| `reference_type` | varchar | 140 | Reference Type |
| `reference_name` | varchar | 140 | Reference Name; document type is in `reference_type` |
| `reference_row` | varchar | 140 | Reference Row |
| `invoice_type` | varchar | 140 | Invoice Type |
| `invoice_number` | varchar | 140 | Invoice Number; document type is in `invoice_type` |
| `allocated_amount` | decimal | 21,9 | Allocated Amount |
| `unreconciled_amount` | decimal | 21,9 | Unreconciled Amount |
| `amount` | decimal | 21,9 | Amount |
| `is_advance` | varchar | 140 | Is Advance |
| `difference_amount` | decimal | 21,9 | Difference Amount |
| `difference_account` | varchar | 140 | Difference Account |
| `exchange_rate` | decimal | 21,9 | Exchange Rate |
| `currency` | varchar | 140 | Currency |
| `reconciled` | tinyint |  | Reconciled |
| `gain_loss_posting_date` | date |  | Difference Posting Date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabProcess Payment Reconciliation Log`](#tabprocess-payment-reconciliation-log) | matches name, parenttype = 'Process Payment Reconciliation Log' |
| `reference_type` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |
| `invoice_type` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |
| `difference_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `currency` | [`tabCurrency`](#tabcurrency) | matches name |

## tabBank

Banks

> `name` is taken from the `bank_name` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `bank_name` | varchar | 140 | Bank Name |
| `swift_number` | varchar | 140 | SWIFT number |
| `website` | varchar | 140 | Website |
| `plaid_access_token` | text |  | Plaid Access Token |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `name` | [`tabBank Transaction Mapping`](#tabbank-transaction-mapping) | matches parent, parentfield = 'bank_transaction_mapping' |

## tabBank Account

Bank accounts of the company and parties

> Fields not in version 15: `statement_password`, `is_credit_card`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `account_name` | varchar | 140 | Account Name |
| `account` | varchar | 140 | Company Account |
| `bank` | varchar | 140 | Bank |
| `account_type` | varchar | 140 | Account Type |
| `account_subtype` | varchar | 140 | Account Subtype |
| `is_default` | tinyint |  | Is Default Account |
| `is_company_account` | tinyint |  | Is Company Account |
| `company` | varchar | 140 | Company |
| `party_type` | varchar | 140 | Party Type |
| `party` | varchar | 140 | Party; document type is in `party_type` |
| `iban` | varchar | 34 | IBAN |
| `bank_account_no` | varchar | 30 | Bank Account No |
| `statement_password` | text |  | Statement PDF Password |
| `integration_id` | varchar | 140 | Integration ID |
| `last_integration_date` | date |  | Last Integration Date |
| `mask` | varchar | 140 | Mask |
| `branch_code` | varchar | 140 | Branch Code |
| `disabled` | tinyint |  | Disabled |
| `is_credit_card` | tinyint |  | Is Credit Card |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `bank` | [`tabBank`](#tabbank) | matches name |
| `account_type` | [`tabBank Account Type`](#tabbank-account-type) | matches name |
| `account_subtype` | [`tabBank Account Subtype`](#tabbank-account-subtype) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `party_type` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |

## tabBank Account Type

Bank account types

> `name` is taken from the `account_type` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `account_type` | varchar | 140 | Account Type |

## tabBank Account Subtype

Bank account subtypes

> `name` is taken from the `account_subtype` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `account_subtype` | varchar | 140 | Account Subtype |

## tabBank Account Balance

Daily balances of bank accounts

> Not in version 15, new in version 16.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `bank_account` | varchar | 140 | Bank Account |
| `date` | date |  | Date |
| `balance` | decimal | 21,9 | Balance |
| `company` | varchar | 140 | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `bank_account` | [`tabBank Account`](#tabbank-account) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |

## tabBank Transaction

Bank statement transactions

> `name` comes from a naming series, for example `ACC-BTN-.YYYY.-`

> Fields not in version 15: `is_rule_evaluated`, `matched_transaction_rule`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `naming_series` | varchar | 140 | Series |
| `date` | date |  | Date |
| `status` | varchar | 140 | Status (`Pending`, `Settled`, `Unreconciled`, `Reconciled`, `Cancelled`) |
| `bank_account` | varchar | 140 | Bank Account |
| `company` | varchar | 140 | Company |
| `currency` | varchar | 140 | Currency |
| `description` | text |  | Description |
| `reference_number` | text |  | Reference Number |
| `transaction_id` | varchar | 140 | Transaction ID |
| `allocated_amount` | decimal | 21,9 | Allocated Amount |
| `amended_from` | varchar | 140 | Amended From |
| `unallocated_amount` | decimal | 21,9 | Unallocated Amount |
| `party_type` | varchar | 140 | Party Type |
| `party` | varchar | 140 | Party; document type is in `party_type` |
| `deposit` | decimal | 21,9 | Deposit |
| `withdrawal` | decimal | 21,9 | Withdrawal |
| `transaction_type` | varchar | 50 | Transaction Type |
| `bank_party_name` | varchar | 140 | Party Name/Account Holder (Bank Statement) |
| `bank_party_iban` | varchar | 140 | Party IBAN (Bank Statement) |
| `bank_party_account_number` | varchar | 140 | Party Account No. (Bank Statement) |
| `included_fee` | decimal | 21,9 | Included Fee |
| `excluded_fee` | decimal | 21,9 | Excluded Fee |
| `is_rule_evaluated` | tinyint |  | Is Rule Evaluated |
| `matched_transaction_rule` | varchar | 140 | Matched Transaction Rule |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `bank_account` | [`tabBank Account`](#tabbank-account) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `currency` | [`tabCurrency`](#tabcurrency) | matches name |
| `amended_from` | [`tabBank Transaction`](#tabbank-transaction) | matches name |
| `party_type` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |
| `matched_transaction_rule` | [`tabBank Transaction Rule`](#tabbank-transaction-rule) | matches name |
| `name` | [`tabBank Transaction Payments`](#tabbank-transaction-payments) | matches parent, parentfield = 'payment_entries' |

## tabBank Transaction Payments

Vouchers matched with a bank transaction

> Child table; it is linked to its parent document by the `parent` field.

> Fields not in version 15: `reconciliation_type`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `parent` | varchar | 140 | Name of the parent record |
| `parenttype` | varchar | 140 | Document type of the parent record |
| `parentfield` | varchar | 140 | Name of the child table field on the parent |
| `idx` | int |  | Line number |
| `payment_document` | varchar | 140 | Payment Document |
| `payment_entry` | varchar | 140 | Payment Entry; document type is in `payment_document` |
| `allocated_amount` | decimal | 21,9 | Allocated Amount |
| `clearance_date` | date |  | Clearance Date |
| `reconciliation_type` | varchar | 140 | Reconciliation Type (`Matched`, `Voucher Created`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabBank Transaction`](#tabbank-transaction) | matches name, parenttype = 'Bank Transaction' |
| `payment_document` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |

## tabBank Transaction Mapping

Mapping of bank file columns to fields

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
| `bank_transaction_field` | varchar | 140 | Field in Bank Transaction |
| `file_field` | varchar | 140 | Column in Bank File |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabBank`](#tabbank) | matches name, parenttype = 'Bank' |

## tabBank Transaction Rule

Rules that classify bank transactions

> `name` is taken from the `rule_name` field.

> Not in version 15, new in version 16.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `rule_name` | varchar | 140 | Rule Name |
| `transaction_type` | varchar | 140 | Transaction Type (`Any`, `Withdrawal`, `Deposit`) |
| `min_amount` | decimal | 21,9 | Min Amount |
| `max_amount` | decimal | 21,9 | Max Amount |
| `rule_description` | text |  | Rule Description |
| `classify_as` | varchar | 140 | Classify As (`Bank Entry`, `Payment Entry`, `Transfer`) |
| `account` | varchar | 140 | Account |
| `party_type` | varchar | 140 | Party Type |
| `party` | varchar | 140 | Party; document type is in `party_type` |
| `priority` | int |  | Priority |
| `company` | varchar | 140 | Company |
| `bank_entry_type` | varchar | 140 | Bank Entry Type (`Single Account`, `Multiple Accounts`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `party_type` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `name` | [`tabBank Transaction Rule Description Conditions`](#tabbank-transaction-rule-description-conditions) | matches parent, parentfield = 'description_rules' |
| `name` | [`tabBank Transaction Rule Accounts`](#tabbank-transaction-rule-accounts) | matches parent, parentfield = 'accounts' |

## tabBank Transaction Rule Accounts

Account lines of a bank transaction rule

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
| `account` | varchar | 140 | Account |
| `party_type` | varchar | 140 | Party Type |
| `party` | varchar | 140 | Party; document type is in `party_type` |
| `debit` | varchar | 140 | Debit |
| `credit` | varchar | 140 | Credit |
| `user_remark` | text |  | User Remark |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabBank Transaction Rule`](#tabbank-transaction-rule) | matches name, parenttype = 'Bank Transaction Rule' |
| `account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `party_type` | [`tabParty Type`](#tabparty-type) | matches name |

## tabBank Transaction Rule Description Conditions

Description conditions of a rule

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
| `check` | varchar | 140 | Check (`Contains`, `Starts With`, `Ends With`, `Regex`) |
| `value` | text |  | Value |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabBank Transaction Rule`](#tabbank-transaction-rule) | matches name, parenttype = 'Bank Transaction Rule' |

## tabBank Statement Import

Bank statement import

> Fields not in version 15: `use_csv_sniffer`, `import_mt940_fromat`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `company` | varchar | 140 | Company |
| `bank_account` | varchar | 140 | Bank Account |
| `bank` | varchar | 140 | Bank |
| `import_file` | text |  | Import File |
| `template_options` | longtext |  | Template Options |
| `status` | varchar | 140 | Status (`Pending`, `Success`, `Partial Success`, `Error`) |
| `template_warnings` | longtext |  | Template Warnings |
| `show_failed_logs` | tinyint |  | Show Failed Logs |
| `google_sheets_url` | varchar | 140 | Import from Google Sheets |
| `reference_doctype` | varchar | 140 | Document Type |
| `import_type` | varchar | 140 | Import Type (`Insert New Records`, `Update Existing Records`) |
| `submit_after_import` | tinyint |  | Submit After Import |
| `mute_emails` | tinyint |  | Don't Send Emails |
| `custom_delimiters` | tinyint |  | Custom delimiters |
| `delimiter_options` | varchar | 140 | Delimiter options |
| `use_csv_sniffer` | tinyint |  | Use CSV Sniffer |
| `import_mt940_fromat` | tinyint |  | Import as MT940 format |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `bank_account` | [`tabBank Account`](#tabbank-account) | matches name |
| `bank` | [`tabBank`](#tabbank) | matches name |
| `reference_doctype` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |

## tabBank Statement Import Log

Bank statement import log

> `name` is random and has no meaning.

> Not in version 15, new in version 16.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `bank_account` | varchar | 140 | Bank Account |
| `number_of_transactions` | int |  | Number of Transactions |
| `closing_balance` | decimal | 21,9 | Closing Balance |
| `start_date` | date |  | Start Date |
| `end_date` | date |  | End Date |
| `file` | text |  | File |
| `detected_date_format` | varchar | 140 | Detected Date Format |
| `detected_amount_format` | varchar | 140 | Detected Amount Format (`Separate columns for withdrawal and deposit`, `Amount column has "CR"/"DR" values`, `Amount column has positive/negative values`, `Transaction type column has "CR"/"DR" values`, `Transaction type column has "Deposit"/"Withdrawal" values`, `Transaction type column has "C"/"D" values`) |
| `detected_header_index` | int |  | Detected Header Index |
| `detected_transaction_starting_index` | int |  | Detected Transaction Starting Index |
| `detected_transaction_ending_index` | int |  | Detected Transaction Ending Index |
| `pdf_tables` | longtext |  | PDF Tables |
| `status` | varchar | 140 | Status (`Not Started`, `Completed`) |
| `currency` | varchar | 140 | Currency |
| `total_debits` | decimal | 21,9 | Total Debits |
| `total_credits` | decimal | 21,9 | Total Credits |
| `total_debit_transactions` | int |  | Total Debit Transactions |
| `total_credit_transactions` | int |  | Total Credit Transactions |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `bank_account` | [`tabBank Account`](#tabbank-account) | matches name |
| `currency` | [`tabCurrency`](#tabcurrency) | matches name |
| `name` | [`tabBank Statement Import Log Column Map`](#tabbank-statement-import-log-column-map) | matches parent, parentfield = 'column_mapping' |

## tabBank Statement Import Log Column Map

Column mapping of an imported statement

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
| `header_text` | varchar | 140 | Header Text |
| `maps_to` | varchar | 140 | Maps To (`Do not import`, `Date`, `Withdrawal`, `Deposit`, `Amount`, `Description`, `Reference`, `Transaction Type`, `Debit/Credit`, `Balance`, `Included Fee`, `Excluded Fee`, `Party Name/Account Holder`, `Party Account No.`, `Party IBAN`) |
| `index` | int |  | Index |
| `variable` | varchar | 140 | Variable |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabBank Statement Import Log`](#tabbank-statement-import-log) | matches name, parenttype = 'Bank Statement Import Log' |

## tabBank Clearance Detail

Vouchers given a bank clearance date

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
| `payment_document` | varchar | 140 | Payment Document |
| `payment_entry` | varchar | 140 | Payment Entry; document type is in `payment_document` |
| `against_account` | varchar | 140 | Against Account |
| `amount` | varchar | 140 | Amount |
| `posting_date` | date |  | Posting Date |
| `cheque_number` | varchar | 140 | Cheque Number |
| `cheque_date` | date |  | Cheque Date |
| `clearance_date` | date |  | Clearance Date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `payment_document` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |

## tabBank Guarantee

Bank guarantees

> `name` comes from a naming series, for example `ACC-BG-.YYYY.-.#####`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `bg_type` | varchar | 140 | Bank Guarantee Type (`Receiving`, `Providing`) |
| `reference_doctype` | varchar | 140 | Reference Document Type |
| `reference_docname` | varchar | 140 | Reference Document Name; document type is in `reference_doctype` |
| `customer` | varchar | 140 | Customer |
| `supplier` | varchar | 140 | Supplier |
| `project` | varchar | 140 | Project |
| `amount` | decimal | 21,9 | Amount |
| `start_date` | date |  | Start Date |
| `validity` | int |  | Validity in Days |
| `end_date` | date |  | End Date |
| `bank` | varchar | 140 | Bank |
| `bank_account` | varchar | 140 | Bank Account |
| `account` | varchar | 140 | Account |
| `bank_account_no` | varchar | 140 | Bank Account No |
| `iban` | varchar | 140 | IBAN |
| `branch_code` | varchar | 140 | Branch Code |
| `swift_number` | varchar | 140 | SWIFT number |
| `more_information` | longtext |  | Clauses and Conditions |
| `bank_guarantee_number` | varchar | 140 | Bank Guarantee Number |
| `name_of_beneficiary` | varchar | 140 | Name of Beneficiary |
| `margin_money` | decimal | 21,9 | Margin Money |
| `charges` | decimal | 21,9 | Charges Incurred |
| `fixed_deposit_number` | varchar | 140 | Fixed Deposit Number |
| `amended_from` | varchar | 140 | Amended From |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `reference_doctype` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | matches name |
| `supplier` | [`tabSupplier`](08-satinalma.md#tabsupplier) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `bank` | [`tabBank`](#tabbank) | matches name |
| `bank_account` | [`tabBank Account`](#tabbank-account) | matches name |
| `account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `amended_from` | [`tabBank Guarantee`](#tabbank-guarantee) | matches name |

## tabCheque Print Template

Cheque print templates

> `name` is taken from the `bank_name` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `has_print_format` | tinyint |  | Has Print Format |
| `print_format_creation` | datetime | 6 | Print Format Creation |
| `bank_name` | varchar | 140 | Bank Name |
| `cheque_size` | varchar | 140 | Cheque Size (`Regular`, `A4`) |
| `starting_position_from_top_edge` | decimal | 21,9 | Starting position from top edge |
| `cheque_width` | decimal | 21,9 | Cheque Width |
| `cheque_height` | decimal | 21,9 | Cheque Height |
| `scanned_cheque` | text |  | Scanned Cheque |
| `is_account_payable` | tinyint |  | Is Account Payable |
| `acc_pay_dist_from_top_edge` | decimal | 21,9 | Distance from top edge |
| `acc_pay_dist_from_left_edge` | decimal | 21,9 | Distance from left edge |
| `message_to_show` | varchar | 140 | Message to show |
| `date_dist_from_top_edge` | decimal | 21,9 | Distance from top edge |
| `date_dist_from_left_edge` | decimal | 21,9 | Starting location from left edge |
| `payer_name_from_top_edge` | decimal | 21,9 | Distance from top edge |
| `payer_name_from_left_edge` | decimal | 21,9 | Starting location from left edge |
| `amt_in_words_from_top_edge` | decimal | 21,9 | Distance from top edge |
| `amt_in_words_from_left_edge` | decimal | 21,9 | Starting location from left edge |
| `amt_in_word_width` | decimal | 21,9 | Width of amount in word |
| `amt_in_words_line_spacing` | decimal | 21,9 | Line spacing for amount in words |
| `amt_in_figures_from_top_edge` | decimal | 21,9 | Distance from top edge |
| `amt_in_figures_from_left_edge` | decimal | 21,9 | Starting location from left edge |
| `acc_no_dist_from_top_edge` | decimal | 21,9 | Distance from top edge |
| `acc_no_dist_from_left_edge` | decimal | 21,9 | Starting location from left edge |
| `signatory_from_top_edge` | decimal | 21,9 | Distance from top edge |
| `signatory_from_left_edge` | decimal | 21,9 | Starting location from left edge |

## tabParty Link

Link between the customer and supplier record of the same party

> `name` comes from a naming series, for example `ACC-PT-LNK-.###.`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `primary_role` | varchar | 140 | Primary Role |
| `secondary_role` | varchar | 140 | Secondary Role |
| `primary_party` | varchar | 140 | Primary Party; document type is in `primary_role` |
| `secondary_party` | varchar | 140 | Secondary Party; document type is in `secondary_role` |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `primary_role` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |
| `secondary_role` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |

## tabParty Account

Accounting accounts of a party by company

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
| `account` | varchar | 140 | Default Account |
| `advance_account` | varchar | 140 | Advance Account |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabSupplier`](08-satinalma.md#tabsupplier) | matches name, parenttype = 'Supplier' |
| `parent` | [`tabCustomer`](06-satis.md#tabcustomer) | matches name, parenttype = 'Customer' |
| `parent` | [`tabCustomer Group`](06-satis.md#tabcustomer-group) | matches name, parenttype = 'Customer Group' |
| `parent` | [`tabSupplier Group`](08-satinalma.md#tabsupplier-group) | matches name, parenttype = 'Supplier Group' |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `advance_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |

## tabParty Type

Party types

> `name` is taken from the `party_type` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `party_type` | varchar | 140 | Party Type |
| `account_type` | varchar | 140 | Account Type (`Payable`, `Receivable`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `party_type` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |

## tabCurrency Exchange

Exchange rates

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `date` | date |  | Date |
| `from_currency` | varchar | 140 | From Currency |
| `to_currency` | varchar | 140 | To Currency |
| `exchange_rate` | decimal | 21,9 | Exchange Rate |
| `for_buying` | tinyint |  | For Buying |
| `for_selling` | tinyint |  | For Selling |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `from_currency` | [`tabCurrency`](#tabcurrency) | matches name |
| `to_currency` | [`tabCurrency`](#tabcurrency) | matches name |

## tabCurrency Exchange Settings Details

Parameters sent to the exchange rate service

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
| `key` | varchar | 140 | Key |
| `value` | varchar | 140 | Value |

## tabCurrency Exchange Settings Result

Keys read from the exchange rate service response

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
| `key` | varchar | 140 | Key |

## tabPegged Currency Details

Pegged currencies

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
| `source_currency` | varchar | 140 | Currency |
| `pegged_exchange_rate` | varchar | 140 | Exchange Rate |
| `pegged_against` | varchar | 140 | Pegged Against |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `source_currency` | [`tabCurrency`](#tabcurrency) | matches name |
| `pegged_against` | [`tabCurrency`](#tabcurrency) | matches name |

## tabCurrency

Currencies

> `name` is taken from the `currency_name` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `currency_name` | varchar | 140 | Currency Name |
| `enabled` | tinyint |  | Enabled |
| `fraction` | varchar | 140 | Fraction |
| `fraction_units` | int |  | Fraction Units |
| `smallest_currency_fraction_value` | decimal | 21,9 | Smallest Currency Fraction Value |
| `symbol` | varchar | 140 | Symbol |
| `number_format` | varchar | 140 | Number Format |
| `symbol_on_right` | tinyint |  | Show Currency Symbol on Right Side |

## tabPayment Gateway Account

Online payment gateway accounts

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `payment_gateway` | varchar | 140 | Payment Gateway |
| `is_default` | tinyint |  | Is Default |
| `payment_account` | varchar | 140 | Payment Account |
| `currency` | varchar | 140 | Currency |
| `message` | text |  | Default Payment Request Message |
| `payment_channel` | varchar | 140 | Payment Channel (`Email`, `Phone`, `Other`) |
| `company` | varchar | 140 | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `payment_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
