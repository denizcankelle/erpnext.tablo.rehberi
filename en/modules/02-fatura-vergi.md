# Invoicing and Taxes

[← Home](../README.md) · [Türkçe](../../moduller/02-fatura-vergi.md) · 41 tables

| Table | Description |
|---|---|
| [`tabSales Invoice`](#tabsales-invoice) | Sales invoice |
| [`tabSales Invoice Item`](#tabsales-invoice-item) | Item lines of a sales invoice |
| [`tabSales Invoice Advance`](#tabsales-invoice-advance) | Advances allocated to a sales invoice |
| [`tabSales Invoice Payment`](#tabsales-invoice-payment) | Payments received on a sales invoice (POS) |
| [`tabSales Invoice Timesheet`](#tabsales-invoice-timesheet) | Timesheets billed on a sales invoice |
| [`tabPurchase Invoice`](#tabpurchase-invoice) | Purchase invoice |
| [`tabPurchase Invoice Item`](#tabpurchase-invoice-item) | Item lines of a purchase invoice |
| [`tabPurchase Invoice Advance`](#tabpurchase-invoice-advance) | Advances allocated to a purchase invoice |
| [`tabSales Taxes and Charges`](#tabsales-taxes-and-charges) | Tax and charge lines of selling documents |
| [`tabPurchase Taxes and Charges`](#tabpurchase-taxes-and-charges) | Tax and charge lines of buying documents |
| [`tabAdvance Taxes and Charges`](#tabadvance-taxes-and-charges) | Tax and charge lines of a payment entry |
| [`tabSales Taxes and Charges Template`](#tabsales-taxes-and-charges-template) | Sales tax and charge templates |
| [`tabPurchase Taxes and Charges Template`](#tabpurchase-taxes-and-charges-template) | Purchase tax and charge templates |
| [`tabItem Tax Template`](#tabitem-tax-template) | Item-specific tax templates |
| [`tabItem Tax Template Detail`](#tabitem-tax-template-detail) | Accounts and rates of an item tax template |
| [`tabItem Wise Tax Detail`](#tabitem-wise-tax-detail) | Tax amounts broken down by item line |
| [`tabTax Category`](#tabtax-category) | Tax categories |
| [`tabTax Rule`](#tabtax-rule) | Rules that pick the tax template |
| [`tabTax Withholding Category`](#tabtax-withholding-category) | Withholding tax categories |
| [`tabTax Withholding Rate`](#tabtax-withholding-rate) | Withholding tax rates and thresholds |
| [`tabTax Withholding Account`](#tabtax-withholding-account) | Withholding tax accounts by company |
| [`tabTax Withholding Group`](#tabtax-withholding-group) | Withholding tax groups |
| [`tabTax Withholding Entry`](#tabtax-withholding-entry) | Withholding tax entries of documents |
| [`tabSouth Africa VAT Account`](#tabsouth-africa-vat-account) | South Africa VAT accounts |
| [`tabOpening Invoice Creation Tool Item`](#tabopening-invoice-creation-tool-item) | Lines of the opening invoice creation tool |
| [`tabInvoice Discounting`](#tabinvoice-discounting) | Discounting of invoices with a bank |
| [`tabDiscounted Invoice`](#tabdiscounted-invoice) | Discounted invoices |
| [`tabDunning`](#tabdunning) | Dunning notice for overdue receivables |
| [`tabDunning Type`](#tabdunning-type) | Dunning types |
| [`tabDunning Letter Text`](#tabdunning-letter-text) | Dunning letter texts by language |
| [`tabOverdue Payment`](#taboverdue-payment) | Overdue payments in a dunning |
| [`tabProcess Statement Of Accounts`](#tabprocess-statement-of-accounts) | Bulk sending of customer account statements |
| [`tabProcess Statement Of Accounts Customer`](#tabprocess-statement-of-accounts-customer) | Customers receiving the statement |
| [`tabProcess Statement Of Accounts CC`](#tabprocess-statement-of-accounts-cc) | Users copied on the statement |
| [`tabPSOA Cost Center`](#tabpsoa-cost-center) | Cost centers in the statement filter |
| [`tabPSOA Project`](#tabpsoa-project) | Projects in the statement filter |
| [`tabSubscription`](#tabsubscription) | Subscriptions for recurring invoicing |
| [`tabSubscription Plan`](#tabsubscription-plan) | Subscription plans |
| [`tabSubscription Plan Detail`](#tabsubscription-plan-detail) | Plans attached to a subscription |
| [`tabSubscription Invoice`](#tabsubscription-invoice) | Invoices created from a subscription |
| [`tabProcess Subscription`](#tabprocess-subscription) | Batch processing of subscriptions |

## tabSales Invoice

Sales invoice

> `name` comes from a naming series, for example `ACC-SINV-.YYYY.-`

> Fields not in version 15: `dont_create_loyalty_points`, `coupon_code`, `utm_medium`, `utm_content`, `utm_campaign`, `utm_source`, `is_created_using_pos`, `pos_closing_entry`, `has_subcontracted`, `apply_tds`, `tax_withholding_group`, `ignore_tax_withholding_threshold`, `override_tax_withholding_entries`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `naming_series` | varchar | 140 | Series |
| `customer` | varchar | 140 | Customer |
| `customer_name` | text |  | Customer Name |
| `tax_id` | varchar | 140 | Tax ID |
| `project` | varchar | 140 | Project |
| `is_pos` | tinyint |  | Include Payment (POS) |
| `pos_profile` | varchar | 140 | POS Profile |
| `is_return` | tinyint |  | Is Return (Credit Note) |
| `company` | varchar | 140 | Company |
| `cost_center` | varchar | 140 | Cost Center |
| `posting_date` | date |  | Posting Date |
| `posting_time` | time | 6 | Posting Time |
| `set_posting_time` | tinyint |  | Edit Posting Date and Time |
| `due_date` | date |  | Payment Due Date |
| `amended_from` | varchar | 140 | Amended From |
| `return_against` | varchar | 140 | Return Against |
| `update_billed_amount_in_sales_order` | tinyint |  | Update Billed Amount in Sales Order |
| `po_no` | varchar | 140 | Customer's Purchase Order |
| `po_date` | date |  | Customer's Purchase Order Date |
| `customer_address` | varchar | 140 | Customer Address |
| `address_display` | longtext |  | Address |
| `contact_person` | varchar | 140 | Contact Person |
| `contact_display` | text |  | Contact |
| `contact_mobile` | text |  | Mobile No |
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
| `apply_discount_on` | varchar | 15 | Apply Additional Discount On (`Grand Total`, `Net Total`) |
| `base_discount_amount` | decimal | 21,9 | Additional Discount Amount (Company Currency) |
| `additional_discount_percentage` | decimal | 21,9 | Additional Discount Percentage |
| `discount_amount` | decimal | 21,9 | Additional Discount Amount |
| `base_grand_total` | decimal | 21,9 | Grand Total |
| `base_rounding_adjustment` | decimal | 21,9 | Rounding Adjustment |
| `base_rounded_total` | decimal | 21,9 | Rounded Total |
| `base_in_words` | text |  | In Words |
| `grand_total` | decimal | 21,9 | Grand Total |
| `rounding_adjustment` | decimal | 21,9 | Rounding Adjustment |
| `rounded_total` | decimal | 21,9 | Rounded Total |
| `in_words` | text |  | In Words |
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
| `status` | varchar | 30 | Status (`Draft`, `Return`, `Credit Note Issued`, `Submitted`, `Paid`, `Partly Paid`, `Unpaid`, `Unpaid and Discounted`, `Partly Paid and Discounted`, `Overdue and Discounted`, `Overdue`, `Cancelled`, `Internal Transfer`) |
| `debit_to` | varchar | 140 | Debit To |
| `party_account_currency` | varchar | 140 | Party Account Currency |
| `is_opening` | varchar | 4 | Is Opening Entry (`No`, `Yes`) |
| `remarks` | text |  | Remarks |
| `sales_partner` | varchar | 140 | Sales Partner |
| `commission_rate` | decimal | 21,9 | Commission Rate (%) |
| `total_commission` | decimal | 21,9 | Total Commission |
| `from_date` | date |  | From Date |
| `to_date` | date |  | To Date |
| `auto_repeat` | varchar | 140 | Auto Repeat |
| `against_income_account` | text |  | Against Income Account |
| `is_consolidated` | tinyint |  | Is Consolidated |
| `is_internal_customer` | tinyint |  | Is Internal Customer |
| `company_tax_id` | varchar | 140 | Company Tax ID |
| `unrealized_profit_loss_account` | varchar | 140 | Unrealized Profit / Loss Account |
| `represents_company` | varchar | 140 | Represents Company |
| `set_target_warehouse` | varchar | 140 | Set Target Warehouse |
| `is_debit_note` | tinyint |  | Is Rate Adjustment Entry (Debit Note) |
| `disable_rounded_total` | tinyint |  | Disable Rounded Total |
| `additional_discount_account` | varchar | 140 | Discount Account |
| `dispatch_address_name` | varchar | 140 | Dispatch Address Name |
| `dispatch_address` | longtext |  | Dispatch Address |
| `ignore_default_payment_terms_template` | tinyint |  | Ignore Default Payment Terms Template |
| `total_billing_hours` | decimal | 21,9 | Total Billing Hours |
| `amount_eligible_for_commission` | decimal | 21,9 | Amount Eligible for Commission |
| `subscription` | varchar | 140 | Subscription |
| `is_cash_or_non_trade_discount` | tinyint |  | Is Cash or Non Trade Discount |
| `incoterm` | varchar | 140 | Incoterm |
| `named_place` | varchar | 140 | Named Place |
| `only_include_allocated_payments` | tinyint |  | Only Include Allocated Payments |
| `use_company_roundoff_cost_center` | tinyint |  | Use Company default Cost Center for Round off |
| `update_billed_amount_in_delivery_note` | tinyint |  | Update Billed Amount in Delivery Note |
| `dont_create_loyalty_points` | tinyint |  | Don't Create Loyalty Points |
| `coupon_code` | varchar | 140 | Coupon Code |
| `update_outstanding_for_self` | tinyint |  | Update Outstanding for Self |
| `utm_medium` | varchar | 140 | Medium |
| `utm_content` | varchar | 140 | Content |
| `utm_campaign` | varchar | 140 | Campaign |
| `utm_source` | varchar | 140 | Source |
| `company_contact_person` | varchar | 140 | Company Contact Person |
| `is_created_using_pos` | tinyint |  | Is created using POS |
| `pos_closing_entry` | varchar | 140 | POS Closing Entry |
| `has_subcontracted` | tinyint |  | Has Subcontracted |
| `apply_tds` | tinyint |  | Consider for Tax Withholding |
| `tax_withholding_group` | varchar | 140 | Tax Withholding Group |
| `ignore_tax_withholding_threshold` | tinyint |  | Ignore Tax Withholding Threshold |
| `override_tax_withholding_entries` | tinyint |  | Edit Tax Withholding Entries |
| `title` | varchar | 140 | Title |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `pos_profile` | [`tabPOS Profile`](04-perakende.md#tabpos-profile) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `amended_from` | [`tabSales Invoice`](#tabsales-invoice) | matches name |
| `return_against` | [`tabSales Invoice`](#tabsales-invoice) | matches name |
| `customer_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | matches name |
| `territory` | [`tabTerritory`](06-satis.md#tabterritory) | matches name |
| `shipping_address_name` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `company_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `selling_price_list` | [`tabPrice List`](05-fiyat-iskonto.md#tabprice-list) | matches name |
| `price_list_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `set_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `taxes_and_charges` | [`tabSales Taxes and Charges Template`](#tabsales-taxes-and-charges-template) | matches name |
| `shipping_rule` | [`tabShipping Rule`](05-fiyat-iskonto.md#tabshipping-rule) | matches name |
| `tax_category` | [`tabTax Category`](#tabtax-category) | matches name |
| `loyalty_program` | [`tabLoyalty Program`](04-perakende.md#tabloyalty-program) | matches name |
| `loyalty_redemption_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `loyalty_redemption_cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `payment_terms_template` | [`tabPayment Terms Template`](03-odeme-banka.md#tabpayment-terms-template) | matches name |
| `cash_bank_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `account_for_change_amount` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `write_off_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `write_off_cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `tc_name` | [`tabTerms and Conditions`](06-satis.md#tabterms-and-conditions) | matches name |
| `letter_head` | [`tabLetter Head`](18-adres-iletisim.md#tabletter-head) | matches name |
| `language` | [`tabLanguage`](18-adres-iletisim.md#tablanguage) | matches name |
| `inter_company_invoice_reference` | [`tabPurchase Invoice`](#tabpurchase-invoice) | matches name |
| `customer_group` | [`tabCustomer Group`](06-satis.md#tabcustomer-group) | matches name |
| `debit_to` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `party_account_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `sales_partner` | [`tabSales Partner`](06-satis.md#tabsales-partner) | matches name |
| `auto_repeat` | [`tabAuto Repeat`](19-sistem.md#tabauto-repeat) | matches name |
| `unrealized_profit_loss_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `represents_company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `set_target_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `additional_discount_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `dispatch_address_name` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `subscription` | [`tabSubscription`](#tabsubscription) | matches name |
| `incoterm` | [`tabIncoterm`](10-stok-hareket.md#tabincoterm) | matches name |
| `coupon_code` | [`tabCoupon Code`](05-fiyat-iskonto.md#tabcoupon-code) | matches name |
| `company_contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | matches name |
| `pos_closing_entry` | [`tabPOS Closing Entry`](04-perakende.md#tabpos-closing-entry) | matches name |
| `tax_withholding_group` | [`tabTax Withholding Group`](#tabtax-withholding-group) | matches name |
| `name` | [`tabSales Invoice Item`](#tabsales-invoice-item) | matches parent, parentfield = 'items' |
| `name` | [`tabPricing Rule Detail`](05-fiyat-iskonto.md#tabpricing-rule-detail) | matches parent, parentfield = 'pricing_rules' |
| `name` | [`tabPacked Item`](10-stok-hareket.md#tabpacked-item) | matches parent, parentfield = 'packed_items' |
| `name` | [`tabSales Invoice Timesheet`](#tabsales-invoice-timesheet) | matches parent, parentfield = 'timesheets' |
| `name` | [`tabSales Taxes and Charges`](#tabsales-taxes-and-charges) | matches parent, parentfield = 'taxes' |
| `name` | [`tabSales Invoice Advance`](#tabsales-invoice-advance) | matches parent, parentfield = 'advances' |
| `name` | [`tabPayment Schedule`](03-odeme-banka.md#tabpayment-schedule) | matches parent, parentfield = 'payment_schedule' |
| `name` | [`tabSales Invoice Payment`](#tabsales-invoice-payment) | matches parent, parentfield = 'payments' |
| `name` | [`tabSales Team`](06-satis.md#tabsales-team) | matches parent, parentfield = 'sales_team' |
| `name` | [`tabItem Wise Tax Detail`](#tabitem-wise-tax-detail) | matches parent, parentfield = 'item_wise_tax_details' |
| `name` | [`tabTax Withholding Entry`](#tabtax-withholding-entry) | matches parent, parentfield = 'tax_withholding_entries' |

## tabSales Invoice Item

Item lines of a sales invoice

> Child table; it is linked to its parent document by the `parent` field.

> `name` is random and has no meaning.

> Fields not in version 15: `scio_detail`, `tax_withholding_category`, `apply_tds`, `against_pick_list`, `pick_list_item`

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
| `expense_account` | varchar | 140 | Expense Account |
| `item_tax_template` | varchar | 140 | Item Tax Template |
| `cost_center` | varchar | 140 | Cost Center |
| `deferred_revenue_account` | varchar | 140 | Deferred Revenue Account |
| `service_stop_date` | date |  | Service Stop Date |
| `enable_deferred_revenue` | tinyint |  | Enable Deferred Revenue |
| `service_start_date` | date |  | Service Start Date |
| `service_end_date` | date |  | Service End Date |
| `weight_per_unit` | decimal | 21,9 | Weight Per Unit |
| `total_weight` | decimal | 21,9 | Total Weight |
| `weight_uom` | varchar | 140 | Weight UOM |
| `warehouse` | varchar | 140 | Warehouse |
| `target_warehouse` | varchar | 140 | Target Warehouse |
| `quality_inspection` | varchar | 140 | Quality Inspection |
| `batch_no` | varchar | 140 | Batch No |
| `allow_zero_valuation_rate` | tinyint |  | Allow Zero Valuation Rate |
| `serial_no` | text |  | Serial No |
| `item_group` | varchar | 140 | Item Group |
| `brand` | varchar | 140 | Brand Name |
| `item_tax_rate` | text |  | Item Tax Rate |
| `actual_batch_qty` | decimal | 21,9 | Available Batch Qty at Warehouse |
| `actual_qty` | decimal | 21,9 | Qty (Warehouse) |
| `sales_order` | varchar | 140 | Sales Order |
| `so_detail` | varchar | 140 | Sales Order Item |
| `delivery_note` | varchar | 140 | Delivery Note |
| `dn_detail` | varchar | 140 | Delivery Note Item |
| `delivered_qty` | decimal | 21,9 | Delivered Qty |
| `is_fixed_asset` | tinyint |  | Is Fixed Asset |
| `asset` | varchar | 140 | Asset |
| `page_break` | tinyint |  | Page Break |
| `finance_book` | varchar | 140 | Finance Book |
| `asset_gross_value` | decimal | 21,9 | Asset Gross Value |
| `asset_value_after_depreciation` | decimal | 21,9 | Asset Value After Depreciation |
| `project` | varchar | 140 | Project |
| `sales_invoice_item` | varchar | 140 | Sales Invoice Item |
| `incoming_rate` | decimal | 21,9 | Incoming Rate (Costing) |
| `stock_uom_rate` | decimal | 21,9 | Rate of Stock UOM |
| `discount_account` | varchar | 140 | Discount Account |
| `grant_commission` | tinyint |  | Grant Commission |
| `purchase_order` | varchar | 140 | Purchase Order |
| `purchase_order_item` | varchar | 140 | Purchase Order Item |
| `has_item_scanned` | tinyint |  | Has Item Scanned |
| `serial_and_batch_bundle` | varchar | 140 | Serial and Batch Bundle |
| `use_serial_batch_fields` | tinyint |  | Use Serial No / Batch Fields |
| `distributed_discount_amount` | decimal | 21,9 | Distributed Discount Amount |
| `mapped_additional_discount_amount` | decimal | 21,9 | Additional Discount per Stock Unit |
| `company_total_stock` | decimal | 21,9 | Qty (Company) |
| `pos_invoice_item` | varchar | 140 | POS Invoice Item |
| `pos_invoice` | varchar | 140 | POS Invoice |
| `scio_detail` | varchar | 140 | SCIO Detail |
| `tax_withholding_category` | varchar | 140 | Tax Withholding Category |
| `apply_tds` | tinyint |  | Consider for Tax Withholding |
| `against_pick_list` | varchar | 140 | Against Pick List |
| `pick_list_item` | varchar | 140 | Pick List Item |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabSales Invoice`](#tabsales-invoice) | matches name, parenttype = 'Sales Invoice' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `income_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `item_tax_template` | [`tabItem Tax Template`](#tabitem-tax-template) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `deferred_revenue_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `weight_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `target_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `quality_inspection` | [`tabQuality Inspection`](11-kalite.md#tabquality-inspection) | matches name |
| `batch_no` | [`tabBatch`](10-stok-hareket.md#tabbatch) | matches name |
| `item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | matches name |
| `sales_order` | [`tabSales Order`](06-satis.md#tabsales-order) | matches name |
| `delivery_note` | [`tabDelivery Note`](10-stok-hareket.md#tabdelivery-note) | matches name |
| `asset` | [`tabAsset`](14-duran-varlik.md#tabasset) | matches name |
| `finance_book` | [`tabFinance Book`](01-genel-muhasebe.md#tabfinance-book) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `discount_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `purchase_order` | [`tabPurchase Order`](08-satinalma.md#tabpurchase-order) | matches name |
| `serial_and_batch_bundle` | [`tabSerial and Batch Bundle`](10-stok-hareket.md#tabserial-and-batch-bundle) | matches name |
| `pos_invoice` | [`tabPOS Invoice`](04-perakende.md#tabpos-invoice) | matches name |
| `tax_withholding_category` | [`tabTax Withholding Category`](#tabtax-withholding-category) | matches name |
| `against_pick_list` | [`tabPick List`](10-stok-hareket.md#tabpick-list) | matches name |

## tabSales Invoice Advance

Advances allocated to a sales invoice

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
| `remarks` | text |  | Remarks |
| `reference_row` | varchar | 140 | Reference Row |
| `advance_amount` | decimal | 21,9 | Advance Amount |
| `allocated_amount` | decimal | 21,9 | Allocated Amount |
| `exchange_gain_loss` | decimal | 21,9 | Exchange Gain/Loss |
| `ref_exchange_rate` | decimal | 21,9 | Reference Exchange Rate |
| `difference_posting_date` | date |  | Difference Posting Date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabPOS Invoice`](04-perakende.md#tabpos-invoice) | matches name, parenttype = 'POS Invoice' |
| `parent` | [`tabSales Invoice`](#tabsales-invoice) | matches name, parenttype = 'Sales Invoice' |
| `reference_type` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |

## tabSales Invoice Payment

Payments received on a sales invoice (POS)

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
| `account` | varchar | 140 | Account |
| `type` | varchar | 140 | Type |
| `base_amount` | decimal | 21,9 | Amount (Company Currency) |
| `clearance_date` | date |  | Clearance Date |
| `default` | tinyint |  | Default |
| `reference_no` | varchar | 140 | Reference No |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabPOS Invoice`](04-perakende.md#tabpos-invoice) | matches name, parenttype = 'POS Invoice' |
| `parent` | [`tabSales Invoice`](#tabsales-invoice) | matches name, parenttype = 'Sales Invoice' |
| `mode_of_payment` | [`tabMode of Payment`](03-odeme-banka.md#tabmode-of-payment) | matches name |
| `account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |

## tabSales Invoice Timesheet

Timesheets billed on a sales invoice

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
| `time_sheet` | varchar | 140 | Time Sheet |
| `billing_hours` | decimal | 21,9 | Billing Hours |
| `billing_amount` | decimal | 21,9 | Billing Amount |
| `timesheet_detail` | varchar | 140 | Timesheet Detail |
| `activity_type` | varchar | 140 | Activity Type |
| `description` | text |  | Description |
| `from_time` | datetime | 6 | From Time |
| `to_time` | datetime | 6 | To Time |
| `project_name` | varchar | 140 | Project Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabPOS Invoice`](04-perakende.md#tabpos-invoice) | matches name, parenttype = 'POS Invoice' |
| `parent` | [`tabSales Invoice`](#tabsales-invoice) | matches name, parenttype = 'Sales Invoice' |
| `time_sheet` | [`tabTimesheet`](15-proje.md#tabtimesheet) | matches name |
| `activity_type` | [`tabActivity Type`](15-proje.md#tabactivity-type) | matches name |

## tabPurchase Invoice

Purchase invoice

> `name` comes from a naming series, for example `ACC-PINV-.YYYY.-`

> Fields not in version 15: `sender`, `claimed_landed_cost_amount`, `tax_withholding_group`, `ignore_tax_withholding_threshold`, `override_tax_withholding_entries`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `naming_series` | varchar | 140 | Series |
| `supplier` | varchar | 140 | Supplier |
| `supplier_name` | varchar | 140 | Supplier Name |
| `tax_id` | varchar | 140 | Tax ID |
| `due_date` | date |  | Due Date |
| `is_paid` | tinyint |  | Is Paid |
| `is_return` | tinyint |  | Is Return (Debit Note) |
| `apply_tds` | tinyint |  | Consider for Tax Withholding |
| `company` | varchar | 140 | Company |
| `cost_center` | varchar | 140 | Cost Center |
| `posting_date` | date |  | Posting Date |
| `posting_time` | time | 6 | Posting Time |
| `set_posting_time` | tinyint |  | Edit Posting Date and Time |
| `amended_from` | varchar | 140 | Amended From |
| `on_hold` | tinyint |  | Hold Invoice |
| `release_date` | date |  | Release Date |
| `hold_comment` | text |  | Reason For Putting On Hold |
| `bill_no` | varchar | 140 | Supplier Invoice No |
| `bill_date` | date |  | Supplier Invoice Date |
| `return_against` | varchar | 140 | Return Against Purchase Invoice |
| `update_billed_amount_in_purchase_order` | tinyint |  | Update Billed Amount in Purchase Order |
| `update_billed_amount_in_purchase_receipt` | tinyint |  | Update Billed Amount in Purchase Receipt |
| `supplier_address` | varchar | 140 | Select Supplier Address |
| `address_display` | longtext |  | Address |
| `contact_person` | varchar | 140 | Contact Person |
| `contact_display` | text |  | Contact |
| `contact_mobile` | text |  | Mobile No |
| `contact_email` | text |  | Contact Email |
| `shipping_address` | varchar | 140 | Select Shipping Address |
| `shipping_address_display` | longtext |  | Shipping Address |
| `currency` | varchar | 140 | Currency |
| `conversion_rate` | decimal | 21,9 | Exchange Rate |
| `buying_price_list` | varchar | 140 | Price List |
| `price_list_currency` | varchar | 140 | Price List Currency |
| `plc_conversion_rate` | decimal | 21,9 | Price List Exchange Rate |
| `ignore_pricing_rule` | tinyint |  | Ignore Pricing Rule |
| `set_warehouse` | varchar | 140 | Set Accepted Warehouse |
| `rejected_warehouse` | varchar | 140 | Rejected Warehouse |
| `is_subcontracted` | tinyint |  | Is Subcontracted |
| `update_stock` | tinyint |  | Update Stock |
| `scan_barcode` | varchar | 140 | Scan Barcode |
| `total_qty` | decimal | 21,9 | Total Quantity |
| `base_total` | decimal | 21,9 | Total (Company Currency) |
| `base_net_total` | decimal | 21,9 | Net Total (Company Currency) |
| `total` | decimal | 21,9 | Total |
| `net_total` | decimal | 21,9 | Net Total |
| `total_net_weight` | decimal | 21,9 | Total Net Weight |
| `tax_category` | varchar | 140 | Tax Category |
| `shipping_rule` | varchar | 140 | Shipping Rule |
| `taxes_and_charges` | varchar | 140 | Purchase Taxes and Charges Template |
| `other_charges_calculation` | longtext |  | Taxes and Charges Calculation |
| `base_taxes_and_charges_added` | decimal | 21,9 | Taxes and Charges Added (Company Currency) |
| `base_taxes_and_charges_deducted` | decimal | 21,9 | Taxes and Charges Deducted (Company Currency) |
| `base_total_taxes_and_charges` | decimal | 21,9 | Total Taxes and Charges (Company Currency) |
| `taxes_and_charges_added` | decimal | 21,9 | Taxes and Charges Added |
| `taxes_and_charges_deducted` | decimal | 21,9 | Taxes and Charges Deducted |
| `total_taxes_and_charges` | decimal | 21,9 | Total Taxes and Charges |
| `apply_discount_on` | varchar | 140 | Apply Additional Discount On (`Grand Total`, `Net Total`) |
| `base_discount_amount` | decimal | 21,9 | Additional Discount Amount (Company Currency) |
| `additional_discount_percentage` | decimal | 21,9 | Additional Discount Percentage |
| `discount_amount` | decimal | 21,9 | Additional Discount Amount |
| `base_grand_total` | decimal | 21,9 | Grand Total |
| `base_rounding_adjustment` | decimal | 21,9 | Rounding Adjustment |
| `base_rounded_total` | decimal | 21,9 | Rounded Total |
| `base_in_words` | varchar | 240 | In Words |
| `grand_total` | decimal | 21,9 | Grand Total |
| `rounding_adjustment` | decimal | 21,9 | Rounding Adjustment |
| `rounded_total` | decimal | 21,9 | Rounded Total |
| `in_words` | varchar | 240 | In Words |
| `total_advance` | decimal | 21,9 | Total Advance |
| `outstanding_amount` | decimal | 21,9 | Outstanding Amount |
| `disable_rounded_total` | tinyint |  | Disable Rounded Total |
| `mode_of_payment` | varchar | 140 | Mode of payment |
| `cash_bank_account` | varchar | 140 | Cash/Bank Account |
| `clearance_date` | date |  | Clearance Date |
| `paid_amount` | decimal | 21,9 | Paid Amount |
| `base_paid_amount` | decimal | 21,9 | Paid Amount (Company Currency) |
| `write_off_amount` | decimal | 21,9 | Write Off Amount |
| `base_write_off_amount` | decimal | 21,9 | Write Off Amount (Company Currency) |
| `write_off_account` | varchar | 140 | Write Off Account |
| `write_off_cost_center` | varchar | 140 | Write Off Cost Center |
| `allocate_advances_automatically` | tinyint |  | Set Advances and Allocate (FIFO) |
| `payment_terms_template` | varchar | 140 | Payment Terms Template |
| `tc_name` | varchar | 140 | Terms |
| `terms` | longtext |  | Terms and Conditions |
| `letter_head` | varchar | 140 | Letter Head |
| `group_same_items` | tinyint |  | Group same items |
| `select_print_heading` | varchar | 140 | Print Heading |
| `language` | varchar | 140 | Print Language |
| `is_internal_supplier` | tinyint |  | Is Internal Supplier |
| `credit_to` | varchar | 140 | Credit To |
| `party_account_currency` | varchar | 140 | Party Account Currency |
| `is_opening` | varchar | 140 | Is Opening Entry (`No`, `Yes`) |
| `against_expense_account` | text |  | Against Expense Account |
| `status` | varchar | 140 | Status (`Draft`, `Return`, `Debit Note Issued`, `Submitted`, `Paid`, `Partly Paid`, `Unpaid`, `Overdue`, `Cancelled`, `Internal Transfer`) |
| `inter_company_invoice_reference` | varchar | 140 | Inter Company Invoice Reference |
| `remarks` | text |  | Remarks |
| `from_date` | date |  | From Date |
| `to_date` | date |  | To Date |
| `auto_repeat` | varchar | 140 | Auto Repeat |
| `billing_address` | varchar | 140 | Select Billing Address |
| `billing_address_display` | longtext |  | Billing Address |
| `project` | varchar | 140 | Project |
| `unrealized_profit_loss_account` | varchar | 140 | Unrealized Profit / Loss Account |
| `represents_company` | varchar | 140 | Represents Company |
| `set_from_warehouse` | varchar | 140 | Set From Warehouse |
| `supplier_warehouse` | varchar | 140 | Supplier Warehouse |
| `per_received` | decimal | 21,9 | Per Received |
| `ignore_default_payment_terms_template` | tinyint |  | Ignore Default Payment Terms Template |
| `subscription` | varchar | 140 | Subscription |
| `is_old_subcontracting_flow` | tinyint |  | Is Old Subcontracting Flow |
| `incoterm` | varchar | 140 | Incoterm |
| `named_place` | varchar | 140 | Named Place |
| `only_include_allocated_payments` | tinyint |  | Only Include Allocated Payments |
| `use_company_roundoff_cost_center` | tinyint |  | Use Company Default Round Off Cost Center |
| `use_transaction_date_exchange_rate` | tinyint |  | Use Transaction Date Exchange Rate |
| `supplier_group` | varchar | 140 | Supplier Group |
| `update_outstanding_for_self` | tinyint |  | Update Outstanding for Self |
| `sender` | varchar | 140 | Sender |
| `dispatch_address_display` | longtext |  | Dispatch Address |
| `dispatch_address` | varchar | 140 | Select Dispatch Address |
| `claimed_landed_cost_amount` | decimal | 21,9 | Claimed Landed Cost Amount (Company Currency) |
| `tax_withholding_group` | varchar | 140 | Tax Withholding Group |
| `ignore_tax_withholding_threshold` | tinyint |  | Ignore Tax Withholding Threshold |
| `override_tax_withholding_entries` | tinyint |  | Edit Tax Withholding Entries |
| `title` | varchar | 140 | Title |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `supplier` | [`tabSupplier`](08-satinalma.md#tabsupplier) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `amended_from` | [`tabPurchase Invoice`](#tabpurchase-invoice) | matches name |
| `return_against` | [`tabPurchase Invoice`](#tabpurchase-invoice) | matches name |
| `supplier_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | matches name |
| `shipping_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `buying_price_list` | [`tabPrice List`](05-fiyat-iskonto.md#tabprice-list) | matches name |
| `price_list_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `set_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `rejected_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `tax_category` | [`tabTax Category`](#tabtax-category) | matches name |
| `shipping_rule` | [`tabShipping Rule`](05-fiyat-iskonto.md#tabshipping-rule) | matches name |
| `taxes_and_charges` | [`tabPurchase Taxes and Charges Template`](#tabpurchase-taxes-and-charges-template) | matches name |
| `mode_of_payment` | [`tabMode of Payment`](03-odeme-banka.md#tabmode-of-payment) | matches name |
| `cash_bank_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `write_off_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `write_off_cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `payment_terms_template` | [`tabPayment Terms Template`](03-odeme-banka.md#tabpayment-terms-template) | matches name |
| `tc_name` | [`tabTerms and Conditions`](06-satis.md#tabterms-and-conditions) | matches name |
| `letter_head` | [`tabLetter Head`](18-adres-iletisim.md#tabletter-head) | matches name |
| `credit_to` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `party_account_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `inter_company_invoice_reference` | [`tabSales Invoice`](#tabsales-invoice) | matches name |
| `auto_repeat` | [`tabAuto Repeat`](19-sistem.md#tabauto-repeat) | matches name |
| `billing_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `unrealized_profit_loss_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `represents_company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `set_from_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `supplier_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `subscription` | [`tabSubscription`](#tabsubscription) | matches name |
| `incoterm` | [`tabIncoterm`](10-stok-hareket.md#tabincoterm) | matches name |
| `supplier_group` | [`tabSupplier Group`](08-satinalma.md#tabsupplier-group) | matches name |
| `dispatch_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `tax_withholding_group` | [`tabTax Withholding Group`](#tabtax-withholding-group) | matches name |
| `name` | [`tabPurchase Invoice Item`](#tabpurchase-invoice-item) | matches parent, parentfield = 'items' |
| `name` | [`tabPricing Rule Detail`](05-fiyat-iskonto.md#tabpricing-rule-detail) | matches parent, parentfield = 'pricing_rules' |
| `name` | [`tabPurchase Receipt Item Supplied`](08-satinalma.md#tabpurchase-receipt-item-supplied) | matches parent, parentfield = 'supplied_items' |
| `name` | [`tabPurchase Taxes and Charges`](#tabpurchase-taxes-and-charges) | matches parent, parentfield = 'taxes' |
| `name` | [`tabPurchase Invoice Advance`](#tabpurchase-invoice-advance) | matches parent, parentfield = 'advances' |
| `name` | [`tabPayment Schedule`](03-odeme-banka.md#tabpayment-schedule) | matches parent, parentfield = 'payment_schedule' |
| `name` | [`tabItem Wise Tax Detail`](#tabitem-wise-tax-detail) | matches parent, parentfield = 'item_wise_tax_details' |
| `name` | [`tabTax Withholding Entry`](#tabtax-withholding-entry) | matches parent, parentfield = 'tax_withholding_entries' |

## tabPurchase Invoice Item

Item lines of a purchase invoice

> Child table; it is linked to its parent document by the `parent` field.

> `name` is random and has no meaning.

> Fields not in version 15: `tax_withholding_category`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `parent` | varchar | 140 | Name of the parent record |
| `parenttype` | varchar | 140 | Document type of the parent record |
| `parentfield` | varchar | 140 | Name of the child table field on the parent |
| `idx` | int |  | Line number |
| `item_code` | varchar | 140 | Item |
| `item_name` | varchar | 140 | Item Name |
| `description` | longtext |  | Description |
| `image` | text |  | Image |
| `received_qty` | decimal | 21,9 | Received Qty |
| `qty` | decimal | 21,9 | Accepted Qty |
| `rejected_qty` | decimal | 21,9 | Rejected Qty |
| `stock_uom` | varchar | 140 | Stock UOM |
| `uom` | varchar | 140 | UOM |
| `conversion_factor` | decimal | 21,9 | UOM Conversion Factor |
| `stock_qty` | decimal | 21,9 | Accepted Qty in Stock UOM |
| `price_list_rate` | decimal | 21,9 | Price List Rate |
| `discount_percentage` | decimal | 21,9 | Discount on Price List Rate (%) |
| `discount_amount` | decimal | 21,9 | Discount Amount |
| `base_price_list_rate` | decimal | 21,9 | Price List Rate (Company Currency) |
| `rate` | decimal | 21,9 | Rate |
| `amount` | decimal | 21,9 | Amount |
| `base_rate` | decimal | 21,9 | Rate (Company Currency) |
| `base_amount` | decimal | 21,9 | Amount (Company Currency) |
| `pricing_rules` | text |  | Pricing Rules |
| `is_free_item` | tinyint |  | Is Free Item |
| `net_rate` | decimal | 21,9 | Net Rate |
| `net_amount` | decimal | 21,9 | Net Amount |
| `base_net_rate` | decimal | 21,9 | Net Rate (Company Currency) |
| `base_net_amount` | decimal | 21,9 | Net Amount (Company Currency) |
| `weight_per_unit` | decimal | 21,9 | Weight Per Unit |
| `total_weight` | decimal | 21,9 | Total Weight |
| `weight_uom` | varchar | 140 | Weight UOM |
| `warehouse` | varchar | 140 | Accepted Warehouse |
| `rejected_warehouse` | varchar | 140 | Rejected Warehouse |
| `quality_inspection` | varchar | 140 | Quality Inspection |
| `batch_no` | varchar | 140 | Batch No |
| `serial_no` | text |  | Serial No |
| `rejected_serial_no` | text |  | Rejected Serial No |
| `expense_account` | varchar | 140 | Expense Head |
| `item_tax_template` | varchar | 140 | Item Tax Template |
| `project` | varchar | 140 | Project |
| `cost_center` | varchar | 140 | Cost Center |
| `deferred_expense_account` | varchar | 140 | Deferred Expense Account |
| `service_stop_date` | date |  | Service Stop Date |
| `enable_deferred_expense` | tinyint |  | Enable Deferred Expense |
| `service_start_date` | date |  | Service Start Date |
| `service_end_date` | date |  | Service End Date |
| `allow_zero_valuation_rate` | tinyint |  | Allow Zero Valuation Rate |
| `brand` | varchar | 140 | Brand |
| `item_group` | varchar | 140 | Item Group |
| `item_tax_rate` | longtext |  | Item Tax Rate |
| `item_tax_amount` | decimal | 21,9 | Item Tax Amount Included in Value |
| `purchase_order` | varchar | 140 | Purchase Order |
| `bom` | varchar | 140 | BOM |
| `include_exploded_items` | tinyint |  | Include Exploded Items |
| `is_fixed_asset` | tinyint |  | Is Fixed Asset |
| `asset_location` | varchar | 140 | Asset Location |
| `po_detail` | varchar | 140 | Purchase Order Item |
| `purchase_receipt` | varchar | 140 | Purchase Receipt |
| `page_break` | tinyint |  | Page Break |
| `pr_detail` | varchar | 140 | Purchase Receipt Detail |
| `valuation_rate` | decimal | 21,9 | Valuation Rate |
| `rm_supp_cost` | decimal | 21,9 | Raw Materials Supplied Cost |
| `landed_cost_voucher_amount` | decimal | 21,9 | Landed Cost Voucher Amount |
| `manufacturer` | varchar | 140 | Manufacturer |
| `manufacturer_part_no` | varchar | 140 | Manufacturer Part Number |
| `asset_category` | varchar | 140 | Asset Category |
| `from_warehouse` | varchar | 140 | From Warehouse |
| `purchase_invoice_item` | varchar | 140 | Purchase Invoice Item |
| `stock_uom_rate` | decimal | 21,9 | Rate of Stock UOM |
| `sales_invoice_item` | varchar | 140 | Sales Invoice Item |
| `margin_type` | varchar | 140 | Margin Type (`Percentage`, `Amount`) |
| `margin_rate_or_amount` | decimal | 21,9 | Margin Rate or Amount |
| `rate_with_margin` | decimal | 21,9 | Rate With Margin |
| `base_rate_with_margin` | decimal | 21,9 | Rate With Margin (Company Currency) |
| `product_bundle` | varchar | 140 | Product Bundle |
| `apply_tds` | tinyint |  | Consider for Tax Withholding |
| `serial_and_batch_bundle` | varchar | 140 | Serial and Batch Bundle |
| `rejected_serial_and_batch_bundle` | varchar | 140 | Rejected Serial and Batch Bundle |
| `wip_composite_asset` | varchar | 140 | WIP Composite Asset |
| `use_serial_batch_fields` | tinyint |  | Use Serial No / Batch Fields |
| `material_request` | varchar | 140 | Material Request |
| `material_request_item` | varchar | 140 | Material Request Item |
| `sales_incoming_rate` | decimal | 21,9 | Sales Incoming Rate |
| `distributed_discount_amount` | decimal | 21,9 | Distributed Discount Amount |
| `mapped_additional_discount_amount` | decimal | 21,9 | Additional Discount per Stock Unit |
| `tax_withholding_category` | varchar | 140 | Tax Withholding Category |
| `delivered_by_supplier` | tinyint |  | Delivered by Supplier |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabPurchase Invoice`](#tabpurchase-invoice) | matches name, parenttype = 'Purchase Invoice' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `weight_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `rejected_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `quality_inspection` | [`tabQuality Inspection`](11-kalite.md#tabquality-inspection) | matches name |
| `batch_no` | [`tabBatch`](10-stok-hareket.md#tabbatch) | matches name |
| `expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `item_tax_template` | [`tabItem Tax Template`](#tabitem-tax-template) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `deferred_expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `brand` | [`tabBrand`](09-stok-tanim.md#tabbrand) | matches name |
| `item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | matches name |
| `purchase_order` | [`tabPurchase Order`](08-satinalma.md#tabpurchase-order) | matches name |
| `bom` | [`tabBOM`](12-uretim.md#tabbom) | matches name |
| `asset_location` | [`tabLocation`](14-duran-varlik.md#tablocation) | matches name |
| `purchase_receipt` | [`tabPurchase Receipt`](10-stok-hareket.md#tabpurchase-receipt) | matches name |
| `manufacturer` | [`tabManufacturer`](09-stok-tanim.md#tabmanufacturer) | matches name |
| `asset_category` | [`tabAsset Category`](14-duran-varlik.md#tabasset-category) | matches name |
| `from_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `product_bundle` | [`tabProduct Bundle`](06-satis.md#tabproduct-bundle) | matches name |
| `serial_and_batch_bundle` | [`tabSerial and Batch Bundle`](10-stok-hareket.md#tabserial-and-batch-bundle) | matches name |
| `rejected_serial_and_batch_bundle` | [`tabSerial and Batch Bundle`](10-stok-hareket.md#tabserial-and-batch-bundle) | matches name |
| `wip_composite_asset` | [`tabAsset`](14-duran-varlik.md#tabasset) | matches name |
| `material_request` | [`tabMaterial Request`](10-stok-hareket.md#tabmaterial-request) | matches name |
| `tax_withholding_category` | [`tabTax Withholding Category`](#tabtax-withholding-category) | matches name |

## tabPurchase Invoice Advance

Advances allocated to a purchase invoice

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
| `remarks` | text |  | Remarks |
| `reference_row` | varchar | 140 | Reference Row |
| `advance_amount` | decimal | 21,9 | Advance Amount |
| `allocated_amount` | decimal | 21,9 | Allocated Amount |
| `exchange_gain_loss` | decimal | 21,9 | Exchange Gain/Loss |
| `ref_exchange_rate` | decimal | 21,9 | Reference Exchange Rate |
| `difference_posting_date` | date |  | Difference Posting Date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabPurchase Invoice`](#tabpurchase-invoice) | matches name, parenttype = 'Purchase Invoice' |
| `reference_type` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |

## tabSales Taxes and Charges

Tax and charge lines of selling documents

> Child table; it is linked to its parent document by the `parent` field.

> Fields not in version 15: `set_by_item_tax_template`, `is_tax_withholding_account`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `parent` | varchar | 140 | Name of the parent record |
| `parenttype` | varchar | 140 | Document type of the parent record |
| `parentfield` | varchar | 140 | Name of the child table field on the parent |
| `idx` | int |  | Line number |
| `charge_type` | varchar | 140 | Type (`Actual`, `On Net Total`, `On Previous Row Amount`, `On Previous Row Total`, `On Item Quantity`) |
| `row_id` | varchar | 140 | Reference Row # |
| `account_head` | varchar | 140 | Account Head |
| `cost_center` | varchar | 140 | Cost Center |
| `description` | text |  | Description |
| `included_in_print_rate` | tinyint |  | Is this Tax included in Basic Rate? |
| `rate` | decimal | 21,9 | Tax Rate |
| `tax_amount` | decimal | 21,9 | Amount |
| `total` | decimal | 21,9 | Total |
| `tax_amount_after_discount_amount` | decimal | 21,9 | Tax Amount After Discount Amount |
| `base_tax_amount` | decimal | 21,9 | Amount (Company Currency) |
| `base_total` | decimal | 21,9 | Total (Company Currency) |
| `base_tax_amount_after_discount_amount` | decimal | 21,9 | Tax Amount After Discount Amount (Company Currency) |
| `project` | varchar | 140 | Project |
| `included_in_paid_amount` | tinyint |  | Considered In Paid Amount |
| `dont_recompute_tax` | tinyint |  | Don't Recompute Tax |
| `account_currency` | varchar | 140 | Account Currency |
| `net_amount` | decimal | 21,9 | Net Amount |
| `base_net_amount` | decimal | 21,9 | Net Amount (Company Currency) |
| `set_by_item_tax_template` | tinyint |  | Set by Item Tax Template |
| `is_tax_withholding_account` | tinyint |  | Is Tax Withholding Account |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabPOS Invoice`](04-perakende.md#tabpos-invoice) | matches name, parenttype = 'POS Invoice' |
| `parent` | [`tabSales Invoice`](#tabsales-invoice) | matches name, parenttype = 'Sales Invoice' |
| `parent` | [`tabSales Taxes and Charges Template`](#tabsales-taxes-and-charges-template) | matches name, parenttype = 'Sales Taxes and Charges Template' |
| `parent` | [`tabQuotation`](06-satis.md#tabquotation) | matches name, parenttype = 'Quotation' |
| `parent` | [`tabSales Order`](06-satis.md#tabsales-order) | matches name, parenttype = 'Sales Order' |
| `parent` | [`tabDelivery Note`](10-stok-hareket.md#tabdelivery-note) | matches name, parenttype = 'Delivery Note' |
| `account_head` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `account_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |

## tabPurchase Taxes and Charges

Tax and charge lines of buying documents

> Child table; it is linked to its parent document by the `parent` field.

> `name` is random and has no meaning.

> Fields not in version 15: `allocate_full_amount_to_stock_items`, `set_by_item_tax_template`, `dont_recompute_tax`, `allocate_by_item_wise_tax`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `parent` | varchar | 140 | Name of the parent record |
| `parenttype` | varchar | 140 | Document type of the parent record |
| `parentfield` | varchar | 140 | Name of the child table field on the parent |
| `idx` | int |  | Line number |
| `category` | varchar | 140 | Consider Tax or Charge for (`Valuation and Total`, `Valuation`, `Total`) |
| `add_deduct_tax` | varchar | 140 | Add Or Deduct (`Add`, `Deduct`) |
| `charge_type` | varchar | 140 | Type (`Actual`, `On Net Total`, `On Previous Row Amount`, `On Previous Row Total`, `On Item Quantity`) |
| `row_id` | varchar | 140 | Reference Row # |
| `allocate_full_amount_to_stock_items` | tinyint |  | Allocate Full Amount to Stock Items |
| `included_in_print_rate` | tinyint |  | Is this Tax included in Basic Rate? |
| `account_head` | varchar | 140 | Account Head |
| `cost_center` | varchar | 140 | Cost Center |
| `description` | text |  | Description |
| `rate` | decimal | 21,9 | Tax Rate |
| `tax_amount` | decimal | 21,9 | Amount |
| `tax_amount_after_discount_amount` | decimal | 21,9 | Tax Amount After Discount Amount |
| `total` | decimal | 21,9 | Total |
| `base_tax_amount` | decimal | 21,9 | Amount (Company Currency) |
| `base_total` | decimal | 21,9 | Total (Company Currency) |
| `base_tax_amount_after_discount_amount` | decimal | 21,9 | Tax Amount After Discount Amount |
| `project` | varchar | 140 | Project |
| `included_in_paid_amount` | tinyint |  | Considered In Paid Amount |
| `account_currency` | varchar | 140 | Account Currency |
| `is_tax_withholding_account` | tinyint |  | Is Tax Withholding Account |
| `net_amount` | decimal | 21,9 | Net Amount |
| `base_net_amount` | decimal | 21,9 | Net Amount (Company Currency) |
| `set_by_item_tax_template` | tinyint |  | Set by Item Tax Template |
| `dont_recompute_tax` | tinyint |  | Don't Recompute Tax |
| `allocate_by_item_wise_tax` | tinyint |  | Allocate by Item-wise Tax |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabPurchase Invoice`](#tabpurchase-invoice) | matches name, parenttype = 'Purchase Invoice' |
| `parent` | [`tabPurchase Taxes and Charges Template`](#tabpurchase-taxes-and-charges-template) | matches name, parenttype = 'Purchase Taxes and Charges Template' |
| `parent` | [`tabPurchase Order`](08-satinalma.md#tabpurchase-order) | matches name, parenttype = 'Purchase Order' |
| `parent` | [`tabSupplier Quotation`](08-satinalma.md#tabsupplier-quotation) | matches name, parenttype = 'Supplier Quotation' |
| `parent` | [`tabPurchase Receipt`](10-stok-hareket.md#tabpurchase-receipt) | matches name, parenttype = 'Purchase Receipt' |
| `account_head` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `account_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |

## tabAdvance Taxes and Charges

Tax and charge lines of a payment entry

> Child table; it is linked to its parent document by the `parent` field.

> Fields not in version 15: `net_amount`, `base_net_amount`, `set_by_item_tax_template`, `is_tax_withholding_account`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `parent` | varchar | 140 | Name of the parent record |
| `parenttype` | varchar | 140 | Document type of the parent record |
| `parentfield` | varchar | 140 | Name of the child table field on the parent |
| `idx` | int |  | Line number |
| `charge_type` | varchar | 140 | Type (`Actual`, `On Paid Amount`, `On Previous Row Amount`, `On Previous Row Total`) |
| `row_id` | varchar | 140 | Reference Row # |
| `account_head` | varchar | 140 | Account Head |
| `description` | text |  | Description |
| `cost_center` | varchar | 140 | Cost Center |
| `project` | varchar | 140 | Project |
| `rate` | decimal | 21,9 | Tax Rate |
| `tax_amount` | decimal | 21,9 | Amount |
| `total` | decimal | 21,9 | Total |
| `base_tax_amount` | decimal | 21,9 | Amount (Company Currency) |
| `base_total` | decimal | 21,9 | Total (Company Currency) |
| `add_deduct_tax` | varchar | 140 | Add Or Deduct (`Add`, `Deduct`) |
| `included_in_paid_amount` | tinyint |  | Considered In Paid Amount |
| `currency` | varchar | 140 | Account Currency |
| `net_amount` | decimal | 21,9 | Net Amount |
| `base_net_amount` | decimal | 21,9 | Net Amount (Company Currency) |
| `set_by_item_tax_template` | tinyint |  | Set by Item Tax Template |
| `is_tax_withholding_account` | tinyint |  | Is Tax Withholding Account |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabPayment Entry`](03-odeme-banka.md#tabpayment-entry) | matches name, parenttype = 'Payment Entry' |
| `account_head` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |

## tabSales Taxes and Charges Template

Sales tax and charge templates

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `title` | varchar | 140 | Title |
| `is_default` | tinyint |  | Default |
| `disabled` | tinyint |  | Disabled |
| `company` | varchar | 140 | Company |
| `tax_category` | varchar | 140 | Tax Category |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `tax_category` | [`tabTax Category`](#tabtax-category) | matches name |
| `name` | [`tabSales Taxes and Charges`](#tabsales-taxes-and-charges) | matches parent, parentfield = 'taxes' |

## tabPurchase Taxes and Charges Template

Purchase tax and charge templates

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `title` | varchar | 140 | Title |
| `is_default` | tinyint |  | Default |
| `disabled` | tinyint |  | Disabled |
| `company` | varchar | 140 | Company |
| `tax_category` | varchar | 140 | Tax Category |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `tax_category` | [`tabTax Category`](#tabtax-category) | matches name |
| `name` | [`tabPurchase Taxes and Charges`](#tabpurchase-taxes-and-charges) | matches parent, parentfield = 'taxes' |

## tabItem Tax Template

Item-specific tax templates

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `title` | varchar | 140 | Title |
| `company` | varchar | 140 | Company |
| `disabled` | tinyint |  | Disabled |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `name` | [`tabItem Tax Template Detail`](#tabitem-tax-template-detail) | matches parent, parentfield = 'taxes' |

## tabItem Tax Template Detail

Accounts and rates of an item tax template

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
| `tax_type` | varchar | 140 | Tax |
| `tax_rate` | decimal | 21,9 | Tax Rate |
| `not_applicable` | tinyint |  | Not Applicable |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabItem Tax Template`](#tabitem-tax-template) | matches name, parenttype = 'Item Tax Template' |
| `tax_type` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |

## tabItem Wise Tax Detail

Tax amounts broken down by item line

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
| `item_row` | varchar | 140 | Item Row |
| `tax_row` | varchar | 140 | Tax Row |
| `rate` | decimal | 21,9 | Tax Rate |
| `amount` | decimal | 21,9 | Tax Amount |
| `taxable_amount` | decimal | 21,9 | Taxable Amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabPOS Invoice`](04-perakende.md#tabpos-invoice) | matches name, parenttype = 'POS Invoice' |
| `parent` | [`tabPurchase Invoice`](#tabpurchase-invoice) | matches name, parenttype = 'Purchase Invoice' |
| `parent` | [`tabSales Invoice`](#tabsales-invoice) | matches name, parenttype = 'Sales Invoice' |
| `parent` | [`tabPurchase Order`](08-satinalma.md#tabpurchase-order) | matches name, parenttype = 'Purchase Order' |
| `parent` | [`tabSupplier Quotation`](08-satinalma.md#tabsupplier-quotation) | matches name, parenttype = 'Supplier Quotation' |
| `parent` | [`tabQuotation`](06-satis.md#tabquotation) | matches name, parenttype = 'Quotation' |
| `parent` | [`tabSales Order`](06-satis.md#tabsales-order) | matches name, parenttype = 'Sales Order' |
| `parent` | [`tabDelivery Note`](10-stok-hareket.md#tabdelivery-note) | matches name, parenttype = 'Delivery Note' |
| `parent` | [`tabPurchase Receipt`](10-stok-hareket.md#tabpurchase-receipt) | matches name, parenttype = 'Purchase Receipt' |

## tabTax Category

Tax categories

> `name` is taken from the `title` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `title` | varchar | 140 | Title |
| `disabled` | tinyint |  | Disabled |

## tabTax Rule

Rules that pick the tax template

> `name` comes from a naming series, for example `ACC-TAX-RULE-.YYYY.-.#####`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `tax_type` | varchar | 140 | Tax Type (`Sales`, `Purchase`) |
| `use_for_shopping_cart` | tinyint |  | Use for Shopping Cart |
| `sales_tax_template` | varchar | 140 | Sales Tax Template |
| `purchase_tax_template` | varchar | 140 | Purchase Tax Template |
| `customer` | varchar | 140 | Customer |
| `supplier` | varchar | 140 | Supplier |
| `item` | varchar | 140 | Item |
| `billing_city` | varchar | 140 | Billing City |
| `billing_county` | varchar | 140 | Billing County |
| `billing_state` | varchar | 140 | Billing State |
| `billing_zipcode` | varchar | 140 | Billing Zipcode |
| `billing_country` | varchar | 140 | Billing Country |
| `tax_category` | varchar | 140 | Tax Category |
| `customer_group` | varchar | 140 | Customer Group |
| `supplier_group` | varchar | 140 | Supplier Group |
| `item_group` | varchar | 140 | Item Group |
| `shipping_city` | varchar | 140 | Shipping City |
| `shipping_county` | varchar | 140 | Shipping County |
| `shipping_state` | varchar | 140 | Shipping State |
| `shipping_zipcode` | varchar | 140 | Shipping Zipcode |
| `shipping_country` | varchar | 140 | Shipping Country |
| `from_date` | date |  | From Date |
| `to_date` | date |  | To Date |
| `priority` | int |  | Priority |
| `company` | varchar | 140 | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `sales_tax_template` | [`tabSales Taxes and Charges Template`](#tabsales-taxes-and-charges-template) | matches name |
| `purchase_tax_template` | [`tabPurchase Taxes and Charges Template`](#tabpurchase-taxes-and-charges-template) | matches name |
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | matches name |
| `supplier` | [`tabSupplier`](08-satinalma.md#tabsupplier) | matches name |
| `item` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `billing_country` | [`tabCountry`](18-adres-iletisim.md#tabcountry) | matches name |
| `tax_category` | [`tabTax Category`](#tabtax-category) | matches name |
| `customer_group` | [`tabCustomer Group`](06-satis.md#tabcustomer-group) | matches name |
| `supplier_group` | [`tabSupplier Group`](08-satinalma.md#tabsupplier-group) | matches name |
| `item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | matches name |
| `shipping_country` | [`tabCountry`](18-adres-iletisim.md#tabcountry) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |

## tabTax Withholding Category

Withholding tax categories

> The user types the `name` value.

> Fields not in version 15: `tax_deduction_basis`, `disable_cumulative_threshold`, `disable_transaction_threshold`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `category_name` | varchar | 140 | Category Name |
| `tax_on_excess_amount` | tinyint |  | Only Deduct Tax On Excess Amount |
| `round_off_tax_amount` | tinyint |  | Round Off Tax Amount |
| `tax_deduction_basis` | varchar | 140 | Deduct Tax On Basis (`Gross Total`, `Net Total`) |
| `disable_cumulative_threshold` | tinyint |  | Disable Cumulative Threshold |
| `disable_transaction_threshold` | tinyint |  | Disable Transaction Threshold |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `name` | [`tabTax Withholding Rate`](#tabtax-withholding-rate) | matches parent, parentfield = 'rates' |
| `name` | [`tabTax Withholding Account`](#tabtax-withholding-account) | matches parent, parentfield = 'accounts' |

## tabTax Withholding Rate

Withholding tax rates and thresholds

> Child table; it is linked to its parent document by the `parent` field.

> Fields not in version 15: `tax_withholding_group`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `parent` | varchar | 140 | Name of the parent record |
| `parenttype` | varchar | 140 | Document type of the parent record |
| `parentfield` | varchar | 140 | Name of the child table field on the parent |
| `idx` | int |  | Line number |
| `tax_withholding_rate` | decimal | 21,9 | Tax Withholding Rate |
| `single_threshold` | decimal | 21,9 | Transaction Threshold |
| `cumulative_threshold` | decimal | 21,9 | Cumulative Threshold |
| `from_date` | date |  | From Date |
| `to_date` | date |  | To Date |
| `tax_withholding_group` | varchar | 140 | Tax Withholding Group |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabTax Withholding Category`](#tabtax-withholding-category) | matches name, parenttype = 'Tax Withholding Category' |
| `tax_withholding_group` | [`tabTax Withholding Group`](#tabtax-withholding-group) | matches name |

## tabTax Withholding Account

Withholding tax accounts by company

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
| `account` | varchar | 140 | Account |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabTax Withholding Category`](#tabtax-withholding-category) | matches name, parenttype = 'Tax Withholding Category' |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |

## tabTax Withholding Group

Withholding tax groups

> `name` is taken from the `group_name` field.

> Not in version 15, new in version 16.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `group_name` | varchar | 140 | Group Name |

## tabTax Withholding Entry

Withholding tax entries of documents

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
| `party_type` | varchar | 140 | Party Type |
| `party` | varchar | 140 | Party; document type is in `party_type` |
| `tax_id` | varchar | 140 | Tax ID |
| `tax_withholding_category` | varchar | 140 | Tax Withholding Category |
| `tax_rate` | decimal | 21,9 | Tax Rate |
| `taxable_amount` | decimal | 21,9 | Base Taxable Amount |
| `lower_deduction_certificate` | varchar | 140 | Lower Deduction Certificate |
| `status` | varchar | 140 | Status (`Settled`, `Under Withheld`, `Over Withheld`, `Duplicate`, `Cancelled`) |
| `currency` | varchar | 140 | Currency |
| `conversion_rate` | decimal | 21,9 | Exchange Rate |
| `withholding_doctype` | varchar | 140 | Withholding Document Type |
| `withholding_name` | varchar | 140 | Withholding Document Name; document type is in `withholding_doctype` |
| `taxable_doctype` | varchar | 140 | Taxable Document Type |
| `taxable_name` | varchar | 140 | Taxable Document Name; document type is in `taxable_doctype` |
| `taxable_date` | date |  | Taxable Date |
| `withholding_date` | date |  | Withholding Date |
| `under_withheld_reason` | varchar | 140 | Under Withheld Reason (`Threshold Exemption`, `Lower Deduction Certificate`) |
| `withholding_amount` | decimal | 21,9 | Base Tax Withheld |
| `tax_withholding_group` | varchar | 140 | Tax Withholding Group |
| `company` | varchar | 140 | Company |
| `created_by_migration` | tinyint |  | Created By Migration |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabJournal Entry`](01-genel-muhasebe.md#tabjournal-entry) | matches name, parenttype = 'Journal Entry' |
| `parent` | [`tabPayment Entry`](03-odeme-banka.md#tabpayment-entry) | matches name, parenttype = 'Payment Entry' |
| `parent` | [`tabPurchase Invoice`](#tabpurchase-invoice) | matches name, parenttype = 'Purchase Invoice' |
| `parent` | [`tabSales Invoice`](#tabsales-invoice) | matches name, parenttype = 'Sales Invoice' |
| `party_type` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |
| `tax_withholding_category` | [`tabTax Withholding Category`](#tabtax-withholding-category) | matches name |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `withholding_doctype` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |
| `taxable_doctype` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |
| `tax_withholding_group` | [`tabTax Withholding Group`](#tabtax-withholding-group) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |

## tabSouth Africa VAT Account

South Africa VAT accounts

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

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |

## tabOpening Invoice Creation Tool Item

Lines of the opening invoice creation tool

> Child table; it is linked to its parent document by the `parent` field.

> Fields not in version 15: `currency`, `supplier_invoice_date`, `party_name`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `parent` | varchar | 140 | Name of the parent record |
| `parenttype` | varchar | 140 | Document type of the parent record |
| `parentfield` | varchar | 140 | Name of the child table field on the parent |
| `idx` | int |  | Line number |
| `party_type` | varchar | 140 | Party Type |
| `party` | varchar | 140 | Party ID; document type is in `party_type` |
| `temporary_opening_account` | varchar | 140 | Temporary Opening Account |
| `posting_date` | date |  | Posting Date |
| `due_date` | date |  | Due Date |
| `item_name` | varchar | 140 | Item Name |
| `currency` | varchar | 140 | Currency |
| `outstanding_amount` | decimal | 21,9 | Outstanding Amount |
| `qty` | varchar | 140 | Quantity |
| `cost_center` | varchar | 140 | Cost Center |
| `invoice_number` | varchar | 140 | Invoice Number |
| `supplier_invoice_date` | date |  | Supplier Invoice Date |
| `party_name` | varchar | 140 | Party Name |
| `project` | varchar | 140 | Project |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `party_type` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |
| `temporary_opening_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |

## tabInvoice Discounting

Discounting of invoices with a bank

> `name` comes from a naming series, for example `ACC-INV-DISC-.YYYY.-.#####`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `posting_date` | date |  | Posting Date |
| `loan_start_date` | date |  | Loan Start Date |
| `loan_period` | int |  | Loan Period (Days) |
| `loan_end_date` | date |  | Loan End Date |
| `status` | varchar | 140 | Status (`Draft`, `Sanctioned`, `Disbursed`, `Settled`, `Cancelled`) |
| `company` | varchar | 140 | Company |
| `total_amount` | decimal | 21,9 | Total Amount |
| `bank_charges` | decimal | 21,9 | Bank Charges |
| `short_term_loan` | varchar | 140 | Short Term Loan Account |
| `bank_account` | varchar | 140 | Bank Account |
| `bank_charges_account` | varchar | 140 | Bank Charges Account |
| `accounts_receivable_credit` | varchar | 140 | Accounts Receivable Credit Account |
| `accounts_receivable_discounted` | varchar | 140 | Accounts Receivable Discounted Account |
| `accounts_receivable_unpaid` | varchar | 140 | Accounts Receivable Unpaid Account |
| `amended_from` | varchar | 140 | Amended From |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `short_term_loan` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `bank_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `bank_charges_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `accounts_receivable_credit` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `accounts_receivable_discounted` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `accounts_receivable_unpaid` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `amended_from` | [`tabInvoice Discounting`](#tabinvoice-discounting) | matches name |
| `name` | [`tabDiscounted Invoice`](#tabdiscounted-invoice) | matches parent, parentfield = 'invoices' |

## tabDiscounted Invoice

Discounted invoices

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
| `sales_invoice` | varchar | 140 | Invoice |
| `customer` | varchar | 140 | Customer |
| `posting_date` | date |  | Date |
| `outstanding_amount` | decimal | 21,9 | Outstanding Amount |
| `debit_to` | varchar | 140 | Debit To |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabInvoice Discounting`](#tabinvoice-discounting) | matches name, parenttype = 'Invoice Discounting' |
| `sales_invoice` | [`tabSales Invoice`](#tabsales-invoice) | matches name |
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | matches name |
| `debit_to` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |

## tabDunning

Dunning notice for overdue receivables

> `name` comes from a naming series, for example `DUNN-.MM.-.YY.-`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `company` | varchar | 140 | Company |
| `naming_series` | varchar | 140 | Series |
| `customer_name` | varchar | 140 | Customer Name |
| `posting_date` | date |  | Date |
| `dunning_type` | varchar | 140 | Dunning Type |
| `dunning_fee` | decimal | 21,9 | Dunning Fee |
| `language` | varchar | 140 | Print Language |
| `letter_head` | varchar | 140 | Letter Head |
| `amended_from` | varchar | 140 | Amended From |
| `body_text` | longtext |  | Body Text |
| `closing_text` | longtext |  | Closing Text |
| `posting_time` | time | 6 | Posting Time |
| `rate_of_interest` | decimal | 21,9 | Rate of Interest (%) Yearly |
| `address_display` | longtext |  | Address |
| `contact_display` | text |  | Contact |
| `contact_mobile` | text |  | Mobile No |
| `company_address_display` | longtext |  | Company Address Display |
| `contact_email` | varchar | 140 | Contact Email |
| `customer` | varchar | 140 | Customer |
| `grand_total` | decimal | 21,9 | Grand Total |
| `status` | varchar | 140 | Status (`Draft`, `Resolved`, `Unresolved`, `Cancelled`) |
| `superseded_by` | varchar | 140 | Superseded By |
| `income_account` | varchar | 140 | Income Account |
| `total_interest` | decimal | 21,9 | Total Interest |
| `total_outstanding` | decimal | 21,9 | Total Outstanding |
| `customer_address` | varchar | 140 | Customer Address |
| `contact_person` | varchar | 140 | Contact Person |
| `dunning_amount` | decimal | 21,9 | Dunning Amount |
| `cost_center` | varchar | 140 | Cost Center |
| `spacer` | varchar | 140 | Spacer |
| `company_address` | varchar | 140 | Company Address |
| `currency` | varchar | 140 | Currency |
| `conversion_rate` | decimal | 21,9 | Conversion Rate |
| `base_dunning_amount` | decimal | 21,9 | Dunning Amount (Company Currency) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `dunning_type` | [`tabDunning Type`](#tabdunning-type) | matches name |
| `language` | [`tabLanguage`](18-adres-iletisim.md#tablanguage) | matches name |
| `letter_head` | [`tabLetter Head`](18-adres-iletisim.md#tabletter-head) | matches name |
| `amended_from` | [`tabDunning`](#tabdunning) | matches name |
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | matches name |
| `superseded_by` | [`tabDunning`](#tabdunning) | matches name |
| `income_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `customer_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `company_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `name` | [`tabOverdue Payment`](#taboverdue-payment) | matches parent, parentfield = 'overdue_payments' |

## tabDunning Type

Dunning types

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `dunning_type` | varchar | 140 | Dunning Type |
| `dunning_fee` | decimal | 21,9 | Dunning Fee |
| `rate_of_interest` | decimal | 21,9 | Rate of Interest (%) Yearly |
| `is_default` | tinyint |  | Is Default |
| `income_account` | varchar | 140 | Income Account |
| `cost_center` | varchar | 140 | Cost Center |
| `company` | varchar | 140 | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `income_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `name` | [`tabDunning Letter Text`](#tabdunning-letter-text) | matches parent, parentfield = 'dunning_letter_text' |

## tabDunning Letter Text

Dunning letter texts by language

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
| `language` | varchar | 140 | Language |
| `is_default_language` | tinyint |  | Is Default Language |
| `body_text` | longtext |  | Body Text |
| `closing_text` | longtext |  | Closing Text |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabDunning Type`](#tabdunning-type) | matches name, parenttype = 'Dunning Type' |
| `language` | [`tabLanguage`](18-adres-iletisim.md#tablanguage) | matches name |

## tabOverdue Payment

Overdue payments in a dunning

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
| `mode_of_payment` | varchar | 140 | Mode of payment |
| `invoice_portion` | decimal | 21,9 | Invoice Portion |
| `payment_amount` | decimal | 21,9 | Payment Amount |
| `outstanding` | decimal | 21,9 | Outstanding |
| `paid_amount` | decimal | 21,9 | Paid Amount |
| `discounted_amount` | decimal | 21,9 | Discounted Amount |
| `sales_invoice` | varchar | 140 | Sales invoice |
| `payment_schedule` | varchar | 140 | Payment Schedule |
| `overdue_days` | varchar | 140 | Overdue Days |
| `dunning_level` | int |  | Dunning Level |
| `interest` | decimal | 21,9 | Interest |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabDunning`](#tabdunning) | matches name, parenttype = 'Dunning' |
| `payment_term` | [`tabPayment Term`](03-odeme-banka.md#tabpayment-term) | matches name |
| `mode_of_payment` | [`tabMode of Payment`](03-odeme-banka.md#tabmode-of-payment) | matches name |
| `sales_invoice` | [`tabSales Invoice`](#tabsales-invoice) | matches name |

## tabProcess Statement Of Accounts

Bulk sending of customer account statements

> The user types the `name` value.

> Fields not in version 15: `show_future_payments`, `print_format`, `show_opening_entries`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `frequency` | varchar | 140 | Frequency (`Daily`, `Weekly`, `Biweekly`, `Monthly`, `Quarterly`) |
| `company` | varchar | 140 | Company |
| `from_date` | date |  | From Date |
| `to_date` | date |  | To Date |
| `customer_collection` | varchar | 140 | Select Customers By (`Customer Group`, `Territory`, `Sales Partner`, `Sales Person`) |
| `collection_name` | varchar | 140 | Recipient; document type is in `customer_collection` |
| `account` | varchar | 140 | Account |
| `finance_book` | varchar | 140 | Finance Book |
| `orientation` | varchar | 140 | Orientation (`Landscape`, `Portrait`) |
| `start_date` | date |  | Start Date |
| `currency` | varchar | 140 | Currency |
| `include_ageing` | tinyint |  | Include Ageing Summary |
| `ageing_based_on` | varchar | 140 | Ageing Based On (`Due Date`, `Posting Date`) |
| `enable_auto_email` | tinyint |  | Enable Auto Email |
| `primary_mandatory` | tinyint |  | Send To Primary Contact |
| `filter_duration` | int |  | Filter Duration (Months) |
| `subject` | varchar | 140 | Subject |
| `body` | longtext |  | Body |
| `letter_head` | varchar | 140 | Letter Head |
| `terms_and_conditions` | varchar | 140 | Terms and Conditions |
| `include_break` | tinyint |  | Page Break After Each SoA |
| `show_net_values_in_party_account` | tinyint |  | Show Net Values in Party Account |
| `sender` | varchar | 140 | Sender |
| `report` | varchar | 140 | Report (`General Ledger`, `Accounts Receivable`) |
| `posting_date` | date |  | Posting Date |
| `payment_terms_template` | varchar | 140 | Payment Terms Template |
| `sales_partner` | varchar | 140 | Sales Partner |
| `sales_person` | varchar | 140 | Sales Person |
| `territory` | varchar | 140 | Territory |
| `based_on_payment_terms` | tinyint |  | Based On Payment Terms |
| `pdf_name` | varchar | 140 | PDF Name |
| `ignore_exchange_rate_revaluation_journals` | tinyint |  | Ignore Exchange Rate Revaluation and Gain / Loss Journals |
| `ignore_cr_dr_notes` | tinyint |  | Ignore System Generated Credit / Debit Notes |
| `show_remarks` | tinyint |  | Show Remarks |
| `categorize_by` | varchar | 140 | Categorize By (`Categorize by Voucher`, `Categorize by Voucher (Consolidated)`) |
| `show_future_payments` | tinyint |  | Show Future Payments |
| `print_format` | varchar | 140 | Print Format |
| `show_opening_entries` | tinyint |  | Show Opening Entries |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `finance_book` | [`tabFinance Book`](01-genel-muhasebe.md#tabfinance-book) | matches name |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `letter_head` | [`tabLetter Head`](18-adres-iletisim.md#tabletter-head) | matches name |
| `terms_and_conditions` | [`tabTerms and Conditions`](06-satis.md#tabterms-and-conditions) | matches name |
| `payment_terms_template` | [`tabPayment Terms Template`](03-odeme-banka.md#tabpayment-terms-template) | matches name |
| `sales_partner` | [`tabSales Partner`](06-satis.md#tabsales-partner) | matches name |
| `sales_person` | [`tabSales Person`](06-satis.md#tabsales-person) | matches name |
| `territory` | [`tabTerritory`](06-satis.md#tabterritory) | matches name |
| `name` | [`tabPSOA Cost Center`](#tabpsoa-cost-center) | matches parent, parentfield = 'cost_center' |
| `name` | [`tabPSOA Project`](#tabpsoa-project) | matches parent, parentfield = 'project' |
| `name` | [`tabProcess Statement Of Accounts CC`](#tabprocess-statement-of-accounts-cc) | matches parent, parentfield = 'cc_to' |
| `name` | [`tabProcess Statement Of Accounts Customer`](#tabprocess-statement-of-accounts-customer) | matches parent, parentfield = 'customers' |

## tabProcess Statement Of Accounts Customer

Customers receiving the statement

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
| `customer` | varchar | 140 | Customer |
| `primary_email` | varchar | 140 | Primary Contact Email |
| `billing_email` | varchar | 140 | Billing Email |
| `customer_name` | varchar | 140 | Customer Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabProcess Statement Of Accounts`](#tabprocess-statement-of-accounts) | matches name, parenttype = 'Process Statement Of Accounts' |
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | matches name |

## tabProcess Statement Of Accounts CC

Users copied on the statement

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
| `cc` | varchar | 140 | CC |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabProcess Statement Of Accounts`](#tabprocess-statement-of-accounts) | matches name, parenttype = 'Process Statement Of Accounts' |
| `cc` | [`tabUser`](19-sistem.md#tabuser) | matches name |

## tabPSOA Cost Center

Cost centers in the statement filter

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
| `cost_center_name` | varchar | 140 | Cost Center |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabProcess Statement Of Accounts`](#tabprocess-statement-of-accounts) | matches name, parenttype = 'Process Statement Of Accounts' |
| `cost_center_name` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |

## tabPSOA Project

Projects in the statement filter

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
| `project_name` | varchar | 140 | Project |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabProcess Statement Of Accounts`](#tabprocess-statement-of-accounts) | matches name, parenttype = 'Process Statement Of Accounts' |
| `project_name` | [`tabProject`](15-proje.md#tabproject) | matches name |

## tabSubscription

Subscriptions for recurring invoicing

> `name` comes from a naming series, for example `ACC-SUB-.YYYY.-.#####`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `status` | varchar | 140 | Status (`Trialing`, `Active`, `Grace Period`, `Cancelled`, `Unpaid`, `Completed`) |
| `cancelation_date` | date |  | Cancelation Date |
| `trial_period_start` | date |  | Trial Period Start Date |
| `trial_period_end` | date |  | Trial Period End Date |
| `current_invoice_start` | date |  | Current Invoice Start Date |
| `current_invoice_end` | date |  | Current Invoice End Date |
| `days_until_due` | int |  | Days Until Due |
| `cancel_at_period_end` | tinyint |  | Cancel At End Of Period |
| `apply_additional_discount` | varchar | 140 | Apply Additional Discount On (`Grand Total`, `Net Total`) |
| `additional_discount_percentage` | decimal | 21,9 | Additional Discount Percentage |
| `additional_discount_amount` | decimal | 21,9 | Additional Discount Amount |
| `party_type` | varchar | 140 | Party Type |
| `party` | varchar | 140 | Party; document type is in `party_type` |
| `sales_tax_template` | varchar | 140 | Sales Taxes and Charges Template |
| `purchase_tax_template` | varchar | 140 | Purchase Taxes and Charges Template |
| `follow_calendar_months` | tinyint |  | Follow Calendar Months |
| `generate_new_invoices_past_due_date` | tinyint |  | Generate New Invoices Past Due Date |
| `end_date` | date |  | Subscription End Date |
| `start_date` | date |  | Subscription Start Date |
| `cost_center` | varchar | 140 | Cost Center |
| `company` | varchar | 140 | Company |
| `submit_invoice` | tinyint |  | Submit Generated Invoices |
| `generate_invoice_at` | varchar | 140 | Generate Invoice At (`End of the current subscription period`, `Beginning of the current subscription period`, `Days before the current subscription period`) |
| `number_of_days` | int |  | Number of Days |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `party_type` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |
| `sales_tax_template` | [`tabSales Taxes and Charges Template`](#tabsales-taxes-and-charges-template) | matches name |
| `purchase_tax_template` | [`tabPurchase Taxes and Charges Template`](#tabpurchase-taxes-and-charges-template) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `name` | [`tabSubscription Plan Detail`](#tabsubscription-plan-detail) | matches parent, parentfield = 'plans' |

## tabSubscription Plan

Subscription plans

> `name` is taken from the `plan_name` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `plan_name` | varchar | 140 | Plan Name |
| `currency` | varchar | 140 | Currency |
| `item` | varchar | 140 | Item |
| `price_determination` | varchar | 140 | Subscription Price Based On (`Fixed Rate`, `Based On Price List`, `Monthly Rate`) |
| `cost` | decimal | 21,9 | Cost |
| `price_list` | varchar | 140 | Price List |
| `billing_interval` | varchar | 140 | Billing Interval (`Day`, `Week`, `Month`, `Year`) |
| `billing_interval_count` | int |  | Billing Interval Count |
| `payment_gateway` | varchar | 140 | Payment Gateway |
| `cost_center` | varchar | 140 | Cost Center |
| `product_price_id` | varchar | 140 | Product Price ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `item` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `price_list` | [`tabPrice List`](05-fiyat-iskonto.md#tabprice-list) | matches name |
| `payment_gateway` | [`tabPayment Gateway Account`](03-odeme-banka.md#tabpayment-gateway-account) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |

## tabSubscription Plan Detail

Plans attached to a subscription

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
| `qty` | int |  | Quantity |
| `plan` | varchar | 140 | Plan |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabPayment Request`](03-odeme-banka.md#tabpayment-request) | matches name, parenttype = 'Payment Request' |
| `parent` | [`tabSubscription`](#tabsubscription) | matches name, parenttype = 'Subscription' |
| `plan` | [`tabSubscription Plan`](#tabsubscription-plan) | matches name |

## tabSubscription Invoice

Invoices created from a subscription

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
| `invoice` | varchar | 140 | Invoice; document type is in `document_type` |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `document_type` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |

## tabProcess Subscription

Batch processing of subscriptions

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `amended_from` | varchar | 140 | Amended From |
| `posting_date` | date |  | Posting Date |
| `subscription` | varchar | 140 | Subscription |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `amended_from` | [`tabProcess Subscription`](#tabprocess-subscription) | matches name |
| `subscription` | [`tabSubscription`](#tabsubscription) | matches name |
