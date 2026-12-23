# Pricing and Discounts

[← Home](../README.md) · [Türkçe](../../moduller/05-fiyat-iskonto.md) · 22 tables

| Table | Description |
|---|---|
| [`tabPrice List`](#tabprice-list) | Price lists |
| [`tabPrice List Country`](#tabprice-list-country) | Countries a price list applies to |
| [`tabItem Price`](#tabitem-price) | Item prices |
| [`tabPricing Rule`](#tabpricing-rule) | Pricing and discount rules |
| [`tabPricing Rule Detail`](#tabpricing-rule-detail) | Pricing rules applied to a document |
| [`tabPricing Rule Item Code`](#tabpricing-rule-item-code) | Items a pricing rule applies to |
| [`tabPricing Rule Item Group`](#tabpricing-rule-item-group) | Item groups a pricing rule applies to |
| [`tabPricing Rule Brand`](#tabpricing-rule-brand) | Brands a pricing rule applies to |
| [`tabPromotional Scheme`](#tabpromotional-scheme) | Promotional schemes |
| [`tabPromotional Scheme Price Discount`](#tabpromotional-scheme-price-discount) | Price discount slabs of a promotion |
| [`tabPromotional Scheme Product Discount`](#tabpromotional-scheme-product-discount) | Free product slabs of a promotion |
| [`tabCustomer Item`](#tabcustomer-item) | Customers a promotion applies to |
| [`tabCustomer Group Item`](#tabcustomer-group-item) | Customer groups a promotion applies to |
| [`tabTerritory Item`](#tabterritory-item) | Territories a promotion applies to |
| [`tabSales Partner Item`](#tabsales-partner-item) | Sales partners a promotion applies to |
| [`tabCampaign Item`](#tabcampaign-item) | Campaigns a promotion applies to |
| [`tabSupplier Item`](#tabsupplier-item) | Suppliers a promotion applies to |
| [`tabSupplier Group Item`](#tabsupplier-group-item) | Supplier groups a promotion applies to |
| [`tabCoupon Code`](#tabcoupon-code) | Coupon codes |
| [`tabShipping Rule`](#tabshipping-rule) | Shipping charge rules |
| [`tabShipping Rule Condition`](#tabshipping-rule-condition) | Amount or weight slabs of a shipping rule |
| [`tabShipping Rule Country`](#tabshipping-rule-country) | Countries a shipping rule applies to |

## tabPrice List

Price lists

> `name` is taken from the `price_list_name` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `enabled` | tinyint |  | Enabled |
| `price_list_name` | varchar | 140 | Price List Name |
| `currency` | varchar | 140 | Currency |
| `buying` | tinyint |  | Buying |
| `selling` | tinyint |  | Selling |
| `price_not_uom_dependent` | tinyint |  | Price Not UOM Dependent |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `name` | [`tabPrice List Country`](#tabprice-list-country) | matches parent, parentfield = 'countries' |

## tabPrice List Country

Countries a price list applies to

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
| `country` | varchar | 140 | Country |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabPrice List`](#tabprice-list) | matches name, parenttype = 'Price List' |
| `country` | [`tabCountry`](18-adres-iletisim.md#tabcountry) | matches name |

## tabItem Price

Item prices

> `name` is random and has no meaning.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `item_code` | varchar | 140 | Item Code |
| `uom` | varchar | 140 | UOM |
| `packing_unit` | int |  | Packing Unit |
| `item_name` | varchar | 140 | Item Name |
| `brand` | varchar | 140 | Brand |
| `item_description` | longtext |  | Item Description |
| `price_list` | varchar | 140 | Price List |
| `customer` | varchar | 140 | Customer |
| `supplier` | varchar | 140 | Supplier |
| `buying` | tinyint |  | Buying |
| `selling` | tinyint |  | Selling |
| `currency` | varchar | 140 | Currency |
| `price_list_rate` | decimal | 21,9 | Rate |
| `valid_from` | date |  | Valid From |
| `lead_time_days` | int |  | Lead Time in days |
| `valid_upto` | date |  | Valid Up To |
| `note` | text |  | Note |
| `reference` | varchar | 140 | Reference |
| `batch_no` | varchar | 140 | Batch No |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `brand` | [`tabBrand`](09-stok-tanim.md#tabbrand) | matches name |
| `price_list` | [`tabPrice List`](#tabprice-list) | matches name |
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | matches name |
| `supplier` | [`tabSupplier`](08-satinalma.md#tabsupplier) | matches name |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `batch_no` | [`tabBatch`](10-stok-hareket.md#tabbatch) | matches name |

## tabPricing Rule

Pricing and discount rules

> `name` comes from a naming series, for example `PRLE-.####`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `title` | varchar | 140 | Title |
| `disable` | tinyint |  | Disable |
| `apply_on` | varchar | 140 | Apply On (`Item Code`, `Item Group`, `Brand`, `Transaction`) |
| `price_or_product_discount` | varchar | 140 | Price or Product Discount (`Price`, `Product`) |
| `warehouse` | varchar | 140 | Warehouse |
| `mixed_conditions` | tinyint |  | Mixed Conditions |
| `is_cumulative` | tinyint |  | Is Cumulative |
| `coupon_code_based` | tinyint |  | Coupon Code Based |
| `apply_rule_on_other` | varchar | 140 | Apply Rule On Other (`Item Code`, `Item Group`, `Brand`) |
| `other_item_code` | varchar | 140 | Item Code |
| `other_item_group` | varchar | 140 | Item Group |
| `other_brand` | varchar | 140 | Brand |
| `selling` | tinyint |  | Selling |
| `buying` | tinyint |  | Buying |
| `applicable_for` | varchar | 140 | Applicable For (`Customer`, `Customer Group`, `Territory`, `Sales Partner`, `Campaign`, `Supplier`, `Supplier Group`) |
| `customer` | varchar | 140 | Customer |
| `customer_group` | varchar | 140 | Customer Group |
| `territory` | varchar | 140 | Territory |
| `sales_partner` | varchar | 140 | Sales Partner |
| `campaign` | varchar | 140 | Campaign |
| `supplier` | varchar | 140 | Supplier |
| `supplier_group` | varchar | 140 | Supplier Group |
| `min_qty` | decimal | 21,9 | Min Qty (As Per Stock UOM) |
| `max_qty` | decimal | 21,9 | Max Qty (As Per Stock UOM) |
| `min_amt` | decimal | 21,9 | Min Amt |
| `max_amt` | decimal | 21,9 | Max Amt |
| `valid_from` | date |  | Valid From |
| `valid_upto` | date |  | Valid Up To |
| `company` | varchar | 140 | Company |
| `currency` | varchar | 140 | Currency |
| `margin_type` | varchar | 140 | Margin Type (`Percentage`, `Amount`) |
| `margin_rate_or_amount` | decimal | 21,9 | Margin Rate or Amount |
| `rate_or_discount` | varchar | 140 | Rate or Discount (`Rate`, `Discount Percentage`, `Discount Amount`) |
| `apply_discount_on` | varchar | 140 | Apply Discount On (`Grand Total`, `Net Total`) |
| `rate` | decimal | 21,9 | Rate |
| `discount_amount` | decimal | 21,9 | Discount Amount |
| `discount_percentage` | decimal | 21,9 | Discount Percentage |
| `for_price_list` | varchar | 140 | For Price List |
| `same_item` | tinyint |  | Same Item |
| `free_item` | varchar | 140 | Free Item |
| `free_qty` | decimal | 21,9 | Qty |
| `free_item_uom` | varchar | 140 | UOM |
| `free_item_rate` | decimal | 21,9 | Free Item Rate |
| `threshold_percentage` | decimal | 21,9 | Threshold for Suggestion (In Percentage) |
| `priority` | varchar | 140 | Priority |
| `apply_multiple_pricing_rules` | tinyint |  | Apply Multiple Pricing Rules |
| `apply_discount_on_rate` | tinyint |  | Apply Discount on Discounted Rate |
| `validate_applied_rule` | tinyint |  | Validate Applied Rule |
| `rule_description` | text |  | Rule Description |
| `promotional_scheme_id` | varchar | 140 | Promotional Scheme Id |
| `promotional_scheme` | varchar | 140 | Promotional Scheme |
| `condition` | longtext |  | Condition |
| `is_recursive` | tinyint |  | Is Recursive |
| `naming_series` | varchar | 140 | Naming Series |
| `round_free_qty` | tinyint |  | Round Free Qty |
| `recurse_for` | decimal | 21,9 | Recurse Every (As Per Transaction UOM) |
| `apply_recursion_over` | decimal | 21,9 | Apply Recursion Over (As Per Transaction UOM) |
| `has_priority` | tinyint |  | Has Priority |
| `dont_enforce_free_item_qty` | tinyint |  | Don't Enforce Free Item Qty |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `other_item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `other_item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | matches name |
| `other_brand` | [`tabBrand`](09-stok-tanim.md#tabbrand) | matches name |
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | matches name |
| `customer_group` | [`tabCustomer Group`](06-satis.md#tabcustomer-group) | matches name |
| `territory` | [`tabTerritory`](06-satis.md#tabterritory) | matches name |
| `sales_partner` | [`tabSales Partner`](06-satis.md#tabsales-partner) | matches name |
| `supplier` | [`tabSupplier`](08-satinalma.md#tabsupplier) | matches name |
| `supplier_group` | [`tabSupplier Group`](08-satinalma.md#tabsupplier-group) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `for_price_list` | [`tabPrice List`](#tabprice-list) | matches name |
| `free_item` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `free_item_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `promotional_scheme` | [`tabPromotional Scheme`](#tabpromotional-scheme) | matches name |
| `name` | [`tabPricing Rule Item Code`](#tabpricing-rule-item-code) | matches parent, parentfield = 'items' |
| `name` | [`tabPricing Rule Item Group`](#tabpricing-rule-item-group) | matches parent, parentfield = 'item_groups' |
| `name` | [`tabPricing Rule Brand`](#tabpricing-rule-brand) | matches parent, parentfield = 'brands' |

## tabPricing Rule Detail

Pricing rules applied to a document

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
| `pricing_rule` | varchar | 140 | Pricing Rule |
| `item_code` | varchar | 140 | Item Code |
| `margin_type` | varchar | 140 | Margin Type |
| `rate_or_discount` | varchar | 140 | Rate or Discount |
| `child_docname` | varchar | 140 | Child Docname |
| `rule_applied` | tinyint |  | Rule Applied |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabPOS Invoice`](04-perakende.md#tabpos-invoice) | matches name, parenttype = 'POS Invoice' |
| `parent` | [`tabPurchase Invoice`](02-fatura-vergi.md#tabpurchase-invoice) | matches name, parenttype = 'Purchase Invoice' |
| `parent` | [`tabSales Invoice`](02-fatura-vergi.md#tabsales-invoice) | matches name, parenttype = 'Sales Invoice' |
| `parent` | [`tabPurchase Order`](08-satinalma.md#tabpurchase-order) | matches name, parenttype = 'Purchase Order' |
| `parent` | [`tabSupplier Quotation`](08-satinalma.md#tabsupplier-quotation) | matches name, parenttype = 'Supplier Quotation' |
| `parent` | [`tabQuotation`](06-satis.md#tabquotation) | matches name, parenttype = 'Quotation' |
| `parent` | [`tabSales Order`](06-satis.md#tabsales-order) | matches name, parenttype = 'Sales Order' |
| `parent` | [`tabDelivery Note`](10-stok-hareket.md#tabdelivery-note) | matches name, parenttype = 'Delivery Note' |
| `parent` | [`tabPurchase Receipt`](10-stok-hareket.md#tabpurchase-receipt) | matches name, parenttype = 'Purchase Receipt' |
| `pricing_rule` | [`tabPricing Rule`](#tabpricing-rule) | matches name |

## tabPricing Rule Item Code

Items a pricing rule applies to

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
| `uom` | varchar | 140 | UOM |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabPricing Rule`](#tabpricing-rule) | matches name, parenttype = 'Pricing Rule' |
| `parent` | [`tabPromotional Scheme`](#tabpromotional-scheme) | matches name, parenttype = 'Promotional Scheme' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |

## tabPricing Rule Item Group

Item groups a pricing rule applies to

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
| `uom` | varchar | 140 | UOM |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabPricing Rule`](#tabpricing-rule) | matches name, parenttype = 'Pricing Rule' |
| `parent` | [`tabPromotional Scheme`](#tabpromotional-scheme) | matches name, parenttype = 'Promotional Scheme' |
| `item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | matches name |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |

## tabPricing Rule Brand

Brands a pricing rule applies to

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
| `brand` | varchar | 140 | Brand |
| `uom` | varchar | 140 | UOM |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabPricing Rule`](#tabpricing-rule) | matches name, parenttype = 'Pricing Rule' |
| `parent` | [`tabPromotional Scheme`](#tabpromotional-scheme) | matches name, parenttype = 'Promotional Scheme' |
| `brand` | [`tabBrand`](09-stok-tanim.md#tabbrand) | matches name |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |

## tabPromotional Scheme

Promotional schemes

> The user types the `name` value.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `apply_on` | varchar | 140 | Apply On (`Item Code`, `Item Group`, `Brand`, `Transaction`) |
| `disable` | tinyint |  | Disable |
| `mixed_conditions` | tinyint |  | Mixed Conditions |
| `is_cumulative` | tinyint |  | Is Cumulative |
| `apply_rule_on_other` | varchar | 140 | Apply Rule On Other (`Item Code`, `Item Group`, `Brand`) |
| `other_item_code` | varchar | 140 | Item Code |
| `other_item_group` | varchar | 140 | Item Group |
| `other_brand` | varchar | 140 | Brand |
| `selling` | tinyint |  | Selling |
| `buying` | tinyint |  | Buying |
| `applicable_for` | varchar | 140 | Applicable For (`Customer`, `Customer Group`, `Territory`, `Sales Partner`, `Campaign`, `Supplier`, `Supplier Group`) |
| `valid_from` | date |  | Valid From |
| `valid_upto` | date |  | Valid Up To |
| `company` | varchar | 140 | Company |
| `currency` | varchar | 140 | Currency |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `other_item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `other_item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | matches name |
| `other_brand` | [`tabBrand`](09-stok-tanim.md#tabbrand) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `name` | [`tabPricing Rule Item Code`](#tabpricing-rule-item-code) | matches parent, parentfield = 'items' |
| `name` | [`tabPricing Rule Item Group`](#tabpricing-rule-item-group) | matches parent, parentfield = 'item_groups' |
| `name` | [`tabPricing Rule Brand`](#tabpricing-rule-brand) | matches parent, parentfield = 'brands' |
| `name` | [`tabCustomer Item`](#tabcustomer-item) | matches parent, parentfield = 'customer' |
| `name` | [`tabCustomer Group Item`](#tabcustomer-group-item) | matches parent, parentfield = 'customer_group' |
| `name` | [`tabTerritory Item`](#tabterritory-item) | matches parent, parentfield = 'territory' |
| `name` | [`tabSales Partner Item`](#tabsales-partner-item) | matches parent, parentfield = 'sales_partner' |
| `name` | [`tabCampaign Item`](#tabcampaign-item) | matches parent, parentfield = 'campaign' |
| `name` | [`tabSupplier Item`](#tabsupplier-item) | matches parent, parentfield = 'supplier' |
| `name` | [`tabSupplier Group Item`](#tabsupplier-group-item) | matches parent, parentfield = 'supplier_group' |
| `name` | [`tabPromotional Scheme Price Discount`](#tabpromotional-scheme-price-discount) | matches parent, parentfield = 'price_discount_slabs' |
| `name` | [`tabPromotional Scheme Product Discount`](#tabpromotional-scheme-product-discount) | matches parent, parentfield = 'product_discount_slabs' |

## tabPromotional Scheme Price Discount

Price discount slabs of a promotion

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
| `disable` | tinyint |  | Disable |
| `rule_description` | text |  | Rule Description |
| `min_qty` | decimal | 21,9 | Min Qty |
| `max_qty` | decimal | 21,9 | Max Qty |
| `min_amount` | decimal | 21,9 | Min Amount |
| `max_amount` | decimal | 21,9 | Max Amount |
| `rate_or_discount` | varchar | 140 | Discount Type (`Rate`, `Discount Percentage`, `Discount Amount`) |
| `rate` | decimal | 21,9 | Rate |
| `discount_amount` | decimal | 21,9 | Discount Amount |
| `discount_percentage` | decimal | 21,9 | Discount Percentage |
| `for_price_list` | varchar | 140 | For Price List |
| `warehouse` | varchar | 140 | Warehouse |
| `threshold_percentage` | decimal | 21,9 | Threshold for Suggestion |
| `validate_applied_rule` | tinyint |  | Validate Applied Rule |
| `priority` | varchar | 140 | Priority |
| `apply_multiple_pricing_rules` | tinyint |  | Apply Multiple Pricing Rules |
| `apply_discount_on_rate` | tinyint |  | Apply Discount on Rate |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabPromotional Scheme`](#tabpromotional-scheme) | matches name, parenttype = 'Promotional Scheme' |
| `for_price_list` | [`tabPrice List`](#tabprice-list) | matches name |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |

## tabPromotional Scheme Product Discount

Free product slabs of a promotion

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
| `disable` | tinyint |  | Disable |
| `rule_description` | text |  | Rule Description |
| `min_qty` | decimal | 21,9 | Min Qty |
| `max_qty` | decimal | 21,9 | Max Qty |
| `min_amount` | decimal | 21,9 | Min Amount |
| `max_amount` | decimal | 21,9 | Max Amount |
| `same_item` | tinyint |  | Same Item |
| `free_item` | varchar | 140 | Item Code |
| `free_qty` | decimal | 21,9 | Qty |
| `free_item_uom` | varchar | 140 | UOM |
| `free_item_rate` | decimal | 21,9 | Rate |
| `warehouse` | varchar | 140 | Warehouse |
| `threshold_percentage` | decimal | 21,9 | Threshold for Suggestion |
| `priority` | varchar | 140 | Priority |
| `apply_multiple_pricing_rules` | tinyint |  | Apply Multiple Pricing Rules |
| `is_recursive` | tinyint |  | Is Recursive |
| `recurse_for` | decimal | 21,9 | Recurse Every (As Per Transaction UOM) |
| `apply_recursion_over` | decimal | 21,9 | Apply Recursion Over (As Per Transaction UOM) |
| `round_free_qty` | tinyint |  | Round Free Qty |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabPromotional Scheme`](#tabpromotional-scheme) | matches name, parenttype = 'Promotional Scheme' |
| `free_item` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `free_item_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |

## tabCustomer Item

Customers a promotion applies to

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

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabPromotional Scheme`](#tabpromotional-scheme) | matches name, parenttype = 'Promotional Scheme' |
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | matches name |

## tabCustomer Group Item

Customer groups a promotion applies to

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
| `parent` | [`tabPromotional Scheme`](#tabpromotional-scheme) | matches name, parenttype = 'Promotional Scheme' |
| `customer_group` | [`tabCustomer Group`](06-satis.md#tabcustomer-group) | matches name |

## tabTerritory Item

Territories a promotion applies to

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
| `territory` | varchar | 140 | Territory |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabPromotional Scheme`](#tabpromotional-scheme) | matches name, parenttype = 'Promotional Scheme' |
| `territory` | [`tabTerritory`](06-satis.md#tabterritory) | matches name |

## tabSales Partner Item

Sales partners a promotion applies to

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
| `sales_partner` | varchar | 140 | Sales Partner |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabPromotional Scheme`](#tabpromotional-scheme) | matches name, parenttype = 'Promotional Scheme' |
| `sales_partner` | [`tabSales Partner`](06-satis.md#tabsales-partner) | matches name |

## tabCampaign Item

Campaigns a promotion applies to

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
| `campaign` | varchar | 140 | Campaign |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabPromotional Scheme`](#tabpromotional-scheme) | matches name, parenttype = 'Promotional Scheme' |

## tabSupplier Item

Suppliers a promotion applies to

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
| `supplier` | varchar | 140 | Supplier |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabPromotional Scheme`](#tabpromotional-scheme) | matches name, parenttype = 'Promotional Scheme' |
| `supplier` | [`tabSupplier`](08-satinalma.md#tabsupplier) | matches name |

## tabSupplier Group Item

Supplier groups a promotion applies to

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
| `supplier_group` | varchar | 140 | Supplier Group |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabPromotional Scheme`](#tabpromotional-scheme) | matches name, parenttype = 'Promotional Scheme' |
| `supplier_group` | [`tabSupplier Group`](08-satinalma.md#tabsupplier-group) | matches name |

## tabCoupon Code

Coupon codes

> `name` is taken from the `coupon_name` field.

> Fields not in version 15: `from_external_ecomm_platform`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `coupon_name` | varchar | 140 | Coupon Name |
| `coupon_type` | varchar | 140 | Coupon Type (`Promotional`, `Gift Card`) |
| `customer` | varchar | 140 | Customer |
| `coupon_code` | varchar | 140 | Coupon Code |
| `pricing_rule` | varchar | 140 | Pricing Rule |
| `valid_from` | date |  | Valid From |
| `valid_upto` | date |  | Valid Up To |
| `maximum_use` | int |  | Maximum Use |
| `used` | int |  | Used |
| `description` | longtext |  | Coupon Description |
| `amended_from` | varchar | 140 | Amended From |
| `from_external_ecomm_platform` | tinyint |  | From External Ecomm Platform |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | matches name |
| `pricing_rule` | [`tabPricing Rule`](#tabpricing-rule) | matches name |
| `amended_from` | [`tabCoupon Code`](#tabcoupon-code) | matches name |

## tabShipping Rule

Shipping charge rules

> `name` is taken from the `label` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `label` | varchar | 140 | Shipping Rule Label |
| `disabled` | tinyint |  | Disabled |
| `shipping_rule_type` | varchar | 140 | Shipping Rule Type (`Selling`, `Buying`) |
| `company` | varchar | 140 | Company |
| `account` | varchar | 140 | Shipping Account |
| `cost_center` | varchar | 140 | Cost Center |
| `calculate_based_on` | varchar | 140 | Calculate Based On (`Fixed`, `Net Total`, `Net Weight`) |
| `shipping_amount` | decimal | 21,9 | Shipping Amount |
| `project` | varchar | 140 | Project |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `name` | [`tabShipping Rule Condition`](#tabshipping-rule-condition) | matches parent, parentfield = 'conditions' |
| `name` | [`tabShipping Rule Country`](#tabshipping-rule-country) | matches parent, parentfield = 'countries' |

## tabShipping Rule Condition

Amount or weight slabs of a shipping rule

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
| `from_value` | decimal | 21,9 | From Value |
| `to_value` | decimal | 21,9 | To Value |
| `shipping_amount` | decimal | 21,9 | Shipping Amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabShipping Rule`](#tabshipping-rule) | matches name, parenttype = 'Shipping Rule' |

## tabShipping Rule Country

Countries a shipping rule applies to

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
| `country` | varchar | 140 | Country |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabShipping Rule`](#tabshipping-rule) | matches name, parenttype = 'Shipping Rule' |
| `country` | [`tabCountry`](18-adres-iletisim.md#tabcountry) | matches name |
