# Manufacturing

[← Home](../README.md) · [Türkçe](../../moduller/12-uretim.md) · 45 tables

| Table | Description |
|---|---|
| [`tabBOM`](#tabbom) | Bill of materials |
| [`tabBOM Item`](#tabbom-item) | Materials of a BOM |
| [`tabBOM Operation`](#tabbom-operation) | Operations of a BOM |
| [`tabBOM Explosion Item`](#tabbom-explosion-item) | Exploded raw material list of a BOM |
| [`tabBOM Secondary Item`](#tabbom-secondary-item) | By-products, co-products and scrap of a BOM |
| [`tabBOM Website Item`](#tabbom-website-item) | BOM materials shown on the website |
| [`tabBOM Website Operation`](#tabbom-website-operation) | BOM operations shown on the website |
| [`tabBOM Creator`](#tabbom-creator) | Multi-level BOM creator |
| [`tabBOM Creator Item`](#tabbom-creator-item) | Item lines in a BOM creator |
| [`tabBOM Creator Material`](#tabbom-creator-material) | Raw material selection in a BOM creator |
| [`tabBOM Creator Operation`](#tabbom-creator-operation) | Operations in a BOM creator |
| [`tabBOM Update Log`](#tabbom-update-log) | Log of bulk BOM updates |
| [`tabBOM Update Batch`](#tabbom-update-batch) | Batches of a bulk BOM update |
| [`tabRouting`](#tabrouting) | Routings |
| [`tabOperation`](#taboperation) | Manufacturing operations |
| [`tabSub Operation`](#tabsub-operation) | Sub-operations |
| [`tabWorkstation`](#tabworkstation) | Workstations (machines) |
| [`tabWorkstation Type`](#tabworkstation-type) | Workstation types |
| [`tabWorkstation Working Hour`](#tabworkstation-working-hour) | Working hours of a workstation |
| [`tabWorkstation Cost`](#tabworkstation-cost) | Hourly cost components of a workstation |
| [`tabWorkstation Operating Component`](#tabworkstation-operating-component) | Workstation operating cost components |
| [`tabWorkstation Operating Component Account`](#tabworkstation-operating-component-account) | Expense accounts of a cost component |
| [`tabPlant Floor`](#tabplant-floor) | Plant floors |
| [`tabWork Order`](#tabwork-order) | Manufacturing work order |
| [`tabWork Order Item`](#tabwork-order-item) | Materials of a work order |
| [`tabWork Order Operation`](#tabwork-order-operation) | Operations of a work order |
| [`tabJob Card`](#tabjob-card) | Job card of an operation |
| [`tabJob Card Item`](#tabjob-card-item) | Materials of a job card |
| [`tabJob Card Operation`](#tabjob-card-operation) | Sub-operations of a job card |
| [`tabJob Card Time Log`](#tabjob-card-time-log) | Time logs of a job card |
| [`tabJob Card Scheduled Time`](#tabjob-card-scheduled-time) | Scheduled times of a job card |
| [`tabJob Card Secondary Item`](#tabjob-card-secondary-item) | By-products and scrap on a job card |
| [`tabDowntime Entry`](#tabdowntime-entry) | Machine downtime records |
| [`tabProduction Plan`](#tabproduction-plan) | Production plan |
| [`tabProduction Plan Item`](#tabproduction-plan-item) | Finished goods in a production plan |
| [`tabProduction Plan Item Reference`](#tabproduction-plan-item-reference) | Sales order link of a plan line |
| [`tabProduction Plan Sub Assembly Item`](#tabproduction-plan-sub-assembly-item) | Sub-assemblies in a production plan |
| [`tabProduction Plan Sales Order`](#tabproduction-plan-sales-order) | Sales orders in a production plan |
| [`tabProduction Plan Material Request`](#tabproduction-plan-material-request) | Material requests in a production plan |
| [`tabProduction Plan Material Request Warehouse`](#tabproduction-plan-material-request-warehouse) | Warehouses checked for material requirements |
| [`tabMaterial Request Plan Item`](#tabmaterial-request-plan-item) | Raw material requirements of a production plan |
| [`tabSales Forecast`](#tabsales-forecast) | Sales forecasts |
| [`tabSales Forecast Item`](#tabsales-forecast-item) | Item lines of a sales forecast |
| [`tabMaster Production Schedule`](#tabmaster-production-schedule) | Master production schedule |
| [`tabMaster Production Schedule Item`](#tabmaster-production-schedule-item) | Lines of a master production schedule |

## tabBOM

Bill of materials

> Fields not in version 15: `track_semi_finished_goods`, `default_source_warehouse`, `default_target_warehouse`, `is_phantom_bom`, `secondary_items_cost`, `base_secondary_items_cost`, `cost_allocation`, `cost_allocation_per`, `backflush_based_on`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `item` | varchar | 140 | Item to Manufacture |
| `item_name` | varchar | 140 | Item Name |
| `image` | text |  | Image |
| `uom` | varchar | 140 | Unit of Measure |
| `quantity` | decimal | 21,9 | Quantity (Output Qty) |
| `is_active` | tinyint |  | Is Active |
| `is_default` | tinyint |  | Is Default |
| `with_operations` | tinyint |  | With Operations |
| `inspection_required` | tinyint |  | Quality Inspection Required |
| `allow_alternative_item` | tinyint |  | Allow Alternative Item |
| `set_rate_of_sub_assembly_item_based_on_bom` | tinyint |  | Set rate of sub-assembly item based on BOM |
| `quality_inspection_template` | varchar | 140 | Quality Inspection Template |
| `company` | varchar | 140 | Company |
| `transfer_material_against` | varchar | 140 | Transfer Material Against (`Work Order`, `Job Card`) |
| `conversion_rate` | decimal | 21,9 | Conversion Rate |
| `currency` | varchar | 140 | Currency |
| `rm_cost_as_per` | varchar | 140 | Rate of Materials based on (`Valuation Rate`, `Last Purchase Rate`, `Price List`) |
| `buying_price_list` | varchar | 140 | Price List |
| `routing` | varchar | 140 | Routing |
| `operating_cost` | decimal | 21,9 | Operating cost |
| `raw_material_cost` | decimal | 21,9 | Raw Material Cost |
| `base_operating_cost` | decimal | 21,9 | Operating Cost (Company Currency) |
| `base_raw_material_cost` | decimal | 21,9 | Raw Material Cost (Company Currency) |
| `total_cost` | decimal | 21,9 | Total Cost |
| `base_total_cost` | decimal | 21,9 | Total Cost (Company Currency) |
| `project` | varchar | 140 | Project |
| `amended_from` | varchar | 140 | Amended From |
| `description` | longtext |  | Item Description |
| `show_in_website` | tinyint |  | Show In Website |
| `route` | text |  | Route |
| `website_image` | text |  | Website Image |
| `thumbnail` | varchar | 140 | Thumbnail |
| `web_long_description` | longtext |  | Website Description |
| `show_items` | tinyint |  | Show Items |
| `show_operations` | tinyint |  | Show Operations |
| `plc_conversion_rate` | decimal | 21,9 | Price List Exchange Rate |
| `price_list_currency` | varchar | 140 | Price List Currency |
| `has_variants` | tinyint |  | Has Variants |
| `process_loss_percentage` | decimal | 21,9 | % Process Loss |
| `process_loss_qty` | decimal | 21,9 | Process Loss Qty |
| `fg_based_operating_cost` | tinyint |  | Finished goods based operating cost |
| `operating_cost_per_bom_quantity` | decimal | 21,9 | Operating cost per BOM quantity |
| `bom_creator` | varchar | 140 | BOM Creator |
| `bom_creator_item` | varchar | 140 | BOM Creator Item |
| `track_semi_finished_goods` | tinyint |  | Produce Item per Operation |
| `default_source_warehouse` | varchar | 140 | Default Source Warehouse |
| `default_target_warehouse` | varchar | 140 | Default Target Warehouse |
| `is_phantom_bom` | tinyint |  | Is Phantom BOM |
| `secondary_items_cost` | decimal | 21,9 | Secondary Items Cost |
| `base_secondary_items_cost` | decimal | 21,9 | Secondary Items Cost (Company Currency) |
| `cost_allocation` | decimal | 21,9 | Cost Allocation |
| `cost_allocation_per` | decimal | 21,9 | % Cost Allocation |
| `backflush_based_on` | varchar | 140 | Based On (`BOM`, `Material Transferred for Manufacture`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `item` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `quality_inspection_template` | [`tabQuality Inspection Template`](11-kalite.md#tabquality-inspection-template) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `buying_price_list` | [`tabPrice List`](05-fiyat-iskonto.md#tabprice-list) | matches name |
| `routing` | [`tabRouting`](#tabrouting) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `amended_from` | [`tabBOM`](#tabbom) | matches name |
| `price_list_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `bom_creator` | [`tabBOM Creator`](#tabbom-creator) | matches name |
| `default_source_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `default_target_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `name` | [`tabBOM Operation`](#tabbom-operation) | matches parent, parentfield = 'operations' |
| `name` | [`tabBOM Item`](#tabbom-item) | matches parent, parentfield = 'items' |
| `name` | [`tabBOM Explosion Item`](#tabbom-explosion-item) | matches parent, parentfield = 'exploded_items' |
| `name` | [`tabBOM Secondary Item`](#tabbom-secondary-item) | matches parent, parentfield = 'secondary_items' |

## tabBOM Item

Materials of a BOM

> Child table; it is linked to its parent document by the `parent` field.

> Fields not in version 15: `operation_row_id`, `is_sub_assembly_item`, `is_phantom_item`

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
| `operation` | varchar | 140 | Item operation |
| `bom_no` | varchar | 140 | BOM No |
| `source_warehouse` | varchar | 140 | Source Warehouse |
| `description` | longtext |  | Item Description |
| `image` | text |  | Image |
| `qty` | decimal | 21,9 | Qty |
| `uom` | varchar | 140 | UOM |
| `stock_qty` | decimal | 21,9 | Stock Qty |
| `stock_uom` | varchar | 140 | Stock UOM |
| `conversion_factor` | decimal | 21,9 | Conversion Factor |
| `rate` | decimal | 21,9 | Rate |
| `base_rate` | decimal | 21,9 | Basic Rate (Company Currency) |
| `amount` | decimal | 21,9 | Amount |
| `base_amount` | decimal | 21,9 | Amount (Company Currency) |
| `qty_consumed_per_unit` | decimal | 21,9 | Qty Consumed Per Unit |
| `allow_alternative_item` | tinyint |  | Allow Alternative Item |
| `include_item_in_manufacturing` | tinyint |  | Include Item In Manufacturing |
| `original_item` | varchar | 140 | Original Item |
| `has_variants` | tinyint |  | Has Variants |
| `sourced_by_supplier` | tinyint |  | Sourced by Supplier |
| `do_not_explode` | tinyint |  | Do not explode |
| `is_stock_item` | tinyint |  | Is Stock Item |
| `operation_row_id` | int |  | Operation ID |
| `is_sub_assembly_item` | tinyint |  | Is sub assembly Item |
| `is_phantom_item` | tinyint |  | Is Phantom Item |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabBOM`](#tabbom) | matches name, parenttype = 'BOM' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `operation` | [`tabOperation`](#taboperation) | matches name |
| `bom_no` | [`tabBOM`](#tabbom) | matches name |
| `source_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `original_item` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |

## tabBOM Operation

Operations of a BOM

> Child table; it is linked to its parent document by the `parent` field.

> Fields not in version 15: `finished_good`, `bom_no`, `finished_good_qty`, `is_final_finished_good`, `wip_warehouse`, `fg_warehouse`, `source_warehouse`, `is_subcontracted`, `skip_material_transfer`, `backflush_from_wip_warehouse`, `quality_inspection_required`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `parent` | varchar | 140 | Name of the parent record |
| `parenttype` | varchar | 140 | Document type of the parent record |
| `parentfield` | varchar | 140 | Name of the child table field on the parent |
| `idx` | int |  | Line number |
| `operation` | varchar | 140 | Operation |
| `workstation` | varchar | 140 | Workstation |
| `description` | longtext |  | Description |
| `hour_rate` | decimal | 21,9 | Hour Rate |
| `time_in_mins` | decimal | 21,9 | Operation Time |
| `fixed_time` | tinyint |  | Fixed time |
| `operating_cost` | decimal | 21,9 | Operating cost |
| `base_hour_rate` | decimal | 21,9 | Base hour rate(Company Currency) |
| `base_operating_cost` | decimal | 21,9 | Operating Cost (Company Currency) |
| `image` | text |  | Image |
| `batch_size` | decimal | 21,9 | Batch Size |
| `sequence_id` | int |  | Sequence ID |
| `cost_per_unit` | decimal | 21,9 | Cost per Unit |
| `base_cost_per_unit` | decimal | 21,9 | Base Cost per Unit |
| `set_cost_based_on_bom_qty` | tinyint |  | Set operating cost based on BOM Quantity |
| `workstation_type` | varchar | 140 | Workstation Type |
| `finished_good` | varchar | 140 | Output Item |
| `bom_no` | varchar | 140 | Output Item BOM |
| `finished_good_qty` | decimal | 21,9 | Output Qty |
| `is_final_finished_good` | tinyint |  | Last Step |
| `wip_warehouse` | varchar | 140 | WIP Warehouse |
| `fg_warehouse` | varchar | 140 | Finished Goods Warehouse |
| `source_warehouse` | varchar | 140 | Source Warehouse |
| `is_subcontracted` | tinyint |  | Is Subcontracted |
| `skip_material_transfer` | tinyint |  | Skip Material Transfer |
| `backflush_from_wip_warehouse` | tinyint |  | Backflush Materials From WIP Warehouse |
| `quality_inspection_required` | tinyint |  | Quality Inspection Required |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabBOM`](#tabbom) | matches name, parenttype = 'BOM' |
| `parent` | [`tabRouting`](#tabrouting) | matches name, parenttype = 'Routing' |
| `operation` | [`tabOperation`](#taboperation) | matches name |
| `workstation` | [`tabWorkstation`](#tabworkstation) | matches name |
| `workstation_type` | [`tabWorkstation Type`](#tabworkstation-type) | matches name |
| `finished_good` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `bom_no` | [`tabBOM`](#tabbom) | matches name |
| `wip_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `fg_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `source_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |

## tabBOM Explosion Item

Exploded raw material list of a BOM

> Child table; it is linked to its parent document by the `parent` field.

> `name` is random and has no meaning.

> Fields not in version 15: `is_sub_assembly_item`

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
| `source_warehouse` | varchar | 140 | Source Warehouse |
| `operation` | varchar | 140 | Operation |
| `description` | longtext |  | Description |
| `image` | text |  | Image |
| `stock_qty` | decimal | 21,9 | Stock Qty |
| `rate` | decimal | 21,9 | Rate |
| `qty_consumed_per_unit` | decimal | 21,9 | Qty Consumed Per Unit |
| `stock_uom` | varchar | 140 | Stock UOM |
| `amount` | decimal | 21,9 | Amount |
| `include_item_in_manufacturing` | tinyint |  | Include Item In Manufacturing |
| `sourced_by_supplier` | tinyint |  | Sourced by Supplier |
| `is_sub_assembly_item` | tinyint |  | Is sub assembly Item |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabBOM`](#tabbom) | matches name, parenttype = 'BOM' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `source_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `operation` | [`tabOperation`](#taboperation) | matches name |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |

## tabBOM Secondary Item

By-products, co-products and scrap of a BOM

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
| `secondary_item_type` | varchar | 140 | Type (`Co-Product`, `By-Product`, `Scrap`, `Additional Finished Good`) |
| `item_code` | varchar | 140 | Item Code |
| `item_name` | varchar | 140 | Item Name |
| `cost` | decimal | 21,9 | Cost |
| `stock_uom` | varchar | 140 | Stock UOM |
| `uom` | varchar | 140 | UOM |
| `conversion_factor` | decimal | 21,9 | Conversion Factor |
| `image` | text |  | Image |
| `stock_qty` | decimal | 21,9 | Stock Qty |
| `qty` | decimal | 21,9 | Qty |
| `cost_allocation_per` | decimal | 21,9 | Cost Allocation % |
| `process_loss_per` | decimal | 21,9 | Process Loss % |
| `description` | longtext |  | Description |
| `base_cost` | decimal | 21,9 | Base Cost (Company Currency) |
| `valuation_type` | varchar | 140 | Valuation Type (`Valuation Rate`, `% of Component Cost`, `Manual`) |
| `process_loss_qty` | decimal | 21,9 | Process Loss Qty |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabBOM`](#tabbom) | matches name, parenttype = 'BOM' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |

## tabBOM Website Item

BOM materials shown on the website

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
| `item_name` | varchar | 140 | Item Name |
| `description` | longtext |  | Item Description |
| `qty` | decimal | 21,9 | Qty |
| `website_image` | text |  | Image |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |

## tabBOM Website Operation

BOM operations shown on the website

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
| `operation` | varchar | 140 | Operation |
| `workstation` | varchar | 140 | Workstation |
| `time_in_mins` | decimal | 21,9 | Operation Time |
| `website_image` | text |  | Image |
| `thumbnail` | varchar | 140 | Thumbnail |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `operation` | [`tabOperation`](#taboperation) | matches name |
| `workstation` | [`tabWorkstation`](#tabworkstation) | matches name |

## tabBOM Creator

Multi-level BOM creator

> `name` comes from a naming series, for example `BOM-CRE-.YYYY.-`

> Fields not in version 15: `design_name`, `design_file`, `track_semi_finished_goods`, `naming_series`, `part_number`, `is_phantom`, `routing`, `revision`, `previous_revision`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `design_name` | varchar | 140 | Design Name |
| `item_code` | varchar | 140 | Finished Good |
| `company` | varchar | 140 | Company |
| `design_file` | text |  | Design File |
| `track_semi_finished_goods` | tinyint |  | Produce Item per Operation |
| `qty` | decimal | 21,9 | Finished Good Quantity |
| `rm_cost_as_per` | varchar | 140 | Rate of Materials based on (`Valuation Rate`, `Last Purchase Rate`, `Price List`) |
| `buying_price_list` | varchar | 140 | Price List |
| `price_list_currency` | varchar | 140 | Price List Currency |
| `plc_conversion_rate` | decimal | 21,9 | Price List Exchange Rate |
| `set_rate_based_on_warehouse` | tinyint |  | Set Valuation Rate Based on Source Warehouse |
| `default_warehouse` | varchar | 140 | Default Source Warehouse |
| `currency` | varchar | 140 | Currency |
| `conversion_rate` | decimal | 21,9 | Conversion Rate |
| `raw_material_cost` | decimal | 21,9 | Total Cost |
| `naming_series` | varchar | 140 | Series |
| `item_group` | varchar | 140 | Item Group for New Items |
| `part_number` | varchar | 140 | Part Number |
| `project` | varchar | 140 | Project |
| `is_phantom` | tinyint |  | Is Phantom BOM |
| `routing` | varchar | 140 | Routing |
| `revision` | int |  | Revision |
| `previous_revision` | varchar | 140 | Previous Revision |
| `item_name` | varchar | 140 | Item Name |
| `uom` | varchar | 140 | UOM |
| `status` | varchar | 140 | Status (`Draft`, `Submitted`, `In Progress`, `Completed`, `Failed`, `Superseded`, `Cancelled`) |
| `remarks` | longtext |  | Remarks |
| `error_log` | text |  | Error Log |
| `amended_from` | varchar | 140 | Amended From |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `buying_price_list` | [`tabPrice List`](05-fiyat-iskonto.md#tabprice-list) | matches name |
| `price_list_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `default_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `routing` | [`tabRouting`](#tabrouting) | matches name |
| `previous_revision` | [`tabBOM Creator`](#tabbom-creator) | matches name |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `amended_from` | [`tabBOM Creator`](#tabbom-creator) | matches name |
| `name` | [`tabBOM Creator Item`](#tabbom-creator-item) | matches parent, parentfield = 'items' |
| `name` | [`tabBOM Creator Operation`](#tabbom-creator-operation) | matches parent, parentfield = 'operations' |
| `name` | [`tabBOM Creator Material`](#tabbom-creator-material) | matches parent, parentfield = 'materials' |

## tabBOM Creator Item

Item lines in a BOM creator

> Child table; it is linked to its parent document by the `parent` field.

> Fields not in version 15: `part_number`, `part_name`, `design_quantity`, `node_id`, `parent_node_id`, `source`, `change_type`, `exclude_from_bom`, `is_phantom_item`, `operation`, `model_file`, `placements`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `parent` | varchar | 140 | Name of the parent record |
| `parenttype` | varchar | 140 | Document type of the parent record |
| `parentfield` | varchar | 140 | Name of the child table field on the parent |
| `idx` | int |  | Line number |
| `part_number` | varchar | 140 | Part Number |
| `part_name` | varchar | 140 | Part Name |
| `qty` | decimal | 21,9 | Quantity |
| `design_quantity` | decimal | 21,9 | Design Quantity |
| `node_id` | int |  | Node |
| `parent_node_id` | int |  | Parent Node |
| `is_expandable` | tinyint |  | Is Assembly |
| `source` | varchar | 140 | Source (`CAD File`, `Manual`) |
| `change_type` | varchar | 140 | Change (`Added`, `Quantity Changed`) |
| `exclude_from_bom` | tinyint |  | Exclude from BOM |
| `description` | text |  | Description |
| `item_code` | varchar | 140 | Item Code |
| `item_name` | varchar | 140 | Item Name |
| `item_group` | varchar | 140 | Item Group |
| `is_phantom_item` | tinyint |  | Is Phantom Item |
| `sourced_by_supplier` | tinyint |  | Sourced by Supplier |
| `bom_created` | tinyint |  | BOM Created |
| `uom` | varchar | 140 | UOM |
| `stock_qty` | decimal | 21,9 | Stock Qty |
| `conversion_factor` | decimal | 21,9 | Conversion Factor |
| `stock_uom` | varchar | 140 | Stock UOM |
| `rate` | decimal | 21,9 | Rate |
| `amount` | decimal | 21,9 | Amount |
| `base_rate` | decimal | 21,9 | Rate (Company Currency) |
| `base_amount` | decimal | 21,9 | Base Amount |
| `do_not_explode` | tinyint |  | Do not explode |
| `bom_no` | varchar | 140 | BOM No |
| `operation` | varchar | 140 | Operation |
| `instruction` | text |  | Instruction |
| `model_file` | text |  | 3D Model |
| `placements` | longtext |  | Placements in Model |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabBOM Creator`](#tabbom-creator) | matches name, parenttype = 'BOM Creator' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | matches name |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `bom_no` | [`tabBOM`](#tabbom) | matches name |
| `operation` | [`tabOperation`](#taboperation) | matches name |

## tabBOM Creator Material

Raw material selection in a BOM creator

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
| `bom_node_id` | int |  | BOM Node |
| `operation_id` | int |  | Operation ID |
| `from_operation_id` | int |  | Output of Operation ID |
| `part_node_id` | int |  | Part Node |
| `item_code` | varchar | 140 | Item Code |
| `qty` | decimal | 21,9 | Quantity |
| `uom` | varchar | 140 | UOM |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabBOM Creator`](#tabbom-creator) | matches name, parenttype = 'BOM Creator' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |

## tabBOM Creator Operation

Operations in a BOM creator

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
| `operation_id` | int |  | Operation ID |
| `bom_node_id` | int |  | BOM Node |
| `operation` | varchar | 140 | Operation |
| `workstation_type` | varchar | 140 | Workstation Type |
| `time_in_mins` | decimal | 21,9 | Operation Time (Minutes) |
| `output_node_id` | int |  | Output Node |
| `output_item` | varchar | 140 | Output Item |
| `output_quantity` | decimal | 21,9 | Output Quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabBOM Creator`](#tabbom-creator) | matches name, parenttype = 'BOM Creator' |
| `operation` | [`tabOperation`](#taboperation) | matches name |
| `workstation_type` | [`tabWorkstation Type`](#tabworkstation-type) | matches name |
| `output_item` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |

## tabBOM Update Log

Log of bulk BOM updates

> `name` comes from a naming series, for example `BOM-UPDT-LOG-.#####`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `current_bom` | varchar | 140 | Current BOM |
| `new_bom` | varchar | 140 | New BOM |
| `update_type` | varchar | 140 | Update Type (`Replace BOM`, `Update Cost`) |
| `status` | varchar | 140 | Status (`Queued`, `In Progress`, `Completed`, `Failed`, `Cancelled`) |
| `amended_from` | varchar | 140 | Amended From |
| `error_log` | varchar | 140 | Error Log |
| `processed_boms` | longtext |  | Processed BOMs |
| `current_level` | int |  | Current Level |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `current_bom` | [`tabBOM`](#tabbom) | matches name |
| `new_bom` | [`tabBOM`](#tabbom) | matches name |
| `amended_from` | [`tabBOM Update Log`](#tabbom-update-log) | matches name |
| `error_log` | [`tabError Log`](19-sistem.md#taberror-log) | matches name |
| `name` | [`tabBOM Update Batch`](#tabbom-update-batch) | matches parent, parentfield = 'bom_batches' |

## tabBOM Update Batch

Batches of a bulk BOM update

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
| `level` | int |  | Level |
| `batch_no` | int |  | Batch No |
| `boms_updated` | longtext |  | BOMs Updated |
| `status` | varchar | 140 | Status (`Pending`, `Completed`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabBOM Update Log`](#tabbom-update-log) | matches name, parenttype = 'BOM Update Log' |

## tabRouting

Routings

> `name` is taken from the `routing_name` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `routing_name` | varchar | 140 | Routing Name |
| `disabled` | tinyint |  | Disabled |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `name` | [`tabBOM Operation`](#tabbom-operation) | matches parent, parentfield = 'operations' |

## tabOperation

Manufacturing operations

> The user types the `name` value.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `workstation` | varchar | 140 | Default Workstation |
| `description` | text |  | Description |
| `total_operation_time` | decimal | 21,9 | Total Operation Time |
| `batch_size` | int |  | Batch Size |
| `create_job_card_based_on_batch_size` | tinyint |  | Create Job Card based on Batch Size |
| `is_corrective_operation` | tinyint |  | Is Corrective Operation |
| `quality_inspection_template` | varchar | 140 | Quality Inspection Template |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `workstation` | [`tabWorkstation`](#tabworkstation) | matches name |
| `quality_inspection_template` | [`tabQuality Inspection Template`](11-kalite.md#tabquality-inspection-template) | matches name |
| `name` | [`tabSub Operation`](#tabsub-operation) | matches parent, parentfield = 'sub_operations' |

## tabSub Operation

Sub-operations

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
| `operation` | varchar | 140 | Operation |
| `time_in_mins` | decimal | 21,9 | Operation Time |
| `description` | text |  | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabOperation`](#taboperation) | matches name, parenttype = 'Operation' |
| `operation` | [`tabOperation`](#taboperation) | matches name |

## tabWorkstation

Workstations (machines)

> `name` is taken from the `workstation_name` field.

> Fields not in version 15: `disabled`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `workstation_name` | varchar | 140 | Workstation Name |
| `description` | text |  | Description |
| `hour_rate` | decimal | 21,9 | Net Hour Rate |
| `holiday_list` | varchar | 140 | Holiday List |
| `production_capacity` | int |  | Job Capacity |
| `workstation_type` | varchar | 140 | Workstation Type |
| `plant_floor` | varchar | 140 | Plant Floor |
| `status` | varchar | 140 | Status (`Production`, `Off`, `Idle`, `Problem`, `Maintenance`, `Setup`) |
| `on_status_image` | text |  | Active Status |
| `off_status_image` | text |  | Inactive Status |
| `warehouse` | varchar | 140 | Warehouse |
| `total_working_hours` | decimal | 21,9 | Total Working Hours |
| `disabled` | tinyint |  | Disabled |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `holiday_list` | [`tabHoliday List`](17-sirket-personel.md#tabholiday-list) | matches name |
| `workstation_type` | [`tabWorkstation Type`](#tabworkstation-type) | matches name |
| `plant_floor` | [`tabPlant Floor`](#tabplant-floor) | matches name |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `name` | [`tabWorkstation Working Hour`](#tabworkstation-working-hour) | matches parent, parentfield = 'working_hours' |
| `name` | [`tabWorkstation Cost`](#tabworkstation-cost) | matches parent, parentfield = 'workstation_costs' |

## tabWorkstation Type

Workstation types

> `name` is taken from the `workstation_type` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `workstation_type` | varchar | 140 | Workstation Type |
| `hour_rate` | decimal | 21,9 | Net Hour Rate |
| `description` | text |  | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `name` | [`tabWorkstation Cost`](#tabworkstation-cost) | matches parent, parentfield = 'workstation_costs' |

## tabWorkstation Working Hour

Working hours of a workstation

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
| `start_time` | time | 6 | Start Time |
| `end_time` | time | 6 | End Time |
| `enabled` | tinyint |  | Enabled |
| `hours` | decimal | 21,9 | Hours |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabWorkstation`](#tabworkstation) | matches name, parenttype = 'Workstation' |

## tabWorkstation Cost

Hourly cost components of a workstation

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
| `operating_cost` | decimal | 21,9 | Operating cost |
| `operating_component` | varchar | 140 | Operating Component |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabWorkstation`](#tabworkstation) | matches name, parenttype = 'Workstation' |
| `parent` | [`tabWorkstation Type`](#tabworkstation-type) | matches name, parenttype = 'Workstation Type' |
| `operating_component` | [`tabWorkstation Operating Component`](#tabworkstation-operating-component) | matches name |

## tabWorkstation Operating Component

Workstation operating cost components

> `name` is taken from the `component_name` field.

> Not in version 15, new in version 16.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `component_name` | varchar | 140 | Component Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `name` | [`tabWorkstation Operating Component Account`](#tabworkstation-operating-component-account) | matches parent, parentfield = 'accounts' |

## tabWorkstation Operating Component Account

Expense accounts of a cost component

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
| `expense_account` | varchar | 140 | Expense Account |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabWorkstation Operating Component`](#tabworkstation-operating-component) | matches name, parenttype = 'Workstation Operating Component' |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |

## tabPlant Floor

Plant floors

> `name` is taken from the `floor_name` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `floor_name` | varchar | 140 | Floor Name |
| `warehouse` | varchar | 140 | Warehouse |
| `company` | varchar | 140 | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |

## tabWork Order

Manufacturing work order

> `name` comes from a naming series, for example `MFG-WO-.YYYY.-`

> Fields not in version 15: `track_semi_finished_goods`, `complete_work_order_based_on`, `reserve_stock`, `mps`, `additional_transferred_qty`, `subcontracting_inward_order`, `subcontracting_inward_order_item`, `max_producible_qty`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `naming_series` | varchar | 140 | Series |
| `status` | varchar | 140 | Status (`Draft`, `Submitted`, `Not Started`, `In Process`, `Stock Reserved`, `Stock Partially Reserved`, `Completed`, `Stopped`, `Closed`, `Cancelled`) |
| `production_item` | varchar | 140 | Item to Manufacture |
| `item_name` | varchar | 140 | Item Name |
| `image` | text |  | Image |
| `bom_no` | varchar | 140 | BOM No |
| `allow_alternative_item` | tinyint |  | Allow Alternative Item |
| `use_multi_level_bom` | tinyint |  | Use Multi-Level BOM |
| `skip_transfer` | tinyint |  | Skip Material Transfer to WIP Warehouse |
| `company` | varchar | 140 | Company |
| `qty` | decimal | 21,9 | Qty to Manufacture |
| `material_transferred_for_manufacturing` | decimal | 21,9 | Material Transferred for Manufacturing |
| `produced_qty` | decimal | 21,9 | Manufactured Qty |
| `sales_order` | varchar | 140 | Sales Order |
| `project` | varchar | 140 | Project |
| `from_wip_warehouse` | tinyint |  | Backflush Raw Materials From Work-in-Progress Warehouse |
| `wip_warehouse` | varchar | 140 | Work-in-Progress Warehouse |
| `fg_warehouse` | varchar | 140 | Target Warehouse |
| `scrap_warehouse` | varchar | 140 | Scrap Warehouse |
| `planned_start_date` | datetime | 6 | Planned Start Date |
| `actual_start_date` | datetime | 6 | Actual Start Date |
| `planned_end_date` | datetime | 6 | Planned End Date |
| `actual_end_date` | datetime | 6 | Actual End Date |
| `expected_delivery_date` | date |  | Expected Delivery Date |
| `transfer_material_against` | varchar | 140 | Transfer Material Against (`Work Order`, `Job Card`) |
| `planned_operating_cost` | decimal | 21,9 | Planned Operating Cost |
| `actual_operating_cost` | decimal | 21,9 | Actual Operating Cost |
| `additional_operating_cost` | decimal | 21,9 | Additional Operating Cost |
| `total_operating_cost` | decimal | 21,9 | Total Operating Cost |
| `description` | text |  | Item Description |
| `stock_uom` | varchar | 140 | Stock UOM |
| `material_request` | varchar | 140 | Material Request |
| `material_request_item` | varchar | 140 | Material Request Item |
| `sales_order_item` | varchar | 140 | Sales Order Item |
| `production_plan` | varchar | 140 | Production Plan |
| `production_plan_item` | varchar | 140 | Production Plan Item |
| `product_bundle_item` | varchar | 140 | Product Bundle Item |
| `amended_from` | varchar | 140 | Amended From |
| `update_consumed_material_cost_in_project` | tinyint |  | Update Consumed Material Cost In Project |
| `source_warehouse` | varchar | 140 | Default Source Warehouse |
| `lead_time` | decimal | 21,9 | Lead Time |
| `has_serial_no` | tinyint |  | Has Serial No |
| `has_batch_no` | tinyint |  | Has Batch No |
| `batch_size` | decimal | 21,9 | Batch Size |
| `corrective_operation_cost` | decimal | 21,9 | Corrective Operation Cost |
| `production_plan_sub_assembly_item` | varchar | 140 | Production Plan Sub Assembly Item |
| `process_loss_qty` | decimal | 21,9 | Process Loss Qty |
| `track_semi_finished_goods` | tinyint |  | Produce Item per Operation |
| `complete_work_order_based_on` | varchar | 140 | Complete Work Order Based On (`Manufactured Qty + Process Loss Qty`, `Manufactured Qty`) |
| `reserve_stock` | tinyint |  | Reserve Stock |
| `disassembled_qty` | decimal | 21,9 | Disassembled Qty |
| `mps` | varchar | 140 | MPS |
| `additional_transferred_qty` | decimal | 21,9 | Additional Transferred Qty |
| `subcontracting_inward_order` | varchar | 140 | Subcontracting Inward Order |
| `subcontracting_inward_order_item` | varchar | 140 | Subcontracting Inward Order Item |
| `max_producible_qty` | decimal | 21,9 | Max Producible Qty |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `production_item` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `bom_no` | [`tabBOM`](#tabbom) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `sales_order` | [`tabSales Order`](06-satis.md#tabsales-order) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `wip_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `fg_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `scrap_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `material_request` | [`tabMaterial Request`](10-stok-hareket.md#tabmaterial-request) | matches name |
| `production_plan` | [`tabProduction Plan`](#tabproduction-plan) | matches name |
| `product_bundle_item` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `amended_from` | [`tabWork Order`](#tabwork-order) | matches name |
| `source_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `mps` | [`tabMaster Production Schedule`](#tabmaster-production-schedule) | matches name |
| `subcontracting_inward_order` | [`tabSubcontracting Inward Order`](13-fason.md#tabsubcontracting-inward-order) | matches name |
| `name` | [`tabWork Order Item`](#tabwork-order-item) | matches parent, parentfield = 'required_items' |
| `name` | [`tabWork Order Operation`](#tabwork-order-operation) | matches parent, parentfield = 'operations' |

## tabWork Order Item

Materials of a work order

> Child table; it is linked to its parent document by the `parent` field.

> Fields not in version 15: `requested_qty`, `picked_qty`, `subcontracted_qty`, `operation_row_id`, `stock_reserved_qty`, `is_additional_item`, `voucher_detail_reference`, `is_customer_provided_item`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `parent` | varchar | 140 | Name of the parent record |
| `parenttype` | varchar | 140 | Document type of the parent record |
| `parentfield` | varchar | 140 | Name of the child table field on the parent |
| `idx` | int |  | Line number |
| `operation` | varchar | 140 | Operation |
| `item_code` | varchar | 140 | Item Code |
| `source_warehouse` | varchar | 140 | Source Warehouse |
| `item_name` | varchar | 140 | Item Name |
| `description` | text |  | Description |
| `required_qty` | decimal | 21,9 | Required Qty |
| `transferred_qty` | decimal | 21,9 | Transferred Qty |
| `requested_qty` | decimal | 21,9 | Requested Qty |
| `picked_qty` | decimal | 21,9 | Picked Qty |
| `allow_alternative_item` | tinyint |  | Allow Alternative Item |
| `include_item_in_manufacturing` | tinyint |  | Include Item In Manufacturing |
| `consumed_qty` | decimal | 21,9 | Consumed Qty |
| `available_qty_at_source_warehouse` | decimal | 21,9 | Available Qty at Source Warehouse |
| `available_qty_at_wip_warehouse` | decimal | 21,9 | Available Qty at WIP Warehouse |
| `rate` | decimal | 21,9 | Rate |
| `amount` | decimal | 21,9 | Amount |
| `returned_qty` | decimal | 21,9 | Returned Qty |
| `subcontracted_qty` | decimal | 21,9 | Subcontracted Qty |
| `operation_row_id` | int |  | Operation Row ID |
| `stock_uom` | varchar | 140 | Stock UOM |
| `stock_reserved_qty` | decimal | 21,9 | Stock Reserved Qty |
| `is_additional_item` | tinyint |  | Is Additional Item |
| `voucher_detail_reference` | varchar | 140 | Voucher Detail Reference |
| `is_customer_provided_item` | tinyint |  | Is Customer Provided Item |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabWork Order`](#tabwork-order) | matches name, parenttype = 'Work Order' |
| `operation` | [`tabOperation`](#taboperation) | matches name |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `source_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |

## tabWork Order Operation

Operations of a work order

> Child table; it is linked to its parent document by the `parent` field.

> Fields not in version 15: `bom_operation`, `bom_no`, `finished_good`, `output_qty`, `wip_warehouse`, `fg_warehouse`, `source_warehouse`, `is_subcontracted`, `skip_material_transfer`, `backflush_from_wip_warehouse`, `quality_inspection_required`, `pending_qty`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `parent` | varchar | 140 | Name of the parent record |
| `parenttype` | varchar | 140 | Document type of the parent record |
| `parentfield` | varchar | 140 | Name of the child table field on the parent |
| `idx` | int |  | Line number |
| `operation` | varchar | 140 | Operation |
| `bom` | varchar | 140 | BOM |
| `bom_operation` | varchar | 140 | BOM Operation |
| `description` | longtext |  | Operation Description |
| `completed_qty` | decimal | 21,9 | Completed Qty |
| `status` | varchar | 140 | Status (`Pending`, `Work in Progress`, `Completed`) |
| `workstation` | varchar | 140 | Workstation |
| `planned_start_time` | datetime | 6 | Planned Start Time |
| `planned_end_time` | datetime | 6 | Planned End Time |
| `time_in_mins` | decimal | 21,9 | Time |
| `hour_rate` | decimal | 21,9 | Hour Rate |
| `planned_operating_cost` | decimal | 21,9 | Planned Operating Cost |
| `actual_start_time` | datetime | 6 | Actual Start Time |
| `actual_end_time` | datetime | 6 | Actual End Time |
| `actual_operation_time` | decimal | 21,9 | Actual Operation Time |
| `actual_operating_cost` | decimal | 21,9 | Actual Operating Cost |
| `batch_size` | decimal | 21,9 | Batch Size |
| `sequence_id` | int |  | Sequence ID |
| `workstation_type` | varchar | 140 | Workstation Type |
| `process_loss_qty` | decimal | 21,9 | Process Loss Qty |
| `bom_no` | varchar | 140 | Output Item BOM |
| `finished_good` | varchar | 140 | Output Item |
| `output_qty` | decimal | 21,9 | Output Qty |
| `wip_warehouse` | varchar | 140 | WIP warehouse |
| `fg_warehouse` | varchar | 140 | Finished Goods Warehouse |
| `source_warehouse` | varchar | 140 | Source Warehouse |
| `is_subcontracted` | tinyint |  | Is Subcontracted |
| `skip_material_transfer` | tinyint |  | Skip Material Transfer |
| `backflush_from_wip_warehouse` | tinyint |  | Backflush Materials From WIP Warehouse |
| `quality_inspection_required` | tinyint |  | Quality Inspection Required |
| `pending_qty` | decimal | 21,9 | Pending Qty |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabWork Order`](#tabwork-order) | matches name, parenttype = 'Work Order' |
| `operation` | [`tabOperation`](#taboperation) | matches name |
| `bom` | [`tabBOM`](#tabbom) | matches name |
| `workstation` | [`tabWorkstation`](#tabworkstation) | matches name |
| `workstation_type` | [`tabWorkstation Type`](#tabworkstation-type) | matches name |
| `bom_no` | [`tabBOM`](#tabbom) | matches name |
| `finished_good` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `wip_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `fg_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `source_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |

## tabJob Card

Job card of an operation

> `name` comes from a naming series, for example `PO-JOB.#####`

> Fields not in version 15: `stock_uom`, `finished_good`, `target_warehouse`, `operation_row_id`, `source_warehouse`, `semi_fg_bom`, `is_subcontracted`, `manufactured_qty`, `skip_material_transfer`, `backflush_from_wip_warehouse`, `is_paused`, `track_semi_finished_goods`, `pending_qty`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `work_order` | varchar | 140 | Work Order |
| `bom_no` | varchar | 140 | Final BOM |
| `workstation` | varchar | 140 | Workstation |
| `operation` | varchar | 140 | Operation |
| `posting_date` | date |  | Posting Date |
| `company` | varchar | 140 | Company |
| `for_quantity` | decimal | 21,9 | Qty to Manufacture |
| `stock_uom` | varchar | 140 | Stock UOM |
| `wip_warehouse` | varchar | 140 | WIP Warehouse |
| `total_completed_qty` | decimal | 21,9 | Total Completed qty |
| `total_time_in_mins` | decimal | 21,9 | Total Time in Mins |
| `operation_id` | varchar | 140 | Operation ID |
| `transferred_qty` | decimal | 21,9 | Transferred Raw Materials |
| `requested_qty` | decimal | 21,9 | Requested Qty |
| `project` | varchar | 140 | Project |
| `remarks` | text |  | Remarks |
| `status` | varchar | 140 | Status (`Open`, `Work In Progress`, `Partially Transferred`, `Material Transferred`, `On Hold`, `Submitted`, `To Manufacture`, `Cancelled`, `Completed`) |
| `amended_from` | varchar | 140 | Amended From |
| `naming_series` | varchar | 140 | Naming Series |
| `production_item` | varchar | 140 | Final Product |
| `barcode` | longtext |  | Barcode |
| `item_name` | varchar | 140 | Item Name |
| `sequence_id` | int |  | Sequence ID |
| `quality_inspection` | varchar | 140 | Quality Inspection |
| `hour_rate` | decimal | 21,9 | Hour Rate |
| `is_corrective_job_card` | tinyint |  | Is Corrective Job Card |
| `for_job_card` | varchar | 140 | For Job Card |
| `for_operation` | varchar | 140 | For Operation |
| `serial_no` | text |  | Serial No |
| `batch_no` | varchar | 140 | Batch No |
| `quality_inspection_template` | varchar | 140 | Quality Inspection Template |
| `workstation_type` | varchar | 140 | Workstation Type |
| `expected_start_date` | datetime | 6 | Expected Start Date |
| `expected_end_date` | datetime | 6 | Expected End Date |
| `serial_and_batch_bundle` | varchar | 140 | Serial and Batch Bundle |
| `process_loss_qty` | decimal | 21,9 | Process Loss Qty |
| `time_required` | decimal | 21,9 | Expected Time Required (In Mins) |
| `actual_start_date` | datetime | 6 | Actual Start Date |
| `actual_end_date` | datetime | 6 | Actual End Date |
| `finished_good` | varchar | 140 | Item to Manufacture |
| `target_warehouse` | varchar | 140 | Target Warehouse |
| `operation_row_id` | int |  | Operation Row ID |
| `source_warehouse` | varchar | 140 | Source Warehouse |
| `semi_fg_bom` | varchar | 140 | Manufacturing BOM |
| `is_subcontracted` | tinyint |  | Is Subcontracted |
| `manufactured_qty` | decimal | 21,9 | Manufactured Qty |
| `skip_material_transfer` | tinyint |  | Skip Material Transfer to WIP |
| `backflush_from_wip_warehouse` | tinyint |  | Backflush Materials From WIP Warehouse |
| `is_paused` | tinyint |  | Is Paused |
| `track_semi_finished_goods` | tinyint |  | Produce Item per Operation |
| `pending_qty` | decimal | 21,9 | Pending Qty |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `work_order` | [`tabWork Order`](#tabwork-order) | matches name |
| `bom_no` | [`tabBOM`](#tabbom) | matches name |
| `workstation` | [`tabWorkstation`](#tabworkstation) | matches name |
| `operation` | [`tabOperation`](#taboperation) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `wip_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `amended_from` | [`tabJob Card`](#tabjob-card) | matches name |
| `production_item` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `quality_inspection` | [`tabQuality Inspection`](11-kalite.md#tabquality-inspection) | matches name |
| `for_job_card` | [`tabJob Card`](#tabjob-card) | matches name |
| `for_operation` | [`tabOperation`](#taboperation) | matches name |
| `batch_no` | [`tabBatch`](10-stok-hareket.md#tabbatch) | matches name |
| `quality_inspection_template` | [`tabQuality Inspection Template`](11-kalite.md#tabquality-inspection-template) | matches name |
| `workstation_type` | [`tabWorkstation Type`](#tabworkstation-type) | matches name |
| `serial_and_batch_bundle` | [`tabSerial and Batch Bundle`](10-stok-hareket.md#tabserial-and-batch-bundle) | matches name |
| `finished_good` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `target_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `source_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `semi_fg_bom` | [`tabBOM`](#tabbom) | matches name |
| `name` | [`tabJob Card Time Log`](#tabjob-card-time-log) | matches parent, parentfield = 'time_logs' |
| `name` | [`tabJob Card Item`](#tabjob-card-item) | matches parent, parentfield = 'items' |
| `name` | [`tabJob Card Operation`](#tabjob-card-operation) | matches parent, parentfield = 'sub_operations' |
| `name` | [`tabJob Card Time Log`](#tabjob-card-time-log) | matches parent, parentfield = 'employee' |
| `name` | [`tabJob Card Scheduled Time`](#tabjob-card-scheduled-time) | matches parent, parentfield = 'scheduled_time_logs' |
| `name` | [`tabJob Card Secondary Item`](#tabjob-card-secondary-item) | matches parent, parentfield = 'secondary_items' |

## tabJob Card Item

Materials of a job card

> Child table; it is linked to its parent document by the `parent` field.

> Fields not in version 15: `consumed_qty`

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
| `source_warehouse` | varchar | 140 | Source Warehouse |
| `uom` | varchar | 140 | UOM |
| `item_name` | varchar | 140 | Item Name |
| `description` | text |  | Description |
| `required_qty` | decimal | 21,9 | Required Qty |
| `allow_alternative_item` | tinyint |  | Allow Alternative Item |
| `item_group` | varchar | 140 | Item Group |
| `stock_uom` | varchar | 140 | Stock UOM |
| `transferred_qty` | decimal | 21,9 | Transferred Qty |
| `consumed_qty` | decimal | 21,9 | Consumed Qty |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabJob Card`](#tabjob-card) | matches name, parenttype = 'Job Card' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `source_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | matches name |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |

## tabJob Card Operation

Sub-operations of a job card

> Child table; it is linked to its parent document by the `parent` field.

> Fields not in version 15: `process_loss_qty`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `parent` | varchar | 140 | Name of the parent record |
| `parenttype` | varchar | 140 | Document type of the parent record |
| `parentfield` | varchar | 140 | Name of the child table field on the parent |
| `idx` | int |  | Line number |
| `status` | varchar | 140 | Status (`Complete`, `Pause`, `Pending`, `Work In Progress`) |
| `completed_time` | varchar | 140 | Completed Time |
| `sub_operation` | varchar | 140 | Operation |
| `completed_qty` | decimal | 21,9 | Completed Qty |
| `process_loss_qty` | decimal | 21,9 | Process Loss Qty |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabJob Card`](#tabjob-card) | matches name, parenttype = 'Job Card' |
| `sub_operation` | [`tabOperation`](#taboperation) | matches name |

## tabJob Card Time Log

Time logs of a job card

> Child table; it is linked to its parent document by the `parent` field.

> Fields not in version 15: `process_loss_qty`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `parent` | varchar | 140 | Name of the parent record |
| `parenttype` | varchar | 140 | Document type of the parent record |
| `parentfield` | varchar | 140 | Name of the child table field on the parent |
| `idx` | int |  | Line number |
| `from_time` | datetime | 6 | From Time |
| `to_time` | datetime | 6 | To Time |
| `time_in_mins` | decimal | 21,9 | Time In Mins |
| `completed_qty` | decimal | 21,9 | Completed Qty |
| `process_loss_qty` | decimal | 21,9 | Process Loss Qty |
| `employee` | varchar | 140 | Employee |
| `operation` | varchar | 140 | Sub Operation |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabJob Card`](#tabjob-card) | matches name, parenttype = 'Job Card' |
| `parent` | [`tabJob Card`](#tabjob-card) | matches name, parenttype = 'Job Card' |
| `employee` | [`tabEmployee`](17-sirket-personel.md#tabemployee) | matches name |
| `operation` | [`tabOperation`](#taboperation) | matches name |

## tabJob Card Scheduled Time

Scheduled times of a job card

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
| `from_time` | datetime | 6 | From Time |
| `to_time` | datetime | 6 | To Time |
| `time_in_mins` | decimal | 21,9 | Time (In Mins) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabJob Card`](#tabjob-card) | matches name, parenttype = 'Job Card' |

## tabJob Card Secondary Item

By-products and scrap on a job card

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
| `item_code` | varchar | 140 | Secondary Item Code |
| `item_name` | varchar | 140 | Secondary Item Name |
| `description` | text |  | Description |
| `stock_qty` | decimal | 21,9 | Qty |
| `stock_uom` | varchar | 140 | Stock UOM |
| `secondary_item_type` | varchar | 140 | Type (`Co-Product`, `By-Product`, `Scrap`, `Additional Finished Good`) |
| `bom_secondary_item` | varchar | 140 | BOM Secondary Item Reference |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabJob Card`](#tabjob-card) | matches name, parenttype = 'Job Card' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |

## tabDowntime Entry

Machine downtime records

> `name` comes from a naming series, for example `DT-`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `workstation` | varchar | 140 | Workstation / Machine |
| `from_time` | datetime | 6 | From Time |
| `to_time` | datetime | 6 | To Time |
| `operator` | varchar | 140 | Operator |
| `downtime` | decimal | 21,9 | Downtime |
| `stop_reason` | varchar | 140 | Stop Reason (`Excessive machine set up time`, `Unplanned machine maintenance`, `On-machine press checks`, `Machine operator errors`, `Machine malfunction`, `Electricity down`, `Other`) |
| `remarks` | text |  | Remarks |
| `naming_series` | varchar | 140 | Naming Series |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `workstation` | [`tabWorkstation`](#tabworkstation) | matches name |
| `operator` | [`tabEmployee`](17-sirket-personel.md#tabemployee) | matches name |

## tabProduction Plan

Production plan

> `name` comes from a naming series, for example `MFG-PP-.YYYY.-`

> Fields not in version 15: `raw_material_group_warehouse`, `reserve_stock`, `consider_process_loss`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `naming_series` | varchar | 140 | Naming Series |
| `company` | varchar | 140 | Company |
| `get_items_from` | varchar | 140 | Get Items From (`Sales Order`, `Material Request`) |
| `posting_date` | date |  | Posting Date |
| `item_code` | varchar | 140 | Item Code |
| `customer` | varchar | 140 | Customer |
| `warehouse` | varchar | 140 | Warehouse |
| `project` | varchar | 140 | Project |
| `from_date` | date |  | From Date |
| `to_date` | date |  | To Date |
| `include_non_stock_items` | tinyint |  | Include Non Stock Items |
| `include_subcontracted_items` | tinyint |  | Include Subcontracted Items |
| `ignore_existing_ordered_qty` | tinyint |  | Consider Projected Qty in Calculation (RM) |
| `total_planned_qty` | decimal | 21,9 | Total Planned Qty |
| `total_produced_qty` | decimal | 21,9 | Total Produced Qty |
| `status` | varchar | 140 | Status (`Draft`, `Submitted`, `Not Started`, `In Process`, `Completed`, `Closed`, `Cancelled`, `Material Requested`) |
| `amended_from` | varchar | 140 | Amended From |
| `for_warehouse` | varchar | 140 | For Warehouse |
| `raw_material_group_warehouse` | varchar | 140 | Raw Material Group Warehouse |
| `sales_order_status` | varchar | 140 | Sales Order Status (`To Deliver and Bill`, `To Bill`, `To Deliver`) |
| `include_safety_stock` | tinyint |  | Include Safety Stock in Required Qty Calculation |
| `combine_items` | tinyint |  | Consolidate Sales Order Items |
| `from_delivery_date` | date |  | From Delivery Date |
| `to_delivery_date` | date |  | To Delivery Date |
| `combine_sub_items` | tinyint |  | Consolidate Sub Assembly Items |
| `skip_available_sub_assembly_item` | tinyint |  | Consider Projected Qty in Calculation |
| `sub_assembly_warehouse` | varchar | 140 | Sub Assembly Warehouse |
| `consider_minimum_order_qty` | tinyint |  | Consider Minimum Order Qty |
| `reserve_stock` | tinyint |  | Reserve Stock |
| `consider_process_loss` | tinyint |  | Consider Process Loss |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | matches name |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `amended_from` | [`tabProduction Plan`](#tabproduction-plan) | matches name |
| `for_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `raw_material_group_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `sub_assembly_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `name` | [`tabProduction Plan Sales Order`](#tabproduction-plan-sales-order) | matches parent, parentfield = 'sales_orders' |
| `name` | [`tabProduction Plan Material Request`](#tabproduction-plan-material-request) | matches parent, parentfield = 'material_requests' |
| `name` | [`tabProduction Plan Item`](#tabproduction-plan-item) | matches parent, parentfield = 'po_items' |
| `name` | [`tabMaterial Request Plan Item`](#tabmaterial-request-plan-item) | matches parent, parentfield = 'mr_items' |
| `name` | [`tabProduction Plan Material Request Warehouse`](#tabproduction-plan-material-request-warehouse) | matches parent, parentfield = 'warehouses' |
| `name` | [`tabProduction Plan Item Reference`](#tabproduction-plan-item-reference) | matches parent, parentfield = 'prod_plan_references' |
| `name` | [`tabProduction Plan Sub Assembly Item`](#tabproduction-plan-sub-assembly-item) | matches parent, parentfield = 'sub_assembly_items' |

## tabProduction Plan Item

Finished goods in a production plan

> Child table; it is linked to its parent document by the `parent` field.

> `name` is random and has no meaning.

> Fields not in version 15: `process_loss_percentage`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `parent` | varchar | 140 | Name of the parent record |
| `parenttype` | varchar | 140 | Document type of the parent record |
| `parentfield` | varchar | 140 | Name of the child table field on the parent |
| `idx` | int |  | Line number |
| `include_exploded_items` | tinyint |  | Include Exploded Items |
| `item_code` | varchar | 140 | Item Code |
| `bom_no` | varchar | 140 | BOM No |
| `planned_qty` | decimal | 21,9 | Planned Qty |
| `process_loss_percentage` | decimal | 21,9 | % Process Loss |
| `warehouse` | varchar | 140 | Finished Goods Warehouse |
| `planned_start_date` | datetime | 6 | Planned Start Date |
| `pending_qty` | decimal | 21,9 | Pending Qty |
| `ordered_qty` | decimal | 21,9 | Ordered Qty |
| `produced_qty` | decimal | 21,9 | Produced Qty |
| `description` | longtext |  | Description |
| `stock_uom` | varchar | 140 | UOM |
| `sales_order` | varchar | 140 | Sales Order |
| `sales_order_item` | varchar | 140 | Sales Order Item |
| `material_request` | varchar | 140 | Material Request |
| `material_request_item` | varchar | 140 | Material request line ID |
| `product_bundle_item` | varchar | 140 | Product Bundle Item |
| `item_reference` | varchar | 140 | Item Reference |
| `temporary_name` | varchar | 140 | Temporary name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabProduction Plan`](#tabproduction-plan) | matches name, parenttype = 'Production Plan' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `bom_no` | [`tabBOM`](#tabbom) | matches name |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `sales_order` | [`tabSales Order`](06-satis.md#tabsales-order) | matches name |
| `material_request` | [`tabMaterial Request`](10-stok-hareket.md#tabmaterial-request) | matches name |
| `product_bundle_item` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |

## tabProduction Plan Item Reference

Sales order link of a plan line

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
| `sales_order` | varchar | 140 | Sales Order Reference |
| `sales_order_item` | varchar | 140 | Sales Order Item |
| `qty` | decimal | 21,9 | Qty |
| `item_reference` | varchar | 140 | Item Reference |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabProduction Plan`](#tabproduction-plan) | matches name, parenttype = 'Production Plan' |
| `sales_order` | [`tabSales Order`](06-satis.md#tabsales-order) | matches name |

## tabProduction Plan Sub Assembly Item

Sub-assemblies in a production plan

> Child table; it is linked to its parent document by the `parent` field.

> Fields not in version 15: `required_qty`, `process_loss_percentage`, `stock_reserved_qty`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `parent` | varchar | 140 | Name of the parent record |
| `parenttype` | varchar | 140 | Document type of the parent record |
| `parentfield` | varchar | 140 | Name of the child table field on the parent |
| `idx` | int |  | Line number |
| `item_name` | varchar | 140 | Item Name |
| `qty` | decimal | 21,9 | Qty to Order |
| `purchase_order` | varchar | 140 | Purchase Order |
| `received_qty` | decimal | 21,9 | Received Qty |
| `bom_no` | varchar | 140 | BOM No |
| `production_plan_item` | varchar | 140 | Production Plan Item |
| `parent_item_code` | varchar | 140 | Finished Good |
| `bom_level` | int |  | Level (BOM) |
| `uom` | varchar | 140 | UOM |
| `stock_uom` | varchar | 140 | Stock UOM |
| `description` | text |  | Description |
| `production_item` | varchar | 140 | Sub Assembly Item Code |
| `indent` | int |  | Indent |
| `fg_warehouse` | varchar | 140 | Target Warehouse |
| `type_of_manufacturing` | varchar | 140 | Manufacturing Type (`In House`, `Subcontract`, `Material Request`) |
| `supplier` | varchar | 140 | Supplier |
| `schedule_date` | datetime | 6 | Schedule Date |
| `actual_qty` | decimal | 21,9 | Actual Qty |
| `projected_qty` | decimal | 21,9 | Projected Qty |
| `wo_produced_qty` | decimal | 21,9 | Produced Qty |
| `required_qty` | decimal | 21,9 | Required Qty |
| `process_loss_percentage` | decimal | 21,9 | % Process Loss |
| `stock_reserved_qty` | decimal | 21,9 | Stock Reserved Qty |
| `ordered_qty` | decimal | 21,9 | Ordered Qty |
| `sales_order` | varchar | 140 | Sales Order |
| `sales_order_item` | varchar | 140 | Sales Order Item |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabProduction Plan`](#tabproduction-plan) | matches name, parenttype = 'Production Plan' |
| `purchase_order` | [`tabPurchase Order`](08-satinalma.md#tabpurchase-order) | matches name |
| `bom_no` | [`tabBOM`](#tabbom) | matches name |
| `parent_item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `production_item` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `fg_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `supplier` | [`tabSupplier`](08-satinalma.md#tabsupplier) | matches name |
| `sales_order` | [`tabSales Order`](06-satis.md#tabsales-order) | matches name |

## tabProduction Plan Sales Order

Sales orders in a production plan

> Child table; it is linked to its parent document by the `parent` field.

> `name` is random and has no meaning.

> Fields not in version 15: `status`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `parent` | varchar | 140 | Name of the parent record |
| `parenttype` | varchar | 140 | Document type of the parent record |
| `parentfield` | varchar | 140 | Name of the child table field on the parent |
| `idx` | int |  | Line number |
| `sales_order` | varchar | 140 | Sales Order |
| `sales_order_date` | date |  | Sales Order Date |
| `customer` | varchar | 140 | Customer |
| `grand_total` | decimal | 21,9 | Grand Total |
| `status` | varchar | 140 | Status |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabMaster Production Schedule`](#tabmaster-production-schedule) | matches name, parenttype = 'Master Production Schedule' |
| `parent` | [`tabProduction Plan`](#tabproduction-plan) | matches name, parenttype = 'Production Plan' |
| `sales_order` | [`tabSales Order`](06-satis.md#tabsales-order) | matches name |
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | matches name |

## tabProduction Plan Material Request

Material requests in a production plan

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
| `material_request` | varchar | 140 | Material Request |
| `material_request_date` | date |  | Material Request Date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabMaster Production Schedule`](#tabmaster-production-schedule) | matches name, parenttype = 'Master Production Schedule' |
| `parent` | [`tabProduction Plan`](#tabproduction-plan) | matches name, parenttype = 'Production Plan' |
| `material_request` | [`tabMaterial Request`](10-stok-hareket.md#tabmaterial-request) | matches name |

## tabProduction Plan Material Request Warehouse

Warehouses checked for material requirements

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
| `warehouse` | varchar | 140 | Warehouse |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabProduction Plan`](#tabproduction-plan) | matches name, parenttype = 'Production Plan' |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |

## tabMaterial Request Plan Item

Raw material requirements of a production plan

> Child table; it is linked to its parent document by the `parent` field.

> Fields not in version 15: `stock_reserved_qty`, `from_bom`, `sub_assembly_item_reference`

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
| `warehouse` | varchar | 140 | For Warehouse |
| `material_request_type` | varchar | 140 | Type (`Purchase`, `Material Transfer`, `Material Issue`, `Manufacture`, `Subcontracting`, `Customer Provided`) |
| `quantity` | decimal | 21,9 | Required Qty |
| `projected_qty` | decimal | 21,9 | Projected Qty |
| `actual_qty` | decimal | 21,9 | Qty In Stock |
| `min_order_qty` | decimal | 21,9 | Minimum Order Quantity |
| `sales_order` | varchar | 140 | Sales Order |
| `requested_qty` | decimal | 21,9 | Requested Qty |
| `description` | longtext |  | Description |
| `uom` | varchar | 140 | UOM |
| `from_warehouse` | varchar | 140 | From Warehouse |
| `safety_stock` | decimal | 21,9 | Safety Stock |
| `ordered_qty` | decimal | 21,9 | Ordered Qty |
| `reserved_qty_for_production` | decimal | 21,9 | Reserved Qty for Production |
| `required_bom_qty` | decimal | 21,9 | Reqd Qty (BOM) |
| `conversion_factor` | decimal | 21,9 | Conversion Factor |
| `schedule_date` | date |  | Required By |
| `stock_reserved_qty` | decimal | 21,9 | Stock Reserved Qty |
| `from_bom` | varchar | 140 | From BOM |
| `sub_assembly_item_reference` | varchar | 140 | Sub Assembly Item Reference |
| `main_item_code` | varchar | 140 | Main Item Code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabProduction Plan`](#tabproduction-plan) | matches name, parenttype = 'Production Plan' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `sales_order` | [`tabSales Order`](06-satis.md#tabsales-order) | matches name |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `from_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `from_bom` | [`tabBOM`](#tabbom) | matches name |
| `main_item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |

## tabSales Forecast

Sales forecasts

> `name` comes from a naming series, for example `SF.YY.-.######`

> Not in version 15, new in version 16.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `naming_series` | varchar | 140 | Naming Series |
| `company` | varchar | 140 | Company |
| `posting_date` | date |  | Posting Date |
| `parent_warehouse` | varchar | 140 | Parent Warehouse |
| `from_date` | date |  | From Date |
| `amended_from` | varchar | 140 | Amended From |
| `demand_number` | int |  | Number of Weeks / Months |
| `status` | varchar | 140 | Status (`Planned`, `MPS Generated`, `Cancelled`) |
| `frequency` | varchar | 140 | Frequency (`Weekly`, `Monthly`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `parent_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `amended_from` | [`tabSales Forecast`](#tabsales-forecast) | matches name |
| `name` | [`tabSales Forecast Item`](#tabsales-forecast-item) | matches parent, parentfield = 'selected_items' |
| `name` | [`tabSales Forecast Item`](#tabsales-forecast-item) | matches parent, parentfield = 'items' |

## tabSales Forecast Item

Item lines of a sales forecast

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
| `uom` | varchar | 140 | UOM |
| `delivery_date` | date |  | Delivery Date |
| `demand_qty` | decimal | 21,9 | Demand Qty |
| `warehouse` | varchar | 140 | Warehouse |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabSales Forecast`](#tabsales-forecast) | matches name, parenttype = 'Sales Forecast' |
| `parent` | [`tabSales Forecast`](#tabsales-forecast) | matches name, parenttype = 'Sales Forecast' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |

## tabMaster Production Schedule

Master production schedule

> `name` comes from a naming series, for example `MPS.YY.-.######`

> Not in version 15, new in version 16.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `company` | varchar | 140 | Company |
| `posting_date` | date |  | Posting Date |
| `naming_series` | varchar | 140 | Naming Series |
| `parent_warehouse` | varchar | 140 | Parent Warehouse |
| `from_date` | date |  | From Date |
| `to_date` | date |  | To Date |
| `amended_from` | varchar | 140 | Amended From |
| `sales_forecast` | varchar | 140 | Sales Forecast |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `parent_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `amended_from` | [`tabMaster Production Schedule`](#tabmaster-production-schedule) | matches name |
| `sales_forecast` | [`tabSales Forecast`](#tabsales-forecast) | matches name |
| `name` | [`tabMaster Production Schedule Item`](#tabmaster-production-schedule-item) | matches parent, parentfield = 'items' |
| `name` | [`tabProduction Plan Sales Order`](#tabproduction-plan-sales-order) | matches parent, parentfield = 'sales_orders' |
| `name` | [`tabProduction Plan Material Request`](#tabproduction-plan-material-request) | matches parent, parentfield = 'material_requests' |
| `name` | [`tabMaster Production Schedule Item`](#tabmaster-production-schedule-item) | matches parent, parentfield = 'select_items' |

## tabMaster Production Schedule Item

Lines of a master production schedule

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
| `warehouse` | varchar | 140 | Warehouse |
| `delivery_date` | date |  | Delivery Date |
| `planned_qty` | decimal | 21,9 | Planned Qty |
| `order_release_date` | date |  | Start Date |
| `item_name` | varchar | 140 | Item Name |
| `bom_no` | varchar | 140 | BOM No |
| `uom` | varchar | 140 | UOM |
| `cumulative_lead_time` | int |  | Lead Time |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabMaster Production Schedule`](#tabmaster-production-schedule) | matches name, parenttype = 'Master Production Schedule' |
| `parent` | [`tabMaster Production Schedule`](#tabmaster-production-schedule) | matches name, parenttype = 'Master Production Schedule' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `bom_no` | [`tabBOM`](#tabbom) | matches name |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
