# Item Master

[← Home](../README.md) · [Türkçe](../../moduller/09-stok-tanim.md) · 30 tables

| Table | Description |
|---|---|
| [`tabItem`](#tabitem) | Item master |
| [`tabItem Group`](#tabitem-group) | Item groups |
| [`tabItem Default`](#tabitem-default) | Company defaults of an item (warehouse, accounts) |
| [`tabItem Barcode`](#tabitem-barcode) | Item barcodes |
| [`tabItem Supplier`](#tabitem-supplier) | Suppliers of an item |
| [`tabItem Customer Detail`](#tabitem-customer-detail) | Item codes used by customers |
| [`tabItem Manufacturer`](#tabitem-manufacturer) | Manufacturers and part numbers of an item |
| [`tabItem Alternative`](#tabitem-alternative) | Alternative items |
| [`tabItem Reorder`](#tabitem-reorder) | Reorder levels by warehouse |
| [`tabItem Tax`](#tabitem-tax) | Tax templates of an item |
| [`tabItem Attribute`](#tabitem-attribute) | Variant attributes (colour, size) |
| [`tabItem Attribute Value`](#tabitem-attribute-value) | Values of a variant attribute |
| [`tabItem Variant`](#tabitem-variant) | Lines for creating several variants |
| [`tabItem Variant Attribute`](#tabitem-variant-attribute) | Attribute values of a variant item |
| [`tabVariant Field`](#tabvariant-field) | Fields copied from the template to variants |
| [`tabItem Website Specification`](#tabitem-website-specification) | Item specifications shown on the website |
| [`tabItem Lead Time`](#tabitem-lead-time) | Lead times of an item |
| [`tabItem Standard Cost`](#tabitem-standard-cost) | Standard costs of an item |
| [`tabItem Quality Inspection Parameter`](#tabitem-quality-inspection-parameter) | Measurement parameters in a quality template |
| [`tabCompany Restriction`](#tabcompany-restriction) | Companies a record is restricted to |
| [`tabBrand`](#tabbrand) | Brands |
| [`tabManufacturer`](#tabmanufacturer) | Manufacturers |
| [`tabCustoms Tariff Number`](#tabcustoms-tariff-number) | Customs tariff numbers |
| [`tabUOM`](#tabuom) | Units of measure |
| [`tabUOM Category`](#tabuom-category) | Unit of measure categories |
| [`tabUOM Conversion Factor`](#tabuom-conversion-factor) | General unit conversion factors |
| [`tabUOM Conversion Detail`](#tabuom-conversion-detail) | Unit conversion factors of an item |
| [`tabWarehouse`](#tabwarehouse) | Warehouses |
| [`tabWarehouse Type`](#tabwarehouse-type) | Warehouse types |
| [`tabInventory Dimension`](#tabinventory-dimension) | Dimensions added to stock movements |

## tabItem

Item master

> `name` is taken from the `item_code` field.

> Fields not in version 15: `use_serial_no_wise_valuation`, `purchase_tax_withholding_category`, `sales_tax_withholding_category`, `restrict_to_companies`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `naming_series` | varchar | 140 | Series |
| `item_code` | varchar | 140 | Item Code |
| `variant_of` | varchar | 140 | Variant Of |
| `item_name` | varchar | 140 | Item Name |
| `item_group` | varchar | 140 | Item Group |
| `stock_uom` | varchar | 140 | Default Unit of Measure |
| `disabled` | tinyint |  | Disabled |
| `allow_alternative_item` | tinyint |  | Allow Alternative Item |
| `is_stock_item` | tinyint |  | Maintain Stock |
| `include_item_in_manufacturing` | tinyint |  | Include Item In Manufacturing |
| `opening_stock` | decimal | 21,9 | Opening Stock |
| `valuation_rate` | decimal | 21,9 | Valuation Rate |
| `standard_rate` | decimal | 21,9 | Standard Selling Rate |
| `is_fixed_asset` | tinyint |  | Is Fixed Asset |
| `asset_category` | varchar | 140 | Asset Category |
| `asset_naming_series` | varchar | 140 | Asset Naming Series |
| `image` | text |  | Image |
| `brand` | varchar | 140 | Brand |
| `description` | longtext |  | Description |
| `shelf_life_in_days` | int |  | Shelf Life In Days |
| `end_of_life` | date |  | End of Life |
| `default_material_request_type` | varchar | 140 | Default Material Request Type (`Purchase`, `Material Transfer`, `Material Issue`, `Manufacture`, `Customer Provided`) |
| `valuation_method` | varchar | 140 | Valuation Method (`FIFO`, `Moving Average`, `LIFO`, `Standard Cost`) |
| `warranty_period` | varchar | 140 | Warranty Period (in days) |
| `weight_per_unit` | decimal | 21,9 | Weight Per Unit |
| `weight_uom` | varchar | 140 | Weight UOM |
| `has_batch_no` | tinyint |  | Has Batch No |
| `create_new_batch` | tinyint |  | Automatically Create New Batch |
| `batch_number_series` | varchar | 140 | Batch Number Series |
| `has_expiry_date` | tinyint |  | Has Expiry Date |
| `retain_sample` | tinyint |  | Retain Sample |
| `sample_quantity` | int |  | Max Sample Quantity |
| `has_serial_no` | tinyint |  | Has Serial No |
| `serial_no_series` | varchar | 140 | Serial Number Series |
| `use_serial_no_wise_valuation` | tinyint |  | Use Serial No Wise Valuation |
| `has_variants` | tinyint |  | Has Variants |
| `variant_based_on` | varchar | 140 | Variant Based On (`Item Attribute`, `Manufacturer`) |
| `is_purchase_item` | tinyint |  | Allow Purchase |
| `purchase_uom` | varchar | 140 | Default Purchase Unit of Measure |
| `min_order_qty` | decimal | 21,9 | Minimum Order Qty |
| `safety_stock` | decimal | 21,9 | Safety Stock |
| `lead_time_days` | int |  | Lead Time in days |
| `last_purchase_rate` | decimal | 21,9 | Last Purchase Rate |
| `is_customer_provided_item` | tinyint |  | Is Customer Provided Item |
| `delivered_by_supplier` | tinyint |  | Delivered by Supplier (Drop Ship) |
| `country_of_origin` | varchar | 140 | Country of Origin |
| `customs_tariff_number` | varchar | 140 | Customs Tariff Number |
| `sales_uom` | varchar | 140 | Default Sales Unit of Measure |
| `is_sales_item` | tinyint |  | Allow Sales |
| `max_discount` | decimal | 21,9 | Max Discount (%) |
| `enable_deferred_revenue` | tinyint |  | Enable Deferred Revenue |
| `no_of_months` | int |  | No of Months (Revenue) |
| `enable_deferred_expense` | tinyint |  | Enable Deferred Expense |
| `no_of_months_exp` | int |  | No of Months (Expense) |
| `inspection_required_before_purchase` | tinyint |  | Inspection Required before Purchase |
| `inspection_required_before_delivery` | tinyint |  | Inspection Required before Delivery |
| `quality_inspection_template` | varchar | 140 | Quality Inspection Template |
| `default_bom` | varchar | 140 | Default BOM |
| `is_sub_contracted_item` | tinyint |  | Is Subcontracted Item |
| `customer_code` | text |  | Customer Code |
| `total_projected_qty` | decimal | 21,9 | Total Projected Qty |
| `over_delivery_receipt_allowance` | decimal | 21,9 | Over Delivery/Receipt Allowance (%) |
| `over_billing_allowance` | decimal | 21,9 | Over Billing Allowance (%) |
| `auto_create_assets` | tinyint |  | Auto create assets on purchase |
| `default_item_manufacturer` | varchar | 140 | Default Item Manufacturer |
| `default_manufacturer_part_no` | varchar | 140 | Default Manufacturer Part No |
| `grant_commission` | tinyint |  | Grant Commission |
| `is_grouped_asset` | tinyint |  | Create Grouped Asset |
| `allow_negative_stock` | tinyint |  | Allow Negative Stock |
| `purchase_tax_withholding_category` | varchar | 140 | Purchase Tax Withholding Category |
| `sales_tax_withholding_category` | varchar | 140 | Sales Tax Withholding Category |
| `restrict_to_companies` | tinyint |  | Restrict to Companies |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `variant_of` | [`tabItem`](#tabitem) | matches name |
| `item_group` | [`tabItem Group`](#tabitem-group) | matches name |
| `stock_uom` | [`tabUOM`](#tabuom) | matches name |
| `asset_category` | [`tabAsset Category`](14-duran-varlik.md#tabasset-category) | matches name |
| `brand` | [`tabBrand`](#tabbrand) | matches name |
| `weight_uom` | [`tabUOM`](#tabuom) | matches name |
| `purchase_uom` | [`tabUOM`](#tabuom) | matches name |
| `country_of_origin` | [`tabCountry`](18-adres-iletisim.md#tabcountry) | matches name |
| `customs_tariff_number` | [`tabCustoms Tariff Number`](#tabcustoms-tariff-number) | matches name |
| `sales_uom` | [`tabUOM`](#tabuom) | matches name |
| `quality_inspection_template` | [`tabQuality Inspection Template`](11-kalite.md#tabquality-inspection-template) | matches name |
| `default_bom` | [`tabBOM`](12-uretim.md#tabbom) | matches name |
| `default_item_manufacturer` | [`tabManufacturer`](#tabmanufacturer) | matches name |
| `purchase_tax_withholding_category` | [`tabTax Withholding Category`](02-fatura-vergi.md#tabtax-withholding-category) | matches name |
| `sales_tax_withholding_category` | [`tabTax Withholding Category`](02-fatura-vergi.md#tabtax-withholding-category) | matches name |
| `name` | [`tabItem Barcode`](#tabitem-barcode) | matches parent, parentfield = 'barcodes' |
| `name` | [`tabItem Reorder`](#tabitem-reorder) | matches parent, parentfield = 'reorder_levels' |
| `name` | [`tabUOM Conversion Detail`](#tabuom-conversion-detail) | matches parent, parentfield = 'uoms' |
| `name` | [`tabItem Variant Attribute`](#tabitem-variant-attribute) | matches parent, parentfield = 'attributes' |
| `name` | [`tabItem Default`](#tabitem-default) | matches parent, parentfield = 'item_defaults' |
| `name` | [`tabItem Supplier`](#tabitem-supplier) | matches parent, parentfield = 'supplier_items' |
| `name` | [`tabItem Customer Detail`](#tabitem-customer-detail) | matches parent, parentfield = 'customer_items' |
| `name` | [`tabItem Tax`](#tabitem-tax) | matches parent, parentfield = 'taxes' |
| `name` | [`tabCompany Restriction`](#tabcompany-restriction) | matches parent, parentfield = 'allowed_companies' |

## tabItem Group

Item groups

> `name` is taken from the `item_group_name` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `item_group_name` | varchar | 140 | Item Group Name |
| `parent_item_group` | varchar | 140 | Parent Item Group |
| `is_group` | tinyint |  | Is Group |
| `image` | text |  | Image |
| `lft` | int |  | Left value in the tree |
| `rgt` | int |  | Right value in the tree |
| `old_parent` | varchar | 140 | Previous parent (system) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent_item_group` | [`tabItem Group`](#tabitem-group) | matches name |
| `old_parent` | [`tabItem Group`](#tabitem-group) | matches name |
| `name` | [`tabItem Default`](#tabitem-default) | matches parent, parentfield = 'item_group_defaults' |
| `name` | [`tabItem Tax`](#tabitem-tax) | matches parent, parentfield = 'taxes' |

## tabItem Default

Company defaults of an item (warehouse, accounts)

> Child table; it is linked to its parent document by the `parent` field.

> Fields not in version 15: `default_cogs_account`, `purchase_expense_account`, `purchase_expense_contra_account`, `expenses_added_to_stock_account`, `expenses_added_to_stock_contra_account`, `purchase_price_variance_account`, `manufacturing_variance_account`, `default_inventory_account`, `inventory_account_currency`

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
| `default_warehouse` | varchar | 140 | Default Warehouse |
| `default_price_list` | varchar | 140 | Default Price List |
| `buying_cost_center` | varchar | 140 | Default Buying Cost Center |
| `default_supplier` | varchar | 140 | Default Supplier |
| `expense_account` | varchar | 140 | Default Expense Account |
| `selling_cost_center` | varchar | 140 | Default Selling Cost Center |
| `income_account` | varchar | 140 | Default Income Account |
| `default_discount_account` | varchar | 140 | Default Discount Account |
| `default_provisional_account` | varchar | 140 | Default Provisional Account (Service) |
| `deferred_expense_account` | varchar | 140 | Deferred Expense Account |
| `deferred_revenue_account` | varchar | 140 | Deferred Revenue Account |
| `default_cogs_account` | varchar | 140 | Default COGS Account |
| `purchase_expense_account` | varchar | 140 | Purchase Expense Account |
| `purchase_expense_contra_account` | varchar | 140 | Purchase Expense Contra Account |
| `expenses_added_to_stock_account` | varchar | 140 | Expenses Added To Stock Account |
| `expenses_added_to_stock_contra_account` | varchar | 140 | Expenses Added To Stock Contra Account |
| `purchase_price_variance_account` | varchar | 140 | Purchase Price Variance Account |
| `manufacturing_variance_account` | varchar | 140 | Manufacturing Variance Account |
| `default_inventory_account` | varchar | 140 | Default Inventory Account |
| `inventory_account_currency` | varchar | 140 | Inventory Account Currency |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabBrand`](#tabbrand) | matches name, parenttype = 'Brand' |
| `parent` | [`tabItem Group`](#tabitem-group) | matches name, parenttype = 'Item Group' |
| `parent` | [`tabItem`](#tabitem) | matches name, parenttype = 'Item' |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `default_warehouse` | [`tabWarehouse`](#tabwarehouse) | matches name |
| `default_price_list` | [`tabPrice List`](05-fiyat-iskonto.md#tabprice-list) | matches name |
| `buying_cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `default_supplier` | [`tabSupplier`](08-satinalma.md#tabsupplier) | matches name |
| `expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `selling_cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `income_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `default_discount_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `default_provisional_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `deferred_expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `deferred_revenue_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `default_cogs_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `purchase_expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `purchase_expense_contra_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `expenses_added_to_stock_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `expenses_added_to_stock_contra_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `purchase_price_variance_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `manufacturing_variance_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `default_inventory_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `inventory_account_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |

## tabItem Barcode

Item barcodes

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
| `barcode_type` | varchar | 140 | Barcode Type |
| `uom` | varchar | 140 | UOM |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabItem`](#tabitem) | matches name, parenttype = 'Item' |
| `uom` | [`tabUOM`](#tabuom) | matches name |

## tabItem Supplier

Suppliers of an item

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
| `supplier_part_no` | varchar | 140 | Supplier Part Number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabItem`](#tabitem) | matches name, parenttype = 'Item' |
| `supplier` | [`tabSupplier`](08-satinalma.md#tabsupplier) | matches name |

## tabItem Customer Detail

Item codes used by customers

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
| `customer_name` | varchar | 140 | Customer Name |
| `customer_group` | varchar | 140 | Customer Group |
| `ref_code` | varchar | 140 | Ref Code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabItem`](#tabitem) | matches name, parenttype = 'Item' |
| `customer_name` | [`tabCustomer`](06-satis.md#tabcustomer) | matches name |
| `customer_group` | [`tabCustomer Group`](06-satis.md#tabcustomer-group) | matches name |

## tabItem Manufacturer

Manufacturers and part numbers of an item

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `manufacturer` | varchar | 140 | Manufacturer |
| `manufacturer_part_no` | varchar | 140 | Manufacturer Part Number |
| `item_code` | varchar | 140 | Item Code |
| `item_name` | varchar | 140 | Item Name |
| `description` | text |  | Description |
| `is_default` | tinyint |  | Is Default |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `manufacturer` | [`tabManufacturer`](#tabmanufacturer) | matches name |
| `item_code` | [`tabItem`](#tabitem) | matches name |

## tabItem Alternative

Alternative items

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `item_code` | varchar | 140 | Item Code |
| `alternative_item_code` | varchar | 140 | Alternative Item Code |
| `two_way` | tinyint |  | Two-way |
| `item_name` | varchar | 140 | Item Name |
| `alternative_item_name` | varchar | 140 | Alternative Item Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `item_code` | [`tabItem`](#tabitem) | matches name |
| `alternative_item_code` | [`tabItem`](#tabitem) | matches name |

## tabItem Reorder

Reorder levels by warehouse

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
| `warehouse_group` | varchar | 140 | Check Availability in Warehouse |
| `warehouse` | varchar | 140 | Request for |
| `warehouse_reorder_level` | decimal | 21,9 | Re-order Level |
| `warehouse_reorder_qty` | decimal | 21,9 | Re-order Qty |
| `material_request_type` | varchar | 140 | Material Request Type (`Purchase`, `Transfer`, `Material Issue`, `Manufacture`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabItem`](#tabitem) | matches name, parenttype = 'Item' |
| `warehouse_group` | [`tabWarehouse`](#tabwarehouse) | matches name |
| `warehouse` | [`tabWarehouse`](#tabwarehouse) | matches name |

## tabItem Tax

Tax templates of an item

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
| `item_tax_template` | varchar | 140 | Item Tax Template |
| `tax_category` | varchar | 140 | Tax Category |
| `valid_from` | date |  | Valid From |
| `maximum_net_rate` | decimal | 21,9 | Maximum Net Rate |
| `minimum_net_rate` | decimal | 21,9 | Minimum Net Rate |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabItem Group`](#tabitem-group) | matches name, parenttype = 'Item Group' |
| `parent` | [`tabItem`](#tabitem) | matches name, parenttype = 'Item' |
| `item_tax_template` | [`tabItem Tax Template`](02-fatura-vergi.md#tabitem-tax-template) | matches name |
| `tax_category` | [`tabTax Category`](02-fatura-vergi.md#tabtax-category) | matches name |

## tabItem Attribute

Variant attributes (colour, size)

> `name` is taken from the `attribute_name` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `attribute_name` | varchar | 140 | Attribute Name |
| `numeric_values` | tinyint |  | Numeric Values |
| `from_range` | decimal | 21,9 | From Range |
| `increment` | decimal | 21,9 | Increment |
| `to_range` | decimal | 21,9 | To Range |
| `disabled` | tinyint |  | Disabled |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `name` | [`tabItem Attribute Value`](#tabitem-attribute-value) | matches parent, parentfield = 'item_attribute_values' |

## tabItem Attribute Value

Values of a variant attribute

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
| `attribute_value` | varchar | 140 | Attribute Value |
| `abbr` | varchar | 140 | Abbreviation |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabItem Attribute`](#tabitem-attribute) | matches name, parenttype = 'Item Attribute' |

## tabItem Variant

Lines for creating several variants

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
| `item_attribute` | varchar | 140 | Item Attribute |
| `item_attribute_value` | varchar | 140 | Item Attribute Value |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `item_attribute` | [`tabItem Attribute`](#tabitem-attribute) | matches name |

## tabItem Variant Attribute

Attribute values of a variant item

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
| `variant_of` | varchar | 140 | Variant Of |
| `attribute` | varchar | 140 | Attribute |
| `attribute_value` | varchar | 140 | Attribute Value |
| `numeric_values` | tinyint |  | Numeric Values |
| `from_range` | decimal | 21,9 | From Range |
| `increment` | decimal | 21,9 | Increment |
| `to_range` | decimal | 21,9 | To Range |
| `disabled` | tinyint |  | Disabled |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabItem`](#tabitem) | matches name, parenttype = 'Item' |
| `variant_of` | [`tabItem`](#tabitem) | matches name |
| `attribute` | [`tabItem Attribute`](#tabitem-attribute) | matches name |

## tabVariant Field

Fields copied from the template to variants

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
| `field_name` | varchar | 140 | Field Name |

## tabItem Website Specification

Item specifications shown on the website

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
| `label` | varchar | 140 | Label |
| `description` | longtext |  | Description |

## tabItem Lead Time

Lead times of an item

> `name` is taken from the `item_code` field.

> Not in version 15, new in version 16.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `item_code` | varchar | 140 | Item Code |
| `item_name` | varchar | 140 | Item Name |
| `buffer_time` | int |  | Buffer Time |
| `no_of_shift` | int |  | No of Shift |
| `manufacturing_time_in_mins` | int |  | Manufacturing Time |
| `total_workstation_time` | int |  | Total Workstation Time (In Hours) |
| `daily_yield` | decimal | 21,9 | Daily Yield (%) |
| `capacity_per_day` | int |  | Capacity |
| `no_of_units_produced` | int |  | No of Units Produced |
| `purchase_time` | int |  | Purchase Time |
| `shift_time_in_hours` | int |  | Shift Time (In Hours) |
| `no_of_workstations` | int |  | No of Workstations |
| `stock_uom` | varchar | 140 | Stock UOM |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `item_code` | [`tabItem`](#tabitem) | matches name |
| `stock_uom` | [`tabUOM`](#tabuom) | matches name |

## tabItem Standard Cost

Standard costs of an item

> `name` comes from a naming series, for example `ISC-.YYYY.-`

> Not in version 15, new in version 16.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `naming_series` | varchar | 140 | Series |
| `item_code` | varchar | 140 | Item |
| `company` | varchar | 140 | Company |
| `standard_rate` | decimal | 21,9 | Standard Valuation Rate |
| `effective_date` | date |  | Effective Date |
| `revaluation_entry` | varchar | 140 | Revaluation Entry |
| `amended_from` | varchar | 140 | Amended From |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `item_code` | [`tabItem`](#tabitem) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `revaluation_entry` | [`tabStock Reconciliation`](10-stok-hareket.md#tabstock-reconciliation) | matches name |
| `amended_from` | [`tabItem Standard Cost`](#tabitem-standard-cost) | matches name |

## tabItem Quality Inspection Parameter

Measurement parameters in a quality template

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
| `specification` | varchar | 140 | Parameter |
| `value` | varchar | 140 | Acceptance Criteria Value |
| `acceptance_formula` | longtext |  | Acceptance Criteria Formula |
| `formula_based_criteria` | tinyint |  | Formula Based Criteria |
| `min_value` | decimal | 21,9 | Minimum Value |
| `max_value` | decimal | 21,9 | Maximum Value |
| `numeric` | tinyint |  | Numeric |
| `parameter_group` | varchar | 140 | Parameter Group |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabQuality Inspection Template`](11-kalite.md#tabquality-inspection-template) | matches name, parenttype = 'Quality Inspection Template' |
| `specification` | [`tabQuality Inspection Parameter`](11-kalite.md#tabquality-inspection-parameter) | matches name |
| `parameter_group` | [`tabQuality Inspection Parameter Group`](11-kalite.md#tabquality-inspection-parameter-group) | matches name |

## tabCompany Restriction

Companies a record is restricted to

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

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabSupplier`](08-satinalma.md#tabsupplier) | matches name, parenttype = 'Supplier' |
| `parent` | [`tabCustomer`](06-satis.md#tabcustomer) | matches name, parenttype = 'Customer' |
| `parent` | [`tabItem`](#tabitem) | matches name, parenttype = 'Item' |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |

## tabBrand

Brands

> `name` is taken from the `brand` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `brand` | varchar | 140 | Brand Name |
| `description` | text |  | Description |
| `image` | text |  | Image |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `name` | [`tabItem Default`](#tabitem-default) | matches parent, parentfield = 'brand_defaults' |

## tabManufacturer

Manufacturers

> `name` is taken from the `short_name` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `short_name` | varchar | 140 | Short Name |
| `full_name` | varchar | 140 | Full Name |
| `website` | varchar | 140 | Website |
| `country` | varchar | 140 | Country |
| `logo` | text |  | Logo |
| `notes` | text |  | Notes |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `country` | [`tabCountry`](18-adres-iletisim.md#tabcountry) | matches name |

## tabCustoms Tariff Number

Customs tariff numbers

> `name` is taken from the `tariff_number` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `tariff_number` | varchar | 140 | Tariff Number |
| `description` | varchar | 140 | Description |

## tabUOM

Units of measure

> `name` is taken from the `uom_name` field.

> Fields not in version 15: `symbol`, `common_code`, `description`, `category`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `uom_name` | varchar | 140 | UOM Name |
| `must_be_whole_number` | tinyint |  | Must be Whole Number |
| `enabled` | tinyint |  | Enabled |
| `symbol` | varchar | 140 | Symbol |
| `common_code` | varchar | 3 | Common Code |
| `description` | text |  | Description |
| `category` | varchar | 140 | Category |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `category` | [`tabUOM Category`](#tabuom-category) | matches name |

## tabUOM Category

Unit of measure categories

> `name` is taken from the `category_name` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `category_name` | varchar | 140 | Category Name |

## tabUOM Conversion Factor

General unit conversion factors

> `name` comes from a naming series, for example `MAT-UOM-CNV-.#####`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `category` | varchar | 140 | Category |
| `from_uom` | varchar | 140 | From |
| `to_uom` | varchar | 140 | To |
| `value` | decimal | 21,9 | Value |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `category` | [`tabUOM Category`](#tabuom-category) | matches name |
| `from_uom` | [`tabUOM`](#tabuom) | matches name |
| `to_uom` | [`tabUOM`](#tabuom) | matches name |

## tabUOM Conversion Detail

Unit conversion factors of an item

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
| `uom` | varchar | 140 | UOM |
| `conversion_factor` | decimal | 21,9 | Conversion Factor |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabItem`](#tabitem) | matches name, parenttype = 'Item' |
| `uom` | [`tabUOM`](#tabuom) | matches name |

## tabWarehouse

Warehouses

> Fields not in version 15: `customer`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `warehouse_name` | varchar | 140 | Warehouse Name |
| `is_group` | tinyint |  | Is Group Warehouse |
| `company` | varchar | 140 | Company |
| `disabled` | tinyint |  | Disabled |
| `account` | varchar | 140 | Account |
| `email_id` | varchar | 140 | Email Address |
| `phone_no` | varchar | 140 | Phone No |
| `mobile_no` | varchar | 140 | Mobile No |
| `address_line_1` | varchar | 140 | Address Line 1 |
| `address_line_2` | varchar | 140 | Address Line 2 |
| `city` | varchar | 140 | City |
| `state` | varchar | 140 | State/Province |
| `pin` | varchar | 140 | PIN |
| `parent_warehouse` | varchar | 140 | Parent Warehouse |
| `lft` | int |  | Left value in the tree |
| `rgt` | int |  | Right value in the tree |
| `old_parent` | varchar | 140 | Previous parent |
| `warehouse_type` | varchar | 140 | Warehouse Type |
| `default_in_transit_warehouse` | varchar | 140 | Default In-Transit Warehouse |
| `is_rejected_warehouse` | tinyint |  | Is Rejected Warehouse |
| `customer` | varchar | 140 | Customer |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `parent_warehouse` | [`tabWarehouse`](#tabwarehouse) | matches name |
| `old_parent` | [`tabWarehouse`](#tabwarehouse) | matches name |
| `warehouse_type` | [`tabWarehouse Type`](#tabwarehouse-type) | matches name |
| `default_in_transit_warehouse` | [`tabWarehouse`](#tabwarehouse) | matches name |
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | matches name |

## tabWarehouse Type

Warehouse types

> The user types the `name` value.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `description` | text |  | Description |

## tabInventory Dimension

Dimensions added to stock movements

> `name` is taken from the `dimension_name` field.

> Fields not in version 15: `mandatory_depends_on_backend`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `reference_document` | varchar | 140 | Reference Document |
| `dimension_name` | varchar | 140 | Dimension Name |
| `document_type` | varchar | 140 | Apply to Document |
| `istable` | tinyint |  | Is Child Table |
| `condition` | longtext |  | Conditional Rule |
| `apply_to_all_doctypes` | tinyint |  | Apply to All Inventory Documents |
| `target_fieldname` | varchar | 140 | Target Fieldname (Stock Ledger Entry) |
| `source_fieldname` | varchar | 140 | Source Fieldname |
| `type_of_transaction` | varchar | 140 | Type of Transaction (`Inward`, `Outward`, `Both`) |
| `fetch_from_parent` | varchar | 140 | Fetch Value From |
| `reqd` | tinyint |  | Mandatory |
| `mandatory_depends_on_backend` | text |  | Mandatory Depends On (Backend) |
| `validate_negative_stock` | tinyint |  | Validate Negative Stock |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `reference_document` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |
| `document_type` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |
