# Buying

[← Home](../README.md) · [Türkçe](../../moduller/08-satinalma.md) · 20 tables

| Table | Description |
|---|---|
| [`tabSupplier`](#tabsupplier) | Suppliers |
| [`tabSupplier Group`](#tabsupplier-group) | Supplier groups |
| [`tabCustomer Number At Supplier`](#tabcustomer-number-at-supplier) | Our customer numbers at the supplier |
| [`tabRequest for Quotation`](#tabrequest-for-quotation) | Request for quotation |
| [`tabRequest for Quotation Item`](#tabrequest-for-quotation-item) | Item lines of a request for quotation |
| [`tabRequest for Quotation Supplier`](#tabrequest-for-quotation-supplier) | Suppliers asked for a quotation |
| [`tabSupplier Quotation`](#tabsupplier-quotation) | Supplier quotation document |
| [`tabSupplier Quotation Item`](#tabsupplier-quotation-item) | Item lines of a supplier quotation |
| [`tabPurchase Order`](#tabpurchase-order) | Purchase order document |
| [`tabPurchase Order Item`](#tabpurchase-order-item) | Item lines of a purchase order |
| [`tabPurchase Receipt Item Supplied`](#tabpurchase-receipt-item-supplied) | Materials consumed in subcontracted receipts (old flow) |
| [`tabSupplier Scorecard`](#tabsupplier-scorecard) | Supplier scorecard |
| [`tabSupplier Scorecard Period`](#tabsupplier-scorecard-period) | Supplier evaluation by period |
| [`tabSupplier Scorecard Criteria`](#tabsupplier-scorecard-criteria) | Supplier evaluation criteria |
| [`tabSupplier Scorecard Scoring Criteria`](#tabsupplier-scorecard-scoring-criteria) | Criteria and scores in a scorecard |
| [`tabSupplier Scorecard Variable`](#tabsupplier-scorecard-variable) | Variables used in scoring formulas |
| [`tabSupplier Scorecard Scoring Variable`](#tabsupplier-scorecard-scoring-variable) | Variable values in a period evaluation |
| [`tabSupplier Scorecard Standing`](#tabsupplier-scorecard-standing) | Supplier standings |
| [`tabSupplier Scorecard Scoring Standing`](#tabsupplier-scorecard-scoring-standing) | Standing ranges in a scorecard |
| [`tabPurchase Order Item Supplied`](#tabpurchase-order-item-supplied) | Materials to supply for a subcontracted order (old flow) |

## tabSupplier

Suppliers

> `name` comes from a naming series, for example `SUP-.YYYY.-`

> Fields not in version 15: `alias`, `restrict_to_companies`, `tax_withholding_group`, `gender`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `naming_series` | varchar | 140 | Series |
| `supplier_name` | varchar | 140 | Supplier Name |
| `alias` | varchar | 140 | Alias |
| `country` | varchar | 140 | Country |
| `default_bank_account` | varchar | 140 | Company Bank Account |
| `tax_id` | varchar | 140 | Tax ID |
| `tax_category` | varchar | 140 | Tax Category |
| `tax_withholding_category` | varchar | 140 | Tax Withholding Category |
| `is_transporter` | tinyint |  | Is Transporter |
| `is_internal_supplier` | tinyint |  | Is Internal Supplier |
| `represents_company` | varchar | 140 | Represents Company |
| `image` | text |  | Image |
| `supplier_group` | varchar | 140 | Supplier Group |
| `supplier_type` | varchar | 140 | Supplier Type (`Company`, `Individual`, `Partnership`) |
| `language` | varchar | 140 | Print Language |
| `disabled` | tinyint |  | Disabled |
| `warn_rfqs` | tinyint |  | Warn RFQs |
| `warn_pos` | tinyint |  | Warn POs |
| `prevent_rfqs` | tinyint |  | Prevent RFQs |
| `prevent_pos` | tinyint |  | Prevent POs |
| `default_currency` | varchar | 140 | Billing Currency |
| `default_price_list` | varchar | 140 | Price List |
| `payment_terms` | varchar | 140 | Payment Terms Template |
| `on_hold` | tinyint |  | Block Supplier |
| `hold_type` | varchar | 140 | Hold Type (`All`, `Invoices`, `Payments`) |
| `release_date` | date |  | Release Date |
| `website` | varchar | 140 | Website |
| `supplier_details` | text |  | Supplier Details |
| `is_frozen` | tinyint |  | Is Frozen |
| `allow_purchase_invoice_creation_without_purchase_order` | tinyint |  | Allow purchase invoice creation without purchase order |
| `allow_purchase_invoice_creation_without_purchase_receipt` | tinyint |  | Allow purchase invoice creation without purchase receipt |
| `supplier_primary_contact` | varchar | 140 | Primary Contact |
| `mobile_no` | varchar | 140 | Mobile No |
| `email_id` | varchar | 140 | Email ID |
| `primary_address` | longtext |  | Primary Address Preview |
| `supplier_primary_address` | varchar | 140 | Primary Address |
| `restrict_to_companies` | tinyint |  | Restrict to Companies |
| `tax_withholding_group` | varchar | 140 | Tax Withholding Group |
| `gender` | varchar | 140 | Gender |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `country` | [`tabCountry`](18-adres-iletisim.md#tabcountry) | matches name |
| `default_bank_account` | [`tabBank Account`](03-odeme-banka.md#tabbank-account) | matches name |
| `tax_category` | [`tabTax Category`](02-fatura-vergi.md#tabtax-category) | matches name |
| `tax_withholding_category` | [`tabTax Withholding Category`](02-fatura-vergi.md#tabtax-withholding-category) | matches name |
| `represents_company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `supplier_group` | [`tabSupplier Group`](#tabsupplier-group) | matches name |
| `language` | [`tabLanguage`](18-adres-iletisim.md#tablanguage) | matches name |
| `default_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `default_price_list` | [`tabPrice List`](05-fiyat-iskonto.md#tabprice-list) | matches name |
| `payment_terms` | [`tabPayment Terms Template`](03-odeme-banka.md#tabpayment-terms-template) | matches name |
| `supplier_primary_contact` | [`tabContact`](18-adres-iletisim.md#tabcontact) | matches name |
| `supplier_primary_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `tax_withholding_group` | [`tabTax Withholding Group`](02-fatura-vergi.md#tabtax-withholding-group) | matches name |
| `gender` | [`tabGender`](18-adres-iletisim.md#tabgender) | matches name |
| `name` | [`tabAllowed To Transact With`](06-satis.md#taballowed-to-transact-with) | matches parent, parentfield = 'companies' |
| `name` | [`tabParty Account`](03-odeme-banka.md#tabparty-account) | matches parent, parentfield = 'accounts' |
| `name` | [`tabCompany Restriction`](09-stok-tanim.md#tabcompany-restriction) | matches parent, parentfield = 'allowed_companies' |
| `name` | [`tabCustomer Number At Supplier`](#tabcustomer-number-at-supplier) | matches parent, parentfield = 'customer_numbers' |

## tabSupplier Group

Supplier groups

> `name` is taken from the `supplier_group_name` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `supplier_group_name` | varchar | 140 | Supplier Group Name |
| `parent_supplier_group` | varchar | 140 | Parent Supplier Group |
| `is_group` | tinyint |  | Is Group |
| `payment_terms` | varchar | 140 | Default Payment Terms Template |
| `lft` | int |  | Left value in the tree |
| `rgt` | int |  | Right value in the tree |
| `old_parent` | varchar | 140 | Previous parent |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent_supplier_group` | [`tabSupplier Group`](#tabsupplier-group) | matches name |
| `payment_terms` | [`tabPayment Terms Template`](03-odeme-banka.md#tabpayment-terms-template) | matches name |
| `old_parent` | [`tabSupplier Group`](#tabsupplier-group) | matches name |
| `name` | [`tabParty Account`](03-odeme-banka.md#tabparty-account) | matches parent, parentfield = 'accounts' |

## tabCustomer Number At Supplier

Our customer numbers at the supplier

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
| `customer_number` | varchar | 140 | Customer Number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabSupplier`](#tabsupplier) | matches name, parenttype = 'Supplier' |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |

## tabRequest for Quotation

Request for quotation

> `name` comes from a naming series, for example `PUR-RFQ-.YYYY.-`

> Fields not in version 15: `shipping_address`, `shipping_address_display`, `title`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `naming_series` | varchar | 140 | Series |
| `company` | varchar | 140 | Company |
| `vendor` | varchar | 140 | Supplier |
| `transaction_date` | date |  | Date |
| `email_template` | varchar | 140 | Email Template |
| `message_for_supplier` | longtext |  | Message for Supplier |
| `tc_name` | varchar | 140 | Terms |
| `terms` | longtext |  | Terms and Conditions |
| `select_print_heading` | varchar | 140 | Print Heading |
| `letter_head` | varchar | 140 | Letter Head |
| `opportunity` | varchar | 140 | Opportunity |
| `status` | varchar | 140 | Status (`Draft`, `Submitted`, `Cancelled`) |
| `amended_from` | varchar | 140 | Amended From |
| `schedule_date` | date |  | Required Date |
| `incoterm` | varchar | 140 | Incoterm |
| `named_place` | varchar | 140 | Named Place |
| `send_attached_files` | tinyint |  | Send Attached Files |
| `send_document_print` | tinyint |  | Send Document Print |
| `billing_address` | varchar | 140 | Company Billing Address |
| `billing_address_display` | longtext |  | Billing Address Details |
| `has_unit_price_items` | tinyint |  | Has Unit Price Items |
| `subject` | varchar | 140 | Subject |
| `mfs_html` | longtext |  | Message for Supplier |
| `use_html` | tinyint |  | Use HTML |
| `shipping_address` | varchar | 140 | Company Shipping Address |
| `shipping_address_display` | longtext |  | Shipping Address Details |
| `title` | varchar | 140 | Title |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `vendor` | [`tabSupplier`](#tabsupplier) | matches name |
| `email_template` | [`tabEmail Template`](18-adres-iletisim.md#tabemail-template) | matches name |
| `tc_name` | [`tabTerms and Conditions`](06-satis.md#tabterms-and-conditions) | matches name |
| `letter_head` | [`tabLetter Head`](18-adres-iletisim.md#tabletter-head) | matches name |
| `opportunity` | [`tabOpportunity`](07-crm.md#tabopportunity) | matches name |
| `amended_from` | [`tabRequest for Quotation`](#tabrequest-for-quotation) | matches name |
| `incoterm` | [`tabIncoterm`](10-stok-hareket.md#tabincoterm) | matches name |
| `billing_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `shipping_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `name` | [`tabRequest for Quotation Supplier`](#tabrequest-for-quotation-supplier) | matches parent, parentfield = 'suppliers' |
| `name` | [`tabRequest for Quotation Item`](#tabrequest-for-quotation-item) | matches parent, parentfield = 'items' |

## tabRequest for Quotation Item

Item lines of a request for quotation

> Child table; it is linked to its parent document by the `parent` field.

> `name` is random and has no meaning.

> Fields not in version 15: `cost_center`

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
| `supplier_part_no` | varchar | 140 | Supplier Part No |
| `item_name` | varchar | 140 | Item Name |
| `description` | longtext |  | Description |
| `image` | text |  | Image |
| `qty` | decimal | 21,9 | Quantity |
| `schedule_date` | date |  | Required Date |
| `uom` | varchar | 140 | UOM |
| `warehouse` | varchar | 140 | Warehouse |
| `project_name` | varchar | 140 | Project |
| `material_request` | varchar | 140 | Material Request |
| `material_request_item` | varchar | 140 | Material Request Item |
| `brand` | varchar | 140 | Brand |
| `item_group` | varchar | 140 | Item Group |
| `page_break` | tinyint |  | Page Break |
| `stock_uom` | varchar | 140 | Stock UOM |
| `conversion_factor` | decimal | 21,9 | UOM Conversion Factor |
| `stock_qty` | decimal | 21,9 | Qty as per Stock UOM |
| `cost_center` | varchar | 140 | Cost Center |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabRequest for Quotation`](#tabrequest-for-quotation) | matches name, parenttype = 'Request for Quotation' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `project_name` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `material_request` | [`tabMaterial Request`](10-stok-hareket.md#tabmaterial-request) | matches name |
| `brand` | [`tabBrand`](09-stok-tanim.md#tabbrand) | matches name |
| `item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | matches name |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |

## tabRequest for Quotation Supplier

Suppliers asked for a quotation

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
| `send_email` | tinyint |  | Send Email |
| `email_sent` | tinyint |  | Email Sent |
| `supplier` | varchar | 140 | Supplier |
| `contact` | varchar | 140 | Contact |
| `quote_status` | varchar | 140 | Quote Status (`Pending`, `Received`) |
| `supplier_name` | varchar | 140 | Supplier Name |
| `email_id` | varchar | 140 | Email ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabRequest for Quotation`](#tabrequest-for-quotation) | matches name, parenttype = 'Request for Quotation' |
| `supplier` | [`tabSupplier`](#tabsupplier) | matches name |
| `contact` | [`tabContact`](18-adres-iletisim.md#tabcontact) | matches name |

## tabSupplier Quotation

Supplier quotation document

> `name` comes from a naming series, for example `PUR-SQTN-.YYYY.-`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `title` | varchar | 140 | Title |
| `naming_series` | varchar | 140 | Series |
| `supplier` | varchar | 140 | Supplier |
| `supplier_name` | varchar | 140 | Supplier Name |
| `transaction_date` | date |  | Date |
| `amended_from` | varchar | 140 | Amended From |
| `company` | varchar | 140 | Company |
| `supplier_address` | varchar | 140 | Supplier Address |
| `contact_person` | varchar | 140 | Contact Person |
| `address_display` | longtext |  | Address |
| `contact_display` | text |  | Contact |
| `contact_mobile` | text |  | Mobile No |
| `contact_email` | varchar | 140 | Contact Email |
| `currency` | varchar | 140 | Currency |
| `conversion_rate` | decimal | 21,9 | Exchange Rate |
| `buying_price_list` | varchar | 140 | Price List |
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
| `base_grand_total` | decimal | 21,9 | Grand Total (Company Currency) |
| `base_rounding_adjustment` | decimal | 21,9 | Rounding Adjustment (Company Currency) |
| `base_in_words` | varchar | 240 | In Words (Company Currency) |
| `base_rounded_total` | decimal | 21,9 | Rounded Total (Company Currency) |
| `grand_total` | decimal | 21,9 | Grand Total |
| `rounding_adjustment` | decimal | 21,9 | Rounding Adjustment |
| `rounded_total` | decimal | 21,9 | Rounded Total |
| `in_words` | varchar | 240 | In Words |
| `disable_rounded_total` | tinyint |  | Disable Rounded Total |
| `tc_name` | varchar | 140 | Terms Template |
| `terms` | longtext |  | Terms and Conditions |
| `select_print_heading` | varchar | 140 | Print Heading |
| `group_same_items` | tinyint |  | Group same items |
| `letter_head` | varchar | 140 | Letter Head |
| `language` | varchar | 140 | Print Language |
| `auto_repeat` | varchar | 140 | Auto Repeat |
| `status` | varchar | 140 | Status (`Draft`, `Submitted`, `Partially Ordered`, `Ordered`, `Stopped`, `Cancelled`, `Expired`) |
| `is_subcontracted` | tinyint |  | Is Subcontracted |
| `opportunity` | varchar | 140 | Opportunity |
| `valid_till` | date |  | Valid Till |
| `quotation_number` | varchar | 140 | Quotation Number |
| `incoterm` | varchar | 140 | Incoterm |
| `named_place` | varchar | 140 | Named Place |
| `shipping_address` | varchar | 140 | Shipping Address |
| `shipping_address_display` | longtext |  | Shipping Address Details |
| `billing_address` | varchar | 140 | Company Billing Address |
| `billing_address_display` | longtext |  | Billing Address Details |
| `cost_center` | varchar | 140 | Cost Center |
| `project` | varchar | 140 | Project |
| `has_unit_price_items` | tinyint |  | Has Unit Price Items |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `supplier` | [`tabSupplier`](#tabsupplier) | matches name |
| `amended_from` | [`tabSupplier Quotation`](#tabsupplier-quotation) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `supplier_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | matches name |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `buying_price_list` | [`tabPrice List`](05-fiyat-iskonto.md#tabprice-list) | matches name |
| `price_list_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `tax_category` | [`tabTax Category`](02-fatura-vergi.md#tabtax-category) | matches name |
| `shipping_rule` | [`tabShipping Rule`](05-fiyat-iskonto.md#tabshipping-rule) | matches name |
| `taxes_and_charges` | [`tabPurchase Taxes and Charges Template`](02-fatura-vergi.md#tabpurchase-taxes-and-charges-template) | matches name |
| `tc_name` | [`tabTerms and Conditions`](06-satis.md#tabterms-and-conditions) | matches name |
| `letter_head` | [`tabLetter Head`](18-adres-iletisim.md#tabletter-head) | matches name |
| `auto_repeat` | [`tabAuto Repeat`](19-sistem.md#tabauto-repeat) | matches name |
| `opportunity` | [`tabOpportunity`](07-crm.md#tabopportunity) | matches name |
| `incoterm` | [`tabIncoterm`](10-stok-hareket.md#tabincoterm) | matches name |
| `shipping_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `billing_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `name` | [`tabSupplier Quotation Item`](#tabsupplier-quotation-item) | matches parent, parentfield = 'items' |
| `name` | [`tabPricing Rule Detail`](05-fiyat-iskonto.md#tabpricing-rule-detail) | matches parent, parentfield = 'pricing_rules' |
| `name` | [`tabPurchase Taxes and Charges`](02-fatura-vergi.md#tabpurchase-taxes-and-charges) | matches parent, parentfield = 'taxes' |
| `name` | [`tabItem Wise Tax Detail`](02-fatura-vergi.md#tabitem-wise-tax-detail) | matches parent, parentfield = 'item_wise_tax_details' |

## tabSupplier Quotation Item

Item lines of a supplier quotation

> Child table; it is linked to its parent document by the `parent` field.

> `name` is random and has no meaning.

> Fields not in version 15: `ordered_qty`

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
| `supplier_part_no` | varchar | 140 | Supplier Part Number |
| `item_name` | varchar | 140 | Item Name |
| `lead_time_days` | int |  | Supplier Lead Time (days) |
| `description` | longtext |  | Description |
| `image` | text |  | Image |
| `qty` | decimal | 21,9 | Quantity |
| `stock_uom` | varchar | 140 | Stock UOM |
| `price_list_rate` | decimal | 21,9 | Price List Rate |
| `discount_percentage` | decimal | 21,9 | Discount on Price List Rate (%) |
| `discount_amount` | decimal | 21,9 | Discount Amount |
| `uom` | varchar | 140 | UOM |
| `conversion_factor` | decimal | 21,9 | UOM Conversion Factor |
| `stock_qty` | decimal | 21,9 | Qty as per Stock UOM |
| `ordered_qty` | decimal | 21,9 | Ordered Qty |
| `base_price_list_rate` | decimal | 21,9 | Price List Rate (Company Currency) |
| `rate` | decimal | 21,9 | Rate |
| `amount` | decimal | 21,9 | Amount |
| `base_rate` | decimal | 21,9 | Rate (Company Currency) |
| `base_amount` | decimal | 21,9 | Amount (Company Currency) |
| `pricing_rules` | text |  | Pricing Rules |
| `net_rate` | decimal | 21,9 | Net Rate |
| `net_amount` | decimal | 21,9 | Net Amount |
| `base_net_rate` | decimal | 21,9 | Net Rate (Company Currency) |
| `base_net_amount` | decimal | 21,9 | Net Amount (Company Currency) |
| `weight_per_unit` | decimal | 21,9 | Weight Per Unit |
| `total_weight` | decimal | 21,9 | Total Weight |
| `weight_uom` | varchar | 140 | Weight UOM |
| `warehouse` | varchar | 140 | Warehouse |
| `project` | varchar | 140 | Project |
| `prevdoc_doctype` | varchar | 140 | Reference Document Type |
| `material_request` | varchar | 140 | Material Request |
| `sales_order` | varchar | 140 | Sales Order |
| `request_for_quotation` | varchar | 140 | Request for Quotation |
| `item_tax_template` | varchar | 140 | Item Tax Template |
| `material_request_item` | varchar | 140 | Material Request Item |
| `request_for_quotation_item` | varchar | 140 | Request for Quotation Item |
| `brand` | varchar | 140 | Brand |
| `item_group` | varchar | 140 | Item Group |
| `item_tax_rate` | longtext |  | Item Tax Rate |
| `page_break` | tinyint |  | Page Break |
| `manufacturer` | varchar | 140 | Manufacturer |
| `manufacturer_part_no` | varchar | 140 | Manufacturer Part Number |
| `is_free_item` | tinyint |  | Is Free Item |
| `expected_delivery_date` | date |  | Expected Delivery Date |
| `cost_center` | varchar | 140 | Cost Center |
| `distributed_discount_amount` | decimal | 21,9 | Distributed Discount Amount |
| `mapped_additional_discount_amount` | decimal | 21,9 | Additional Discount per Stock Unit |
| `margin_type` | varchar | 140 | Margin Type (`Percentage`, `Amount`) |
| `margin_rate_or_amount` | decimal | 21,9 | Margin Rate or Amount |
| `rate_with_margin` | decimal | 21,9 | Rate With Margin |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabSupplier Quotation`](#tabsupplier-quotation) | matches name, parenttype = 'Supplier Quotation' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `weight_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `material_request` | [`tabMaterial Request`](10-stok-hareket.md#tabmaterial-request) | matches name |
| `sales_order` | [`tabSales Order`](06-satis.md#tabsales-order) | matches name |
| `request_for_quotation` | [`tabRequest for Quotation`](#tabrequest-for-quotation) | matches name |
| `item_tax_template` | [`tabItem Tax Template`](02-fatura-vergi.md#tabitem-tax-template) | matches name |
| `brand` | [`tabBrand`](09-stok-tanim.md#tabbrand) | matches name |
| `item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | matches name |
| `manufacturer` | [`tabManufacturer`](09-stok-tanim.md#tabmanufacturer) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |

## tabPurchase Order

Purchase order document

> `name` comes from a naming series, for example `PUR-ORD-.YYYY.-`

> Fields not in version 15: `remarks`, `advance_payment_status`, `supplier_group`, `mps`, `transaction_time`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `naming_series` | varchar | 140 | Series |
| `supplier` | varchar | 140 | Supplier |
| `supplier_name` | varchar | 140 | Supplier Name |
| `company` | varchar | 140 | Company |
| `transaction_date` | date |  | Date |
| `schedule_date` | date |  | Required By |
| `order_confirmation_no` | varchar | 140 | Order Confirmation No |
| `order_confirmation_date` | date |  | Order Confirmation Date |
| `amended_from` | varchar | 140 | Amended From |
| `customer` | varchar | 140 | Customer |
| `customer_name` | varchar | 140 | Customer Name |
| `customer_contact_person` | varchar | 140 | Customer Contact |
| `customer_contact_display` | text |  | Customer Contact |
| `customer_contact_mobile` | text |  | Customer Mobile No |
| `customer_contact_email` | longtext |  | Customer Contact Email |
| `supplier_address` | varchar | 140 | Supplier Address |
| `contact_person` | varchar | 140 | Supplier Contact |
| `address_display` | longtext |  | Supplier Address Details |
| `contact_display` | text |  | Contact Name |
| `contact_mobile` | text |  | Contact Mobile No |
| `contact_email` | text |  | Contact Email |
| `shipping_address` | varchar | 140 | Shipping Address |
| `shipping_address_display` | longtext |  | Shipping Address Details |
| `currency` | varchar | 140 | Currency |
| `conversion_rate` | decimal | 21,9 | Exchange Rate |
| `buying_price_list` | varchar | 140 | Price List |
| `price_list_currency` | varchar | 140 | Price List Currency |
| `plc_conversion_rate` | decimal | 21,9 | Price List Exchange Rate |
| `ignore_pricing_rule` | tinyint |  | Ignore Pricing Rule |
| `set_warehouse` | varchar | 140 | Set Target Warehouse |
| `is_subcontracted` | tinyint |  | Is Subcontracted |
| `supplier_warehouse` | varchar | 140 | Supplier Warehouse |
| `scan_barcode` | varchar | 140 | Scan Barcode |
| `total_qty` | decimal | 21,9 | Total Quantity |
| `base_total` | decimal | 21,9 | Total (Company Currency) |
| `base_net_total` | decimal | 21,9 | Net Total (Company Currency) |
| `total` | decimal | 21,9 | Total |
| `net_total` | decimal | 21,9 | Net Total |
| `total_net_weight` | decimal | 21,9 | Total Net Weight |
| `taxes_and_charges` | varchar | 140 | Purchase Taxes and Charges Template |
| `shipping_rule` | varchar | 140 | Shipping Rule |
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
| `base_in_words` | varchar | 240 | In Words |
| `base_rounded_total` | decimal | 21,9 | Rounded Total |
| `grand_total` | decimal | 21,9 | Grand Total |
| `rounding_adjustment` | decimal | 21,9 | Rounding Adjustment |
| `rounded_total` | decimal | 21,9 | Rounded Total |
| `disable_rounded_total` | tinyint |  | Disable Rounded Total |
| `in_words` | varchar | 240 | In Words |
| `advance_paid` | decimal | 21,9 | Advance Paid (Company Currency) |
| `payment_terms_template` | varchar | 140 | Payment Terms Template |
| `tc_name` | varchar | 140 | Terms |
| `terms` | longtext |  | Terms and Conditions |
| `status` | varchar | 140 | Status (`Draft`, `On Hold`, `To Pay`, `To Receive and Bill`, `To Bill`, `To Receive`, `Completed`, `Cancelled`, `Closed`, `Delivered`) |
| `ref_sq` | varchar | 140 | Supplier Quotation |
| `party_account_currency` | varchar | 140 | Party Account Currency |
| `inter_company_order_reference` | varchar | 140 | Inter Company Order Reference |
| `remarks` | text |  | Remarks |
| `per_received` | decimal | 21,9 | % Received |
| `per_billed` | decimal | 21,9 | % Billed |
| `letter_head` | varchar | 140 | Letter Head |
| `select_print_heading` | varchar | 140 | Print Heading |
| `group_same_items` | tinyint |  | Group same items |
| `language` | varchar | 140 | Print Language |
| `from_date` | date |  | From Date |
| `to_date` | date |  | To Date |
| `auto_repeat` | varchar | 140 | Auto Repeat |
| `tax_category` | varchar | 140 | Tax Category |
| `set_reserve_warehouse` | varchar | 140 | Set Reserve Warehouse |
| `billing_address` | varchar | 140 | Company Billing Address |
| `billing_address_display` | longtext |  | Billing Address Details |
| `is_internal_supplier` | tinyint |  | Is Internal Supplier |
| `represents_company` | varchar | 140 | Represents Company |
| `cost_center` | varchar | 140 | Cost Center |
| `project` | varchar | 140 | Project |
| `is_old_subcontracting_flow` | tinyint |  | Is Old Subcontracting Flow |
| `set_from_warehouse` | varchar | 140 | Set From Warehouse |
| `incoterm` | varchar | 140 | Incoterm |
| `named_place` | varchar | 140 | Named Place |
| `advance_payment_status` | varchar | 140 | Advance Payment Status (`Not Initiated`, `Initiated`, `Partially Paid`, `Fully Paid`) |
| `has_unit_price_items` | tinyint |  | Has Unit Price Items |
| `dispatch_address` | varchar | 140 | Dispatch Address |
| `dispatch_address_display` | longtext |  | Dispatch Address Details |
| `supplier_group` | varchar | 140 | Supplier Group |
| `mps` | varchar | 140 | MPS |
| `transaction_time` | time | 6 | Time |
| `title` | varchar | 140 | Title |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `supplier` | [`tabSupplier`](#tabsupplier) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `amended_from` | [`tabPurchase Order`](#tabpurchase-order) | matches name |
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | matches name |
| `customer_contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | matches name |
| `supplier_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | matches name |
| `shipping_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `buying_price_list` | [`tabPrice List`](05-fiyat-iskonto.md#tabprice-list) | matches name |
| `price_list_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `set_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `supplier_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `taxes_and_charges` | [`tabPurchase Taxes and Charges Template`](02-fatura-vergi.md#tabpurchase-taxes-and-charges-template) | matches name |
| `shipping_rule` | [`tabShipping Rule`](05-fiyat-iskonto.md#tabshipping-rule) | matches name |
| `payment_terms_template` | [`tabPayment Terms Template`](03-odeme-banka.md#tabpayment-terms-template) | matches name |
| `tc_name` | [`tabTerms and Conditions`](06-satis.md#tabterms-and-conditions) | matches name |
| `ref_sq` | [`tabSupplier Quotation`](#tabsupplier-quotation) | matches name |
| `party_account_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `inter_company_order_reference` | [`tabSales Order`](06-satis.md#tabsales-order) | matches name |
| `letter_head` | [`tabLetter Head`](18-adres-iletisim.md#tabletter-head) | matches name |
| `auto_repeat` | [`tabAuto Repeat`](19-sistem.md#tabauto-repeat) | matches name |
| `tax_category` | [`tabTax Category`](02-fatura-vergi.md#tabtax-category) | matches name |
| `set_reserve_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `billing_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `represents_company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `set_from_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `incoterm` | [`tabIncoterm`](10-stok-hareket.md#tabincoterm) | matches name |
| `dispatch_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `supplier_group` | [`tabSupplier Group`](#tabsupplier-group) | matches name |
| `mps` | [`tabMaster Production Schedule`](12-uretim.md#tabmaster-production-schedule) | matches name |
| `name` | [`tabPurchase Order Item`](#tabpurchase-order-item) | matches parent, parentfield = 'items' |
| `name` | [`tabPricing Rule Detail`](05-fiyat-iskonto.md#tabpricing-rule-detail) | matches parent, parentfield = 'pricing_rules' |
| `name` | [`tabPurchase Order Item Supplied`](#tabpurchase-order-item-supplied) | matches parent, parentfield = 'supplied_items' |
| `name` | [`tabPurchase Taxes and Charges`](02-fatura-vergi.md#tabpurchase-taxes-and-charges) | matches parent, parentfield = 'taxes' |
| `name` | [`tabPayment Schedule`](03-odeme-banka.md#tabpayment-schedule) | matches parent, parentfield = 'payment_schedule' |
| `name` | [`tabItem Wise Tax Detail`](02-fatura-vergi.md#tabitem-wise-tax-detail) | matches parent, parentfield = 'item_wise_tax_details' |

## tabPurchase Order Item

Item lines of a purchase order

> Child table; it is linked to its parent document by the `parent` field.

> `name` is random and has no meaning.

> Fields not in version 15: `job_card`, `subcontracted_qty`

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
| `supplier_part_no` | varchar | 140 | Supplier Part Number |
| `item_name` | varchar | 140 | Item Name |
| `schedule_date` | date |  | Required By |
| `expected_delivery_date` | date |  | Expected Delivery Date |
| `description` | longtext |  | Description |
| `image` | text |  | Image |
| `qty` | decimal | 21,9 | Quantity |
| `stock_uom` | varchar | 140 | Stock UOM |
| `uom` | varchar | 140 | UOM |
| `conversion_factor` | decimal | 21,9 | UOM Conversion Factor |
| `price_list_rate` | decimal | 21,9 | Price List Rate |
| `discount_percentage` | decimal | 21,9 | Discount on Price List Rate (%) |
| `discount_amount` | decimal | 21,9 | Discount Amount |
| `last_purchase_rate` | decimal | 21,9 | Last Purchase Rate |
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
| `warehouse` | varchar | 140 | Target Warehouse |
| `project` | varchar | 140 | Project |
| `material_request` | varchar | 140 | Material Request |
| `material_request_item` | varchar | 140 | Material Request Item |
| `sales_order` | varchar | 140 | Sales Order |
| `sales_order_item` | varchar | 140 | Sales Order Item |
| `supplier_quotation` | varchar | 140 | Supplier Quotation |
| `supplier_quotation_item` | varchar | 140 | Supplier Quotation Item |
| `delivered_by_supplier` | tinyint |  | To be Delivered to Customer |
| `blanket_order` | varchar | 140 | Blanket Order |
| `blanket_order_rate` | decimal | 21,9 | Blanket Order Rate |
| `item_group` | varchar | 140 | Item Group |
| `brand` | varchar | 140 | Brand |
| `bom` | varchar | 140 | BOM |
| `include_exploded_items` | tinyint |  | Include Exploded Items |
| `stock_qty` | decimal | 21,9 | Qty in Stock UOM |
| `received_qty` | decimal | 21,9 | Received Qty |
| `returned_qty` | decimal | 21,9 | Returned Qty |
| `billed_amt` | decimal | 21,9 | Billed Amount |
| `item_tax_rate` | longtext |  | Item Tax Rate |
| `expense_account` | varchar | 140 | Expense Account |
| `cost_center` | varchar | 140 | Cost Center |
| `page_break` | tinyint |  | Page Break |
| `item_tax_template` | varchar | 140 | Item Tax Template |
| `manufacturer` | varchar | 140 | Manufacturer |
| `manufacturer_part_no` | varchar | 140 | Manufacturer Part Number |
| `against_blanket_order` | tinyint |  | Against Blanket Order |
| `is_fixed_asset` | tinyint |  | Is Fixed Asset |
| `stock_uom_rate` | decimal | 21,9 | Rate of Stock UOM |
| `actual_qty` | decimal | 21,9 | Available Qty at Target Warehouse |
| `company_total_stock` | decimal | 21,9 | Available Qty at Company |
| `margin_type` | varchar | 140 | Margin Type (`Percentage`, `Amount`) |
| `margin_rate_or_amount` | decimal | 21,9 | Margin Rate or Amount |
| `rate_with_margin` | decimal | 21,9 | Rate With Margin |
| `base_rate_with_margin` | decimal | 21,9 | Rate With Margin (Company Currency) |
| `production_plan` | varchar | 140 | Production Plan |
| `production_plan_item` | varchar | 140 | Production Plan Item |
| `production_plan_sub_assembly_item` | varchar | 140 | Production Plan Sub Assembly Item |
| `product_bundle` | varchar | 140 | Product Bundle |
| `sales_order_packed_item` | varchar | 140 | Sales Order Packed Item |
| `fg_item` | varchar | 140 | Finished Good |
| `fg_item_qty` | decimal | 21,9 | Finished Good Qty |
| `from_warehouse` | varchar | 140 | From Warehouse |
| `wip_composite_asset` | varchar | 140 | WIP Composite Asset |
| `job_card` | varchar | 140 | Job Card |
| `distributed_discount_amount` | decimal | 21,9 | Distributed Discount Amount |
| `mapped_additional_discount_amount` | decimal | 21,9 | Additional Discount per Stock Unit |
| `subcontracted_qty` | decimal | 21,9 | Subcontracted Quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabPurchase Order`](#tabpurchase-order) | matches name, parenttype = 'Purchase Order' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `weight_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `material_request` | [`tabMaterial Request`](10-stok-hareket.md#tabmaterial-request) | matches name |
| `sales_order` | [`tabSales Order`](06-satis.md#tabsales-order) | matches name |
| `supplier_quotation` | [`tabSupplier Quotation`](#tabsupplier-quotation) | matches name |
| `supplier_quotation_item` | [`tabSupplier Quotation Item`](#tabsupplier-quotation-item) | matches name |
| `blanket_order` | [`tabBlanket Order`](06-satis.md#tabblanket-order) | matches name |
| `item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | matches name |
| `brand` | [`tabBrand`](09-stok-tanim.md#tabbrand) | matches name |
| `bom` | [`tabBOM`](12-uretim.md#tabbom) | matches name |
| `expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `item_tax_template` | [`tabItem Tax Template`](02-fatura-vergi.md#tabitem-tax-template) | matches name |
| `manufacturer` | [`tabManufacturer`](09-stok-tanim.md#tabmanufacturer) | matches name |
| `production_plan` | [`tabProduction Plan`](12-uretim.md#tabproduction-plan) | matches name |
| `product_bundle` | [`tabProduct Bundle`](06-satis.md#tabproduct-bundle) | matches name |
| `fg_item` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `from_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `wip_composite_asset` | [`tabAsset`](14-duran-varlik.md#tabasset) | matches name |
| `job_card` | [`tabJob Card`](12-uretim.md#tabjob-card) | matches name |

## tabPurchase Receipt Item Supplied

Materials consumed in subcontracted receipts (old flow)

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
| `main_item_code` | varchar | 140 | Item Code |
| `rm_item_code` | varchar | 140 | Raw Material Item Code |
| `description` | longtext |  | Description |
| `batch_no` | varchar | 140 | Batch No |
| `serial_no` | text |  | Serial No |
| `required_qty` | decimal | 21,9 | Available Qty For Consumption |
| `consumed_qty` | decimal | 21,9 | Qty to Be Consumed |
| `stock_uom` | varchar | 140 | Stock UOM |
| `rate` | decimal | 21,9 | Rate |
| `amount` | decimal | 21,9 | Amount |
| `conversion_factor` | decimal | 21,9 | Conversion Factor |
| `current_stock` | decimal | 21,9 | Current Stock |
| `reference_name` | varchar | 140 | Reference Name |
| `bom_detail_no` | varchar | 140 | BOM Detail No |
| `item_name` | varchar | 140 | Item Name |
| `purchase_order` | varchar | 140 | Purchase Order |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabPurchase Invoice`](02-fatura-vergi.md#tabpurchase-invoice) | matches name, parenttype = 'Purchase Invoice' |
| `parent` | [`tabPurchase Receipt`](10-stok-hareket.md#tabpurchase-receipt) | matches name, parenttype = 'Purchase Receipt' |
| `main_item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `rm_item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `batch_no` | [`tabBatch`](10-stok-hareket.md#tabbatch) | matches name |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `purchase_order` | [`tabPurchase Order`](#tabpurchase-order) | matches name |

## tabSupplier Scorecard

Supplier scorecard

> `name` is taken from the `supplier` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `supplier` | varchar | 140 | Supplier |
| `supplier_score` | varchar | 140 | Supplier Score |
| `indicator_color` | varchar | 140 | Indicator Color |
| `status` | varchar | 140 | Status |
| `period` | varchar | 140 | Evaluation Period (`Per Week`, `Per Month`, `Per Year`) |
| `weighting_function` | text |  | Weighting Function |
| `warn_rfqs` | tinyint |  | Warn for new Request for Quotations |
| `warn_pos` | tinyint |  | Warn for new Purchase Orders |
| `prevent_rfqs` | tinyint |  | Prevent RFQs |
| `prevent_pos` | tinyint |  | Prevent POs |
| `notify_supplier` | tinyint |  | Notify Supplier |
| `notify_employee` | tinyint |  | Notify Employee |
| `employee` | varchar | 140 | Employee |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `supplier` | [`tabSupplier`](#tabsupplier) | matches name |
| `employee` | [`tabEmployee`](17-sirket-personel.md#tabemployee) | matches name |
| `name` | [`tabSupplier Scorecard Scoring Standing`](#tabsupplier-scorecard-scoring-standing) | matches parent, parentfield = 'standings' |
| `name` | [`tabSupplier Scorecard Scoring Criteria`](#tabsupplier-scorecard-scoring-criteria) | matches parent, parentfield = 'criteria' |

## tabSupplier Scorecard Period

Supplier evaluation by period

> `name` comes from a naming series, for example `PU-SSP-.YYYY.-`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `supplier` | varchar | 140 | Supplier |
| `naming_series` | varchar | 140 | Naming Series |
| `total_score` | decimal | 21,9 | Period Score |
| `start_date` | date |  | Start Date |
| `end_date` | date |  | End Date |
| `scorecard` | varchar | 140 | Supplier Scorecard Setup |
| `amended_from` | varchar | 140 | Amended From |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `supplier` | [`tabSupplier`](#tabsupplier) | matches name |
| `scorecard` | [`tabSupplier Scorecard`](#tabsupplier-scorecard) | matches name |
| `amended_from` | [`tabSupplier Scorecard Period`](#tabsupplier-scorecard-period) | matches name |
| `name` | [`tabSupplier Scorecard Scoring Criteria`](#tabsupplier-scorecard-scoring-criteria) | matches parent, parentfield = 'criteria' |
| `name` | [`tabSupplier Scorecard Scoring Variable`](#tabsupplier-scorecard-scoring-variable) | matches parent, parentfield = 'variables' |

## tabSupplier Scorecard Criteria

Supplier evaluation criteria

> `name` is taken from the `criteria_name` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `criteria_name` | varchar | 140 | Criteria Name |
| `max_score` | decimal | 21,9 | Max Score |
| `formula` | text |  | Criteria Formula |
| `weight` | decimal | 21,9 | Criteria Weight |

## tabSupplier Scorecard Scoring Criteria

Criteria and scores in a scorecard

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
| `criteria_name` | varchar | 140 | Criteria Name |
| `score` | decimal | 21,9 | Score |
| `weight` | decimal | 21,9 | Criteria Weight |
| `max_score` | decimal | 21,9 | Max Score |
| `formula` | text |  | Criteria Formula |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabSupplier Scorecard`](#tabsupplier-scorecard) | matches name, parenttype = 'Supplier Scorecard' |
| `parent` | [`tabSupplier Scorecard Period`](#tabsupplier-scorecard-period) | matches name, parenttype = 'Supplier Scorecard Period' |
| `criteria_name` | [`tabSupplier Scorecard Criteria`](#tabsupplier-scorecard-criteria) | matches name |

## tabSupplier Scorecard Variable

Variables used in scoring formulas

> `name` is taken from the `variable_label` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `variable_label` | varchar | 140 | Variable Name |
| `is_custom` | tinyint |  | Custom? |
| `param_name` | varchar | 140 | Parameter Name |
| `path` | varchar | 140 | Path |
| `description` | text |  | Description |

## tabSupplier Scorecard Scoring Variable

Variable values in a period evaluation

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
| `variable_label` | varchar | 140 | Variable Name |
| `description` | text |  | Description |
| `value` | decimal | 21,9 | Value |
| `param_name` | varchar | 140 | Parameter Name |
| `path` | varchar | 140 | Path |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabSupplier Scorecard Period`](#tabsupplier-scorecard-period) | matches name, parenttype = 'Supplier Scorecard Period' |
| `variable_label` | [`tabSupplier Scorecard Variable`](#tabsupplier-scorecard-variable) | matches name |

## tabSupplier Scorecard Standing

Supplier standings

> `name` is taken from the `standing_name` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `standing_name` | varchar | 140 | Standing Name |
| `standing_color` | varchar | 140 | Color (`Blue`, `Purple`, `Green`, `Yellow`, `Orange`, `Red`) |
| `min_grade` | decimal | 21,9 | Min Grade |
| `max_grade` | decimal | 21,9 | Max Grade |
| `warn_rfqs` | tinyint |  | Warn RFQs |
| `warn_pos` | tinyint |  | Warn Purchase Orders |
| `prevent_rfqs` | tinyint |  | Prevent RFQs |
| `prevent_pos` | tinyint |  | Prevent Purchase Orders |
| `notify_supplier` | tinyint |  | Notify Supplier |
| `notify_employee` | tinyint |  | Notify Other |
| `employee_link` | varchar | 140 | Other |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `employee_link` | [`tabEmployee`](17-sirket-personel.md#tabemployee) | matches name |

## tabSupplier Scorecard Scoring Standing

Standing ranges in a scorecard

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
| `standing_name` | varchar | 140 | Standing Name |
| `standing_color` | varchar | 140 | Color (`Blue`, `Purple`, `Green`, `Yellow`, `Orange`, `Red`) |
| `min_grade` | decimal | 21,9 | Min Grade |
| `max_grade` | decimal | 21,9 | Max Grade |
| `warn_rfqs` | tinyint |  | Warn RFQs |
| `warn_pos` | tinyint |  | Warn Purchase Orders |
| `prevent_rfqs` | tinyint |  | Prevent RFQs |
| `prevent_pos` | tinyint |  | Prevent Purchase Orders |
| `notify_supplier` | tinyint |  | Notify Supplier |
| `notify_employee` | tinyint |  | Notify Employee |
| `employee_link` | varchar | 140 | Employee |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabSupplier Scorecard`](#tabsupplier-scorecard) | matches name, parenttype = 'Supplier Scorecard' |
| `standing_name` | [`tabSupplier Scorecard Standing`](#tabsupplier-scorecard-standing) | matches name |
| `employee_link` | [`tabEmployee`](17-sirket-personel.md#tabemployee) | matches name |

## tabPurchase Order Item Supplied

Materials to supply for a subcontracted order (old flow)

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
| `main_item_code` | varchar | 140 | Item Code |
| `rm_item_code` | varchar | 140 | Raw Material Item Code |
| `required_qty` | decimal | 21,9 | Required Qty |
| `rate` | decimal | 21,9 | Rate |
| `amount` | decimal | 21,9 | Amount |
| `bom_detail_no` | varchar | 140 | BOM Detail No |
| `reference_name` | varchar | 140 | Reference Name |
| `conversion_factor` | decimal | 21,9 | Conversion Factor |
| `stock_uom` | varchar | 140 | Stock UOM |
| `reserve_warehouse` | varchar | 140 | Reserve Warehouse |
| `supplied_qty` | decimal | 21,9 | Supplied Qty |
| `consumed_qty` | decimal | 21,9 | Consumed Qty |
| `returned_qty` | decimal | 21,9 | Returned Qty |
| `total_supplied_qty` | decimal | 21,9 | Total Supplied Qty |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabPurchase Order`](#tabpurchase-order) | matches name, parenttype = 'Purchase Order' |
| `main_item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `rm_item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `reserve_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
