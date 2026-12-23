# Point of Sale

[← Home](../README.md) · [Türkçe](../../moduller/04-perakende.md) · 23 tables

| Table | Description |
|---|---|
| [`tabPOS Profile`](#tabpos-profile) | POS profiles |
| [`tabPOS Profile User`](#tabpos-profile-user) | Users allowed to use a POS profile |
| [`tabPOS Payment Method`](#tabpos-payment-method) | Payment methods in a POS profile |
| [`tabPOS Item Group`](#tabpos-item-group) | Item groups shown in the POS |
| [`tabPOS Customer Group`](#tabpos-customer-group) | Customer groups shown in the POS |
| [`tabPOS Field`](#tabpos-field) | Extra invoice fields on the POS screen |
| [`tabPOS Search Fields`](#tabpos-search-fields) | Fields used in the POS item search |
| [`tabPOS Invoice`](#tabpos-invoice) | POS Invoice |
| [`tabPOS Invoice Item`](#tabpos-invoice-item) | Item lines of a POS invoice |
| [`tabPOS Invoice Reference`](#tabpos-invoice-reference) | POS invoices in a closing or merge |
| [`tabSales Invoice Reference`](#tabsales-invoice-reference) | Sales invoices in a POS closing |
| [`tabPOS Invoice Merge Log`](#tabpos-invoice-merge-log) | Merging of POS invoices into a sales invoice |
| [`tabPOS Opening Entry`](#tabpos-opening-entry) | POS shift opening |
| [`tabPOS Opening Entry Detail`](#tabpos-opening-entry-detail) | Opening amounts by payment method |
| [`tabPOS Closing Entry`](#tabpos-closing-entry) | POS shift closing |
| [`tabPOS Closing Entry Detail`](#tabpos-closing-entry-detail) | Closing amounts by payment method |
| [`tabPOS Closing Entry Taxes`](#tabpos-closing-entry-taxes) | Tax totals at closing |
| [`tabCashier Closing`](#tabcashier-closing) | Cashier closing |
| [`tabCashier Closing Payments`](#tabcashier-closing-payments) | Payments in a cashier closing |
| [`tabLoyalty Program`](#tabloyalty-program) | Loyalty programs |
| [`tabLoyalty Program Collection`](#tabloyalty-program-collection) | Tiers and collection factors of a loyalty program |
| [`tabLoyalty Point Entry`](#tabloyalty-point-entry) | Loyalty point movements of customers |
| [`tabLoyalty Point Entry Redemption`](#tabloyalty-point-entry-redemption) | Matching of redeemed points |

## tabPOS Profile

POS profiles

> The user types the `name` value.

> Fields not in version 15: `update_stock`, `utm_campaign`, `utm_source`, `utm_medium`, `set_grand_total_to_default_mop`, `action_on_new_invoice`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `disabled` | tinyint |  | Disabled |
| `customer` | varchar | 140 | Customer |
| `company` | varchar | 140 | Company |
| `country` | varchar | 140 | Country |
| `company_address` | varchar | 140 | Company Address |
| `letter_head` | varchar | 140 | Letter Head |
| `tc_name` | varchar | 140 | Terms and Conditions |
| `select_print_heading` | varchar | 140 | Print Heading |
| `selling_price_list` | varchar | 140 | Price List |
| `currency` | varchar | 140 | Currency |
| `write_off_account` | varchar | 140 | Write Off Account |
| `write_off_cost_center` | varchar | 140 | Write Off Cost Center |
| `account_for_change_amount` | varchar | 140 | Account for Change Amount |
| `income_account` | varchar | 140 | Income Account |
| `expense_account` | varchar | 140 | Expense Account |
| `cost_center` | varchar | 140 | Cost Center |
| `taxes_and_charges` | varchar | 140 | Taxes and Charges |
| `apply_discount_on` | varchar | 140 | Apply Discount On (`Grand Total`, `Net Total`) |
| `tax_category` | varchar | 140 | Tax Category |
| `print_format` | varchar | 140 | Print Format |
| `warehouse` | varchar | 140 | Warehouse |
| `ignore_pricing_rule` | tinyint |  | Ignore Pricing Rule |
| `update_stock` | tinyint |  | Update Stock |
| `hide_unavailable_items` | tinyint |  | Hide Unavailable Items |
| `hide_images` | tinyint |  | Hide Images |
| `auto_add_item_to_cart` | tinyint |  | Automatically Add Filtered Item To Cart |
| `allow_rate_change` | tinyint |  | Allow User to Edit Rate |
| `allow_discount_change` | tinyint |  | Allow User to Edit Discount |
| `validate_stock_on_save` | tinyint |  | Validate Stock on Save |
| `write_off_limit` | decimal | 21,9 | Write Off Limit |
| `disable_rounded_total` | tinyint |  | Disable Rounded Total |
| `utm_campaign` | varchar | 140 | Campaign |
| `utm_source` | varchar | 140 | Source |
| `utm_medium` | varchar | 140 | Medium |
| `print_receipt_on_order_complete` | tinyint |  | Print Receipt on Order Complete |
| `project` | varchar | 140 | Project |
| `set_grand_total_to_default_mop` | tinyint |  | Set Grand Total to Default Payment Method |
| `action_on_new_invoice` | varchar | 140 | Action on New Invoice (`Always Ask`, `Save Changes and Load New Invoice`, `Discard Changes and Load New Invoice`) |
| `allow_partial_payment` | tinyint |  | Allow Partial Payment |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `company_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `letter_head` | [`tabLetter Head`](18-adres-iletisim.md#tabletter-head) | matches name |
| `tc_name` | [`tabTerms and Conditions`](06-satis.md#tabterms-and-conditions) | matches name |
| `selling_price_list` | [`tabPrice List`](05-fiyat-iskonto.md#tabprice-list) | matches name |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `write_off_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `write_off_cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `account_for_change_amount` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `income_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `taxes_and_charges` | [`tabSales Taxes and Charges Template`](02-fatura-vergi.md#tabsales-taxes-and-charges-template) | matches name |
| `tax_category` | [`tabTax Category`](02-fatura-vergi.md#tabtax-category) | matches name |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `name` | [`tabPOS Profile User`](#tabpos-profile-user) | matches parent, parentfield = 'applicable_for_users' |
| `name` | [`tabPOS Payment Method`](#tabpos-payment-method) | matches parent, parentfield = 'payments' |
| `name` | [`tabPOS Item Group`](#tabpos-item-group) | matches parent, parentfield = 'item_groups' |
| `name` | [`tabPOS Customer Group`](#tabpos-customer-group) | matches parent, parentfield = 'customer_groups' |

## tabPOS Profile User

Users allowed to use a POS profile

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
| `default` | tinyint |  | Default |
| `user` | varchar | 140 | User |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabPOS Profile`](#tabpos-profile) | matches name, parenttype = 'POS Profile' |
| `user` | [`tabUser`](19-sistem.md#tabuser) | matches name |

## tabPOS Payment Method

Payment methods in a POS profile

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
| `default` | tinyint |  | Default |
| `mode_of_payment` | varchar | 140 | Mode of payment |
| `allow_in_returns` | tinyint |  | Allow In Returns |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabPOS Profile`](#tabpos-profile) | matches name, parenttype = 'POS Profile' |
| `mode_of_payment` | [`tabMode of Payment`](03-odeme-banka.md#tabmode-of-payment) | matches name |

## tabPOS Item Group

Item groups shown in the POS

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
| `item_group` | varchar | 140 | Item Group |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabPOS Profile`](#tabpos-profile) | matches name, parenttype = 'POS Profile' |
| `item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | matches name |

## tabPOS Customer Group

Customer groups shown in the POS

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
| `customer_group` | varchar | 140 | Customer Group |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabPOS Profile`](#tabpos-profile) | matches name, parenttype = 'POS Profile' |
| `customer_group` | [`tabCustomer Group`](06-satis.md#tabcustomer-group) | matches name |

## tabPOS Field

Extra invoice fields on the POS screen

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
| `fieldname` | varchar | 140 | Fieldname |
| `fieldtype` | varchar | 140 | Fieldtype |
| `label` | varchar | 140 | Label |
| `options` | text |  | Options |
| `reqd` | tinyint |  | Mandatory |
| `read_only` | tinyint |  | Read Only |
| `default_value` | varchar | 140 | Default Value |

## tabPOS Search Fields

Fields used in the POS item search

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
| `fieldname` | varchar | 140 | Fieldname |
| `field` | varchar | 140 | Field |

## tabPOS Invoice

POS Invoice

> `name` comes from a naming series, for example `ACC-PSINV-.YYYY.-`

> Fields not in version 15: `update_stock`, `utm_medium`, `utm_campaign`, `utm_source`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `naming_series` | varchar | 140 | Series |
| `customer` | varchar | 140 | Customer |
| `customer_name` | varchar | 140 | Customer Name |
| `tax_id` | varchar | 140 | Tax ID |
| `is_pos` | tinyint |  | Include Payment (POS) |
| `pos_profile` | varchar | 140 | POS Profile |
| `is_return` | tinyint |  | Is Return (Credit Note) |
| `company` | varchar | 140 | Company |
| `posting_date` | date |  | Date |
| `posting_time` | time | 6 | Posting Time |
| `set_posting_time` | tinyint |  | Edit Posting Date and Time |
| `due_date` | date |  | Payment Due Date |
| `amended_from` | varchar | 140 | Amended From |
| `return_against` | varchar | 140 | Return Against |
| `update_billed_amount_in_sales_order` | tinyint |  | Update Billed Amount in Sales Order |
| `project` | varchar | 140 | Project |
| `cost_center` | varchar | 140 | Cost Center |
| `po_no` | varchar | 140 | Customer's Purchase Order |
| `po_date` | date |  | Customer's Purchase Order Date |
| `customer_address` | varchar | 140 | Customer Address |
| `address_display` | longtext |  | Address |
| `contact_person` | varchar | 140 | Contact Person |
| `contact_display` | text |  | Contact |
| `contact_mobile` | varchar | 140 | Mobile No |
| `contact_email` | varchar | 140 | Contact Email |
| `territory` | varchar | 140 | Territory |
| `shipping_address_name` | varchar | 140 | Shipping Address Name |
| `shipping_address` | longtext |  | Shipping Address |
| `company_address` | varchar | 140 | Company Address Name |
| `company_address_display` | longtext |  | Company Address |
| `currency` | varchar | 140 | Currency |
| `conversion_rate` | decimal | 21,9 | Exchange Rate |
| `selling_price_list` | varchar | 140 | Price List |
| `price_list_currency` | varchar | 140 | Price List Currency |
| `plc_conversion_rate` | decimal | 21,9 | Price List Exchange Rate |
| `ignore_pricing_rule` | tinyint |  | Ignore Pricing Rule |
| `set_warehouse` | varchar | 140 | Source Warehouse |
| `update_stock` | tinyint |  | Update Stock |
| `scan_barcode` | varchar | 140 | Scan Barcode |
| `total_billing_amount` | decimal | 21,9 | Total Billing Amount |
| `total_qty` | decimal | 21,9 | Total Quantity |
| `base_total` | decimal | 21,9 | Total (Company Currency) |
| `base_net_total` | decimal | 21,9 | Net Total (Company Currency) |
| `total` | decimal | 21,9 | Total |
| `net_total` | decimal | 21,9 | Net Total |
| `total_net_weight` | decimal | 21,9 | Total Net Weight |
| `taxes_and_charges` | varchar | 140 | Sales Taxes and Charges Template |
| `shipping_rule` | varchar | 140 | Shipping Rule |
| `tax_category` | varchar | 140 | Tax Category |
| `other_charges_calculation` | longtext |  | Taxes and Charges Calculation |
| `base_total_taxes_and_charges` | decimal | 21,9 | Total Taxes and Charges (Company Currency) |
| `total_taxes_and_charges` | decimal | 21,9 | Total Taxes and Charges |
| `loyalty_points` | int |  | Loyalty Points |
| `loyalty_amount` | decimal | 21,9 | Loyalty Amount |
| `redeem_loyalty_points` | tinyint |  | Redeem Loyalty Points |
| `loyalty_program` | varchar | 140 | Loyalty Program |
| `loyalty_redemption_account` | varchar | 140 | Redemption Account |
| `loyalty_redemption_cost_center` | varchar | 140 | Redemption Cost Center |
| `apply_discount_on` | varchar | 140 | Apply Additional Discount On (`Grand Total`, `Net Total`) |
| `base_discount_amount` | decimal | 21,9 | Additional Discount Amount (Company Currency) |
| `additional_discount_percentage` | decimal | 21,9 | Additional Discount Percentage |
| `discount_amount` | decimal | 21,9 | Additional Discount Amount |
| `base_grand_total` | decimal | 21,9 | Grand Total (Company Currency) |
| `base_rounding_adjustment` | decimal | 21,9 | Rounding Adjustment (Company Currency) |
| `base_rounded_total` | decimal | 21,9 | Rounded Total (Company Currency) |
| `base_in_words` | varchar | 140 | In Words (Company Currency) |
| `grand_total` | decimal | 21,9 | Grand Total |
| `rounding_adjustment` | decimal | 21,9 | Rounding Adjustment |
| `rounded_total` | decimal | 21,9 | Rounded Total |
| `in_words` | varchar | 140 | In Words |
| `total_advance` | decimal | 21,9 | Total Advance |
| `outstanding_amount` | decimal | 21,9 | Outstanding Amount |
| `allocate_advances_automatically` | tinyint |  | Allocate Advances Automatically (FIFO) |
| `payment_terms_template` | varchar | 140 | Payment Terms Template |
| `cash_bank_account` | varchar | 140 | Cash/Bank Account |
| `base_paid_amount` | decimal | 21,9 | Paid Amount (Company Currency) |
| `paid_amount` | decimal | 21,9 | Paid Amount |
| `base_change_amount` | decimal | 21,9 | Base Change Amount (Company Currency) |
| `change_amount` | decimal | 21,9 | Change Amount |
| `account_for_change_amount` | varchar | 140 | Account for Change Amount |
| `write_off_amount` | decimal | 21,9 | Write Off Amount |
| `base_write_off_amount` | decimal | 21,9 | Write Off Amount (Company Currency) |
| `write_off_outstanding_amount_automatically` | tinyint |  | Write Off Outstanding Amount |
| `write_off_account` | varchar | 140 | Write Off Account |
| `write_off_cost_center` | varchar | 140 | Write Off Cost Center |
| `tc_name` | varchar | 140 | Terms |
| `terms` | longtext |  | Terms and Conditions Details |
| `letter_head` | varchar | 140 | Letter Head |
| `group_same_items` | tinyint |  | Group same items |
| `language` | varchar | 140 | Print Language |
| `select_print_heading` | varchar | 140 | Print Heading |
| `inter_company_invoice_reference` | varchar | 140 | Inter Company Invoice Reference |
| `customer_group` | varchar | 140 | Customer Group |
| `is_discounted` | tinyint |  | Is Discounted |
| `status` | varchar | 140 | Status (`Draft`, `Return`, `Credit Note Issued`, `Consolidated`, `Submitted`, `Paid`, `Partly Paid`, `Unpaid`, `Partly Paid and Discounted`, `Unpaid and Discounted`, `Overdue and Discounted`, `Overdue`, `Cancelled`) |
| `debit_to` | varchar | 140 | Debit To |
| `party_account_currency` | varchar | 140 | Party Account Currency |
| `is_opening` | varchar | 140 | Is Opening Entry (`No`, `Yes`) |
| `remarks` | text |  | Remarks |
| `sales_partner` | varchar | 140 | Sales Partner |
| `commission_rate` | decimal | 21,9 | Commission Rate (%) |
| `total_commission` | decimal | 21,9 | Total Commission |
| `from_date` | date |  | From Date |
| `to_date` | date |  | To Date |
| `auto_repeat` | varchar | 140 | Auto Repeat |
| `against_income_account` | text |  | Against Income Account |
| `consolidated_invoice` | varchar | 140 | Consolidated Sales Invoice |
| `coupon_code` | varchar | 140 | Coupon Code |
| `amount_eligible_for_commission` | decimal | 21,9 | Amount Eligible for Commission |
| `update_billed_amount_in_delivery_note` | tinyint |  | Update Billed Amount in Delivery Note |
| `utm_medium` | varchar | 140 | Medium |
| `utm_campaign` | varchar | 140 | Campaign |
| `utm_source` | varchar | 140 | Source |
| `company_contact_person` | varchar | 140 | Company Contact Person |
| `title` | varchar | 140 | Title |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | matches name |
| `pos_profile` | [`tabPOS Profile`](#tabpos-profile) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `amended_from` | [`tabPOS Invoice`](#tabpos-invoice) | matches name |
| `return_against` | [`tabPOS Invoice`](#tabpos-invoice) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `customer_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | matches name |
| `territory` | [`tabTerritory`](06-satis.md#tabterritory) | matches name |
| `shipping_address_name` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `company_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `selling_price_list` | [`tabPrice List`](05-fiyat-iskonto.md#tabprice-list) | matches name |
| `price_list_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `set_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `taxes_and_charges` | [`tabSales Taxes and Charges Template`](02-fatura-vergi.md#tabsales-taxes-and-charges-template) | matches name |
| `shipping_rule` | [`tabShipping Rule`](05-fiyat-iskonto.md#tabshipping-rule) | matches name |
| `tax_category` | [`tabTax Category`](02-fatura-vergi.md#tabtax-category) | matches name |
| `loyalty_program` | [`tabLoyalty Program`](#tabloyalty-program) | matches name |
| `loyalty_redemption_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `loyalty_redemption_cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `payment_terms_template` | [`tabPayment Terms Template`](03-odeme-banka.md#tabpayment-terms-template) | matches name |
| `cash_bank_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `account_for_change_amount` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `write_off_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `write_off_cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `tc_name` | [`tabTerms and Conditions`](06-satis.md#tabterms-and-conditions) | matches name |
| `letter_head` | [`tabLetter Head`](18-adres-iletisim.md#tabletter-head) | matches name |
| `inter_company_invoice_reference` | [`tabPurchase Invoice`](02-fatura-vergi.md#tabpurchase-invoice) | matches name |
| `customer_group` | [`tabCustomer Group`](06-satis.md#tabcustomer-group) | matches name |
| `debit_to` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `party_account_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `sales_partner` | [`tabSales Partner`](06-satis.md#tabsales-partner) | matches name |
| `auto_repeat` | [`tabAuto Repeat`](19-sistem.md#tabauto-repeat) | matches name |
| `consolidated_invoice` | [`tabSales Invoice`](02-fatura-vergi.md#tabsales-invoice) | matches name |
| `coupon_code` | [`tabCoupon Code`](05-fiyat-iskonto.md#tabcoupon-code) | matches name |
| `company_contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | matches name |
| `name` | [`tabPOS Invoice Item`](#tabpos-invoice-item) | matches parent, parentfield = 'items' |
| `name` | [`tabPricing Rule Detail`](05-fiyat-iskonto.md#tabpricing-rule-detail) | matches parent, parentfield = 'pricing_rules' |
| `name` | [`tabPacked Item`](10-stok-hareket.md#tabpacked-item) | matches parent, parentfield = 'packed_items' |
| `name` | [`tabSales Invoice Timesheet`](02-fatura-vergi.md#tabsales-invoice-timesheet) | matches parent, parentfield = 'timesheets' |
| `name` | [`tabSales Taxes and Charges`](02-fatura-vergi.md#tabsales-taxes-and-charges) | matches parent, parentfield = 'taxes' |
| `name` | [`tabSales Invoice Advance`](02-fatura-vergi.md#tabsales-invoice-advance) | matches parent, parentfield = 'advances' |
| `name` | [`tabPayment Schedule`](03-odeme-banka.md#tabpayment-schedule) | matches parent, parentfield = 'payment_schedule' |
| `name` | [`tabSales Invoice Payment`](02-fatura-vergi.md#tabsales-invoice-payment) | matches parent, parentfield = 'payments' |
| `name` | [`tabSales Team`](06-satis.md#tabsales-team) | matches parent, parentfield = 'sales_team' |
| `name` | [`tabItem Wise Tax Detail`](02-fatura-vergi.md#tabitem-wise-tax-detail) | matches parent, parentfield = 'item_wise_tax_details' |

## tabPOS Invoice Item

Item lines of a POS invoice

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
| `barcode` | varchar | 140 | Barcode |
| `item_code` | varchar | 140 | Item |
| `item_name` | varchar | 140 | Item Name |
| `customer_item_code` | varchar | 140 | Customer's Item Code |
| `description` | longtext |  | Description |
| `item_group` | varchar | 140 | Item Group |
| `brand` | varchar | 140 | Brand Name |
| `image` | text |  | Image |
| `qty` | decimal | 21,9 | Quantity |
| `stock_uom` | varchar | 140 | Stock UOM |
| `uom` | varchar | 140 | UOM |
| `conversion_factor` | decimal | 21,9 | UOM Conversion Factor |
| `stock_qty` | decimal | 21,9 | Qty as per Stock UOM |
| `price_list_rate` | decimal | 21,9 | Price List Rate |
| `base_price_list_rate` | decimal | 21,9 | Price List Rate (Company Currency) |
| `margin_type` | varchar | 140 | Margin Type (`Percentage`, `Amount`) |
| `margin_rate_or_amount` | decimal | 21,9 | Margin Rate or Amount |
| `rate_with_margin` | decimal | 21,9 | Rate With Margin |
| `discount_percentage` | decimal | 21,9 | Discount (%) on Price List Rate with Margin |
| `discount_amount` | decimal | 21,9 | Discount Amount |
| `base_rate_with_margin` | decimal | 21,9 | Rate With Margin (Company Currency) |
| `rate` | decimal | 21,9 | Rate |
| `amount` | decimal | 21,9 | Amount |
| `item_tax_template` | varchar | 140 | Item Tax Template |
| `base_rate` | decimal | 21,9 | Rate (Company Currency) |
| `base_amount` | decimal | 21,9 | Amount (Company Currency) |
| `pricing_rules` | text |  | Pricing Rules |
| `is_free_item` | tinyint |  | Is Free Item |
| `net_rate` | decimal | 21,9 | Net Rate |
| `net_amount` | decimal | 21,9 | Net Amount |
| `base_net_rate` | decimal | 21,9 | Net Rate (Company Currency) |
| `base_net_amount` | decimal | 21,9 | Net Amount (Company Currency) |
| `delivered_by_supplier` | tinyint |  | Delivered by Supplier |
| `income_account` | varchar | 140 | Income Account |
| `is_fixed_asset` | tinyint |  | Is Fixed Asset |
| `asset` | varchar | 140 | Asset |
| `finance_book` | varchar | 140 | Finance Book |
| `expense_account` | varchar | 140 | Expense Account |
| `deferred_revenue_account` | varchar | 140 | Deferred Revenue Account |
| `service_stop_date` | date |  | Service Stop Date |
| `enable_deferred_revenue` | tinyint |  | Enable Deferred Revenue |
| `service_start_date` | date |  | Service Start Date |
| `service_end_date` | date |  | Service End Date |
| `weight_per_unit` | decimal | 21,9 | Weight Per Unit |
| `total_weight` | decimal | 21,9 | Total Weight |
| `weight_uom` | varchar | 140 | Weight UOM |
| `warehouse` | varchar | 140 | Warehouse |
| `target_warehouse` | varchar | 140 | Customer Warehouse (Optional) |
| `quality_inspection` | varchar | 140 | Quality Inspection |
| `batch_no` | varchar | 140 | Batch No |
| `incoming_rate` | decimal | 21,9 | Incoming Rate (Costing) |
| `allow_zero_valuation_rate` | tinyint |  | Allow Zero Valuation Rate |
| `serial_no` | text |  | Serial No |
| `item_tax_rate` | text |  | Item Tax Rate |
| `actual_batch_qty` | decimal | 21,9 | Available Batch Qty at Warehouse |
| `actual_qty` | decimal | 21,9 | Available Qty at Warehouse |
| `sales_order` | varchar | 140 | Sales Order |
| `so_detail` | varchar | 140 | Sales Order Item |
| `delivery_note` | varchar | 140 | Delivery Note |
| `dn_detail` | varchar | 140 | Delivery Note Item |
| `delivered_qty` | decimal | 21,9 | Delivered Qty |
| `cost_center` | varchar | 140 | Cost Center |
| `page_break` | tinyint |  | Page Break |
| `project` | varchar | 140 | Project |
| `pos_invoice_item` | varchar | 140 | POS Invoice Item |
| `grant_commission` | tinyint |  | Grant Commission |
| `has_item_scanned` | tinyint |  | Has Item Scanned |
| `serial_and_batch_bundle` | varchar | 140 | Serial and Batch Bundle |
| `use_serial_batch_fields` | tinyint |  | Use Serial No / Batch Fields |
| `distributed_discount_amount` | decimal | 21,9 | Distributed Discount Amount |
| `mapped_additional_discount_amount` | decimal | 21,9 | Additional Discount per Stock Unit |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabPOS Invoice`](#tabpos-invoice) | matches name, parenttype = 'POS Invoice' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | matches name |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `item_tax_template` | [`tabItem Tax Template`](02-fatura-vergi.md#tabitem-tax-template) | matches name |
| `income_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `asset` | [`tabAsset`](14-duran-varlik.md#tabasset) | matches name |
| `finance_book` | [`tabFinance Book`](01-genel-muhasebe.md#tabfinance-book) | matches name |
| `expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `deferred_revenue_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `weight_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `target_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `quality_inspection` | [`tabQuality Inspection`](11-kalite.md#tabquality-inspection) | matches name |
| `batch_no` | [`tabBatch`](10-stok-hareket.md#tabbatch) | matches name |
| `sales_order` | [`tabSales Order`](06-satis.md#tabsales-order) | matches name |
| `delivery_note` | [`tabDelivery Note`](10-stok-hareket.md#tabdelivery-note) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `serial_and_batch_bundle` | [`tabSerial and Batch Bundle`](10-stok-hareket.md#tabserial-and-batch-bundle) | matches name |

## tabPOS Invoice Reference

POS invoices in a closing or merge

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
| `pos_invoice` | varchar | 140 | POS Invoice |
| `customer` | varchar | 140 | Customer |
| `posting_date` | date |  | Date |
| `grand_total` | decimal | 21,9 | Amount |
| `is_return` | tinyint |  | Is Return |
| `return_against` | varchar | 140 | Return Against |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabPOS Closing Entry`](#tabpos-closing-entry) | matches name, parenttype = 'POS Closing Entry' |
| `parent` | [`tabPOS Invoice Merge Log`](#tabpos-invoice-merge-log) | matches name, parenttype = 'POS Invoice Merge Log' |
| `pos_invoice` | [`tabPOS Invoice`](#tabpos-invoice) | matches name |
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | matches name |
| `return_against` | [`tabPOS Invoice`](#tabpos-invoice) | matches name |

## tabSales Invoice Reference

Sales invoices in a POS closing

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
| `sales_invoice` | varchar | 140 | Sales invoice |
| `posting_date` | date |  | Date |
| `customer` | varchar | 140 | Customer |
| `is_return` | tinyint |  | Is Return |
| `return_against` | varchar | 140 | Return Against |
| `grand_total` | decimal | 21,9 | Amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabPOS Closing Entry`](#tabpos-closing-entry) | matches name, parenttype = 'POS Closing Entry' |
| `sales_invoice` | [`tabSales Invoice`](02-fatura-vergi.md#tabsales-invoice) | matches name |
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | matches name |
| `return_against` | [`tabSales Invoice`](02-fatura-vergi.md#tabsales-invoice) | matches name |

## tabPOS Invoice Merge Log

Merging of POS invoices into a sales invoice

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `posting_date` | date |  | Posting Date |
| `customer` | varchar | 140 | Customer |
| `amended_from` | varchar | 140 | Amended From |
| `consolidated_invoice` | varchar | 140 | Consolidated Sales Invoice |
| `consolidated_credit_note` | varchar | 140 | Consolidated Credit Note |
| `pos_closing_entry` | varchar | 140 | POS Closing Entry |
| `merge_invoices_based_on` | varchar | 140 | Merge Invoices Based On (`Customer`, `Customer Group`) |
| `customer_group` | varchar | 140 | Customer Group |
| `posting_time` | time | 6 | Posting Time |
| `company` | varchar | 140 | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | matches name |
| `amended_from` | [`tabPOS Invoice Merge Log`](#tabpos-invoice-merge-log) | matches name |
| `consolidated_invoice` | [`tabSales Invoice`](02-fatura-vergi.md#tabsales-invoice) | matches name |
| `consolidated_credit_note` | [`tabSales Invoice`](02-fatura-vergi.md#tabsales-invoice) | matches name |
| `pos_closing_entry` | [`tabPOS Closing Entry`](#tabpos-closing-entry) | matches name |
| `customer_group` | [`tabCustomer Group`](06-satis.md#tabcustomer-group) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `name` | [`tabPOS Invoice Reference`](#tabpos-invoice-reference) | matches parent, parentfield = 'pos_invoices' |

## tabPOS Opening Entry

POS shift opening

> `name` comes from a naming series, for example `POS-OPE-.YYYY.-.#####`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `period_start_date` | datetime | 6 | Period Start Date |
| `period_end_date` | date |  | Period End Date |
| `posting_date` | date |  | Posting Date |
| `company` | varchar | 140 | Company |
| `pos_profile` | varchar | 140 | POS Profile |
| `user` | varchar | 140 | Cashier |
| `amended_from` | varchar | 140 | Amended From |
| `set_posting_date` | tinyint |  | Set Posting Date |
| `status` | varchar | 140 | Status (`Draft`, `Open`, `Closed`, `Cancelled`) |
| `pos_closing_entry` | varchar | 140 | POS Closing Entry |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `pos_profile` | [`tabPOS Profile`](#tabpos-profile) | matches name |
| `user` | [`tabUser`](19-sistem.md#tabuser) | matches name |
| `amended_from` | [`tabPOS Opening Entry`](#tabpos-opening-entry) | matches name |
| `name` | [`tabPOS Opening Entry Detail`](#tabpos-opening-entry-detail) | matches parent, parentfield = 'balance_details' |

## tabPOS Opening Entry Detail

Opening amounts by payment method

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
| `mode_of_payment` | varchar | 140 | Mode of payment |
| `opening_amount` | decimal | 21,9 | Opening Amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabPOS Opening Entry`](#tabpos-opening-entry) | matches name, parenttype = 'POS Opening Entry' |
| `mode_of_payment` | [`tabMode of Payment`](03-odeme-banka.md#tabmode-of-payment) | matches name |

## tabPOS Closing Entry

POS shift closing

> `name` comes from a naming series, for example `POS-CLO-.YYYY.-.#####`

> Fields not in version 15: `total_taxes_and_charges`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `period_start_date` | datetime | 6 | Period Start Date |
| `period_end_date` | datetime | 6 | Period End Date |
| `posting_date` | date |  | Posting Date |
| `company` | varchar | 140 | Company |
| `pos_profile` | varchar | 140 | POS Profile |
| `user` | varchar | 140 | Cashier |
| `grand_total` | decimal | 21,9 | Grand Total |
| `net_total` | decimal | 21,9 | Net Total |
| `total_quantity` | decimal | 21,9 | Total Quantity |
| `amended_from` | varchar | 140 | Amended From |
| `pos_opening_entry` | varchar | 140 | POS Opening Entry |
| `status` | varchar | 140 | Status (`Draft`, `Submitted`, `Queued`, `Failed`, `Cancelled`) |
| `error_message` | text |  | Error |
| `posting_time` | time | 6 | Posting Time |
| `total_taxes_and_charges` | decimal | 21,9 | Total Taxes and Charges |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `pos_profile` | [`tabPOS Profile`](#tabpos-profile) | matches name |
| `user` | [`tabUser`](19-sistem.md#tabuser) | matches name |
| `amended_from` | [`tabPOS Closing Entry`](#tabpos-closing-entry) | matches name |
| `pos_opening_entry` | [`tabPOS Opening Entry`](#tabpos-opening-entry) | matches name |
| `name` | [`tabPOS Closing Entry Detail`](#tabpos-closing-entry-detail) | matches parent, parentfield = 'payment_reconciliation' |
| `name` | [`tabPOS Closing Entry Taxes`](#tabpos-closing-entry-taxes) | matches parent, parentfield = 'taxes' |
| `name` | [`tabPOS Invoice Reference`](#tabpos-invoice-reference) | matches parent, parentfield = 'pos_invoices' |
| `name` | [`tabSales Invoice Reference`](#tabsales-invoice-reference) | matches parent, parentfield = 'sales_invoices' |

## tabPOS Closing Entry Detail

Closing amounts by payment method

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
| `mode_of_payment` | varchar | 140 | Mode of payment |
| `expected_amount` | decimal | 21,9 | Expected Amount |
| `difference` | decimal | 21,9 | Difference |
| `opening_amount` | decimal | 21,9 | Opening Amount |
| `closing_amount` | decimal | 21,9 | Closing Amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabPOS Closing Entry`](#tabpos-closing-entry) | matches name, parenttype = 'POS Closing Entry' |
| `mode_of_payment` | [`tabMode of Payment`](03-odeme-banka.md#tabmode-of-payment) | matches name |

## tabPOS Closing Entry Taxes

Tax totals at closing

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
| `amount` | decimal | 21,9 | Amount |
| `account_head` | varchar | 140 | Account Head |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabPOS Closing Entry`](#tabpos-closing-entry) | matches name, parenttype = 'POS Closing Entry' |
| `account_head` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |

## tabCashier Closing

Cashier closing

> `name` comes from a naming series, for example `POS-CLO-`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `naming_series` | varchar | 140 | Series |
| `user` | varchar | 140 | User |
| `date` | date |  | Date |
| `from_time` | time | 6 | From Time |
| `time` | time | 6 | To Time |
| `expense` | decimal | 21,9 | Expense |
| `custody` | decimal | 21,9 | Custody |
| `returns` | decimal | 21,9 | Returns |
| `outstanding_amount` | decimal | 21,9 | Outstanding Amount |
| `net_amount` | decimal | 21,9 | Net Amount |
| `amended_from` | varchar | 140 | Amended From |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user` | [`tabUser`](19-sistem.md#tabuser) | matches name |
| `amended_from` | [`tabCashier Closing`](#tabcashier-closing) | matches name |
| `name` | [`tabCashier Closing Payments`](#tabcashier-closing-payments) | matches parent, parentfield = 'payments' |

## tabCashier Closing Payments

Payments in a cashier closing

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
| `mode_of_payment` | varchar | 140 | Mode of payment |
| `amount` | decimal | 21,9 | Amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabCashier Closing`](#tabcashier-closing) | matches name, parenttype = 'Cashier Closing' |
| `mode_of_payment` | [`tabMode of Payment`](03-odeme-banka.md#tabmode-of-payment) | matches name |

## tabLoyalty Program

Loyalty programs

> `name` is taken from the `loyalty_program_name` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `loyalty_program_name` | varchar | 140 | Loyalty Program Name |
| `loyalty_program_type` | varchar | 140 | Loyalty Program Type (`Single Tier Program`, `Multiple Tier Program`) |
| `from_date` | date |  | From Date |
| `to_date` | date |  | To Date |
| `customer_group` | varchar | 140 | Customer Group |
| `customer_territory` | varchar | 140 | Customer Territory |
| `auto_opt_in` | tinyint |  | Auto Opt In (For all customers) |
| `conversion_factor` | decimal | 21,9 | Conversion Factor |
| `expiry_duration` | int |  | Expiry Duration (in days) |
| `expense_account` | varchar | 140 | Expense Account |
| `cost_center` | varchar | 140 | Cost Center |
| `company` | varchar | 140 | Company |
| `project` | varchar | 140 | Project |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `customer_group` | [`tabCustomer Group`](06-satis.md#tabcustomer-group) | matches name |
| `customer_territory` | [`tabTerritory`](06-satis.md#tabterritory) | matches name |
| `expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `name` | [`tabLoyalty Program Collection`](#tabloyalty-program-collection) | matches parent, parentfield = 'collection_rules' |

## tabLoyalty Program Collection

Tiers and collection factors of a loyalty program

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
| `tier_name` | varchar | 140 | Tier Name |
| `min_spent` | decimal | 21,9 | Minimum Total Spent |
| `collection_factor` | decimal | 21,9 | Collection Factor (=1 LP) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabLoyalty Program`](#tabloyalty-program) | matches name, parenttype = 'Loyalty Program' |

## tabLoyalty Point Entry

Loyalty point movements of customers

> Fields not in version 15: `discretionary_reason`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `loyalty_program` | varchar | 140 | Loyalty Program |
| `loyalty_program_tier` | varchar | 140 | Loyalty Program Tier |
| `customer` | varchar | 140 | Customer |
| `redeem_against` | varchar | 140 | Redeem Against |
| `loyalty_points` | int |  | Loyalty Points |
| `purchase_amount` | decimal | 21,9 | Purchase Amount |
| `expiry_date` | date |  | Expiry Date |
| `posting_date` | date |  | Posting Date |
| `company` | varchar | 140 | Company |
| `invoice_type` | varchar | 140 | Invoice Type |
| `invoice` | varchar | 140 | Invoice; document type is in `invoice_type` |
| `discretionary_reason` | varchar | 140 | Discretionary Reason |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `loyalty_program` | [`tabLoyalty Program`](#tabloyalty-program) | matches name |
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | matches name |
| `redeem_against` | [`tabLoyalty Point Entry`](#tabloyalty-point-entry) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `invoice_type` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |

## tabLoyalty Point Entry Redemption

Matching of redeemed points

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
| `sales_invoice` | varchar | 140 | Sales invoice |
| `redemption_date` | date |  | Redemption Date |
| `redeemed_points` | int |  | Redeemed Points |
