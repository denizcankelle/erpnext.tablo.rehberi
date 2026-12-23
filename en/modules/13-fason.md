# Subcontracting

[← Home](../README.md) · [Türkçe](../../moduller/13-fason.md) · 13 tables

| Table | Description |
|---|---|
| [`tabSubcontracting BOM`](#tabsubcontracting-bom) | Mapping of finished goods to service items |
| [`tabSubcontracting Order`](#tabsubcontracting-order) | Order given to a subcontractor |
| [`tabSubcontracting Order Item`](#tabsubcontracting-order-item) | Finished goods in a subcontracting order |
| [`tabSubcontracting Order Service Item`](#tabsubcontracting-order-service-item) | Service items in a subcontracting order |
| [`tabSubcontracting Order Supplied Item`](#tabsubcontracting-order-supplied-item) | Materials to be supplied to the subcontractor |
| [`tabSubcontracting Receipt`](#tabsubcontracting-receipt) | Receipt from a subcontractor |
| [`tabSubcontracting Receipt Item`](#tabsubcontracting-receipt-item) | Finished goods received from a subcontractor |
| [`tabSubcontracting Receipt Supplied Item`](#tabsubcontracting-receipt-supplied-item) | Materials consumed in a subcontracting receipt |
| [`tabSubcontracting Inward Order`](#tabsubcontracting-inward-order) | Order for subcontracting work done for a customer |
| [`tabSubcontracting Inward Order Item`](#tabsubcontracting-inward-order-item) | Finished goods to produce for the customer |
| [`tabSubcontracting Inward Order Received Item`](#tabsubcontracting-inward-order-received-item) | Materials received from the customer |
| [`tabSubcontracting Inward Order Secondary Item`](#tabsubcontracting-inward-order-secondary-item) | By-products and scrap of the customer job |
| [`tabSubcontracting Inward Order Service Item`](#tabsubcontracting-inward-order-service-item) | Service items of the customer job |

## tabSubcontracting BOM

Mapping of finished goods to service items

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `is_active` | tinyint |  | Is Active |
| `finished_good` | varchar | 140 | Finished Good |
| `finished_good_qty` | decimal | 21,9 | Finished Good Qty |
| `finished_good_bom` | varchar | 140 | Finished Good BOM |
| `service_item` | varchar | 140 | Service Item |
| `service_item_qty` | decimal | 21,9 | Service Item Qty |
| `service_item_uom` | varchar | 140 | Service Item UOM |
| `conversion_factor` | decimal | 21,9 | Conversion Factor |
| `finished_good_uom` | varchar | 140 | Finished Good UOM |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `finished_good` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `finished_good_bom` | [`tabBOM`](12-uretim.md#tabbom) | matches name |
| `service_item` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `service_item_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `finished_good_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |

## tabSubcontracting Order

Order given to a subcontractor

> `name` comes from a naming series, for example `SC-ORD-.YYYY.-`

> Fields not in version 15: `supplier_currency`, `conversion_rate`, `reserve_stock`, `production_plan`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `title` | varchar | 140 | Title |
| `naming_series` | varchar | 140 | Series |
| `purchase_order` | varchar | 140 | Subcontracting Purchase Order |
| `supplier` | varchar | 140 | Job Worker |
| `supplier_name` | varchar | 140 | Job Worker Name |
| `supplier_warehouse` | varchar | 140 | Job Worker Warehouse |
| `company` | varchar | 140 | Company |
| `transaction_date` | date |  | Date |
| `schedule_date` | date |  | Required By |
| `amended_from` | varchar | 140 | Amended From |
| `supplier_address` | varchar | 140 | Job Worker Address |
| `address_display` | longtext |  | Job Worker Address Details |
| `contact_person` | varchar | 140 | Job Worker Contact |
| `contact_display` | text |  | Contact Name |
| `contact_mobile` | text |  | Contact Mobile No |
| `contact_email` | text |  | Contact Email |
| `shipping_address` | varchar | 140 | Company Shipping Address |
| `shipping_address_display` | longtext |  | Shipping Address Details |
| `billing_address` | varchar | 140 | Company Billing Address |
| `billing_address_display` | longtext |  | Billing Address Details |
| `set_warehouse` | varchar | 140 | Set Target Warehouse |
| `total_qty` | decimal | 21,9 | Total Quantity |
| `total` | decimal | 21,9 | Total |
| `set_reserve_warehouse` | varchar | 140 | Set Reserve Warehouse |
| `total_additional_costs` | decimal | 21,9 | Total Additional Costs |
| `status` | varchar | 140 | Status (`Draft`, `Open`, `Partially Received`, `Completed`, `Material Transferred`, `Partial Material Transferred`, `Cancelled`, `Closed`) |
| `per_received` | decimal | 21,9 | % Received |
| `select_print_heading` | varchar | 140 | Print Heading |
| `letter_head` | varchar | 140 | Letter Head |
| `distribute_additional_costs_based_on` | varchar | 140 | Distribute Additional Costs Based On (`Qty`, `Amount`) |
| `cost_center` | varchar | 140 | Cost Center |
| `project` | varchar | 140 | Project |
| `supplier_currency` | varchar | 140 | Job Worker Currency |
| `conversion_rate` | decimal | 21,9 | Exchange Rate |
| `reserve_stock` | tinyint |  | Reserve Stock |
| `production_plan` | varchar | 140 | Production Plan |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `purchase_order` | [`tabPurchase Order`](08-satinalma.md#tabpurchase-order) | matches name |
| `supplier` | [`tabSupplier`](08-satinalma.md#tabsupplier) | matches name |
| `supplier_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `amended_from` | [`tabSubcontracting Order`](#tabsubcontracting-order) | matches name |
| `supplier_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | matches name |
| `shipping_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `billing_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `set_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `set_reserve_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `letter_head` | [`tabLetter Head`](18-adres-iletisim.md#tabletter-head) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `supplier_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `name` | [`tabSubcontracting Order Item`](#tabsubcontracting-order-item) | matches parent, parentfield = 'items' |
| `name` | [`tabSubcontracting Order Service Item`](#tabsubcontracting-order-service-item) | matches parent, parentfield = 'service_items' |
| `name` | [`tabSubcontracting Order Supplied Item`](#tabsubcontracting-order-supplied-item) | matches parent, parentfield = 'supplied_items' |
| `name` | [`tabLanded Cost Taxes and Charges`](10-stok-hareket.md#tablanded-cost-taxes-and-charges) | matches parent, parentfield = 'additional_costs' |

## tabSubcontracting Order Item

Finished goods in a subcontracting order

> Child table; it is linked to its parent document by the `parent` field.

> `name` is random and has no meaning.

> Fields not in version 15: `production_plan_sub_assembly_item`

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
| `schedule_date` | date |  | Required By |
| `expected_delivery_date` | date |  | Expected Delivery Date |
| `description` | longtext |  | Description |
| `image` | text |  | Image |
| `qty` | decimal | 21,9 | Quantity |
| `stock_uom` | varchar | 140 | Stock UOM |
| `conversion_factor` | decimal | 21,9 | Conversion Factor |
| `rate` | decimal | 21,9 | Rate |
| `amount` | decimal | 21,9 | Amount |
| `warehouse` | varchar | 140 | Warehouse |
| `expense_account` | varchar | 140 | Expense Account |
| `manufacturer` | varchar | 140 | Manufacturer |
| `manufacturer_part_no` | varchar | 140 | Manufacturer Part Number |
| `bom` | varchar | 140 | BOM |
| `include_exploded_items` | tinyint |  | Include Exploded Items |
| `service_cost_per_qty` | decimal | 21,9 | Service Cost Per Qty |
| `additional_cost_per_qty` | decimal | 21,9 | Additional Cost Per Qty |
| `rm_cost_per_qty` | decimal | 21,9 | Raw Material Cost Per Qty |
| `page_break` | tinyint |  | Page Break |
| `received_qty` | decimal | 21,9 | Received Qty |
| `returned_qty` | decimal | 21,9 | Returned Qty |
| `cost_center` | varchar | 140 | Cost Center |
| `project` | varchar | 140 | Project |
| `material_request` | varchar | 140 | Material Request |
| `material_request_item` | varchar | 140 | Material Request Item |
| `purchase_order_item` | varchar | 140 | Purchase Order Item |
| `job_card` | varchar | 140 | Job Card |
| `subcontracting_conversion_factor` | decimal | 21,9 | Subcontracting Conversion Factor |
| `production_plan_sub_assembly_item` | varchar | 140 | Production Plan Sub Assembly Item |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabSubcontracting Order`](#tabsubcontracting-order) | matches name, parenttype = 'Subcontracting Order' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `manufacturer` | [`tabManufacturer`](09-stok-tanim.md#tabmanufacturer) | matches name |
| `bom` | [`tabBOM`](12-uretim.md#tabbom) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `material_request` | [`tabMaterial Request`](10-stok-hareket.md#tabmaterial-request) | matches name |
| `job_card` | [`tabJob Card`](12-uretim.md#tabjob-card) | matches name |

## tabSubcontracting Order Service Item

Service items in a subcontracting order

> Child table; it is linked to its parent document by the `parent` field.

> `name` is random and has no meaning.

> Fields not in version 15: `base_rate`, `base_amount`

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
| `rate` | decimal | 21,9 | Rate |
| `amount` | decimal | 21,9 | Amount |
| `base_rate` | decimal | 21,9 | Rate (Company Currency) |
| `base_amount` | decimal | 21,9 | Amount (Company Currency) |
| `fg_item` | varchar | 140 | Finished Good Item |
| `fg_item_qty` | decimal | 21,9 | Finished Good Item Quantity |
| `purchase_order_item` | varchar | 140 | Purchase Order Item |
| `material_request` | varchar | 140 | Material Request |
| `material_request_item` | varchar | 140 | Material Request Item |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabSubcontracting Order`](#tabsubcontracting-order) | matches name, parenttype = 'Subcontracting Order' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `fg_item` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `material_request` | [`tabMaterial Request`](10-stok-hareket.md#tabmaterial-request) | matches name |

## tabSubcontracting Order Supplied Item

Materials to be supplied to the subcontractor

> Child table; it is linked to its parent document by the `parent` field.

> Fields not in version 15: `stock_reserved_qty`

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
| `stock_uom` | varchar | 140 | Stock UOM |
| `conversion_factor` | decimal | 21,9 | Conversion Factor |
| `reserve_warehouse` | varchar | 140 | Reserve Warehouse |
| `bom_detail_no` | varchar | 140 | BOM Detail No |
| `reference_name` | varchar | 140 | Reference Name |
| `rate` | decimal | 21,9 | Rate |
| `amount` | decimal | 21,9 | Amount |
| `required_qty` | decimal | 21,9 | Required Qty |
| `supplied_qty` | decimal | 21,9 | Supplied Qty |
| `consumed_qty` | decimal | 21,9 | Consumed Qty |
| `returned_qty` | decimal | 21,9 | Returned Qty |
| `total_supplied_qty` | decimal | 21,9 | Total Supplied Qty |
| `stock_reserved_qty` | decimal | 21,9 | Reserved Qty |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabSubcontracting Order`](#tabsubcontracting-order) | matches name, parenttype = 'Subcontracting Order' |
| `main_item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `rm_item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `reserve_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |

## tabSubcontracting Receipt

Receipt from a subcontractor

> `name` comes from a naming series, for example `MAT-SCR-.YYYY.-`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `title` | varchar | 140 | Title |
| `naming_series` | varchar | 140 | Series |
| `supplier` | varchar | 140 | Job Worker |
| `supplier_name` | varchar | 140 | Job Worker Name |
| `posting_date` | date |  | Date |
| `posting_time` | time | 6 | Posting Time |
| `company` | varchar | 140 | Company |
| `supplier_address` | varchar | 140 | Select Job Worker Address |
| `contact_person` | varchar | 140 | Contact Person |
| `address_display` | longtext |  | Address |
| `contact_display` | text |  | Contact |
| `contact_mobile` | text |  | Mobile No |
| `contact_email` | text |  | Contact Email |
| `shipping_address` | varchar | 140 | Select Shipping Address |
| `shipping_address_display` | longtext |  | Shipping Address |
| `set_warehouse` | varchar | 140 | Accepted Warehouse |
| `rejected_warehouse` | varchar | 140 | Rejected Warehouse |
| `supplier_warehouse` | varchar | 140 | Job Worker Warehouse |
| `total_qty` | decimal | 21,9 | Total Quantity |
| `total` | decimal | 21,9 | Total |
| `in_words` | varchar | 240 | In Words |
| `bill_no` | varchar | 140 | Bill No |
| `bill_date` | date |  | Bill Date |
| `status` | varchar | 140 | Status (`Draft`, `Completed`, `Return`, `Return Issued`, `Cancelled`, `Closed`) |
| `amended_from` | varchar | 140 | Amended From |
| `range` | varchar | 140 | Range |
| `auto_repeat` | varchar | 140 | Auto Repeat |
| `letter_head` | varchar | 140 | Letter Head |
| `select_print_heading` | varchar | 140 | Print Heading |
| `language` | varchar | 140 | Print Language |
| `instructions` | text |  | Instructions |
| `remarks` | text |  | Remarks |
| `transporter_name` | varchar | 140 | Transporter Name |
| `lr_no` | varchar | 140 | Vehicle Number |
| `lr_date` | date |  | Vehicle Date |
| `billing_address` | varchar | 140 | Select Billing Address |
| `billing_address_display` | longtext |  | Billing Address |
| `represents_company` | varchar | 140 | Represents Company |
| `is_return` | tinyint |  | Is Return |
| `return_against` | varchar | 140 | Return Against Subcontracting Receipt |
| `per_returned` | decimal | 21,9 | % Returned |
| `cost_center` | varchar | 140 | Cost Center |
| `project` | varchar | 140 | Project |
| `distribute_additional_costs_based_on` | varchar | 140 | Distribute Additional Costs Based On (`Qty`, `Amount`) |
| `total_additional_costs` | decimal | 21,9 | Total Additional Costs |
| `set_posting_time` | tinyint |  | Edit Posting Date and Time |
| `supplier_delivery_note` | varchar | 140 | Job Worker Delivery Note |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `supplier` | [`tabSupplier`](08-satinalma.md#tabsupplier) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `supplier_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | matches name |
| `shipping_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `set_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `rejected_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `supplier_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `amended_from` | [`tabSubcontracting Receipt`](#tabsubcontracting-receipt) | matches name |
| `auto_repeat` | [`tabAuto Repeat`](19-sistem.md#tabauto-repeat) | matches name |
| `letter_head` | [`tabLetter Head`](18-adres-iletisim.md#tabletter-head) | matches name |
| `billing_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `represents_company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `return_against` | [`tabSubcontracting Receipt`](#tabsubcontracting-receipt) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `name` | [`tabSubcontracting Receipt Item`](#tabsubcontracting-receipt-item) | matches parent, parentfield = 'items' |
| `name` | [`tabSubcontracting Receipt Supplied Item`](#tabsubcontracting-receipt-supplied-item) | matches parent, parentfield = 'supplied_items' |
| `name` | [`tabLanded Cost Taxes and Charges`](10-stok-hareket.md#tablanded-cost-taxes-and-charges) | matches parent, parentfield = 'additional_costs' |

## tabSubcontracting Receipt Item

Finished goods received from a subcontractor

> Child table; it is linked to its parent document by the `parent` field.

> `name` is random and has no meaning.

> Fields not in version 15: `job_card`, `landed_cost_voucher_amount`, `secondary_item_type`, `secondary_items_cost_per_qty`, `valuation_type`, `bom_secondary_item`, `process_loss_qty`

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
| `image` | text |  | Image |
| `received_qty` | decimal | 21,9 | Qty (As per BOM) |
| `qty` | decimal | 21,9 | Accepted Qty |
| `rejected_qty` | decimal | 21,9 | Rejected Qty |
| `stock_uom` | varchar | 140 | Stock UOM |
| `conversion_factor` | decimal | 21,9 | Conversion Factor |
| `rate` | decimal | 21,9 | Rate |
| `amount` | decimal | 21,9 | Amount |
| `rm_cost_per_qty` | decimal | 21,9 | Raw Material Cost Per Qty |
| `service_cost_per_qty` | decimal | 21,9 | Service Cost Per Qty |
| `additional_cost_per_qty` | decimal | 21,9 | Additional Cost Per Qty |
| `warehouse` | varchar | 140 | Accepted Warehouse |
| `rejected_warehouse` | varchar | 140 | Rejected Warehouse |
| `return_qty_from_rejected_warehouse` | tinyint |  | Return Qty from Rejected Warehouse |
| `quality_inspection` | varchar | 140 | Quality Inspection |
| `subcontracting_order` | varchar | 140 | Subcontracting Order |
| `schedule_date` | date |  | Required By |
| `serial_no` | text |  | Serial No |
| `batch_no` | varchar | 140 | Batch No |
| `rejected_serial_no` | text |  | Rejected Serial No |
| `subcontracting_order_item` | varchar | 140 | Subcontracting Order Item |
| `bom` | varchar | 140 | BOM |
| `brand` | varchar | 140 | Brand |
| `rm_supp_cost` | decimal | 21,9 | Raw Materials Supplied Cost |
| `expense_account` | varchar | 140 | Expense Account |
| `manufacturer` | varchar | 140 | Manufacturer |
| `manufacturer_part_no` | varchar | 140 | Manufacturer Part Number |
| `subcontracting_receipt_item` | varchar | 140 | Subcontracting Receipt Item |
| `project` | varchar | 140 | Project |
| `cost_center` | varchar | 140 | Cost Center |
| `page_break` | tinyint |  | Page Break |
| `returned_qty` | decimal | 21,9 | Returned Qty |
| `serial_and_batch_bundle` | varchar | 140 | Serial and Batch Bundle |
| `rejected_serial_and_batch_bundle` | varchar | 140 | Rejected Serial and Batch Bundle |
| `reference_name` | varchar | 140 | Reference Name |
| `purchase_order_item` | varchar | 140 | Purchase Order Item |
| `purchase_order` | varchar | 140 | Purchase Order |
| `include_exploded_items` | tinyint |  | Include Exploded Items |
| `use_serial_batch_fields` | tinyint |  | Use Serial No / Batch Fields |
| `job_card` | varchar | 140 | Job Card |
| `landed_cost_voucher_amount` | decimal | 21,9 | Landed Cost Voucher Amount |
| `service_expense_account` | varchar | 140 | Service Expense Account |
| `secondary_item_type` | varchar | 140 | Type (`Co-Product`, `By-Product`, `Scrap`, `Additional Finished Good`) |
| `secondary_items_cost_per_qty` | decimal | 21,9 | Secondary Items Cost Per Qty |
| `valuation_type` | varchar | 140 | Valuation Type (`Valuation Rate`, `% of Component Cost`, `Manual`) |
| `bom_secondary_item` | varchar | 140 | BOM Secondary Item |
| `process_loss_qty` | decimal | 21,9 | Process Loss Qty |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabSubcontracting Receipt`](#tabsubcontracting-receipt) | matches name, parenttype = 'Subcontracting Receipt' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `rejected_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `quality_inspection` | [`tabQuality Inspection`](11-kalite.md#tabquality-inspection) | matches name |
| `subcontracting_order` | [`tabSubcontracting Order`](#tabsubcontracting-order) | matches name |
| `batch_no` | [`tabBatch`](10-stok-hareket.md#tabbatch) | matches name |
| `bom` | [`tabBOM`](12-uretim.md#tabbom) | matches name |
| `brand` | [`tabBrand`](09-stok-tanim.md#tabbrand) | matches name |
| `expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `manufacturer` | [`tabManufacturer`](09-stok-tanim.md#tabmanufacturer) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `serial_and_batch_bundle` | [`tabSerial and Batch Bundle`](10-stok-hareket.md#tabserial-and-batch-bundle) | matches name |
| `rejected_serial_and_batch_bundle` | [`tabSerial and Batch Bundle`](10-stok-hareket.md#tabserial-and-batch-bundle) | matches name |
| `purchase_order` | [`tabPurchase Order`](08-satinalma.md#tabpurchase-order) | matches name |
| `job_card` | [`tabJob Card`](12-uretim.md#tabjob-card) | matches name |
| `service_expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |

## tabSubcontracting Receipt Supplied Item

Materials consumed in a subcontracting receipt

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
| `required_qty` | decimal | 21,9 | Required Qty |
| `consumed_qty` | decimal | 21,9 | Consumed Qty |
| `stock_uom` | varchar | 140 | Stock UOM |
| `rate` | decimal | 21,9 | Rate |
| `amount` | decimal | 21,9 | Amount |
| `conversion_factor` | decimal | 21,9 | Conversion Factor |
| `current_stock` | decimal | 21,9 | Current Stock |
| `reference_name` | varchar | 140 | Reference Name |
| `bom_detail_no` | varchar | 140 | BOM Detail No |
| `item_name` | varchar | 140 | Item Name |
| `subcontracting_order` | varchar | 140 | Subcontracting Order |
| `available_qty_for_consumption` | decimal | 21,9 | Available Qty For Consumption |
| `serial_and_batch_bundle` | varchar | 140 | Serial / Batch Bundle |
| `use_serial_batch_fields` | tinyint |  | Use Serial No / Batch Fields |
| `expense_account` | varchar | 140 | Expense Account |
| `cost_center` | varchar | 140 | Cost Center |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabSubcontracting Receipt`](#tabsubcontracting-receipt) | matches name, parenttype = 'Subcontracting Receipt' |
| `main_item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `rm_item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `batch_no` | [`tabBatch`](10-stok-hareket.md#tabbatch) | matches name |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `subcontracting_order` | [`tabSubcontracting Order`](#tabsubcontracting-order) | matches name |
| `serial_and_batch_bundle` | [`tabSerial and Batch Bundle`](10-stok-hareket.md#tabserial-and-batch-bundle) | matches name |
| `expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |

## tabSubcontracting Inward Order

Order for subcontracting work done for a customer

> `name` comes from a naming series, for example `SCI-ORD-.YYYY.-`

> Not in version 15, new in version 16.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `title` | varchar | 140 | Title |
| `naming_series` | varchar | 140 | Series |
| `sales_order` | varchar | 140 | Subcontracting Sales Order |
| `customer` | varchar | 140 | Customer |
| `customer_name` | varchar | 140 | Customer Name |
| `company` | varchar | 140 | Company |
| `transaction_date` | date |  | Date |
| `amended_from` | varchar | 140 | Amended From |
| `status` | varchar | 140 | Status (`Draft`, `Open`, `Ongoing`, `Produced`, `Delivered`, `Returned`, `Cancelled`, `Closed`) |
| `per_delivered` | decimal | 21,9 | % Delivered |
| `per_produced` | decimal | 21,9 | % Produced |
| `per_process_loss` | decimal | 21,9 | % Process Loss |
| `set_delivery_warehouse` | varchar | 140 | Set Delivery Warehouse |
| `customer_warehouse` | varchar | 140 | Customer Warehouse |
| `per_returned` | decimal | 21,9 | % Returned |
| `per_raw_material_returned` | decimal | 21,9 | % Raw Material Returned |
| `per_raw_material_received` | decimal | 21,9 | % Raw Material Received |
| `currency` | varchar | 140 | Customer Currency |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `sales_order` | [`tabSales Order`](06-satis.md#tabsales-order) | matches name |
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `amended_from` | [`tabSubcontracting Inward Order`](#tabsubcontracting-inward-order) | matches name |
| `set_delivery_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `customer_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `name` | [`tabSubcontracting Inward Order Item`](#tabsubcontracting-inward-order-item) | matches parent, parentfield = 'items' |
| `name` | [`tabSubcontracting Inward Order Service Item`](#tabsubcontracting-inward-order-service-item) | matches parent, parentfield = 'service_items' |
| `name` | [`tabSubcontracting Inward Order Received Item`](#tabsubcontracting-inward-order-received-item) | matches parent, parentfield = 'received_items' |
| `name` | [`tabSubcontracting Inward Order Secondary Item`](#tabsubcontracting-inward-order-secondary-item) | matches parent, parentfield = 'secondary_items' |

## tabSubcontracting Inward Order Item

Finished goods to produce for the customer

> Child table; it is linked to its parent document by the `parent` field.

> `name` is random and has no meaning.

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
| `qty` | decimal | 21,9 | Quantity |
| `stock_uom` | varchar | 140 | Stock UOM |
| `conversion_factor` | decimal | 21,9 | Conversion Factor |
| `bom` | varchar | 140 | BOM |
| `include_exploded_items` | tinyint |  | Include Exploded Items |
| `delivered_qty` | decimal | 21,9 | Delivered Qty |
| `returned_qty` | decimal | 21,9 | Returned Qty |
| `sales_order_item` | varchar | 140 | Sales Order Item |
| `subcontracting_conversion_factor` | decimal | 21,9 | Subcontracting Conversion Factor |
| `produced_qty` | decimal | 21,9 | Produced Qty |
| `process_loss_qty` | decimal | 21,9 | Process Loss Qty |
| `delivery_warehouse` | varchar | 140 | Delivery Warehouse |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabSubcontracting Inward Order`](#tabsubcontracting-inward-order) | matches name, parenttype = 'Subcontracting Inward Order' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `bom` | [`tabBOM`](12-uretim.md#tabbom) | matches name |
| `delivery_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |

## tabSubcontracting Inward Order Received Item

Materials received from the customer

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
| `main_item_code` | varchar | 140 | Item Code |
| `rm_item_code` | varchar | 140 | Raw Material Item Code |
| `stock_uom` | varchar | 140 | Stock UOM |
| `bom_detail_no` | varchar | 140 | BOM Detail No |
| `reference_name` | varchar | 140 | Reference Name |
| `required_qty` | decimal | 21,9 | Required Qty |
| `received_qty` | decimal | 21,9 | Received Qty |
| `consumed_qty` | decimal | 21,9 | Consumed Qty |
| `returned_qty` | decimal | 21,9 | Returned Qty |
| `work_order_qty` | decimal | 21,9 | Work Order Qty |
| `is_customer_provided_item` | tinyint |  | Is Customer Provided Item |
| `warehouse` | varchar | 140 | Warehouse |
| `billed_qty` | decimal | 21,9 | Billed Qty |
| `is_additional_item` | tinyint |  | Is Additional Item |
| `rate` | decimal | 21,9 | Rate |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabSubcontracting Inward Order`](#tabsubcontracting-inward-order) | matches name, parenttype = 'Subcontracting Inward Order' |
| `main_item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `rm_item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |

## tabSubcontracting Inward Order Secondary Item

By-products and scrap of the customer job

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
| `stock_uom` | varchar | 140 | Stock UOM |
| `reference_name` | varchar | 140 | Reference Name |
| `produced_qty` | decimal | 21,9 | Produced Qty |
| `delivered_qty` | decimal | 21,9 | Delivered Qty |
| `fg_item_code` | varchar | 140 | Finished Good Item Code |
| `warehouse` | varchar | 140 | Warehouse |
| `secondary_item_type` | varchar | 140 | Type (`Co-Product`, `By-Product`, `Scrap`, `Additional Finished Good`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabSubcontracting Inward Order`](#tabsubcontracting-inward-order) | matches name, parenttype = 'Subcontracting Inward Order' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `fg_item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |

## tabSubcontracting Inward Order Service Item

Service items of the customer job

> Child table; it is linked to its parent document by the `parent` field.

> `name` is random and has no meaning.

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
| `qty` | decimal | 21,9 | Quantity |
| `rate` | decimal | 21,9 | Rate |
| `amount` | decimal | 21,9 | Amount |
| `fg_item` | varchar | 140 | Finished Good Item |
| `fg_item_qty` | decimal | 21,9 | Finished Good Item Quantity |
| `sales_order_item` | varchar | 140 | Sales Order Item |
| `uom` | varchar | 140 | UOM |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabSubcontracting Inward Order`](#tabsubcontracting-inward-order) | matches name, parenttype = 'Subcontracting Inward Order' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `fg_item` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
