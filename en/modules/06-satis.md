# Selling

[← Home](../README.md) · [Türkçe](../../moduller/06-satis.md) · 30 tables

| Table | Description |
|---|---|
| [`tabCustomer`](#tabcustomer) | Customers |
| [`tabCustomer Group`](#tabcustomer-group) | Customer groups |
| [`tabCustomer Credit Limit`](#tabcustomer-credit-limit) | Credit limits of a customer by company |
| [`tabSupplier Number At Customer`](#tabsupplier-number-at-customer) | Our supplier numbers at the customer |
| [`tabAllowed To Transact With`](#taballowed-to-transact-with) | Companies an internal party may transact with |
| [`tabParty Specific Item`](#tabparty-specific-item) | Item restrictions by party |
| [`tabQuotation`](#tabquotation) | Sales quotation |
| [`tabQuotation Item`](#tabquotation-item) | Item lines of a quotation |
| [`tabQuotation Lost Reason`](#tabquotation-lost-reason) | Reasons for losing quotations |
| [`tabQuotation Lost Reason Detail`](#tabquotation-lost-reason-detail) | Lost reasons selected on a quotation |
| [`tabSales Order`](#tabsales-order) | Sales Order |
| [`tabSales Order Item`](#tabsales-order-item) | Item lines of a sales order |
| [`tabDelivery Schedule Item`](#tabdelivery-schedule-item) | Delivery schedule of a sales order |
| [`tabProforma Invoice`](#tabproforma-invoice) | Proforma invoice |
| [`tabProforma Invoice Item`](#tabproforma-invoice-item) | Item lines of a proforma invoice |
| [`tabProduct Bundle`](#tabproduct-bundle) | Product bundles |
| [`tabProduct Bundle Item`](#tabproduct-bundle-item) | Items in a product bundle |
| [`tabInstallation Note`](#tabinstallation-note) | Installation note |
| [`tabInstallation Note Item`](#tabinstallation-note-item) | Items installed |
| [`tabSales Person`](#tabsales-person) | Sales persons |
| [`tabSales Team`](#tabsales-team) | Sales team and contribution on a document |
| [`tabSales Partner`](#tabsales-partner) | Sales partners (dealers, commission agents) |
| [`tabSales Partner Type`](#tabsales-partner-type) | Sales partner types |
| [`tabTarget Detail`](#tabtarget-detail) | Sales targets |
| [`tabTerritory`](#tabterritory) | Sales territories |
| [`tabIndustry Type`](#tabindustry-type) | Industries |
| [`tabBlanket Order`](#tabblanket-order) | Blanket order (selling or buying) |
| [`tabBlanket Order Item`](#tabblanket-order-item) | Item lines of a blanket order |
| [`tabAuthorization Rule`](#tabauthorization-rule) | Approval authorities by amount or discount |
| [`tabTerms and Conditions`](#tabterms-and-conditions) | Terms and conditions texts |

## tabCustomer

Customers

> `name` comes from a naming series, for example `CUST-.YYYY.-`

> Fields not in version 15: `alias`, `on_hold`, `release_date`, `restrict_to_companies`, `tax_withholding_group`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `naming_series` | varchar | 140 | Series |
| `customer_name` | varchar | 140 | Customer Name |
| `alias` | varchar | 140 | Alias |
| `gender` | varchar | 140 | Gender |
| `customer_type` | varchar | 140 | Customer Type (`Company`, `Individual`, `Partnership`) |
| `default_bank_account` | varchar | 140 | Company Bank Account |
| `lead_name` | varchar | 140 | Lead |
| `image` | text |  | Image |
| `account_manager` | varchar | 140 | Account Manager |
| `customer_group` | varchar | 140 | Customer Group |
| `territory` | varchar | 140 | Territory |
| `tax_id` | varchar | 140 | Tax ID |
| `tax_category` | varchar | 140 | Tax Category |
| `disabled` | tinyint |  | Disabled |
| `is_internal_customer` | tinyint |  | Is Internal Customer |
| `represents_company` | varchar | 140 | Represents Company |
| `default_currency` | varchar | 140 | Billing Currency |
| `default_price_list` | varchar | 140 | Price List |
| `language` | varchar | 140 | Print Language |
| `website` | varchar | 140 | Website |
| `customer_primary_contact` | varchar | 140 | Customer Primary Contact |
| `mobile_no` | varchar | 140 | Mobile No |
| `email_id` | varchar | 140 | Email ID |
| `customer_primary_address` | varchar | 140 | Customer Primary Address |
| `primary_address` | longtext |  | Primary Address |
| `payment_terms` | varchar | 140 | Payment Terms Template |
| `customer_details` | text |  | Customer Details |
| `market_segment` | varchar | 140 | Market Segment |
| `industry` | varchar | 140 | Industry |
| `is_frozen` | tinyint |  | Is Frozen |
| `on_hold` | tinyint |  | Block Customer |
| `release_date` | date |  | Release Date |
| `loyalty_program` | varchar | 140 | Loyalty Program |
| `loyalty_program_tier` | varchar | 140 | Loyalty Program Tier |
| `default_sales_partner` | varchar | 140 | Sales Partner |
| `default_commission_rate` | decimal | 21,9 | Commission Rate |
| `customer_pos_id` | varchar | 140 | Customer POS ID |
| `so_required` | tinyint |  | Allow sales invoice creation without sales order |
| `dn_required` | tinyint |  | Allow sales invoice creation without delivery note |
| `tax_withholding_category` | varchar | 140 | Tax Withholding Category |
| `opportunity_name` | varchar | 140 | Opportunity |
| `restrict_to_companies` | tinyint |  | Restrict to Companies |
| `prospect_name` | varchar | 140 | Prospect |
| `first_name` | varchar | 140 | First Name |
| `last_name` | varchar | 140 | Last Name |
| `tax_withholding_group` | varchar | 140 | Tax Withholding Group |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `gender` | [`tabGender`](18-adres-iletisim.md#tabgender) | matches name |
| `default_bank_account` | [`tabBank Account`](03-odeme-banka.md#tabbank-account) | matches name |
| `lead_name` | [`tabLead`](07-crm.md#tablead) | matches name |
| `account_manager` | [`tabUser`](19-sistem.md#tabuser) | matches name |
| `customer_group` | [`tabCustomer Group`](#tabcustomer-group) | matches name |
| `territory` | [`tabTerritory`](#tabterritory) | matches name |
| `tax_category` | [`tabTax Category`](02-fatura-vergi.md#tabtax-category) | matches name |
| `represents_company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `default_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `default_price_list` | [`tabPrice List`](05-fiyat-iskonto.md#tabprice-list) | matches name |
| `language` | [`tabLanguage`](18-adres-iletisim.md#tablanguage) | matches name |
| `customer_primary_contact` | [`tabContact`](18-adres-iletisim.md#tabcontact) | matches name |
| `customer_primary_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `payment_terms` | [`tabPayment Terms Template`](03-odeme-banka.md#tabpayment-terms-template) | matches name |
| `market_segment` | [`tabMarket Segment`](07-crm.md#tabmarket-segment) | matches name |
| `industry` | [`tabIndustry Type`](#tabindustry-type) | matches name |
| `loyalty_program` | [`tabLoyalty Program`](04-perakende.md#tabloyalty-program) | matches name |
| `default_sales_partner` | [`tabSales Partner`](#tabsales-partner) | matches name |
| `tax_withholding_category` | [`tabTax Withholding Category`](02-fatura-vergi.md#tabtax-withholding-category) | matches name |
| `opportunity_name` | [`tabOpportunity`](07-crm.md#tabopportunity) | matches name |
| `prospect_name` | [`tabProspect`](07-crm.md#tabprospect) | matches name |
| `tax_withholding_group` | [`tabTax Withholding Group`](02-fatura-vergi.md#tabtax-withholding-group) | matches name |
| `name` | [`tabAllowed To Transact With`](#taballowed-to-transact-with) | matches parent, parentfield = 'companies' |
| `name` | [`tabParty Account`](03-odeme-banka.md#tabparty-account) | matches parent, parentfield = 'accounts' |
| `name` | [`tabSales Team`](#tabsales-team) | matches parent, parentfield = 'sales_team' |
| `name` | [`tabCustomer Credit Limit`](#tabcustomer-credit-limit) | matches parent, parentfield = 'credit_limits' |
| `name` | [`tabCompany Restriction`](09-stok-tanim.md#tabcompany-restriction) | matches parent, parentfield = 'allowed_companies' |
| `name` | [`tabSupplier Number At Customer`](#tabsupplier-number-at-customer) | matches parent, parentfield = 'supplier_numbers' |

## tabCustomer Group

Customer groups

> `name` is taken from the `customer_group_name` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `customer_group_name` | varchar | 140 | Customer Group Name |
| `parent_customer_group` | varchar | 140 | Parent Customer Group |
| `is_group` | tinyint |  | Is Group |
| `default_price_list` | varchar | 140 | Default Price List |
| `payment_terms` | varchar | 140 | Default Payment Terms Template |
| `lft` | int |  | Left value in the tree |
| `rgt` | int |  | Right value in the tree |
| `old_parent` | varchar | 140 | Previous parent (system) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent_customer_group` | [`tabCustomer Group`](#tabcustomer-group) | matches name |
| `default_price_list` | [`tabPrice List`](05-fiyat-iskonto.md#tabprice-list) | matches name |
| `payment_terms` | [`tabPayment Terms Template`](03-odeme-banka.md#tabpayment-terms-template) | matches name |
| `old_parent` | [`tabCustomer Group`](#tabcustomer-group) | matches name |
| `name` | [`tabParty Account`](03-odeme-banka.md#tabparty-account) | matches parent, parentfield = 'accounts' |
| `name` | [`tabCustomer Credit Limit`](#tabcustomer-credit-limit) | matches parent, parentfield = 'credit_limits' |

## tabCustomer Credit Limit

Credit limits of a customer by company

> Child table; it is linked to its parent document by the `parent` field.

> Fields not in version 15: `overdue_billing_threshold`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `parent` | varchar | 140 | Name of the parent record |
| `parenttype` | varchar | 140 | Document type of the parent record |
| `parentfield` | varchar | 140 | Name of the child table field on the parent |
| `idx` | int |  | Line number |
| `credit_limit` | decimal | 21,9 | Credit Limit |
| `overdue_billing_threshold` | decimal | 21,9 | Overdue Limit |
| `company` | varchar | 140 | Company |
| `bypass_credit_limit_check` | tinyint |  | Bypass credit limit check at sales order |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabCustomer`](#tabcustomer) | matches name, parenttype = 'Customer' |
| `parent` | [`tabCustomer Group`](#tabcustomer-group) | matches name, parenttype = 'Customer Group' |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |

## tabSupplier Number At Customer

Our supplier numbers at the customer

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
| `company` | varchar | 140 | Company |
| `supplier_number` | varchar | 140 | Supplier Number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabCustomer`](#tabcustomer) | matches name, parenttype = 'Customer' |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |

## tabAllowed To Transact With

Companies an internal party may transact with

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
| `parent` | [`tabSupplier`](08-satinalma.md#tabsupplier) | matches name, parenttype = 'Supplier' |
| `parent` | [`tabCustomer`](#tabcustomer) | matches name, parenttype = 'Customer' |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |

## tabParty Specific Item

Item restrictions by party

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `party_type` | varchar | 140 | Party Type (`Customer`, `Customer Group`, `Supplier`, `Supplier Group`) |
| `party` | varchar | 140 | Party Name; document type is in `party_type` |
| `restrict_based_on` | varchar | 140 | Restrict Items Based On (`Item`, `Item Group`, `Brand`) |
| `based_on_value` | varchar | 140 | Based On Value; document type is in `restrict_based_on` |

## tabQuotation

Sales quotation

> `name` comes from a naming series, for example `SAL-QTN-.YYYY.-`

> Fields not in version 15: `utm_campaign`, `utm_source`, `utm_medium`, `utm_content`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `naming_series` | varchar | 140 | Series |
| `quotation_to` | varchar | 140 | Quotation To |
| `party_name` | varchar | 140 | Party; document type is in `quotation_to` |
| `customer_name` | varchar | 140 | Customer Name |
| `amended_from` | varchar | 140 | Amended From |
| `company` | varchar | 140 | Company |
| `transaction_date` | date |  | Date |
| `valid_till` | date |  | Valid Till |
| `order_type` | varchar | 140 | Order Type (`Sales`, `Maintenance`, `Shopping Cart`) |
| `customer_address` | varchar | 140 | Customer Address |
| `address_display` | longtext |  | Address |
| `contact_person` | varchar | 140 | Contact Person |
| `contact_display` | text |  | Contact |
| `contact_mobile` | text |  | Mobile No |
| `contact_email` | varchar | 140 | Contact Email |
| `shipping_address_name` | varchar | 140 | Shipping Address |
| `shipping_address` | longtext |  | Shipping Address |
| `customer_group` | varchar | 140 | Customer Group |
| `territory` | varchar | 140 | Territory |
| `currency` | varchar | 140 | Currency |
| `conversion_rate` | decimal | 21,9 | Exchange Rate |
| `selling_price_list` | varchar | 140 | Price List |
| `price_list_currency` | varchar | 140 | Price List Currency |
| `plc_conversion_rate` | decimal | 21,9 | Price List Exchange Rate |
| `ignore_pricing_rule` | tinyint |  | Ignore Pricing Rule |
| `total_qty` | decimal | 21,9 | Total Quantity |
| `base_total` | decimal | 21,9 | Total (Company Currency) |
| `base_net_total` | decimal | 21,9 | Net Total (Company Currency) |
| `total` | decimal | 21,9 | Total |
| `net_total` | decimal | 21,9 | Net Total |
| `total_net_weight` | decimal | 21,9 | Total Net Weight |
| `tax_category` | varchar | 140 | Tax Category |
| `shipping_rule` | varchar | 140 | Shipping Rule |
| `taxes_and_charges` | varchar | 140 | Sales Taxes and Charges Template |
| `other_charges_calculation` | longtext |  | Taxes and Charges Calculation |
| `base_total_taxes_and_charges` | decimal | 21,9 | Total Taxes and Charges (Company Currency) |
| `total_taxes_and_charges` | decimal | 21,9 | Total Taxes and Charges |
| `coupon_code` | varchar | 140 | Coupon Code |
| `referral_sales_partner` | varchar | 140 | Referral Sales Partner |
| `apply_discount_on` | varchar | 140 | Apply Additional Discount On (`Grand Total`, `Net Total`) |
| `base_discount_amount` | decimal | 21,9 | Additional Discount Amount (Company Currency) |
| `additional_discount_percentage` | decimal | 21,9 | Additional Discount Percentage |
| `discount_amount` | decimal | 21,9 | Additional Discount Amount |
| `base_grand_total` | decimal | 21,9 | Grand Total (Company Currency) |
| `base_rounding_adjustment` | decimal | 21,9 | Rounding Adjustment (Company Currency) |
| `base_in_words` | varchar | 240 | In Words (Company Currency) |
| `base_rounded_total` | decimal | 21,9 | Rounded Total (Company Currency) |
| `grand_total` | decimal | 21,9 | Grand Total |
| `rounding_adjustment` | decimal | 21,9 | Rounding Adjustment |
| `rounded_total` | decimal | 21,9 | Rounded Total |
| `in_words` | varchar | 240 | In Words |
| `payment_terms_template` | varchar | 140 | Payment Terms Template |
| `tc_name` | varchar | 140 | Terms |
| `terms` | longtext |  | Term Details |
| `letter_head` | varchar | 140 | Letter Head |
| `group_same_items` | tinyint |  | Group same items |
| `select_print_heading` | varchar | 140 | Print Heading |
| `language` | varchar | 140 | Print Language |
| `auto_repeat` | varchar | 140 | Auto Repeat |
| `order_lost_reason` | text |  | Detailed Reason |
| `status` | varchar | 140 | Status (`Draft`, `Open`, `Replied`, `Partially Ordered`, `Ordered`, `Lost`, `Cancelled`, `Expired`) |
| `enq_det` | text |  | Opportunity Item |
| `supplier_quotation` | varchar | 140 | Supplier Quotation |
| `opportunity` | varchar | 140 | Opportunity |
| `company_address` | varchar | 140 | Company Address Name |
| `company_address_display` | longtext |  | Company Address |
| `scan_barcode` | varchar | 140 | Scan Barcode |
| `incoterm` | varchar | 140 | Incoterm |
| `named_place` | varchar | 140 | Named Place |
| `utm_campaign` | varchar | 140 | Campaign |
| `utm_source` | varchar | 140 | Source |
| `utm_medium` | varchar | 140 | Medium |
| `utm_content` | varchar | 140 | Content |
| `disable_rounded_total` | tinyint |  | Disable Rounded Total |
| `company_contact_person` | varchar | 140 | Company Contact Person |
| `has_unit_price_items` | tinyint |  | Has Unit Price Items |
| `title` | varchar | 140 | Title |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `quotation_to` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |
| `amended_from` | [`tabQuotation`](#tabquotation) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `customer_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | matches name |
| `shipping_address_name` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `customer_group` | [`tabCustomer Group`](#tabcustomer-group) | matches name |
| `territory` | [`tabTerritory`](#tabterritory) | matches name |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `selling_price_list` | [`tabPrice List`](05-fiyat-iskonto.md#tabprice-list) | matches name |
| `price_list_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `tax_category` | [`tabTax Category`](02-fatura-vergi.md#tabtax-category) | matches name |
| `shipping_rule` | [`tabShipping Rule`](05-fiyat-iskonto.md#tabshipping-rule) | matches name |
| `taxes_and_charges` | [`tabSales Taxes and Charges Template`](02-fatura-vergi.md#tabsales-taxes-and-charges-template) | matches name |
| `coupon_code` | [`tabCoupon Code`](05-fiyat-iskonto.md#tabcoupon-code) | matches name |
| `referral_sales_partner` | [`tabSales Partner`](#tabsales-partner) | matches name |
| `payment_terms_template` | [`tabPayment Terms Template`](03-odeme-banka.md#tabpayment-terms-template) | matches name |
| `tc_name` | [`tabTerms and Conditions`](#tabterms-and-conditions) | matches name |
| `letter_head` | [`tabLetter Head`](18-adres-iletisim.md#tabletter-head) | matches name |
| `language` | [`tabLanguage`](18-adres-iletisim.md#tablanguage) | matches name |
| `auto_repeat` | [`tabAuto Repeat`](19-sistem.md#tabauto-repeat) | matches name |
| `supplier_quotation` | [`tabSupplier Quotation`](08-satinalma.md#tabsupplier-quotation) | matches name |
| `opportunity` | [`tabOpportunity`](07-crm.md#tabopportunity) | matches name |
| `company_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `incoterm` | [`tabIncoterm`](10-stok-hareket.md#tabincoterm) | matches name |
| `company_contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | matches name |
| `name` | [`tabQuotation Item`](#tabquotation-item) | matches parent, parentfield = 'items' |
| `name` | [`tabPricing Rule Detail`](05-fiyat-iskonto.md#tabpricing-rule-detail) | matches parent, parentfield = 'pricing_rules' |
| `name` | [`tabSales Taxes and Charges`](02-fatura-vergi.md#tabsales-taxes-and-charges) | matches parent, parentfield = 'taxes' |
| `name` | [`tabPayment Schedule`](03-odeme-banka.md#tabpayment-schedule) | matches parent, parentfield = 'payment_schedule' |
| `name` | [`tabQuotation Lost Reason Detail`](#tabquotation-lost-reason-detail) | matches parent, parentfield = 'lost_reasons' |
| `name` | [`tabPacked Item`](10-stok-hareket.md#tabpacked-item) | matches parent, parentfield = 'packed_items' |
| `name` | [`tabCompetitor Detail`](07-crm.md#tabcompetitor-detail) | matches parent, parentfield = 'competitors' |
| `name` | [`tabItem Wise Tax Detail`](02-fatura-vergi.md#tabitem-wise-tax-detail) | matches parent, parentfield = 'item_wise_tax_details' |

## tabQuotation Item

Item lines of a quotation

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
| `item_code` | varchar | 140 | Item Code |
| `customer_item_code` | varchar | 140 | Customer's Item Code |
| `item_name` | varchar | 140 | Item Name |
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
| `net_rate` | decimal | 21,9 | Net Rate |
| `amount` | decimal | 21,9 | Amount |
| `net_amount` | decimal | 21,9 | Net Amount |
| `base_rate` | decimal | 21,9 | Rate (Company Currency) |
| `base_net_rate` | decimal | 21,9 | Net Rate (Company Currency) |
| `base_amount` | decimal | 21,9 | Amount (Company Currency) |
| `base_net_amount` | decimal | 21,9 | Net Amount (Company Currency) |
| `pricing_rules` | text |  | Pricing Rules |
| `is_free_item` | tinyint |  | Is Free Item |
| `weight_per_unit` | decimal | 21,9 | Weight Per Unit |
| `total_weight` | decimal | 21,9 | Total Weight |
| `weight_uom` | varchar | 140 | Weight UOM |
| `warehouse` | varchar | 140 | Warehouse |
| `projected_qty` | decimal | 21,9 | Projected Qty |
| `actual_qty` | decimal | 21,9 | Qty (Warehouse) |
| `prevdoc_doctype` | varchar | 140 | Against Doctype |
| `prevdoc_docname` | varchar | 140 | Against Docname; document type is in `prevdoc_doctype` |
| `item_tax_rate` | longtext |  | Item Tax Rate |
| `item_tax_template` | varchar | 140 | Item Tax Template |
| `page_break` | tinyint |  | Page Break |
| `item_group` | varchar | 140 | Item Group |
| `brand` | varchar | 140 | Brand |
| `additional_notes` | text |  | Additional Notes |
| `blanket_order` | varchar | 140 | Blanket Order |
| `blanket_order_rate` | decimal | 21,9 | Blanket Order Rate |
| `against_blanket_order` | tinyint |  | Against Blanket Order |
| `valuation_rate` | decimal | 21,9 | Valuation Rate |
| `gross_profit` | decimal | 21,9 | Gross Profit |
| `stock_uom_rate` | decimal | 21,9 | Rate of Stock UOM |
| `is_alternative` | tinyint |  | Is Alternative |
| `has_alternative_item` | tinyint |  | Has Alternative Item |
| `distributed_discount_amount` | decimal | 21,9 | Distributed Discount Amount |
| `mapped_additional_discount_amount` | decimal | 21,9 | Additional Discount per Stock Unit |
| `company_total_stock` | decimal | 21,9 | Qty (Company) |
| `ordered_qty` | decimal | 21,9 | Ordered Qty |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabQuotation`](#tabquotation) | matches name, parenttype = 'Quotation' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `weight_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `prevdoc_doctype` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |
| `item_tax_template` | [`tabItem Tax Template`](02-fatura-vergi.md#tabitem-tax-template) | matches name |
| `item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | matches name |
| `brand` | [`tabBrand`](09-stok-tanim.md#tabbrand) | matches name |
| `blanket_order` | [`tabBlanket Order`](#tabblanket-order) | matches name |

## tabQuotation Lost Reason

Reasons for losing quotations

> `name` is taken from the `order_lost_reason` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `order_lost_reason` | varchar | 140 | Quotation Lost Reason |

## tabQuotation Lost Reason Detail

Lost reasons selected on a quotation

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
| `lost_reason` | varchar | 140 | Quotation Lost Reason |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabQuotation`](#tabquotation) | matches name, parenttype = 'Quotation' |
| `lost_reason` | [`tabQuotation Lost Reason`](#tabquotation-lost-reason) | matches name |

## tabSales Order

Sales Order

> `name` comes from a naming series, for example `SAL-ORD-.YYYY.-`

> Fields not in version 15: `advance_payment_status`, `utm_medium`, `utm_content`, `utm_source`, `utm_campaign`, `is_subcontracted`, `transaction_time`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `naming_series` | varchar | 140 | Series |
| `customer` | varchar | 140 | Customer |
| `customer_name` | varchar | 140 | Customer Name |
| `order_type` | varchar | 140 | Order Type (`Sales`, `Maintenance`, `Shopping Cart`) |
| `amended_from` | varchar | 140 | Amended From |
| `company` | varchar | 140 | Company |
| `transaction_date` | date |  | Date |
| `delivery_date` | date |  | Delivery Date |
| `po_no` | varchar | 140 | Customer's Purchase Order |
| `po_date` | date |  | Customer's Purchase Order Date |
| `tax_id` | varchar | 140 | Tax ID |
| `customer_address` | varchar | 140 | Customer Address |
| `address_display` | longtext |  | Address |
| `contact_person` | varchar | 140 | Contact Person |
| `contact_display` | text |  | Contact |
| `contact_mobile` | text |  | Mobile No |
| `contact_email` | varchar | 140 | Contact Email |
| `company_address_display` | longtext |  | Company Address |
| `company_address` | varchar | 140 | Company Address Name |
| `shipping_address_name` | varchar | 140 | Shipping Address Name |
| `shipping_address` | longtext |  | Shipping Address |
| `customer_group` | varchar | 140 | Customer Group |
| `territory` | varchar | 140 | Territory |
| `currency` | varchar | 140 | Currency |
| `conversion_rate` | decimal | 21,9 | Exchange Rate |
| `selling_price_list` | varchar | 140 | Price List |
| `price_list_currency` | varchar | 140 | Price List Currency |
| `plc_conversion_rate` | decimal | 21,9 | Price List Exchange Rate |
| `ignore_pricing_rule` | tinyint |  | Ignore Pricing Rule |
| `set_warehouse` | varchar | 140 | Set Source Warehouse |
| `scan_barcode` | varchar | 140 | Scan Barcode |
| `total_qty` | decimal | 21,9 | Total Quantity |
| `base_total` | decimal | 21,9 | Total (Company Currency) |
| `base_net_total` | decimal | 21,9 | Net Total (Company Currency) |
| `total` | decimal | 21,9 | Total |
| `net_total` | decimal | 21,9 | Net Total |
| `total_net_weight` | decimal | 21,9 | Total Net Weight |
| `tax_category` | varchar | 140 | Tax Category |
| `shipping_rule` | varchar | 140 | Shipping Rule |
| `taxes_and_charges` | varchar | 140 | Sales Taxes and Charges Template |
| `other_charges_calculation` | longtext |  | Taxes and Charges Calculation |
| `base_total_taxes_and_charges` | decimal | 21,9 | Total Taxes and Charges (Company Currency) |
| `total_taxes_and_charges` | decimal | 21,9 | Total Taxes and Charges |
| `loyalty_points` | int |  | Loyalty Points |
| `loyalty_amount` | decimal | 21,9 | Loyalty Amount |
| `coupon_code` | varchar | 140 | Coupon Code |
| `apply_discount_on` | varchar | 140 | Apply Additional Discount On (`Grand Total`, `Net Total`) |
| `base_discount_amount` | decimal | 21,9 | Additional Discount Amount |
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
| `advance_paid` | decimal | 21,9 | Advance Paid |
| `payment_terms_template` | varchar | 140 | Payment Terms Template |
| `tc_name` | varchar | 140 | Terms |
| `terms` | longtext |  | Terms and Conditions Details |
| `inter_company_order_reference` | varchar | 140 | Inter Company Order Reference |
| `project` | varchar | 140 | Project |
| `party_account_currency` | varchar | 140 | Party Account Currency |
| `language` | varchar | 140 | Print Language |
| `letter_head` | varchar | 140 | Letter Head |
| `select_print_heading` | varchar | 140 | Print Heading |
| `group_same_items` | tinyint |  | Group same items |
| `status` | varchar | 140 | Status (`Draft`, `On Hold`, `To Pay`, `To Deliver and Bill`, `To Bill`, `To Deliver`, `Completed`, `Cancelled`, `Closed`) |
| `delivery_status` | varchar | 140 | Delivery Status (`Not Delivered`, `Fully Delivered`, `Partly Delivered`, `Closed`, `Not Applicable`) |
| `per_delivered` | decimal | 21,9 | % Delivered |
| `per_billed` | decimal | 21,9 | % Amount Billed |
| `billing_status` | varchar | 140 | Billing Status (`Not Billed`, `Fully Billed`, `Partly Billed`, `Closed`) |
| `sales_partner` | varchar | 140 | Sales Partner |
| `commission_rate` | decimal | 21,9 | Commission Rate |
| `total_commission` | decimal | 21,9 | Total Commission |
| `from_date` | date |  | From Date |
| `to_date` | date |  | To Date |
| `auto_repeat` | varchar | 140 | Auto Repeat |
| `contact_phone` | varchar | 140 | Phone |
| `skip_delivery_note` | tinyint |  | Skip Delivery Note |
| `is_internal_customer` | tinyint |  | Is Internal Customer |
| `represents_company` | varchar | 140 | Represents Company |
| `disable_rounded_total` | tinyint |  | Disable Rounded Total |
| `dispatch_address_name` | varchar | 140 | Dispatch Address Name |
| `dispatch_address` | longtext |  | Dispatch Address |
| `amount_eligible_for_commission` | decimal | 21,9 | Amount Eligible for Commission |
| `per_picked` | decimal | 21,9 | % Picked |
| `cost_center` | varchar | 140 | Cost Center |
| `incoterm` | varchar | 140 | Incoterm |
| `named_place` | varchar | 140 | Named Place |
| `reserve_stock` | tinyint |  | Reserve Stock |
| `advance_payment_status` | varchar | 140 | Advance Payment Status (`Not Requested`, `Requested`, `Partially Paid`, `Fully Paid`) |
| `utm_medium` | varchar | 140 | Medium |
| `utm_content` | varchar | 140 | Content |
| `utm_source` | varchar | 140 | Source |
| `utm_campaign` | varchar | 140 | Campaign |
| `company_contact_person` | varchar | 140 | Company Contact Person |
| `has_unit_price_items` | tinyint |  | Has Unit Price Items |
| `is_subcontracted` | tinyint |  | Is Subcontracted |
| `transaction_time` | time | 6 | Time |
| `ignore_default_payment_terms_template` | tinyint |  | Ignore Default Payment Terms Template |
| `title` | varchar | 140 | Title |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `customer` | [`tabCustomer`](#tabcustomer) | matches name |
| `amended_from` | [`tabSales Order`](#tabsales-order) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `customer_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | matches name |
| `company_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `shipping_address_name` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `customer_group` | [`tabCustomer Group`](#tabcustomer-group) | matches name |
| `territory` | [`tabTerritory`](#tabterritory) | matches name |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `selling_price_list` | [`tabPrice List`](05-fiyat-iskonto.md#tabprice-list) | matches name |
| `price_list_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `set_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `tax_category` | [`tabTax Category`](02-fatura-vergi.md#tabtax-category) | matches name |
| `shipping_rule` | [`tabShipping Rule`](05-fiyat-iskonto.md#tabshipping-rule) | matches name |
| `taxes_and_charges` | [`tabSales Taxes and Charges Template`](02-fatura-vergi.md#tabsales-taxes-and-charges-template) | matches name |
| `coupon_code` | [`tabCoupon Code`](05-fiyat-iskonto.md#tabcoupon-code) | matches name |
| `payment_terms_template` | [`tabPayment Terms Template`](03-odeme-banka.md#tabpayment-terms-template) | matches name |
| `tc_name` | [`tabTerms and Conditions`](#tabterms-and-conditions) | matches name |
| `inter_company_order_reference` | [`tabPurchase Order`](08-satinalma.md#tabpurchase-order) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `party_account_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `language` | [`tabLanguage`](18-adres-iletisim.md#tablanguage) | matches name |
| `letter_head` | [`tabLetter Head`](18-adres-iletisim.md#tabletter-head) | matches name |
| `sales_partner` | [`tabSales Partner`](#tabsales-partner) | matches name |
| `auto_repeat` | [`tabAuto Repeat`](19-sistem.md#tabauto-repeat) | matches name |
| `represents_company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `dispatch_address_name` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `incoterm` | [`tabIncoterm`](10-stok-hareket.md#tabincoterm) | matches name |
| `company_contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | matches name |
| `name` | [`tabSales Order Item`](#tabsales-order-item) | matches parent, parentfield = 'items' |
| `name` | [`tabPricing Rule Detail`](05-fiyat-iskonto.md#tabpricing-rule-detail) | matches parent, parentfield = 'pricing_rules' |
| `name` | [`tabSales Taxes and Charges`](02-fatura-vergi.md#tabsales-taxes-and-charges) | matches parent, parentfield = 'taxes' |
| `name` | [`tabPacked Item`](10-stok-hareket.md#tabpacked-item) | matches parent, parentfield = 'packed_items' |
| `name` | [`tabPayment Schedule`](03-odeme-banka.md#tabpayment-schedule) | matches parent, parentfield = 'payment_schedule' |
| `name` | [`tabSales Team`](#tabsales-team) | matches parent, parentfield = 'sales_team' |
| `name` | [`tabItem Wise Tax Detail`](02-fatura-vergi.md#tabitem-wise-tax-detail) | matches parent, parentfield = 'item_wise_tax_details' |

## tabSales Order Item

Item lines of a sales order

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
| `item_code` | varchar | 140 | Item Code |
| `customer_item_code` | varchar | 140 | Customer's Item Code |
| `ensure_delivery_based_on_produced_serial_no` | tinyint |  | Ensure Delivery Based on Produced Serial No |
| `item_name` | varchar | 140 | Item Name |
| `description` | longtext |  | Description |
| `delivery_date` | date |  | Delivery Date |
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
| `base_rate` | decimal | 21,9 | Basic Rate (Company Currency) |
| `base_amount` | decimal | 21,9 | Amount (Company Currency) |
| `pricing_rules` | text |  | Pricing Rules |
| `is_free_item` | tinyint |  | Is Free Item |
| `net_rate` | decimal | 21,9 | Net Rate |
| `net_amount` | decimal | 21,9 | Net Amount |
| `base_net_rate` | decimal | 21,9 | Net Rate (Company Currency) |
| `base_net_amount` | decimal | 21,9 | Net Amount (Company Currency) |
| `delivered_by_supplier` | tinyint |  | Supplier delivers to Customer |
| `supplier` | varchar | 140 | Supplier |
| `weight_per_unit` | decimal | 21,9 | Weight Per Unit |
| `total_weight` | decimal | 21,9 | Total Weight |
| `weight_uom` | varchar | 140 | Weight UOM |
| `warehouse` | varchar | 140 | Source Warehouse |
| `target_warehouse` | varchar | 140 | Customer Warehouse (Optional) |
| `prevdoc_docname` | varchar | 140 | Sales quotation |
| `brand` | varchar | 140 | Brand Name |
| `item_group` | varchar | 140 | Item Group |
| `billed_amt` | decimal | 21,9 | Billed Amt |
| `valuation_rate` | decimal | 21,9 | Valuation Rate |
| `gross_profit` | decimal | 21,9 | Gross Profit |
| `blanket_order` | varchar | 140 | Blanket Order |
| `blanket_order_rate` | decimal | 21,9 | Blanket Order Rate |
| `projected_qty` | decimal | 21,9 | Projected Qty |
| `actual_qty` | decimal | 21,9 | Qty (Warehouse) |
| `ordered_qty` | decimal | 21,9 | Ordered Qty |
| `delivered_qty` | decimal | 21,9 | Delivered Qty |
| `work_order_qty` | decimal | 21,9 | Work Order Qty |
| `returned_qty` | decimal | 21,9 | Returned Qty |
| `item_tax_template` | varchar | 140 | Item Tax Template |
| `page_break` | tinyint |  | Page Break |
| `planned_qty` | decimal | 21,9 | Planned Quantity |
| `produced_qty` | decimal | 21,9 | Produced Quantity |
| `item_tax_rate` | longtext |  | Item Tax Rate |
| `transaction_date` | date |  | Sales Order Date |
| `additional_notes` | text |  | Additional Notes |
| `against_blanket_order` | tinyint |  | Against Blanket Order |
| `bom_no` | varchar | 140 | BOM No |
| `stock_uom_rate` | decimal | 21,9 | Rate of Stock UOM |
| `grant_commission` | tinyint |  | Grant Commission |
| `picked_qty` | decimal | 21,9 | Picked Qty (in Stock UOM) |
| `purchase_order` | varchar | 140 | Purchase Order |
| `purchase_order_item` | varchar | 140 | Purchase Order Item |
| `quotation_item` | varchar | 140 | Quotation line |
| `material_request` | varchar | 140 | Material Request |
| `material_request_item` | varchar | 140 | Material Request Item |
| `reserve_stock` | tinyint |  | Reserve Stock |
| `stock_reserved_qty` | decimal | 21,9 | Stock Reserved Qty (in Stock UOM) |
| `production_plan_qty` | decimal | 21,9 | Production Plan Qty |
| `is_stock_item` | tinyint |  | Is Stock Item |
| `distributed_discount_amount` | decimal | 21,9 | Distributed Discount Amount |
| `mapped_additional_discount_amount` | decimal | 21,9 | Additional Discount per Stock Unit |
| `company_total_stock` | decimal | 21,9 | Qty (Company) |
| `cost_center` | varchar | 140 | Cost Center |
| `project` | varchar | 140 | Project |
| `subcontracted_qty` | decimal | 21,9 | Subcontracted Quantity |
| `fg_item` | varchar | 140 | Finished Good |
| `fg_item_qty` | decimal | 21,9 | Finished Good Qty |
| `requested_qty` | decimal | 21,9 | Requested Qty |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabSales Order`](#tabsales-order) | matches name, parenttype = 'Sales Order' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `supplier` | [`tabSupplier`](08-satinalma.md#tabsupplier) | matches name |
| `weight_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `target_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `prevdoc_docname` | [`tabQuotation`](#tabquotation) | matches name |
| `brand` | [`tabBrand`](09-stok-tanim.md#tabbrand) | matches name |
| `item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | matches name |
| `blanket_order` | [`tabBlanket Order`](#tabblanket-order) | matches name |
| `item_tax_template` | [`tabItem Tax Template`](02-fatura-vergi.md#tabitem-tax-template) | matches name |
| `bom_no` | [`tabBOM`](12-uretim.md#tabbom) | matches name |
| `purchase_order` | [`tabPurchase Order`](08-satinalma.md#tabpurchase-order) | matches name |
| `material_request` | [`tabMaterial Request`](10-stok-hareket.md#tabmaterial-request) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `fg_item` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |

## tabDelivery Schedule Item

Delivery schedule of a sales order

> Not in version 15, new in version 16.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `item_code` | varchar | 140 | Item Code |
| `qty` | decimal | 21,9 | Qty |
| `conversion_factor` | decimal | 21,9 | Conversion Factor |
| `stock_qty` | decimal | 21,9 | Stock Qty |
| `delivery_date` | date |  | Delivery Date |
| `sales_order` | varchar | 140 | Sales Order |
| `sales_order_item` | varchar | 140 | Sales Order Item |
| `warehouse` | varchar | 140 | Warehouse |
| `uom` | varchar | 140 | UOM |
| `stock_uom` | varchar | 140 | Stock UOM |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `sales_order` | [`tabSales Order`](#tabsales-order) | matches name |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |

## tabProforma Invoice

Proforma invoice

> `name` comes from a naming series, for example `PRO-.YYYY.-`

> Not in version 15, new in version 16.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `naming_series` | varchar | 140 | Series |
| `sales_order` | varchar | 140 | Sales Order |
| `customer` | varchar | 140 | Customer |
| `customer_name` | varchar | 140 | Customer Name |
| `proforma_date` | date |  | Date |
| `company` | varchar | 140 | Company |
| `currency` | varchar | 140 | Currency |
| `based_on` | varchar | 140 | Based On (`Quantity`, `Amount`) |
| `hide_item_qty` | tinyint |  | Hide Item Quantity in Print |
| `total_qty` | decimal | 21,9 | Total Quantity |
| `grand_total` | decimal | 21,9 | Grand Total |
| `print_format` | varchar | 140 | Print Format |
| `letter_head` | varchar | 140 | Letter Head |
| `proforma_pdf` | text |  | Proforma PDF |
| `status` | varchar | 140 | Status (`Draft`, `Issued`, `Cancelled`) |
| `sent_on` | datetime | 6 | Sent On |
| `emailed_to` | text |  | Emailed To |
| `amended_from` | varchar | 140 | Amended From |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `sales_order` | [`tabSales Order`](#tabsales-order) | matches name |
| `customer` | [`tabCustomer`](#tabcustomer) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `letter_head` | [`tabLetter Head`](18-adres-iletisim.md#tabletter-head) | matches name |
| `amended_from` | [`tabProforma Invoice`](#tabproforma-invoice) | matches name |
| `name` | [`tabProforma Invoice Item`](#tabproforma-invoice-item) | matches parent, parentfield = 'items' |

## tabProforma Invoice Item

Item lines of a proforma invoice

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
| `item_code` | varchar | 140 | Item Code |
| `item_name` | varchar | 140 | Item Name |
| `description` | longtext |  | Description |
| `qty` | decimal | 21,9 | Quantity |
| `uom` | varchar | 140 | UOM |
| `rate` | decimal | 21,9 | Rate |
| `amount` | decimal | 21,9 | Amount |
| `so_detail` | varchar | 140 | Sales Order Item |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabProforma Invoice`](#tabproforma-invoice) | matches name, parenttype = 'Proforma Invoice' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |

## tabProduct Bundle

Product bundles

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `new_item_code` | varchar | 140 | Parent Item |
| `description` | varchar | 140 | Description |
| `disabled` | tinyint |  | Disabled |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `new_item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `name` | [`tabProduct Bundle Item`](#tabproduct-bundle-item) | matches parent, parentfield = 'items' |

## tabProduct Bundle Item

Items in a product bundle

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
| `item_code` | varchar | 140 | Item |
| `qty` | decimal | 21,9 | Qty |
| `description` | longtext |  | Description |
| `rate` | decimal | 21,9 | Rate |
| `uom` | varchar | 140 | UOM |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabProduct Bundle`](#tabproduct-bundle) | matches name, parenttype = 'Product Bundle' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |

## tabInstallation Note

Installation note

> `name` comes from a naming series, for example `MAT-INS-.YYYY.-`

> Fields not in version 15: `project`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `naming_series` | varchar | 140 | Series |
| `customer` | varchar | 140 | Customer |
| `customer_address` | varchar | 140 | Customer Address |
| `contact_person` | varchar | 140 | Contact Person |
| `customer_name` | varchar | 140 | Name |
| `address_display` | longtext |  | Address |
| `contact_display` | text |  | Contact |
| `contact_mobile` | text |  | Mobile No |
| `contact_email` | varchar | 140 | Contact Email |
| `territory` | varchar | 140 | Territory |
| `customer_group` | varchar | 140 | Customer Group |
| `inst_date` | date |  | Installation Date |
| `inst_time` | time | 6 | Installation Time |
| `status` | varchar | 140 | Status (`Draft`, `Submitted`, `Cancelled`) |
| `company` | varchar | 140 | Company |
| `amended_from` | varchar | 140 | Amended From |
| `remarks` | text |  | Remarks |
| `project` | varchar | 140 | Project |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `customer` | [`tabCustomer`](#tabcustomer) | matches name |
| `customer_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | matches name |
| `territory` | [`tabTerritory`](#tabterritory) | matches name |
| `customer_group` | [`tabCustomer Group`](#tabcustomer-group) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `amended_from` | [`tabInstallation Note`](#tabinstallation-note) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `name` | [`tabInstallation Note Item`](#tabinstallation-note-item) | matches parent, parentfield = 'items' |

## tabInstallation Note Item

Items installed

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
| `item_code` | varchar | 140 | Item Code |
| `serial_no` | text |  | Serial No |
| `qty` | decimal | 21,9 | Installed Qty |
| `description` | longtext |  | Description |
| `prevdoc_detail_docname` | varchar | 140 | Against Document Detail No |
| `prevdoc_docname` | varchar | 140 | Against Document No |
| `prevdoc_doctype` | varchar | 140 | Document Type |
| `serial_and_batch_bundle` | varchar | 140 | Serial and Batch Bundle |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabInstallation Note`](#tabinstallation-note) | matches name, parenttype = 'Installation Note' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `serial_and_batch_bundle` | [`tabSerial and Batch Bundle`](10-stok-hareket.md#tabserial-and-batch-bundle) | matches name |

## tabSales Person

Sales persons

> `name` is taken from the `sales_person_name` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `sales_person_name` | varchar | 140 | Sales Person Name |
| `parent_sales_person` | varchar | 140 | Parent Sales Person |
| `commission_rate` | varchar | 140 | Commission Rate |
| `is_group` | tinyint |  | Is Group |
| `enabled` | tinyint |  | Enabled |
| `employee` | varchar | 140 | Employee |
| `department` | varchar | 140 | Department |
| `lft` | int |  | Left value in the tree |
| `rgt` | int |  | Right value in the tree |
| `old_parent` | varchar | 140 | Previous parent (system) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent_sales_person` | [`tabSales Person`](#tabsales-person) | matches name |
| `employee` | [`tabEmployee`](17-sirket-personel.md#tabemployee) | matches name |
| `department` | [`tabDepartment`](17-sirket-personel.md#tabdepartment) | matches name |
| `name` | [`tabTarget Detail`](#tabtarget-detail) | matches parent, parentfield = 'targets' |

## tabSales Team

Sales team and contribution on a document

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
| `sales_person` | varchar | 140 | Sales Person |
| `contact_no` | varchar | 140 | Contact No. |
| `allocated_percentage` | decimal | 21,9 | Contribution (%) |
| `allocated_amount` | decimal | 21,9 | Contribution to Net Total |
| `commission_rate` | varchar | 140 | Commission Rate |
| `incentives` | decimal | 21,9 | Incentives |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabPOS Invoice`](04-perakende.md#tabpos-invoice) | matches name, parenttype = 'POS Invoice' |
| `parent` | [`tabSales Invoice`](02-fatura-vergi.md#tabsales-invoice) | matches name, parenttype = 'Sales Invoice' |
| `parent` | [`tabCustomer`](#tabcustomer) | matches name, parenttype = 'Customer' |
| `parent` | [`tabSales Order`](#tabsales-order) | matches name, parenttype = 'Sales Order' |
| `parent` | [`tabDelivery Note`](10-stok-hareket.md#tabdelivery-note) | matches name, parenttype = 'Delivery Note' |
| `sales_person` | [`tabSales Person`](#tabsales-person) | matches name |

## tabSales Partner

Sales partners (dealers, commission agents)

> `name` is taken from the `partner_name` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `partner_name` | varchar | 140 | Sales Partner Name |
| `partner_type` | varchar | 140 | Partner Type |
| `territory` | varchar | 140 | Territory |
| `commission_rate` | decimal | 21,9 | Commission Rate |
| `show_in_website` | tinyint |  | Show In Website |
| `referral_code` | varchar | 8 | Referral Code |
| `route` | varchar | 140 | Route |
| `logo` | text |  | Logo |
| `partner_website` | varchar | 140 | Partner website |
| `introduction` | text |  | Introduction |
| `description` | longtext |  | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `partner_type` | [`tabSales Partner Type`](#tabsales-partner-type) | matches name |
| `territory` | [`tabTerritory`](#tabterritory) | matches name |
| `name` | [`tabTarget Detail`](#tabtarget-detail) | matches parent, parentfield = 'targets' |

## tabSales Partner Type

Sales partner types

> `name` is taken from the `sales_partner_type` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `sales_partner_type` | varchar | 140 | Sales Partner Type |

## tabTarget Detail

Sales targets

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
| `fiscal_year` | varchar | 140 | Fiscal Year |
| `target_qty` | decimal | 21,9 | Target Qty |
| `target_amount` | decimal | 21,9 | Target Amount |
| `distribution_id` | varchar | 140 | Target Distribution |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabSales Partner`](#tabsales-partner) | matches name, parenttype = 'Sales Partner' |
| `parent` | [`tabSales Person`](#tabsales-person) | matches name, parenttype = 'Sales Person' |
| `parent` | [`tabTerritory`](#tabterritory) | matches name, parenttype = 'Territory' |
| `item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | matches name |
| `fiscal_year` | [`tabFiscal Year`](01-genel-muhasebe.md#tabfiscal-year) | matches name |
| `distribution_id` | [`tabMonthly Distribution`](01-genel-muhasebe.md#tabmonthly-distribution) | matches name |

## tabTerritory

Sales territories

> `name` is taken from the `territory_name` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `territory_name` | varchar | 140 | Territory Name |
| `parent_territory` | varchar | 140 | Parent Territory |
| `is_group` | tinyint |  | Is Group |
| `territory_manager` | varchar | 140 | Territory Manager |
| `lft` | int |  | Left value in the tree |
| `rgt` | int |  | Right value in the tree |
| `old_parent` | varchar | 140 | Previous parent (system) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent_territory` | [`tabTerritory`](#tabterritory) | matches name |
| `territory_manager` | [`tabSales Person`](#tabsales-person) | matches name |
| `old_parent` | [`tabTerritory`](#tabterritory) | matches name |
| `name` | [`tabTarget Detail`](#tabtarget-detail) | matches parent, parentfield = 'targets' |

## tabIndustry Type

Industries

> `name` is taken from the `industry` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `industry` | varchar | 140 | Industry |

## tabBlanket Order

Blanket order (selling or buying)

> `name` comes from a naming series, for example `MFG-BLR-.YYYY.-`

> Fields not in version 15: `currency`, `conversion_rate`, `selling_price_list`, `buying_price_list`, `price_list_currency`, `plc_conversion_rate`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `naming_series` | varchar | 140 | Series |
| `blanket_order_type` | varchar | 140 | Order Type (`Selling`, `Purchasing`) |
| `customer` | varchar | 140 | Customer |
| `customer_name` | varchar | 140 | Customer Name |
| `supplier` | varchar | 140 | Supplier |
| `supplier_name` | varchar | 140 | Supplier Name |
| `from_date` | date |  | From Date |
| `to_date` | date |  | To Date |
| `company` | varchar | 140 | Company |
| `currency` | varchar | 140 | Currency |
| `conversion_rate` | decimal | 21,9 | Exchange Rate |
| `selling_price_list` | varchar | 140 | Price List |
| `buying_price_list` | varchar | 140 | Price List |
| `price_list_currency` | varchar | 140 | Price List Currency |
| `plc_conversion_rate` | decimal | 21,9 | Price List Exchange Rate |
| `amended_from` | varchar | 140 | Amended From |
| `tc_name` | varchar | 140 | Terms |
| `terms` | longtext |  | Terms and Conditions Details |
| `order_no` | varchar | 140 | Order No |
| `order_date` | date |  | Order Date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `customer` | [`tabCustomer`](#tabcustomer) | matches name |
| `supplier` | [`tabSupplier`](08-satinalma.md#tabsupplier) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `selling_price_list` | [`tabPrice List`](05-fiyat-iskonto.md#tabprice-list) | matches name |
| `buying_price_list` | [`tabPrice List`](05-fiyat-iskonto.md#tabprice-list) | matches name |
| `price_list_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `amended_from` | [`tabBlanket Order`](#tabblanket-order) | matches name |
| `tc_name` | [`tabTerms and Conditions`](#tabterms-and-conditions) | matches name |
| `name` | [`tabBlanket Order Item`](#tabblanket-order-item) | matches parent, parentfield = 'items' |

## tabBlanket Order Item

Item lines of a blanket order

> Child table; it is linked to its parent document by the `parent` field.

> Fields not in version 15: `price_list_rate`, `base_price_list_rate`, `base_rate`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `parent` | varchar | 140 | Name of the parent record |
| `parenttype` | varchar | 140 | Document type of the parent record |
| `parentfield` | varchar | 140 | Name of the child table field on the parent |
| `idx` | int |  | Line number |
| `item_code` | varchar | 140 | Item Code |
| `item_name` | varchar | 140 | Item Name |
| `qty` | decimal | 21,9 | Quantity |
| `price_list_rate` | decimal | 21,9 | Price List Rate |
| `base_price_list_rate` | decimal | 21,9 | Price List Rate (Company Currency) |
| `rate` | decimal | 21,9 | Rate |
| `base_rate` | decimal | 21,9 | Rate (Company Currency) |
| `ordered_qty` | decimal | 21,9 | Ordered Quantity |
| `terms_and_conditions` | text |  | Terms and Conditions |
| `party_item_code` | varchar | 140 | Party Item Code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabBlanket Order`](#tabblanket-order) | matches name, parenttype = 'Blanket Order' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |

## tabAuthorization Rule

Approval authorities by amount or discount

> `name` comes from a naming series, for example `HR-ARU-.#####`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `transaction` | varchar | 140 | Transaction (`Sales Order`, `Purchase Order`, `Quotation`, `Delivery Note`, `Sales Invoice`, `Purchase Invoice`, `Purchase Receipt`) |
| `based_on` | varchar | 140 | Based On (`Grand Total`, `Average Discount`, `Customerwise Discount`, `Itemwise Discount`, `Item Group wise Discount`, `Not Applicable`) |
| `customer_or_item` | varchar | 140 | Customer or Item (`Customer`, `Item`, `Item Group`) |
| `master_name` | varchar | 140 | Customer / Item / Item Group; document type is in `customer_or_item` |
| `company` | varchar | 140 | Company |
| `value` | decimal | 21,9 | Authorized Value |
| `system_role` | varchar | 140 | Applicable To (Role) |
| `to_emp` | varchar | 140 | Applicable To (Employee) |
| `system_user` | varchar | 140 | Applicable To (User) |
| `to_designation` | varchar | 140 | Applicable To (Designation) |
| `approving_role` | varchar | 140 | Approving Role (above authorized value) |
| `approving_user` | varchar | 140 | Approving User (above authorized value) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `system_role` | [`tabRole`](19-sistem.md#tabrole) | matches name |
| `to_emp` | [`tabEmployee`](17-sirket-personel.md#tabemployee) | matches name |
| `system_user` | [`tabUser`](19-sistem.md#tabuser) | matches name |
| `to_designation` | [`tabDesignation`](17-sirket-personel.md#tabdesignation) | matches name |
| `approving_role` | [`tabRole`](19-sistem.md#tabrole) | matches name |
| `approving_user` | [`tabUser`](19-sistem.md#tabuser) | matches name |

## tabTerms and Conditions

Terms and conditions texts

> `name` is taken from the `title` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `title` | varchar | 140 | Title |
| `disabled` | tinyint |  | Disabled |
| `terms` | longtext |  | Terms and Conditions |
| `selling` | tinyint |  | Selling |
| `buying` | tinyint |  | Buying |
| `copy_attachments_to_transaction` | tinyint |  | Copy Attachments to Transaction |
