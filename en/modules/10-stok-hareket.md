# Stock Transactions and Warehouse

[← Home](../README.md) · [Türkçe](../../moduller/10-stok-hareket.md) · 42 tables

| Table | Description |
|---|---|
| [`tabStock Ledger Entry`](#tabstock-ledger-entry) | Stock ledger (receipts, issues, balance and cost) |
| [`tabBin`](#tabbin) | Current quantities by item and warehouse |
| [`tabStock Entry`](#tabstock-entry) | Stock entry (receipt, issue, transfer, manufacture) |
| [`tabStock Entry Detail`](#tabstock-entry-detail) | Lines of a stock entry |
| [`tabStock Entry Type`](#tabstock-entry-type) | Stock entry types |
| [`tabMaterial Request`](#tabmaterial-request) | Material request (purchase, transfer, manufacture) |
| [`tabMaterial Request Item`](#tabmaterial-request-item) | Item lines of a material request |
| [`tabPurchase Receipt`](#tabpurchase-receipt) | Purchase receipt (goods receipt) |
| [`tabPurchase Receipt Item`](#tabpurchase-receipt-item) | Item lines of a purchase receipt |
| [`tabDelivery Note`](#tabdelivery-note) | Delivery note |
| [`tabDelivery Note Item`](#tabdelivery-note-item) | Item lines of a delivery note |
| [`tabPacked Item`](#tabpacked-item) | Components of product bundles on selling documents |
| [`tabStock Reconciliation`](#tabstock-reconciliation) | Stock count and adjustment |
| [`tabStock Reconciliation Item`](#tabstock-reconciliation-item) | Lines of a stock reconciliation |
| [`tabStock Reservation Entry`](#tabstock-reservation-entry) | Stock reservations |
| [`tabBatch`](#tabbatch) | Batches (lots) |
| [`tabSerial No`](#tabserial-no) | Serial numbers |
| [`tabSerial and Batch Bundle`](#tabserial-and-batch-bundle) | Serial and batch bundle of a document line |
| [`tabSerial and Batch Entry`](#tabserial-and-batch-entry) | Serial and batch lines in a bundle |
| [`tabPick List`](#tabpick-list) | Warehouse pick list |
| [`tabPick List Item`](#tabpick-list-item) | Item and location lines of a pick list |
| [`tabPutaway Rule`](#tabputaway-rule) | Putaway rules |
| [`tabPacking Slip`](#tabpacking-slip) | Packing slip |
| [`tabPacking Slip Item`](#tabpacking-slip-item) | Item lines of a packing slip |
| [`tabShipment`](#tabshipment) | Shipment |
| [`tabShipment Delivery Note`](#tabshipment-delivery-note) | Delivery notes in a shipment |
| [`tabShipment Parcel`](#tabshipment-parcel) | Parcels in a shipment |
| [`tabShipment Parcel Template`](#tabshipment-parcel-template) | Parcel size templates |
| [`tabDelivery Trip`](#tabdelivery-trip) | Delivery trip by vehicle |
| [`tabDelivery Stop`](#tabdelivery-stop) | Stops of a delivery trip |
| [`tabLanded Cost Voucher`](#tablanded-cost-voucher) | Landed cost voucher (freight, customs) |
| [`tabLanded Cost Item`](#tablanded-cost-item) | Items the landed cost is allocated to |
| [`tabLanded Cost Purchase Receipt`](#tablanded-cost-purchase-receipt) | Purchase documents in a landed cost voucher |
| [`tabLanded Cost Taxes and Charges`](#tablanded-cost-taxes-and-charges) | Landed cost charges |
| [`tabLanded Cost Vendor Invoice`](#tablanded-cost-vendor-invoice) | Vendor invoices of a landed cost voucher |
| [`tabRepost Item Valuation`](#tabrepost-item-valuation) | Reposting of item valuation |
| [`tabStock Closing Entry`](#tabstock-closing-entry) | Stock closing entry |
| [`tabStock Closing Balance`](#tabstock-closing-balance) | Stock balances at closing |
| [`tabDriver`](#tabdriver) | Drivers |
| [`tabDriving License Category`](#tabdriving-license-category) | Licence categories of a driver |
| [`tabVehicle`](#tabvehicle) | Vehicles |
| [`tabIncoterm`](#tabincoterm) | International delivery terms |

## tabStock Ledger Entry

Stock ledger (receipts, issues, balance and cost)

> `name` is random and has no meaning.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `item_code` | varchar | 140 | Item Code |
| `serial_no` | longtext |  | Serial No |
| `batch_no` | varchar | 140 | Batch No |
| `warehouse` | varchar | 140 | Warehouse |
| `posting_date` | date |  | Posting Date |
| `posting_time` | time | 6 | Posting Time |
| `voucher_type` | varchar | 140 | Voucher Type |
| `voucher_no` | varchar | 140 | Voucher No; document type is in `voucher_type` |
| `voucher_detail_no` | varchar | 140 | Voucher Detail No |
| `actual_qty` | decimal | 21,9 | Movement quantity (receipts positive, issues negative) |
| `incoming_rate` | decimal | 21,9 | Incoming Rate |
| `outgoing_rate` | decimal | 21,9 | Outgoing Rate |
| `stock_uom` | varchar | 140 | Stock UOM |
| `qty_after_transaction` | decimal | 21,9 | Qty After Transaction |
| `valuation_rate` | decimal | 21,9 | Average Rate |
| `stock_value` | decimal | 21,9 | Balance Stock Value |
| `stock_value_difference` | decimal | 21,9 | Effect of the movement on stock value |
| `stock_queue` | longtext |  | FIFO Stock Queue (qty, rate) |
| `project` | varchar | 140 | Project |
| `company` | varchar | 140 | Company |
| `fiscal_year` | varchar | 140 | Fiscal Year |
| `is_cancelled` | tinyint |  | Is cancelled? Filter with `is_cancelled = 0` in reports |
| `dependant_sle_voucher_detail_no` | varchar | 140 | Dependant SLE Voucher Detail No |
| `recalculate_rate` | tinyint |  | Recalculate Incoming/Outgoing Rate |
| `serial_and_batch_bundle` | varchar | 140 | Serial and Batch Bundle |
| `has_batch_no` | tinyint |  | Has Batch No |
| `has_serial_no` | tinyint |  | Has Serial No |
| `is_adjustment_entry` | tinyint |  | Is Adjustment Entry |
| `auto_created_serial_and_batch_bundle` | tinyint |  | Auto Created Serial and Batch Bundle |
| `posting_datetime` | datetime | 6 | Posting Datetime |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `voucher_type` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `serial_and_batch_bundle` | [`tabSerial and Batch Bundle`](#tabserial-and-batch-bundle) | matches name |

## tabBin

Current quantities by item and warehouse

> `name` is random and has no meaning.

> Fields not in version 15: `company`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `warehouse` | varchar | 140 | Warehouse |
| `item_code` | varchar | 140 | Item Code |
| `reserved_qty` | decimal | 21,9 | Reserved Qty |
| `actual_qty` | decimal | 21,9 | Current quantity in the warehouse |
| `ordered_qty` | decimal | 21,9 | Ordered Qty |
| `indented_qty` | decimal | 21,9 | Requested Qty |
| `planned_qty` | decimal | 21,9 | Planned Qty |
| `projected_qty` | decimal | 21,9 | Projected Qty |
| `reserved_qty_for_production` | decimal | 21,9 | Reserved Qty for Production |
| `reserved_qty_for_sub_contract` | decimal | 21,9 | Reserved Qty for Subcontract |
| `stock_uom` | varchar | 140 | UOM |
| `company` | varchar | 140 | Company |
| `valuation_rate` | decimal | 21,9 | Valuation Rate |
| `stock_value` | decimal | 21,9 | Stock Value |
| `reserved_qty_for_production_plan` | decimal | 21,9 | Reserved Qty for Production Plan |
| `reserved_stock` | decimal | 21,9 | Reserved Stock |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |

## tabStock Entry

Stock entry (receipt, issue, transfer, manufacture)

> `name` comes from a naming series, for example `MAT-STE-.YYYY.-`

> Fields not in version 15: `is_additional_transfer_entry`, `subcontracting_inward_order`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `naming_series` | varchar | 140 | Series |
| `stock_entry_type` | varchar | 140 | Stock Entry Type |
| `outgoing_stock_entry` | varchar | 140 | Stock Entry (Outward GIT) |
| `source_stock_entry` | varchar | 140 | Source Stock Entry (Manufacture) |
| `purpose` | varchar | 140 | Purpose (`Material Issue`, `Material Receipt`, `Material Transfer`, `Material Transfer for Manufacture`, `Material Consumption for Manufacture`, `Manufacture`, `Repack`, `Send to Subcontractor`, `Disassemble`, `Receive from Customer`, `Return Raw Material to Customer`, `Subcontracting Delivery`, `Subcontracting Return`) |
| `company` | varchar | 140 | Company |
| `work_order` | varchar | 140 | Work Order |
| `purchase_order` | varchar | 140 | Purchase Order |
| `subcontracting_order` | varchar | 140 | Subcontracting Order |
| `delivery_note_no` | varchar | 140 | Delivery Note No |
| `sales_invoice_no` | varchar | 140 | Sales Invoice No |
| `purchase_receipt_no` | varchar | 140 | Purchase Receipt No |
| `posting_date` | date |  | Posting Date |
| `posting_time` | time | 6 | Posting Time |
| `set_posting_time` | tinyint |  | Edit Posting Date and Time |
| `inspection_required` | tinyint |  | Inspection Required |
| `from_bom` | tinyint |  | From BOM |
| `bom_no` | varchar | 140 | BOM No |
| `fg_completed_qty` | decimal | 21,9 | Finished Good Quantity |
| `use_multi_level_bom` | tinyint |  | Use Multi-Level BOM |
| `from_warehouse` | varchar | 140 | Default Source Warehouse |
| `source_warehouse_address` | varchar | 140 | Source Warehouse Address Link |
| `source_address_display` | longtext |  | Source Warehouse Address |
| `to_warehouse` | varchar | 140 | Default Target Warehouse |
| `target_warehouse_address` | varchar | 140 | Target Warehouse Address Link |
| `target_address_display` | longtext |  | Target Warehouse Address |
| `scan_barcode` | varchar | 140 | Scan Barcode |
| `total_incoming_value` | decimal | 21,9 | Total Incoming Value (Receipt) |
| `total_outgoing_value` | decimal | 21,9 | Total Outgoing Value (Consumption) |
| `value_difference` | decimal | 21,9 | Total Value Difference (Incoming - Outgoing) |
| `total_additional_costs` | decimal | 21,9 | Total Additional Costs |
| `supplier` | varchar | 140 | Supplier |
| `supplier_name` | varchar | 140 | Supplier Name |
| `supplier_address` | varchar | 140 | Supplier Address |
| `address_display` | longtext |  | Address |
| `select_print_heading` | varchar | 140 | Print Heading |
| `letter_head` | varchar | 140 | Letter Head |
| `is_opening` | varchar | 140 | Is Opening (`No`, `Yes`) |
| `project` | varchar | 140 | Project |
| `remarks` | text |  | Remarks |
| `per_transferred` | decimal | 21,9 | Per Transferred |
| `total_amount` | decimal | 21,9 | Total Amount |
| `job_card` | varchar | 140 | Job Card |
| `amended_from` | varchar | 140 | Amended From |
| `credit_note` | varchar | 140 | Credit Note |
| `pick_list` | varchar | 140 | Pick List |
| `add_to_transit` | tinyint |  | Add to Transit |
| `apply_putaway_rule` | tinyint |  | Apply Putaway Rule |
| `is_return` | tinyint |  | Is Return |
| `process_loss_qty` | decimal | 21,9 | Process Loss Qty |
| `process_loss_percentage` | decimal | 21,9 | % Process Loss |
| `asset_repair` | varchar | 140 | Asset Repair |
| `is_additional_transfer_entry` | tinyint |  | Is Additional Transfer Entry |
| `subcontracting_inward_order` | varchar | 140 | Subcontracting Inward Order |
| `cost_center` | varchar | 140 | Cost Center |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `stock_entry_type` | [`tabStock Entry Type`](#tabstock-entry-type) | matches name |
| `outgoing_stock_entry` | [`tabStock Entry`](#tabstock-entry) | matches name |
| `source_stock_entry` | [`tabStock Entry`](#tabstock-entry) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `work_order` | [`tabWork Order`](12-uretim.md#tabwork-order) | matches name |
| `purchase_order` | [`tabPurchase Order`](08-satinalma.md#tabpurchase-order) | matches name |
| `subcontracting_order` | [`tabSubcontracting Order`](13-fason.md#tabsubcontracting-order) | matches name |
| `delivery_note_no` | [`tabDelivery Note`](#tabdelivery-note) | matches name |
| `sales_invoice_no` | [`tabSales Invoice`](02-fatura-vergi.md#tabsales-invoice) | matches name |
| `purchase_receipt_no` | [`tabPurchase Receipt`](#tabpurchase-receipt) | matches name |
| `bom_no` | [`tabBOM`](12-uretim.md#tabbom) | matches name |
| `from_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `source_warehouse_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `to_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `target_warehouse_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `supplier` | [`tabSupplier`](08-satinalma.md#tabsupplier) | matches name |
| `supplier_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `letter_head` | [`tabLetter Head`](18-adres-iletisim.md#tabletter-head) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `job_card` | [`tabJob Card`](12-uretim.md#tabjob-card) | matches name |
| `amended_from` | [`tabStock Entry`](#tabstock-entry) | matches name |
| `credit_note` | [`tabJournal Entry`](01-genel-muhasebe.md#tabjournal-entry) | matches name |
| `pick_list` | [`tabPick List`](#tabpick-list) | matches name |
| `asset_repair` | [`tabAsset Repair`](14-duran-varlik.md#tabasset-repair) | matches name |
| `subcontracting_inward_order` | [`tabSubcontracting Inward Order`](13-fason.md#tabsubcontracting-inward-order) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `name` | [`tabStock Entry Detail`](#tabstock-entry-detail) | matches parent, parentfield = 'items' |
| `name` | [`tabLanded Cost Taxes and Charges`](#tablanded-cost-taxes-and-charges) | matches parent, parentfield = 'additional_costs' |

## tabStock Entry Detail

Lines of a stock entry

> Child table; it is linked to its parent document by the `parent` field.

> `name` is random and has no meaning.

> Fields not in version 15: `landed_cost_voucher_amount`, `customer_provided_item_cost`, `scio_detail`, `against_fg`, `secondary_item_type`, `bom_secondary_item`, `valuation_type`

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
| `s_warehouse` | varchar | 140 | Source Warehouse |
| `t_warehouse` | varchar | 140 | Target Warehouse |
| `item_code` | varchar | 140 | Item Code |
| `item_name` | varchar | 140 | Item Name |
| `description` | longtext |  | Description |
| `image` | text |  | Image |
| `qty` | decimal | 21,9 | Qty |
| `basic_rate` | decimal | 21,9 | Basic Rate (as per Stock UOM) |
| `basic_amount` | decimal | 21,9 | Basic Amount |
| `additional_cost` | decimal | 21,9 | Additional Cost |
| `amount` | decimal | 21,9 | Amount |
| `valuation_rate` | decimal | 21,9 | Valuation Rate |
| `uom` | varchar | 140 | UOM |
| `conversion_factor` | decimal | 21,9 | Conversion Factor |
| `stock_uom` | varchar | 140 | Stock UOM |
| `transfer_qty` | decimal | 21,9 | Qty as per Stock UOM |
| `retain_sample` | tinyint |  | Retain Sample |
| `sample_quantity` | int |  | Sample Quantity |
| `serial_no` | text |  | Serial No |
| `batch_no` | varchar | 140 | Batch No |
| `quality_inspection` | varchar | 140 | Quality Inspection |
| `expense_account` | varchar | 140 | Difference Account |
| `cost_center` | varchar | 140 | Cost Center |
| `allow_zero_valuation_rate` | tinyint |  | Allow Zero Valuation Rate |
| `actual_qty` | decimal | 21,9 | Actual Qty (at source/target) |
| `bom_no` | varchar | 140 | BOM No |
| `allow_alternative_item` | tinyint |  | Allow Alternative Item |
| `material_request` | varchar | 140 | Material Request |
| `material_request_item` | varchar | 140 | Material Request Item |
| `pick_list_item` | varchar | 140 | Pick List Item |
| `original_item` | varchar | 140 | Original Item |
| `subcontracted_item` | varchar | 140 | Subcontracted Item |
| `against_stock_entry` | varchar | 140 | Against Stock Entry |
| `ste_detail` | varchar | 140 | Stock Entry Child |
| `transferred_qty` | decimal | 21,9 | Transferred Qty |
| `item_group` | varchar | 140 | Item Group |
| `reference_purchase_receipt` | varchar | 140 | Reference Purchase Receipt |
| `project` | varchar | 140 | Project |
| `po_detail` | varchar | 140 | PO Supplied Item |
| `sco_rm_detail` | varchar | 140 | SCO Supplied Item |
| `set_basic_rate_manually` | tinyint |  | Set Basic Rate Manually |
| `putaway_rule` | varchar | 140 | Putaway Rule |
| `is_finished_item` | tinyint |  | Is Finished Item |
| `job_card_item` | varchar | 140 | Job Card Item |
| `has_item_scanned` | tinyint |  | Has Item Scanned |
| `serial_and_batch_bundle` | varchar | 140 | Serial and Batch Bundle |
| `use_serial_batch_fields` | tinyint |  | Use Serial No / Batch Fields |
| `landed_cost_voucher_amount` | decimal | 21,9 | Landed Cost Voucher Amount |
| `customer_provided_item_cost` | decimal | 21,9 | Customer Provided Item Cost |
| `scio_detail` | varchar | 140 | SCIO Detail |
| `against_fg` | varchar | 140 | Against Finished Good |
| `secondary_item_type` | varchar | 140 | Type (`Co-Product`, `By-Product`, `Scrap`, `Additional Finished Good`) |
| `bom_secondary_item` | varchar | 140 | BOM Secondary Item |
| `valuation_type` | varchar | 140 | Valuation Type (`Valuation Rate`, `% of Component Cost`, `Manual`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabStock Entry`](#tabstock-entry) | matches name, parenttype = 'Stock Entry' |
| `s_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `t_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `batch_no` | [`tabBatch`](#tabbatch) | matches name |
| `quality_inspection` | [`tabQuality Inspection`](11-kalite.md#tabquality-inspection) | matches name |
| `expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `bom_no` | [`tabBOM`](12-uretim.md#tabbom) | matches name |
| `material_request` | [`tabMaterial Request`](#tabmaterial-request) | matches name |
| `material_request_item` | [`tabMaterial Request Item`](#tabmaterial-request-item) | matches name |
| `pick_list_item` | [`tabPick List Item`](#tabpick-list-item) | matches name |
| `original_item` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `subcontracted_item` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `against_stock_entry` | [`tabStock Entry`](#tabstock-entry) | matches name |
| `reference_purchase_receipt` | [`tabPurchase Receipt`](#tabpurchase-receipt) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `putaway_rule` | [`tabPutaway Rule`](#tabputaway-rule) | matches name |
| `serial_and_batch_bundle` | [`tabSerial and Batch Bundle`](#tabserial-and-batch-bundle) | matches name |
| `against_fg` | [`tabSubcontracting Inward Order Item`](13-fason.md#tabsubcontracting-inward-order-item) | matches name |

## tabStock Entry Type

Stock entry types

> The user types the `name` value.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `purpose` | varchar | 140 | Purpose (`Material Issue`, `Material Receipt`, `Material Transfer`, `Material Transfer for Manufacture`, `Material Consumption for Manufacture`, `Manufacture`, `Repack`, `Send to Subcontractor`, `Disassemble`, `Receive from Customer`, `Return Raw Material to Customer`, `Subcontracting Delivery`, `Subcontracting Return`) |
| `add_to_transit` | tinyint |  | Add to Transit |
| `is_standard` | tinyint |  | Is Standard |

## tabMaterial Request

Material request (purchase, transfer, manufacture)

> `name` comes from a naming series, for example `MAT-MR-.YYYY.-`

> Fields not in version 15: `auto_created_via_reorder`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `naming_series` | varchar | 140 | Series |
| `title` | varchar | 140 | Title |
| `material_request_type` | varchar | 140 | Purpose (`Purchase`, `Material Transfer`, `Material Issue`, `Manufacture`, `Subcontracting`, `Customer Provided`) |
| `customer` | varchar | 140 | Customer |
| `schedule_date` | date |  | Required By |
| `company` | varchar | 140 | Company |
| `amended_from` | varchar | 140 | Amended From |
| `scan_barcode` | varchar | 140 | Scan Barcode |
| `transaction_date` | date |  | Transaction Date |
| `status` | varchar | 140 | Status (`Draft`, `Submitted`, `Stopped`, `Cancelled`, `Pending`, `Partially Ordered`, `Partially Received`, `Ordered`, `Issued`, `Transferred`, `Received`) |
| `per_ordered` | decimal | 21,9 | % Ordered |
| `per_received` | decimal | 21,9 | % Received |
| `letter_head` | varchar | 140 | Letter Head |
| `select_print_heading` | varchar | 140 | Print Heading |
| `tc_name` | varchar | 140 | Terms |
| `terms` | longtext |  | Terms and Conditions Content |
| `job_card` | varchar | 140 | Job Card |
| `set_warehouse` | varchar | 140 | Set Target Warehouse |
| `set_from_warehouse` | varchar | 140 | Set Source Warehouse |
| `transfer_status` | varchar | 140 | Transfer Status (`Not Started`, `In Transit`, `Completed`) |
| `work_order` | varchar | 140 | Work Order |
| `buying_price_list` | varchar | 140 | Price List |
| `auto_created_via_reorder` | tinyint |  | Auto Created (Reorder) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `amended_from` | [`tabMaterial Request`](#tabmaterial-request) | matches name |
| `letter_head` | [`tabLetter Head`](18-adres-iletisim.md#tabletter-head) | matches name |
| `tc_name` | [`tabTerms and Conditions`](06-satis.md#tabterms-and-conditions) | matches name |
| `job_card` | [`tabJob Card`](12-uretim.md#tabjob-card) | matches name |
| `set_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `set_from_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `work_order` | [`tabWork Order`](12-uretim.md#tabwork-order) | matches name |
| `buying_price_list` | [`tabPrice List`](05-fiyat-iskonto.md#tabprice-list) | matches name |
| `name` | [`tabMaterial Request Item`](#tabmaterial-request-item) | matches parent, parentfield = 'items' |

## tabMaterial Request Item

Item lines of a material request

> Child table; it is linked to its parent document by the `parent` field.

> `name` is random and has no meaning.

> Fields not in version 15: `reorder_level`, `reorder_qty`, `projected_on_hand`, `picked_qty`, `packed_item`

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
| `qty` | decimal | 21,9 | Quantity |
| `uom` | varchar | 140 | UOM |
| `conversion_factor` | decimal | 21,9 | UOM Conversion Factor |
| `stock_uom` | varchar | 140 | Stock UOM |
| `warehouse` | varchar | 140 | Target Warehouse |
| `schedule_date` | date |  | Required By |
| `rate` | decimal | 21,9 | Rate |
| `amount` | decimal | 21,9 | Amount |
| `stock_qty` | decimal | 21,9 | Stock Qty |
| `item_group` | varchar | 140 | Item Group |
| `brand` | varchar | 140 | Brand |
| `lead_time_date` | date |  | Lead Time Date |
| `sales_order` | varchar | 140 | Sales Order |
| `sales_order_item` | varchar | 140 | Sales Order Item |
| `project` | varchar | 140 | Project |
| `production_plan` | varchar | 140 | Production Plan |
| `material_request_plan_item` | varchar | 140 | Material Request Plan Item |
| `min_order_qty` | decimal | 21,9 | Min Order Qty |
| `projected_qty` | decimal | 21,9 | Projected Qty |
| `actual_qty` | decimal | 21,9 | Actual Qty |
| `ordered_qty` | decimal | 21,9 | Completed Qty |
| `expense_account` | varchar | 140 | Expense Account |
| `cost_center` | varchar | 140 | Cost Center |
| `page_break` | tinyint |  | Page Break |
| `received_qty` | decimal | 21,9 | Received Qty |
| `manufacturer` | varchar | 140 | Manufacturer |
| `manufacturer_part_no` | varchar | 140 | Manufacturer Part Number |
| `from_warehouse` | varchar | 140 | Source Warehouse |
| `bom_no` | varchar | 140 | BOM No |
| `job_card_item` | varchar | 140 | Job Card Item |
| `wip_composite_asset` | varchar | 140 | WIP Composite Asset |
| `price_list_rate` | decimal | 21,9 | Price List Rate |
| `reorder_level` | decimal | 21,9 | Reorder Level |
| `reorder_qty` | decimal | 21,9 | Reorder Qty |
| `projected_on_hand` | decimal | 21,9 | Projected On Hand |
| `picked_qty` | decimal | 21,9 | Picked Qty |
| `packed_item` | varchar | 140 | Packed Item |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabMaterial Request`](#tabmaterial-request) | matches name, parenttype = 'Material Request' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | matches name |
| `brand` | [`tabBrand`](09-stok-tanim.md#tabbrand) | matches name |
| `sales_order` | [`tabSales Order`](06-satis.md#tabsales-order) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `production_plan` | [`tabProduction Plan`](12-uretim.md#tabproduction-plan) | matches name |
| `expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `manufacturer` | [`tabManufacturer`](09-stok-tanim.md#tabmanufacturer) | matches name |
| `from_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `bom_no` | [`tabBOM`](12-uretim.md#tabbom) | matches name |
| `wip_composite_asset` | [`tabAsset`](14-duran-varlik.md#tabasset) | matches name |

## tabPurchase Receipt

Purchase receipt (goods receipt)

> `name` comes from a naming series, for example `MAT-PRE-.YYYY.-`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `naming_series` | varchar | 140 | Series |
| `supplier` | varchar | 140 | Supplier |
| `supplier_name` | varchar | 140 | Supplier Name |
| `supplier_delivery_note` | varchar | 140 | Supplier Delivery Note |
| `posting_date` | date |  | Date |
| `posting_time` | time | 6 | Posting Time |
| `set_posting_time` | tinyint |  | Edit Posting Date and Time |
| `company` | varchar | 140 | Company |
| `is_return` | tinyint |  | Is Return |
| `return_against` | varchar | 140 | Return Against Purchase Receipt |
| `supplier_address` | varchar | 140 | Supplier Address |
| `contact_person` | varchar | 140 | Contact Person |
| `address_display` | longtext |  | Address |
| `contact_display` | text |  | Contact |
| `contact_mobile` | text |  | Mobile No |
| `contact_email` | text |  | Contact Email |
| `shipping_address` | varchar | 140 | Shipping Address Template |
| `shipping_address_display` | longtext |  | Shipping Address |
| `currency` | varchar | 140 | Currency |
| `conversion_rate` | decimal | 21,9 | Exchange Rate |
| `use_transaction_date_exchange_rate` | tinyint |  | Use Transaction Date Exchange Rate |
| `buying_price_list` | varchar | 140 | Price List |
| `price_list_currency` | varchar | 140 | Price List Currency |
| `plc_conversion_rate` | decimal | 21,9 | Price List Exchange Rate |
| `ignore_pricing_rule` | tinyint |  | Ignore Pricing Rule |
| `set_warehouse` | varchar | 140 | Accepted Warehouse |
| `rejected_warehouse` | varchar | 140 | Rejected Warehouse |
| `is_subcontracted` | tinyint |  | Is Subcontracted |
| `supplier_warehouse` | varchar | 140 | Supplier Warehouse |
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
| `base_in_words` | varchar | 240 | In Words |
| `base_rounded_total` | decimal | 21,9 | Rounded Total |
| `grand_total` | decimal | 21,9 | Grand Total |
| `rounding_adjustment` | decimal | 21,9 | Rounding Adjustment |
| `rounded_total` | decimal | 21,9 | Rounded Total |
| `in_words` | varchar | 240 | In Words |
| `disable_rounded_total` | tinyint |  | Disable Rounded Total |
| `tc_name` | varchar | 140 | Terms |
| `terms` | longtext |  | Terms and Conditions |
| `status` | varchar | 140 | Status (`Draft`, `Partly Billed`, `To Bill`, `Completed`, `Return`, `Return Issued`, `Cancelled`, `Closed`) |
| `amended_from` | varchar | 140 | Amended From |
| `range` | varchar | 140 | Range |
| `project` | varchar | 140 | Project |
| `per_billed` | decimal | 21,9 | % Amount Billed |
| `auto_repeat` | varchar | 140 | Auto Repeat |
| `letter_head` | varchar | 140 | Letter Head |
| `select_print_heading` | varchar | 140 | Print Heading |
| `language` | varchar | 140 | Print Language |
| `group_same_items` | tinyint |  | Group same items |
| `instructions` | text |  | Instructions |
| `remarks` | text |  | Remarks |
| `transporter_name` | varchar | 140 | Transporter Name |
| `lr_no` | varchar | 140 | Vehicle Number |
| `lr_date` | date |  | Vehicle Date |
| `is_internal_supplier` | tinyint |  | Is Internal Supplier |
| `inter_company_reference` | varchar | 140 | Inter Company Reference |
| `scan_barcode` | varchar | 140 | Scan Barcode |
| `billing_address` | varchar | 140 | Billing Address |
| `billing_address_display` | longtext |  | Billing Address |
| `apply_putaway_rule` | tinyint |  | Apply Putaway Rule |
| `per_returned` | decimal | 21,9 | % Returned |
| `set_from_warehouse` | varchar | 140 | Set From Warehouse |
| `represents_company` | varchar | 140 | Represents Company |
| `cost_center` | varchar | 140 | Cost Center |
| `is_old_subcontracting_flow` | tinyint |  | Is Old Subcontracting Flow |
| `incoterm` | varchar | 140 | Incoterm |
| `named_place` | varchar | 140 | Named Place |
| `subcontracting_receipt` | varchar | 140 | Subcontracting Receipt |
| `dispatch_address` | varchar | 140 | Dispatch Address Template |
| `dispatch_address_display` | longtext |  | Dispatch Address |
| `title` | varchar | 140 | Title |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `supplier` | [`tabSupplier`](08-satinalma.md#tabsupplier) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `return_against` | [`tabPurchase Receipt`](#tabpurchase-receipt) | matches name |
| `supplier_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | matches name |
| `shipping_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `buying_price_list` | [`tabPrice List`](05-fiyat-iskonto.md#tabprice-list) | matches name |
| `price_list_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `set_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `rejected_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `supplier_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `tax_category` | [`tabTax Category`](02-fatura-vergi.md#tabtax-category) | matches name |
| `shipping_rule` | [`tabShipping Rule`](05-fiyat-iskonto.md#tabshipping-rule) | matches name |
| `taxes_and_charges` | [`tabPurchase Taxes and Charges Template`](02-fatura-vergi.md#tabpurchase-taxes-and-charges-template) | matches name |
| `tc_name` | [`tabTerms and Conditions`](06-satis.md#tabterms-and-conditions) | matches name |
| `amended_from` | [`tabPurchase Receipt`](#tabpurchase-receipt) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `auto_repeat` | [`tabAuto Repeat`](19-sistem.md#tabauto-repeat) | matches name |
| `letter_head` | [`tabLetter Head`](18-adres-iletisim.md#tabletter-head) | matches name |
| `inter_company_reference` | [`tabDelivery Note`](#tabdelivery-note) | matches name |
| `billing_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `set_from_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `represents_company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `incoterm` | [`tabIncoterm`](#tabincoterm) | matches name |
| `subcontracting_receipt` | [`tabSubcontracting Receipt`](13-fason.md#tabsubcontracting-receipt) | matches name |
| `dispatch_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `name` | [`tabPurchase Receipt Item`](#tabpurchase-receipt-item) | matches parent, parentfield = 'items' |
| `name` | [`tabPricing Rule Detail`](05-fiyat-iskonto.md#tabpricing-rule-detail) | matches parent, parentfield = 'pricing_rules' |
| `name` | [`tabPurchase Receipt Item Supplied`](08-satinalma.md#tabpurchase-receipt-item-supplied) | matches parent, parentfield = 'supplied_items' |
| `name` | [`tabPurchase Taxes and Charges`](02-fatura-vergi.md#tabpurchase-taxes-and-charges) | matches parent, parentfield = 'taxes' |
| `name` | [`tabItem Wise Tax Detail`](02-fatura-vergi.md#tabitem-wise-tax-detail) | matches parent, parentfield = 'item_wise_tax_details' |

## tabPurchase Receipt Item

Item lines of a purchase receipt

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
| `item_code` | varchar | 140 | Item Code |
| `supplier_part_no` | varchar | 140 | Supplier Part Number |
| `item_name` | varchar | 140 | Item Name |
| `description` | longtext |  | Description |
| `image` | text |  | Image |
| `received_qty` | decimal | 21,9 | Received Quantity |
| `qty` | decimal | 21,9 | Accepted Quantity |
| `rejected_qty` | decimal | 21,9 | Rejected Quantity |
| `uom` | varchar | 140 | UOM |
| `stock_uom` | varchar | 140 | Stock UOM |
| `conversion_factor` | decimal | 21,9 | Conversion Factor |
| `retain_sample` | tinyint |  | Retain Sample |
| `sample_quantity` | int |  | Sample Quantity |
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
| `is_fixed_asset` | tinyint |  | Is Fixed Asset |
| `purchase_order` | varchar | 140 | Purchase Order |
| `schedule_date` | date |  | Required By |
| `stock_qty` | decimal | 21,9 | Accepted Qty in Stock UOM |
| `item_tax_template` | varchar | 140 | Item Tax Template |
| `project` | varchar | 140 | Project |
| `cost_center` | varchar | 140 | Cost Center |
| `purchase_order_item` | varchar | 140 | Purchase Order Item |
| `allow_zero_valuation_rate` | tinyint |  | Allow Zero Valuation Rate |
| `bom` | varchar | 140 | BOM |
| `include_exploded_items` | tinyint |  | Include Exploded Items |
| `billed_amt` | decimal | 21,9 | Billed Amt |
| `landed_cost_voucher_amount` | decimal | 21,9 | Landed Cost Voucher Amount |
| `brand` | varchar | 140 | Brand |
| `item_group` | varchar | 140 | Item Group |
| `rm_supp_cost` | decimal | 21,9 | Raw Materials Supplied Cost |
| `item_tax_amount` | decimal | 21,9 | Item Tax Amount Included in Value |
| `valuation_rate` | decimal | 21,9 | Valuation Rate |
| `item_tax_rate` | longtext |  | Item Tax Rate |
| `page_break` | tinyint |  | Page Break |
| `material_request` | varchar | 140 | Material Request |
| `material_request_item` | varchar | 140 | Material Request Item |
| `expense_account` | varchar | 140 | Expense Account |
| `manufacturer` | varchar | 140 | Manufacturer |
| `manufacturer_part_no` | varchar | 140 | Manufacturer Part Number |
| `asset_location` | varchar | 140 | Asset Location |
| `asset_category` | varchar | 140 | Asset Category |
| `from_warehouse` | varchar | 140 | From Warehouse |
| `purchase_receipt_item` | varchar | 140 | Purchase Receipt Item |
| `putaway_rule` | varchar | 140 | Putaway Rule |
| `returned_qty` | decimal | 21,9 | Returned Qty in Stock UOM |
| `received_stock_qty` | decimal | 21,9 | Received Qty in Stock UOM |
| `stock_uom_rate` | decimal | 21,9 | Rate of Stock UOM |
| `delivery_note_item` | varchar | 140 | Delivery Note Item |
| `delivery_note_packed_item` | varchar | 140 | Delivery Note Packed Item |
| `margin_type` | varchar | 140 | Margin Type (`Percentage`, `Amount`) |
| `margin_rate_or_amount` | decimal | 21,9 | Margin Rate or Amount |
| `rate_with_margin` | decimal | 21,9 | Rate With Margin |
| `base_rate_with_margin` | decimal | 21,9 | Rate With Margin (Company Currency) |
| `purchase_invoice` | varchar | 140 | Purchase invoice |
| `purchase_invoice_item` | varchar | 140 | Purchase Invoice Item |
| `product_bundle` | varchar | 140 | Product Bundle |
| `provisional_expense_account` | varchar | 140 | Provisional Expense Account |
| `has_item_scanned` | tinyint |  | Has Item Scanned |
| `serial_and_batch_bundle` | varchar | 140 | Serial and Batch Bundle |
| `serial_no` | text |  | Serial No |
| `rejected_serial_no` | text |  | Rejected Serial No |
| `batch_no` | varchar | 140 | Batch No |
| `rejected_serial_and_batch_bundle` | varchar | 140 | Rejected Serial and Batch Bundle |
| `wip_composite_asset` | varchar | 140 | WIP Composite Asset |
| `sales_order` | varchar | 140 | Sales Order |
| `sales_order_item` | varchar | 140 | Sales Order Item |
| `subcontracting_receipt_item` | varchar | 140 | Subcontracting Receipt Item |
| `use_serial_batch_fields` | tinyint |  | Use Serial No / Batch Fields |
| `return_qty_from_rejected_warehouse` | tinyint |  | Return Qty from Rejected Warehouse |
| `sales_incoming_rate` | decimal | 21,9 | Sales Incoming Rate |
| `distributed_discount_amount` | decimal | 21,9 | Distributed Discount Amount |
| `mapped_additional_discount_amount` | decimal | 21,9 | Additional Discount per Stock Unit |
| `amount_difference_with_purchase_invoice` | decimal | 21,9 | Amount Difference with Purchase Invoice |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabPurchase Receipt`](#tabpurchase-receipt) | matches name, parenttype = 'Purchase Receipt' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `weight_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `rejected_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `quality_inspection` | [`tabQuality Inspection`](11-kalite.md#tabquality-inspection) | matches name |
| `purchase_order` | [`tabPurchase Order`](08-satinalma.md#tabpurchase-order) | matches name |
| `item_tax_template` | [`tabItem Tax Template`](02-fatura-vergi.md#tabitem-tax-template) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `bom` | [`tabBOM`](12-uretim.md#tabbom) | matches name |
| `brand` | [`tabBrand`](09-stok-tanim.md#tabbrand) | matches name |
| `item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | matches name |
| `material_request` | [`tabMaterial Request`](#tabmaterial-request) | matches name |
| `expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `manufacturer` | [`tabManufacturer`](09-stok-tanim.md#tabmanufacturer) | matches name |
| `asset_location` | [`tabLocation`](14-duran-varlik.md#tablocation) | matches name |
| `asset_category` | [`tabAsset Category`](14-duran-varlik.md#tabasset-category) | matches name |
| `from_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `putaway_rule` | [`tabPutaway Rule`](#tabputaway-rule) | matches name |
| `purchase_invoice` | [`tabPurchase Invoice`](02-fatura-vergi.md#tabpurchase-invoice) | matches name |
| `product_bundle` | [`tabProduct Bundle`](06-satis.md#tabproduct-bundle) | matches name |
| `provisional_expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `serial_and_batch_bundle` | [`tabSerial and Batch Bundle`](#tabserial-and-batch-bundle) | matches name |
| `batch_no` | [`tabBatch`](#tabbatch) | matches name |
| `rejected_serial_and_batch_bundle` | [`tabSerial and Batch Bundle`](#tabserial-and-batch-bundle) | matches name |
| `wip_composite_asset` | [`tabAsset`](14-duran-varlik.md#tabasset) | matches name |
| `sales_order` | [`tabSales Order`](06-satis.md#tabsales-order) | matches name |

## tabDelivery Note

Delivery note

> `name` comes from a naming series, for example `MAT-DN-.YYYY.-`

> Fields not in version 15: `delivery_trip`, `utm_medium`, `utm_content`, `utm_source`, `utm_campaign`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `naming_series` | varchar | 140 | Series |
| `customer` | varchar | 140 | Customer |
| `customer_name` | varchar | 140 | Customer Name |
| `amended_from` | varchar | 140 | Amended From |
| `company` | varchar | 140 | Company |
| `posting_date` | date |  | Date |
| `posting_time` | time | 6 | Posting Time |
| `set_posting_time` | tinyint |  | Edit Posting Date and Time |
| `is_return` | tinyint |  | Is Return |
| `issue_credit_note` | tinyint |  | Issue Credit Note |
| `return_against` | varchar | 140 | Return Against Delivery Note |
| `po_no` | text |  | Customer's Purchase Order No |
| `po_date` | date |  | Customer's Purchase Order Date |
| `shipping_address_name` | varchar | 140 | Shipping Address |
| `shipping_address` | longtext |  | Shipping Address |
| `contact_person` | varchar | 140 | Contact Person |
| `contact_display` | text |  | Contact |
| `contact_mobile` | text |  | Mobile No |
| `contact_email` | varchar | 140 | Contact Email |
| `customer_address` | varchar | 140 | Billing Address Name |
| `tax_id` | varchar | 140 | Tax ID |
| `address_display` | longtext |  | Billing Address |
| `company_address` | varchar | 140 | Company Address Name |
| `company_address_display` | longtext |  | Company Address |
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
| `tc_name` | varchar | 140 | Terms |
| `terms` | longtext |  | Terms and Conditions Details |
| `transporter` | varchar | 140 | Transporter |
| `driver` | varchar | 140 | Driver |
| `lr_no` | varchar | 140 | Transport Receipt No |
| `vehicle_no` | varchar | 140 | Vehicle No |
| `transporter_name` | varchar | 140 | Transporter Name |
| `driver_name` | varchar | 140 | Driver Name |
| `lr_date` | date |  | Transport Receipt Date |
| `project` | varchar | 140 | Project |
| `per_billed` | decimal | 21,9 | % Amount Billed |
| `customer_group` | varchar | 140 | Customer Group |
| `territory` | varchar | 140 | Territory |
| `letter_head` | varchar | 140 | Letter Head |
| `select_print_heading` | varchar | 140 | Print Heading |
| `language` | varchar | 140 | Print Language |
| `print_without_amount` | tinyint |  | Print Without Amount |
| `group_same_items` | tinyint |  | Group same items |
| `status` | varchar | 140 | Status (`Draft`, `To Bill`, `Partially Billed`, `Completed`, `Return`, `Return Issued`, `Cancelled`, `Closed`) |
| `per_installed` | decimal | 21,9 | % Installed |
| `installation_status` | varchar | 140 | Installation Status |
| `excise_page` | varchar | 140 | Excise Page Number |
| `instructions` | text |  | Instructions |
| `auto_repeat` | varchar | 140 | Auto Repeat |
| `sales_partner` | varchar | 140 | Sales Partner |
| `commission_rate` | decimal | 21,9 | Commission Rate (%) |
| `total_commission` | decimal | 21,9 | Total Commission |
| `is_internal_customer` | tinyint |  | Is Internal Customer |
| `inter_company_reference` | varchar | 140 | Inter Company Reference |
| `per_returned` | decimal | 21,9 | % Returned |
| `set_target_warehouse` | varchar | 140 | Set Target Warehouse |
| `represents_company` | varchar | 140 | Represents Company |
| `disable_rounded_total` | tinyint |  | Disable Rounded Total |
| `dispatch_address_name` | varchar | 140 | Dispatch Address Name |
| `dispatch_address` | longtext |  | Dispatch Address |
| `amount_eligible_for_commission` | decimal | 21,9 | Amount Eligible for Commission |
| `cost_center` | varchar | 140 | Cost Center |
| `incoterm` | varchar | 140 | Incoterm |
| `named_place` | varchar | 140 | Named Place |
| `delivery_trip` | varchar | 140 | Delivery Trip |
| `utm_medium` | varchar | 140 | Medium |
| `utm_content` | varchar | 140 | Content |
| `utm_source` | varchar | 140 | Source |
| `utm_campaign` | varchar | 140 | Campaign |
| `company_contact_person` | varchar | 140 | Company Contact Person |
| `title` | varchar | 140 | Title |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | matches name |
| `amended_from` | [`tabDelivery Note`](#tabdelivery-note) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `return_against` | [`tabDelivery Note`](#tabdelivery-note) | matches name |
| `shipping_address_name` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | matches name |
| `customer_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `company_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `selling_price_list` | [`tabPrice List`](05-fiyat-iskonto.md#tabprice-list) | matches name |
| `price_list_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `set_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `tax_category` | [`tabTax Category`](02-fatura-vergi.md#tabtax-category) | matches name |
| `shipping_rule` | [`tabShipping Rule`](05-fiyat-iskonto.md#tabshipping-rule) | matches name |
| `taxes_and_charges` | [`tabSales Taxes and Charges Template`](02-fatura-vergi.md#tabsales-taxes-and-charges-template) | matches name |
| `tc_name` | [`tabTerms and Conditions`](06-satis.md#tabterms-and-conditions) | matches name |
| `transporter` | [`tabSupplier`](08-satinalma.md#tabsupplier) | matches name |
| `driver` | [`tabDriver`](#tabdriver) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `customer_group` | [`tabCustomer Group`](06-satis.md#tabcustomer-group) | matches name |
| `territory` | [`tabTerritory`](06-satis.md#tabterritory) | matches name |
| `letter_head` | [`tabLetter Head`](18-adres-iletisim.md#tabletter-head) | matches name |
| `language` | [`tabLanguage`](18-adres-iletisim.md#tablanguage) | matches name |
| `auto_repeat` | [`tabAuto Repeat`](19-sistem.md#tabauto-repeat) | matches name |
| `sales_partner` | [`tabSales Partner`](06-satis.md#tabsales-partner) | matches name |
| `inter_company_reference` | [`tabPurchase Receipt`](#tabpurchase-receipt) | matches name |
| `set_target_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `represents_company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `dispatch_address_name` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `incoterm` | [`tabIncoterm`](#tabincoterm) | matches name |
| `delivery_trip` | [`tabDelivery Trip`](#tabdelivery-trip) | matches name |
| `company_contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | matches name |
| `name` | [`tabDelivery Note Item`](#tabdelivery-note-item) | matches parent, parentfield = 'items' |
| `name` | [`tabPricing Rule Detail`](05-fiyat-iskonto.md#tabpricing-rule-detail) | matches parent, parentfield = 'pricing_rules' |
| `name` | [`tabPacked Item`](#tabpacked-item) | matches parent, parentfield = 'packed_items' |
| `name` | [`tabSales Taxes and Charges`](02-fatura-vergi.md#tabsales-taxes-and-charges) | matches parent, parentfield = 'taxes' |
| `name` | [`tabSales Team`](06-satis.md#tabsales-team) | matches parent, parentfield = 'sales_team' |
| `name` | [`tabItem Wise Tax Detail`](02-fatura-vergi.md#tabitem-wise-tax-detail) | matches parent, parentfield = 'item_wise_tax_details' |

## tabDelivery Note Item

Item lines of a delivery note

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
| `item_code` | varchar | 140 | Item Code |
| `item_name` | varchar | 140 | Item Name |
| `customer_item_code` | varchar | 140 | Customer's Item Code |
| `description` | longtext |  | Description |
| `image` | text |  | Image |
| `qty` | decimal | 21,9 | Quantity |
| `stock_uom` | varchar | 140 | Stock UOM |
| `uom` | varchar | 140 | UOM |
| `conversion_factor` | decimal | 21,9 | UOM Conversion Factor |
| `stock_qty` | decimal | 21,9 | Qty in Stock UOM |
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
| `weight_per_unit` | decimal | 21,9 | Weight Per Unit |
| `total_weight` | decimal | 21,9 | Total Weight |
| `weight_uom` | varchar | 140 | Weight UOM |
| `warehouse` | varchar | 140 | Warehouse |
| `target_warehouse` | varchar | 140 | Target Warehouse |
| `quality_inspection` | varchar | 140 | Quality Inspection |
| `actual_qty` | decimal | 21,9 | Qty (Warehouse) |
| `actual_batch_qty` | decimal | 21,9 | Available Batch Qty at From Warehouse |
| `item_group` | varchar | 140 | Item Group |
| `brand` | varchar | 140 | Brand Name |
| `item_tax_rate` | text |  | Item Tax Rate |
| `expense_account` | varchar | 140 | Expense Account |
| `item_tax_template` | varchar | 140 | Item Tax Template |
| `cost_center` | varchar | 140 | Cost Center |
| `allow_zero_valuation_rate` | tinyint |  | Allow Zero Valuation Rate |
| `against_sales_order` | varchar | 140 | Against Sales Order |
| `against_sales_invoice` | varchar | 140 | Against Sales Invoice |
| `so_detail` | varchar | 140 | Against Sales Order Item |
| `si_detail` | varchar | 140 | Against Sales Invoice Item |
| `installed_qty` | decimal | 21,9 | Installed Qty |
| `billed_amt` | decimal | 21,9 | Billed Amt |
| `page_break` | tinyint |  | Page Break |
| `project` | varchar | 140 | Project |
| `dn_detail` | varchar | 140 | Against Delivery Note Item |
| `returned_qty` | decimal | 21,9 | Returned Qty in Stock UOM |
| `incoming_rate` | decimal | 21,9 | Incoming Rate |
| `stock_uom_rate` | decimal | 21,9 | Rate of Stock UOM |
| `grant_commission` | tinyint |  | Grant Commission |
| `pick_list_item` | varchar | 140 | Pick List Item |
| `purchase_order` | varchar | 140 | Purchase Order |
| `purchase_order_item` | varchar | 140 | Purchase Order Item |
| `has_item_scanned` | tinyint |  | Has Item Scanned |
| `material_request` | varchar | 140 | Material Request |
| `material_request_item` | varchar | 140 | Material Request Item |
| `received_qty` | decimal | 21,9 | Received Qty |
| `packed_qty` | decimal | 21,9 | Packed Qty |
| `serial_and_batch_bundle` | varchar | 140 | Serial and Batch Bundle |
| `serial_no` | text |  | Serial No |
| `batch_no` | varchar | 140 | Batch No |
| `use_serial_batch_fields` | tinyint |  | Use Serial No / Batch Fields |
| `distributed_discount_amount` | decimal | 21,9 | Distributed Discount Amount |
| `mapped_additional_discount_amount` | decimal | 21,9 | Additional Discount per Stock Unit |
| `company_total_stock` | decimal | 21,9 | Qty (Company) |
| `against_pick_list` | varchar | 140 | Against Pick List |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabDelivery Note`](#tabdelivery-note) | matches name, parenttype = 'Delivery Note' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `weight_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `target_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `quality_inspection` | [`tabQuality Inspection`](11-kalite.md#tabquality-inspection) | matches name |
| `item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | matches name |
| `brand` | [`tabBrand`](09-stok-tanim.md#tabbrand) | matches name |
| `expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `item_tax_template` | [`tabItem Tax Template`](02-fatura-vergi.md#tabitem-tax-template) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `against_sales_order` | [`tabSales Order`](06-satis.md#tabsales-order) | matches name |
| `against_sales_invoice` | [`tabSales Invoice`](02-fatura-vergi.md#tabsales-invoice) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `purchase_order` | [`tabPurchase Order`](08-satinalma.md#tabpurchase-order) | matches name |
| `material_request` | [`tabMaterial Request`](#tabmaterial-request) | matches name |
| `serial_and_batch_bundle` | [`tabSerial and Batch Bundle`](#tabserial-and-batch-bundle) | matches name |
| `batch_no` | [`tabBatch`](#tabbatch) | matches name |
| `against_pick_list` | [`tabPick List`](#tabpick-list) | matches name |

## tabPacked Item

Components of product bundles on selling documents

> Child table; it is linked to its parent document by the `parent` field.

> Fields not in version 15: `sales_order_packed_item`, `return_against_packed_item`, `requested_qty`, `reserve_stock`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `parent` | varchar | 140 | Name of the parent record |
| `parenttype` | varchar | 140 | Document type of the parent record |
| `parentfield` | varchar | 140 | Name of the child table field on the parent |
| `idx` | int |  | Line number |
| `parent_item` | varchar | 140 | Parent Item |
| `item_code` | varchar | 140 | Item Code |
| `item_name` | varchar | 140 | Item Name |
| `description` | longtext |  | Description |
| `warehouse` | varchar | 140 | From Warehouse |
| `target_warehouse` | varchar | 140 | To Warehouse (Optional) |
| `qty` | decimal | 21,9 | Qty |
| `serial_no` | text |  | Serial No |
| `batch_no` | varchar | 140 | Batch No |
| `actual_qty` | decimal | 21,9 | Actual Qty |
| `projected_qty` | decimal | 21,9 | Projected Qty |
| `uom` | varchar | 140 | UOM |
| `page_break` | tinyint |  | Page Break |
| `prevdoc_doctype` | varchar | 140 | Prevdoc DocType |
| `parent_detail_docname` | varchar | 140 | Name of the parent line |
| `sales_order_packed_item` | varchar | 140 | Sales Order Packed Item |
| `return_against_packed_item` | varchar | 140 | Return Against Packed Item |
| `actual_batch_qty` | decimal | 21,9 | Actual Batch Quantity |
| `incoming_rate` | decimal | 21,9 | Incoming Rate |
| `conversion_factor` | decimal | 21,9 | Conversion Factor |
| `rate` | decimal | 21,9 | Rate |
| `ordered_qty` | decimal | 21,9 | Ordered Qty |
| `picked_qty` | decimal | 21,9 | Picked Qty |
| `packed_qty` | decimal | 21,9 | Packed Qty |
| `received_qty` | decimal | 21,9 | Received Qty |
| `serial_and_batch_bundle` | varchar | 140 | Serial and Batch Bundle |
| `use_serial_batch_fields` | tinyint |  | Use Serial No / Batch Fields |
| `delivered_by_supplier` | tinyint |  | Supplier delivers to Customer |
| `requested_qty` | decimal | 21,9 | Requested Qty |
| `reserve_stock` | tinyint |  | Reserve Stock |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabPOS Invoice`](04-perakende.md#tabpos-invoice) | matches name, parenttype = 'POS Invoice' |
| `parent` | [`tabSales Invoice`](02-fatura-vergi.md#tabsales-invoice) | matches name, parenttype = 'Sales Invoice' |
| `parent` | [`tabQuotation`](06-satis.md#tabquotation) | matches name, parenttype = 'Quotation' |
| `parent` | [`tabSales Order`](06-satis.md#tabsales-order) | matches name, parenttype = 'Sales Order' |
| `parent` | [`tabDelivery Note`](#tabdelivery-note) | matches name, parenttype = 'Delivery Note' |
| `parent_item` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `target_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `batch_no` | [`tabBatch`](#tabbatch) | matches name |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `serial_and_batch_bundle` | [`tabSerial and Batch Bundle`](#tabserial-and-batch-bundle) | matches name |

## tabStock Reconciliation

Stock count and adjustment

> `name` comes from a naming series, for example `MAT-RECO-.YYYY.-`

> Fields not in version 15: `is_made_from_valuation_comparison`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `naming_series` | varchar | 140 | Series |
| `company` | varchar | 140 | Company |
| `purpose` | varchar | 140 | Purpose (`Opening Stock`, `Stock Reconciliation`, `Adjustment Entry`) |
| `is_made_from_valuation_comparison` | tinyint |  | Made from Stock Valuation Comparison |
| `posting_date` | date |  | Posting Date |
| `posting_time` | time | 6 | Posting Time |
| `set_posting_time` | tinyint |  | Edit Posting Date and Time |
| `expense_account` | varchar | 140 | Difference Account |
| `cost_center` | varchar | 140 | Cost Center |
| `difference_amount` | decimal | 21,9 | Difference Amount |
| `amended_from` | varchar | 140 | Amended From |
| `scan_barcode` | varchar | 140 | Scan Barcode |
| `scan_mode` | tinyint |  | Scan Mode |
| `set_warehouse` | varchar | 140 | Default Warehouse |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `amended_from` | [`tabStock Reconciliation`](#tabstock-reconciliation) | matches name |
| `set_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `name` | [`tabStock Reconciliation Item`](#tabstock-reconciliation-item) | matches parent, parentfield = 'items' |

## tabStock Reconciliation Item

Lines of a stock reconciliation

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
| `barcode` | varchar | 140 | Barcode |
| `item_code` | varchar | 140 | Item Code |
| `item_name` | varchar | 140 | Item Name |
| `warehouse` | varchar | 140 | Warehouse |
| `qty` | decimal | 21,9 | Quantity |
| `stock_uom` | varchar | 140 | Stock UOM |
| `valuation_rate` | decimal | 21,9 | Valuation Rate |
| `amount` | decimal | 21,9 | Amount |
| `serial_no` | longtext |  | Serial No |
| `current_qty` | decimal | 21,9 | Current Qty |
| `current_serial_no` | longtext |  | Current Serial No |
| `current_valuation_rate` | decimal | 21,9 | Current Valuation Rate |
| `current_amount` | decimal | 21,9 | Current Amount |
| `quantity_difference` | varchar | 140 | Quantity Difference |
| `amount_difference` | decimal | 21,9 | Amount Difference |
| `batch_no` | varchar | 140 | Batch No |
| `allow_zero_valuation_rate` | tinyint |  | Allow Zero Valuation Rate |
| `has_item_scanned` | varchar | 140 | Has Item Scanned |
| `serial_and_batch_bundle` | varchar | 140 | Serial / Batch Bundle |
| `current_serial_and_batch_bundle` | varchar | 140 | Current Serial / Batch Bundle |
| `item_group` | varchar | 140 | Item Group |
| `use_serial_batch_fields` | tinyint |  | Use Serial No / Batch Fields |
| `reconcile_all_serial_batch` | tinyint |  | Reconcile All Serial Nos / Batches |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabStock Reconciliation`](#tabstock-reconciliation) | matches name, parenttype = 'Stock Reconciliation' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `batch_no` | [`tabBatch`](#tabbatch) | matches name |
| `serial_and_batch_bundle` | [`tabSerial and Batch Bundle`](#tabserial-and-batch-bundle) | matches name |
| `current_serial_and_batch_bundle` | [`tabSerial and Batch Bundle`](#tabserial-and-batch-bundle) | matches name |
| `item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | matches name |

## tabStock Reservation Entry

Stock reservations

> `name` comes from a naming series, for example `MAT-SRE-.YYYY.-.#####`

> Fields not in version 15: `consumed_qty`, `transferred_qty`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `item_code` | varchar | 140 | Item Code |
| `warehouse` | varchar | 140 | Warehouse |
| `voucher_type` | varchar | 140 | Voucher Type (`Sales Order`, `Work Order`, `Subcontracting Inward Order`, `Production Plan`, `Subcontracting Order`) |
| `voucher_no` | varchar | 140 | Voucher No; document type is in `voucher_type` |
| `voucher_detail_no` | varchar | 140 | Voucher Detail No |
| `stock_uom` | varchar | 140 | Stock UOM |
| `project` | varchar | 140 | Project |
| `company` | varchar | 140 | Company |
| `reserved_qty` | decimal | 21,9 | Reserved Qty |
| `status` | varchar | 140 | Status (`Draft`, `Partially Reserved`, `Reserved`, `Partially Delivered`, `Partially Used`, `Delivered`, `Cancelled`, `Closed`) |
| `delivered_qty` | decimal | 21,9 | Delivered Qty |
| `amended_from` | varchar | 140 | Amended From |
| `available_qty` | decimal | 21,9 | Available Qty to Reserve |
| `voucher_qty` | decimal | 21,9 | Voucher Qty |
| `has_serial_no` | tinyint |  | Has Serial No |
| `has_batch_no` | tinyint |  | Has Batch No |
| `reservation_based_on` | varchar | 140 | Reservation Based On (`Qty`, `Serial and Batch`) |
| `from_voucher_type` | varchar | 140 | From Voucher Type (`Pick List`, `Purchase Receipt`, `Stock Entry`, `Work Order`, `Production Plan`, `Subcontracting Inward Order`) |
| `from_voucher_detail_no` | varchar | 140 | From Voucher Detail No |
| `from_voucher_no` | varchar | 140 | From Voucher No; document type is in `from_voucher_type` |
| `consumed_qty` | decimal | 21,9 | Consumed Qty |
| `transferred_qty` | decimal | 21,9 | Transferred Qty |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `amended_from` | [`tabStock Reservation Entry`](#tabstock-reservation-entry) | matches name |
| `name` | [`tabSerial and Batch Entry`](#tabserial-and-batch-entry) | matches parent, parentfield = 'sb_entries' |

## tabBatch

Batches (lots)

> `name` is taken from the `batch_id` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `disabled` | tinyint |  | Disabled |
| `batch_id` | varchar | 140 | Batch ID |
| `item` | varchar | 140 | Item |
| `image` | text |  | Image |
| `parent_batch` | varchar | 140 | Parent Batch |
| `manufacturing_date` | date |  | Manufacturing Date |
| `expiry_date` | date |  | Expiry Date |
| `supplier` | varchar | 140 | Supplier |
| `reference_doctype` | varchar | 140 | Source Document Type |
| `reference_name` | varchar | 140 | Source Document Name; document type is in `reference_doctype` |
| `description` | text |  | Batch Description |
| `item_name` | varchar | 140 | Item Name |
| `batch_qty` | decimal | 21,9 | Batch Quantity |
| `stock_uom` | varchar | 140 | Batch UOM |
| `qty_to_produce` | decimal | 21,9 | Qty To Produce |
| `produced_qty` | decimal | 21,9 | Produced Qty |
| `use_batchwise_valuation` | tinyint |  | Use Batch-wise Valuation |
| `allow_negative_stock_for_batch` | tinyint |  | Allow Negative Stock for Batch |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `item` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `parent_batch` | [`tabBatch`](#tabbatch) | matches name |
| `supplier` | [`tabSupplier`](08-satinalma.md#tabsupplier) | matches name |
| `reference_doctype` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |

## tabSerial No

Serial numbers

> `name` is taken from the `serial_no` field.

> Fields not in version 15: `reference_doctype`, `reference_name`, `posting_date`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `serial_no` | varchar | 140 | Serial No |
| `item_code` | varchar | 140 | Item Code |
| `item_name` | varchar | 140 | Item Name |
| `description` | text |  | Description |
| `item_group` | varchar | 140 | Item Group |
| `brand` | varchar | 140 | Brand |
| `asset` | varchar | 140 | Asset |
| `asset_status` | varchar | 140 | Asset Status (`Issue`, `Receipt`, `Transfer`) |
| `location` | varchar | 140 | Location |
| `employee` | varchar | 140 | Employee |
| `maintenance_status` | varchar | 140 | Maintenance Status (`Under Warranty`, `Out of Warranty`, `Under AMC`, `Out of AMC`) |
| `warranty_period` | int |  | Warranty Period (Days) |
| `warranty_expiry_date` | date |  | Warranty Expiry Date |
| `amc_expiry_date` | date |  | AMC Expiry Date |
| `company` | varchar | 140 | Company |
| `work_order` | varchar | 140 | Work Order |
| `warehouse` | varchar | 140 | Warehouse |
| `batch_no` | varchar | 140 | Batch No |
| `purchase_rate` | decimal | 21,9 | Incoming Rate |
| `status` | varchar | 140 | Status (`Active`, `Inactive`, `Consumed`, `Delivered`, `Expired`) |
| `customer` | varchar | 140 | Customer |
| `reference_doctype` | varchar | 140 | Source Document Type |
| `reference_name` | varchar | 140 | Source Document Name; document type is in `reference_doctype` |
| `posting_date` | date |  | Posting Date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | matches name |
| `brand` | [`tabBrand`](09-stok-tanim.md#tabbrand) | matches name |
| `asset` | [`tabAsset`](14-duran-varlik.md#tabasset) | matches name |
| `location` | [`tabLocation`](14-duran-varlik.md#tablocation) | matches name |
| `employee` | [`tabEmployee`](17-sirket-personel.md#tabemployee) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `work_order` | [`tabWork Order`](12-uretim.md#tabwork-order) | matches name |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `batch_no` | [`tabBatch`](#tabbatch) | matches name |
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | matches name |
| `reference_doctype` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |

## tabSerial and Batch Bundle

Serial and batch bundle of a document line

> `name` is random and has no meaning.

> Fields not in version 15: `is_packed`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `company` | varchar | 140 | Company |
| `item_group` | varchar | 140 | Item Group |
| `has_serial_no` | tinyint |  | Has Serial No |
| `item_code` | varchar | 140 | Item Code |
| `item_name` | varchar | 140 | Item Name |
| `has_batch_no` | tinyint |  | Has Batch No |
| `voucher_type` | varchar | 140 | Voucher Type |
| `voucher_no` | varchar | 140 | Voucher No; document type is in `voucher_type` |
| `is_cancelled` | tinyint |  | Is Cancelled |
| `amended_from` | varchar | 140 | Amended From |
| `avg_rate` | decimal | 21,9 | Average unit rate |
| `total_amount` | decimal | 21,9 | Total Amount |
| `total_qty` | decimal | 21,9 | Total Qty |
| `warehouse` | varchar | 140 | Warehouse |
| `type_of_transaction` | varchar | 140 | Type of Transaction (`Inward`, `Outward`, `Maintenance`, `Asset Repair`) |
| `is_rejected` | tinyint |  | Is Rejected |
| `voucher_detail_no` | varchar | 140 | Voucher Detail No |
| `returned_against` | varchar | 140 | Returned Against |
| `naming_series` | varchar | 140 | Naming Series |
| `is_packed` | tinyint |  | Is Packed |
| `posting_datetime` | datetime | 6 | Posting Datetime |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | matches name |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `voucher_type` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |
| `amended_from` | [`tabSerial and Batch Bundle`](#tabserial-and-batch-bundle) | matches name |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `name` | [`tabSerial and Batch Entry`](#tabserial-and-batch-entry) | matches parent, parentfield = 'entries' |

## tabSerial and Batch Entry

Serial and batch lines in a bundle

> Child table; it is linked to its parent document by the `parent` field.

> Fields not in version 15: `reference_for_reservation`, `fg_serial_no`, `fg_batch_no`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `parent` | varchar | 140 | Name of the parent record |
| `parenttype` | varchar | 140 | Document type of the parent record |
| `parentfield` | varchar | 140 | Name of the child table field on the parent |
| `idx` | int |  | Line number |
| `serial_no` | varchar | 140 | Serial No |
| `batch_no` | varchar | 140 | Batch No |
| `qty` | decimal | 21,9 | Qty |
| `warehouse` | varchar | 140 | Warehouse |
| `incoming_rate` | decimal | 21,9 | Valuation Rate |
| `outgoing_rate` | decimal | 21,9 | Outgoing Rate |
| `stock_value_difference` | decimal | 21,9 | Change in Stock Value |
| `is_outward` | tinyint |  | Is Outward |
| `stock_queue` | text |  | FIFO Stock Queue (qty, rate) |
| `delivered_qty` | decimal | 21,9 | Delivered Qty |
| `reference_for_reservation` | varchar | 140 | Reference for Reservation |
| `posting_datetime` | datetime | 6 | Posting Datetime |
| `voucher_type` | varchar | 140 | Voucher Type |
| `voucher_no` | varchar | 140 | Voucher No |
| `voucher_detail_no` | varchar | 140 | Voucher Detail No |
| `type_of_transaction` | varchar | 140 | Type of Transaction |
| `is_cancelled` | tinyint |  | Is Cancelled |
| `item_code` | varchar | 140 | Item Code |
| `fg_serial_no` | varchar | 140 | Finished Good Serial No |
| `fg_batch_no` | varchar | 140 | Finished Good Batch No |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabSerial and Batch Bundle`](#tabserial-and-batch-bundle) | matches name, parenttype = 'Serial and Batch Bundle' |
| `parent` | [`tabStock Reservation Entry`](#tabstock-reservation-entry) | matches name, parenttype = 'Stock Reservation Entry' |
| `serial_no` | [`tabSerial No`](#tabserial-no) | matches name |
| `batch_no` | [`tabBatch`](#tabbatch) | matches name |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `fg_serial_no` | [`tabSerial No`](#tabserial-no) | matches name |
| `fg_batch_no` | [`tabBatch`](#tabbatch) | matches name |

## tabPick List

Warehouse pick list

> `name` comes from a naming series, for example `STO-PICK-.YYYY.-`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `company` | varchar | 140 | Company |
| `parent_warehouse` | varchar | 140 | Warehouse |
| `customer` | varchar | 140 | Customer |
| `work_order` | varchar | 140 | Work Order |
| `for_qty` | decimal | 21,9 | Qty of Finished Goods Item |
| `amended_from` | varchar | 140 | Amended From |
| `purpose` | varchar | 140 | Purpose (`Material Transfer for Manufacture`, `Material Transfer`, `Delivery`) |
| `material_request` | varchar | 140 | Material Request |
| `naming_series` | varchar | 140 | Series |
| `group_same_items` | tinyint |  | Group same items |
| `scan_barcode` | varchar | 140 | Scan Barcode |
| `scan_mode` | tinyint |  | Scan Mode |
| `prompt_qty` | tinyint |  | Prompt Qty |
| `customer_name` | varchar | 140 | Customer Name |
| `status` | varchar | 140 | Status (`Draft`, `Open`, `Partly Delivered`, `Partially Transferred`, `Completed`, `Cancelled`) |
| `consider_rejected_warehouses` | tinyint |  | Consider Rejected Warehouses |
| `pick_manually` | tinyint |  | Pick Manually |
| `ignore_pricing_rule` | tinyint |  | Ignore Pricing Rule |
| `delivery_status` | varchar | 140 | Delivery Status (`Not Delivered`, `Fully Delivered`, `Partly Delivered`) |
| `per_delivered` | decimal | 21,9 | % Delivered |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `parent_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | matches name |
| `work_order` | [`tabWork Order`](12-uretim.md#tabwork-order) | matches name |
| `amended_from` | [`tabPick List`](#tabpick-list) | matches name |
| `material_request` | [`tabMaterial Request`](#tabmaterial-request) | matches name |
| `name` | [`tabPick List Item`](#tabpick-list-item) | matches parent, parentfield = 'locations' |

## tabPick List Item

Item and location lines of a pick list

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
| `qty` | decimal | 21,9 | Qty |
| `picked_qty` | decimal | 21,9 | Picked Qty (in Stock UOM) |
| `warehouse` | varchar | 140 | Warehouse |
| `item_name` | varchar | 140 | Item Name |
| `description` | text |  | Description |
| `serial_no` | text |  | Serial No |
| `batch_no` | varchar | 140 | Batch No |
| `stock_uom` | varchar | 140 | Stock UOM |
| `uom` | varchar | 140 | UOM |
| `conversion_factor` | decimal | 21,9 | UOM Conversion Factor |
| `stock_qty` | decimal | 21,9 | Qty (in Stock UOM) |
| `item_code` | varchar | 140 | Item |
| `sales_order` | varchar | 140 | Sales Order |
| `sales_order_item` | varchar | 140 | Sales Order Item |
| `material_request` | varchar | 140 | Material Request |
| `material_request_item` | varchar | 140 | Material Request Item |
| `item_group` | varchar | 140 | Item Group |
| `product_bundle_item` | varchar | 140 | Product Bundle Item |
| `serial_and_batch_bundle` | varchar | 140 | Serial and Batch Bundle |
| `stock_reserved_qty` | decimal | 21,9 | Stock Reserved Qty (in Stock UOM) |
| `use_serial_batch_fields` | tinyint |  | Use Serial No / Batch Fields |
| `delivered_qty` | decimal | 21,9 | Delivered Qty (in Stock UOM) |
| `transferred_qty` | decimal | 21,9 | Transferred Qty (in Stock UOM) |
| `actual_qty` | decimal | 21,9 | Qty (Warehouse) |
| `company_total_stock` | decimal | 21,9 | Qty (Company) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabPick List`](#tabpick-list) | matches name, parenttype = 'Pick List' |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `batch_no` | [`tabBatch`](#tabbatch) | matches name |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `sales_order` | [`tabSales Order`](06-satis.md#tabsales-order) | matches name |
| `material_request` | [`tabMaterial Request`](#tabmaterial-request) | matches name |
| `serial_and_batch_bundle` | [`tabSerial and Batch Bundle`](#tabserial-and-batch-bundle) | matches name |

## tabPutaway Rule

Putaway rules

> `name` comes from a naming series, for example `PUT-.####`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `item_code` | varchar | 140 | Item |
| `item_name` | varchar | 140 | Item Name |
| `warehouse` | varchar | 140 | Warehouse |
| `capacity` | decimal | 21,9 | Capacity |
| `stock_uom` | varchar | 140 | Stock UOM |
| `priority` | int |  | Priority |
| `company` | varchar | 140 | Company |
| `disable` | tinyint |  | Disable |
| `uom` | varchar | 140 | UOM |
| `stock_capacity` | decimal | 21,9 | Capacity in Stock UOM |
| `conversion_factor` | decimal | 21,9 | Conversion Factor |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |

## tabPacking Slip

Packing slip

> `name` comes from a naming series, for example `MAT-PAC-.YYYY.-.#####`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `delivery_note` | varchar | 140 | Delivery Note |
| `naming_series` | varchar | 140 | Series |
| `from_case_no` | int |  | From Package No. |
| `to_case_no` | int |  | To Package No. |
| `net_weight_pkg` | decimal | 21,9 | Net Weight |
| `net_weight_uom` | varchar | 140 | Net Weight UOM |
| `gross_weight_pkg` | decimal | 21,9 | Gross Weight |
| `gross_weight_uom` | varchar | 140 | Gross Weight UOM |
| `letter_head` | varchar | 140 | Letter Head |
| `amended_from` | varchar | 140 | Amended From |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `delivery_note` | [`tabDelivery Note`](#tabdelivery-note) | matches name |
| `net_weight_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `gross_weight_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `letter_head` | [`tabLetter Head`](18-adres-iletisim.md#tabletter-head) | matches name |
| `amended_from` | [`tabPacking Slip`](#tabpacking-slip) | matches name |
| `name` | [`tabPacking Slip Item`](#tabpacking-slip-item) | matches parent, parentfield = 'items' |

## tabPacking Slip Item

Item lines of a packing slip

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
| `item_name` | varchar | 140 | Item Name |
| `batch_no` | varchar | 140 | Batch No |
| `description` | longtext |  | Description |
| `qty` | decimal | 21,9 | Quantity |
| `net_weight` | decimal | 21,9 | Net Weight |
| `stock_uom` | varchar | 140 | UOM |
| `weight_uom` | varchar | 140 | Weight UOM |
| `page_break` | tinyint |  | Page Break |
| `dn_detail` | varchar | 140 | Delivery Note Item |
| `pi_detail` | varchar | 140 | Delivery Note Packed Item |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabPacking Slip`](#tabpacking-slip) | matches name, parenttype = 'Packing Slip' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `batch_no` | [`tabBatch`](#tabbatch) | matches name |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `weight_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |

## tabShipment

Shipment

> `name` comes from a naming series, for example `SHIPMENT-.#####`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `pickup_from_type` | varchar | 140 | Pickup from (`Company`, `Customer`, `Supplier`) |
| `pickup_company` | varchar | 140 | Company |
| `pickup_customer` | varchar | 140 | Customer |
| `pickup_supplier` | varchar | 140 | Supplier |
| `pickup` | varchar | 140 | Pickup from |
| `pickup_address_name` | varchar | 140 | Address |
| `pickup_address` | longtext |  | Pickup Address |
| `pickup_contact_name` | varchar | 140 | Contact |
| `pickup_contact_email` | varchar | 140 | Contact Email |
| `pickup_contact` | longtext |  | Pickup Contact |
| `delivery_to_type` | varchar | 140 | Delivery to (`Company`, `Customer`, `Supplier`) |
| `delivery_company` | varchar | 140 | Company |
| `delivery_customer` | varchar | 140 | Customer |
| `delivery_supplier` | varchar | 140 | Supplier |
| `delivery_to` | varchar | 140 | Delivery to |
| `delivery_address_name` | varchar | 140 | Address |
| `delivery_address` | longtext |  | Delivery Address |
| `delivery_contact_name` | varchar | 140 | Contact |
| `delivery_contact_email` | varchar | 140 | Contact Email |
| `delivery_contact` | longtext |  | Delivery Contact |
| `parcel_template` | varchar | 140 | Parcel Template |
| `pallets` | varchar | 140 | Pallets (`No`, `Yes`) |
| `value_of_goods` | decimal | 21,9 | Value of Goods |
| `pickup_date` | date |  | Pickup Date |
| `pickup_from` | time | 6 | Pickup from |
| `pickup_to` | time | 6 | Pickup to |
| `shipment_type` | varchar | 140 | Shipment Type (`Goods`, `Documents`) |
| `pickup_type` | varchar | 140 | Pickup Type (`Pickup`, `Self delivery`) |
| `description_of_content` | text |  | Description of Content |
| `service_provider` | varchar | 140 | Service Provider |
| `shipment_id` | varchar | 140 | Shipment ID |
| `shipment_amount` | decimal | 21,9 | Shipment Amount |
| `status` | varchar | 140 | Status (`Draft`, `Submitted`, `Booked`, `Cancelled`, `Completed`) |
| `tracking_url` | text |  | Tracking URL |
| `carrier` | varchar | 140 | Carrier |
| `carrier_service` | varchar | 140 | Carrier Service |
| `awb_number` | varchar | 140 | AWB Number |
| `tracking_status` | varchar | 140 | Tracking Status (`In Progress`, `Delivered`, `Returned`, `Lost`) |
| `tracking_status_info` | varchar | 140 | Tracking Status Info |
| `amended_from` | varchar | 140 | Amended From |
| `incoterm` | varchar | 140 | Incoterm |
| `pickup_contact_person` | varchar | 140 | Pickup Contact Person |
| `total_weight` | decimal | 21,9 | Total Weight (kg) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `pickup_company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `pickup_customer` | [`tabCustomer`](06-satis.md#tabcustomer) | matches name |
| `pickup_supplier` | [`tabSupplier`](08-satinalma.md#tabsupplier) | matches name |
| `pickup_address_name` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `pickup_contact_name` | [`tabContact`](18-adres-iletisim.md#tabcontact) | matches name |
| `delivery_company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `delivery_customer` | [`tabCustomer`](06-satis.md#tabcustomer) | matches name |
| `delivery_supplier` | [`tabSupplier`](08-satinalma.md#tabsupplier) | matches name |
| `delivery_address_name` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `delivery_contact_name` | [`tabContact`](18-adres-iletisim.md#tabcontact) | matches name |
| `parcel_template` | [`tabShipment Parcel Template`](#tabshipment-parcel-template) | matches name |
| `amended_from` | [`tabShipment`](#tabshipment) | matches name |
| `incoterm` | [`tabIncoterm`](#tabincoterm) | matches name |
| `pickup_contact_person` | [`tabUser`](19-sistem.md#tabuser) | matches name |
| `name` | [`tabShipment Parcel`](#tabshipment-parcel) | matches parent, parentfield = 'shipment_parcel' |
| `name` | [`tabShipment Delivery Note`](#tabshipment-delivery-note) | matches parent, parentfield = 'shipment_delivery_note' |

## tabShipment Delivery Note

Delivery notes in a shipment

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
| `delivery_note` | varchar | 140 | Delivery Note |
| `grand_total` | decimal | 21,9 | Value |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabShipment`](#tabshipment) | matches name, parenttype = 'Shipment' |
| `delivery_note` | [`tabDelivery Note`](#tabdelivery-note) | matches name |

## tabShipment Parcel

Parcels in a shipment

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
| `length` | decimal | 21,9 | Length (cm) |
| `width` | decimal | 21,9 | Width (cm) |
| `height` | decimal | 21,9 | Height (cm) |
| `weight` | decimal | 21,9 | Weight (kg) |
| `count` | int |  | Count |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabShipment`](#tabshipment) | matches name, parenttype = 'Shipment' |

## tabShipment Parcel Template

Parcel size templates

> `name` is taken from the `parcel_template_name` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `length` | decimal | 21,9 | Length (cm) |
| `width` | decimal | 21,9 | Width (cm) |
| `height` | decimal | 21,9 | Height (cm) |
| `weight` | decimal | 21,9 | Weight (kg) |
| `parcel_template_name` | varchar | 140 | Parcel Template Name |

## tabDelivery Trip

Delivery trip by vehicle

> `name` comes from a naming series, for example `MAT-DT-.YYYY.-`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `naming_series` | varchar | 140 | Series |
| `company` | varchar | 140 | Company |
| `email_notification_sent` | tinyint |  | Initial Email Notification Sent |
| `driver` | varchar | 140 | Driver |
| `driver_name` | varchar | 140 | Driver Name |
| `total_distance` | decimal | 21,9 | Total Estimated Distance |
| `uom` | varchar | 140 | Distance UOM |
| `vehicle` | varchar | 140 | Vehicle |
| `departure_time` | datetime | 6 | Departure Time |
| `status` | varchar | 140 | Status (`Draft`, `Scheduled`, `In Transit`, `Completed`, `Cancelled`) |
| `amended_from` | varchar | 140 | Amended From |
| `driver_address` | varchar | 140 | Driver Address |
| `driver_email` | varchar | 140 | Driver Email |
| `employee` | varchar | 140 | Employee |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `driver` | [`tabDriver`](#tabdriver) | matches name |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `vehicle` | [`tabVehicle`](#tabvehicle) | matches name |
| `amended_from` | [`tabDelivery Trip`](#tabdelivery-trip) | matches name |
| `driver_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `employee` | [`tabEmployee`](17-sirket-personel.md#tabemployee) | matches name |
| `name` | [`tabDelivery Stop`](#tabdelivery-stop) | matches parent, parentfield = 'delivery_stops' |

## tabDelivery Stop

Stops of a delivery trip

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
| `address` | varchar | 140 | Address Name |
| `locked` | tinyint |  | Locked |
| `customer_address` | text |  | Customer Address |
| `visited` | tinyint |  | Visited |
| `delivery_note` | varchar | 140 | Delivery Note |
| `grand_total` | decimal | 21,9 | Grand Total |
| `contact` | varchar | 140 | Contact Name |
| `email_sent_to` | varchar | 140 | Email sent to |
| `customer_contact` | text |  | Customer Contact |
| `distance` | decimal | 21,9 | Distance |
| `estimated_arrival` | datetime | 6 | Estimated Arrival |
| `lat` | decimal | 21,9 | Latitude |
| `uom` | varchar | 140 | UOM |
| `lng` | decimal | 21,9 | Longitude |
| `details` | longtext |  | Details |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabDelivery Trip`](#tabdelivery-trip) | matches name, parenttype = 'Delivery Trip' |
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | matches name |
| `address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `delivery_note` | [`tabDelivery Note`](#tabdelivery-note) | matches name |
| `contact` | [`tabContact`](18-adres-iletisim.md#tabcontact) | matches name |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |

## tabLanded Cost Voucher

Landed cost voucher (freight, customs)

> `name` comes from a naming series, for example `MAT-LCV-.YYYY.-`

> Fields not in version 15: `total_vendor_invoices_cost`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `naming_series` | varchar | 140 | Series |
| `company` | varchar | 140 | Company |
| `total_taxes_and_charges` | decimal | 21,9 | Total Landed Cost (Company Currency) |
| `distribute_charges_based_on` | varchar | 140 | Distribute Charges Based On (`Qty`, `Amount`, `Distribute Manually`) |
| `amended_from` | varchar | 140 | Amended From |
| `posting_date` | date |  | Posting Date |
| `total_vendor_invoices_cost` | decimal | 21,9 | Total Vendor Invoices Cost (Company Currency) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `amended_from` | [`tabLanded Cost Voucher`](#tablanded-cost-voucher) | matches name |
| `name` | [`tabLanded Cost Purchase Receipt`](#tablanded-cost-purchase-receipt) | matches parent, parentfield = 'purchase_receipts' |
| `name` | [`tabLanded Cost Item`](#tablanded-cost-item) | matches parent, parentfield = 'items' |
| `name` | [`tabLanded Cost Taxes and Charges`](#tablanded-cost-taxes-and-charges) | matches parent, parentfield = 'taxes' |
| `name` | [`tabLanded Cost Vendor Invoice`](#tablanded-cost-vendor-invoice) | matches parent, parentfield = 'vendor_invoices' |

## tabLanded Cost Item

Items the landed cost is allocated to

> Child table; it is linked to its parent document by the `parent` field.

> Fields not in version 15: `stock_entry_item`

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
| `description` | longtext |  | Description |
| `receipt_document_type` | varchar | 140 | Receipt Document Type (`Purchase Invoice`, `Purchase Receipt`, `Stock Entry`, `Subcontracting Receipt`) |
| `receipt_document` | varchar | 140 | Receipt Document; document type is in `receipt_document_type` |
| `qty` | decimal | 21,9 | Qty |
| `rate` | decimal | 21,9 | Rate |
| `amount` | decimal | 21,9 | Amount |
| `applicable_charges` | decimal | 21,9 | Applicable Charges |
| `purchase_receipt_item` | varchar | 140 | Purchase Receipt Item |
| `cost_center` | varchar | 140 | Cost Center |
| `is_fixed_asset` | tinyint |  | Is Fixed Asset |
| `stock_entry_item` | varchar | 140 | Stock Entry Item |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabLanded Cost Voucher`](#tablanded-cost-voucher) | matches name, parenttype = 'Landed Cost Voucher' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |

## tabLanded Cost Purchase Receipt

Purchase documents in a landed cost voucher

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
| `receipt_document_type` | varchar | 140 | Receipt Document Type (`Purchase Invoice`, `Purchase Receipt`, `Stock Entry`, `Subcontracting Receipt`) |
| `receipt_document` | varchar | 140 | Receipt Document; document type is in `receipt_document_type` |
| `supplier` | varchar | 140 | Supplier |
| `posting_date` | date |  | Posting Date |
| `grand_total` | decimal | 21,9 | Grand Total |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabLanded Cost Voucher`](#tablanded-cost-voucher) | matches name, parenttype = 'Landed Cost Voucher' |
| `supplier` | [`tabSupplier`](08-satinalma.md#tabsupplier) | matches name |

## tabLanded Cost Taxes and Charges

Landed cost charges

> Child table; it is linked to its parent document by the `parent` field.

> Fields not in version 15: `operating_component`, `item_row`, `work_order`, `cost_center`, `project`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `parent` | varchar | 140 | Name of the parent record |
| `parenttype` | varchar | 140 | Document type of the parent record |
| `parentfield` | varchar | 140 | Name of the child table field on the parent |
| `idx` | int |  | Line number |
| `description` | text |  | Description |
| `amount` | decimal | 21,9 | Amount |
| `expense_account` | varchar | 140 | Expense Account |
| `account_currency` | varchar | 140 | Account Currency |
| `exchange_rate` | decimal | 21,9 | Exchange Rate |
| `base_amount` | decimal | 21,9 | Amount (Company Currency) |
| `has_corrective_cost` | tinyint |  | Has Corrective Cost |
| `has_operating_cost` | tinyint |  | Has Operating Cost |
| `operation_id` | varchar | 140 | Operation ID |
| `qty` | decimal | 21,9 | Qty |
| `operating_component` | varchar | 140 | Operating Component |
| `item_row` | varchar | 140 | Item Row |
| `work_order` | varchar | 140 | Work Order |
| `subcontracting_order_cost` | varchar | 140 | Subcontracting Order Cost |
| `cost_center` | varchar | 140 | Cost Center |
| `project` | varchar | 140 | Project |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabLanded Cost Voucher`](#tablanded-cost-voucher) | matches name, parenttype = 'Landed Cost Voucher' |
| `parent` | [`tabStock Entry`](#tabstock-entry) | matches name, parenttype = 'Stock Entry' |
| `parent` | [`tabSubcontracting Order`](13-fason.md#tabsubcontracting-order) | matches name, parenttype = 'Subcontracting Order' |
| `parent` | [`tabSubcontracting Receipt`](13-fason.md#tabsubcontracting-receipt) | matches name, parenttype = 'Subcontracting Receipt' |
| `expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `account_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `work_order` | [`tabWork Order`](12-uretim.md#tabwork-order) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |

## tabLanded Cost Vendor Invoice

Vendor invoices of a landed cost voucher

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
| `vendor_invoice` | varchar | 140 | Vendor Invoice |
| `amount` | decimal | 21,9 | Amount (Company Currency) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabLanded Cost Voucher`](#tablanded-cost-voucher) | matches name, parenttype = 'Landed Cost Voucher' |
| `vendor_invoice` | [`tabPurchase Invoice`](02-fatura-vergi.md#tabpurchase-invoice) | matches name |

## tabRepost Item Valuation

Reposting of item valuation

> `name` is random and has no meaning.

> Fields not in version 15: `reposting_reference`, `repost_only_accounting_ledgers`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `item_code` | varchar | 140 | Item Code |
| `warehouse` | varchar | 140 | Warehouse |
| `posting_date` | date |  | Posting Date |
| `posting_time` | time | 6 | Posting Time |
| `status` | varchar | 140 | Status (`Queued`, `In Progress`, `Completed`, `Skipped`, `Failed`, `Cancelled`) |
| `amended_from` | varchar | 140 | Amended From |
| `error_log` | longtext |  | Error Log |
| `company` | varchar | 140 | Company |
| `voucher_type` | varchar | 140 | Voucher Type |
| `voucher_no` | varchar | 140 | Voucher No; document type is in `voucher_type` |
| `based_on` | varchar | 140 | Based On (`Transaction`, `Item and Warehouse`) |
| `allow_negative_stock` | tinyint |  | Allow Negative Stock |
| `via_landed_cost_voucher` | tinyint |  | Via Landed Cost Voucher |
| `allow_zero_rate` | tinyint |  | Allow Zero Rate |
| `items_to_be_repost` | longtext |  | Items to Be Repost |
| `current_index` | int |  | Current Index |
| `gl_reposting_index` | int |  | GL reposting index |
| `total_reposting_count` | int |  | No of Items to Repost |
| `recreate_stock_ledgers` | tinyint |  | Recreate Stock Ledgers |
| `reposting_reference` | varchar | 140 | Reposting Reference |
| `repost_only_accounting_ledgers` | tinyint |  | Repost Only Accounting Ledgers |
| `total_vouchers` | int |  | Total Ledgers |
| `vouchers_posted` | int |  | Ledgers Posted |
| `reposting_data_file` | text |  | Reposting Data File |
| `recalculate_valuation_rate` | tinyint |  | Recalculate Valuation Rate |
| `skip_unchanged_entries` | tinyint |  | Skip Unchanged Entries |
| `created_by_scheduler` | tinyint |  | Created by Scheduler |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `amended_from` | [`tabRepost Item Valuation`](#tabrepost-item-valuation) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `voucher_type` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |

## tabStock Closing Entry

Stock closing entry

> `name` comes from a naming series, for example `CBAL-.#####`

> Not in version 15, new in version 16.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `naming_series` | varchar | 140 | Naming Series |
| `company` | varchar | 140 | Company |
| `status` | varchar | 140 | Status (`Draft`, `Queued`, `In Progress`, `Completed`, `Outdated`, `Failed`, `Cancelled`) |
| `from_date` | date |  | From Date |
| `to_date` | date |  | To Date |
| `amended_from` | varchar | 140 | Amended From |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `amended_from` | [`tabStock Closing Entry`](#tabstock-closing-entry) | matches name |

## tabStock Closing Balance

Stock balances at closing

> Not in version 15, new in version 16.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `item_code` | varchar | 140 | Item Code |
| `warehouse` | varchar | 140 | Warehouse |
| `posting_date` | date |  | Posting Date |
| `posting_time` | time | 6 | Posting Time |
| `posting_datetime` | datetime | 6 | Posting Datetime |
| `actual_qty` | decimal | 21,9 | Qty Change |
| `valuation_rate` | decimal | 21,9 | Valuation Rate |
| `stock_value` | decimal | 21,9 | Balance Stock Value |
| `company` | varchar | 140 | Company |
| `stock_uom` | varchar | 140 | Stock UOM |
| `stock_value_difference` | decimal | 21,9 | Change in Stock Value |
| `item_name` | varchar | 140 | Item Name |
| `item_group` | varchar | 140 | Item Group |
| `stock_closing_entry` | varchar | 140 | Stock Closing Entry |
| `inventory_dimension_key` | text |  | Inventory Dimension key |
| `batch_no` | varchar | 140 | Batch No |
| `fifo_queue` | longtext |  | FIFO Queue |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | matches name |
| `stock_closing_entry` | [`tabStock Closing Entry`](#tabstock-closing-entry) | matches name |
| `batch_no` | [`tabBatch`](#tabbatch) | matches name |

## tabDriver

Drivers

> `name` comes from a naming series, for example `HR-DRI-.YYYY.-`

> Fields not in version 15: `user`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `naming_series` | varchar | 140 | Series |
| `full_name` | varchar | 140 | Full Name |
| `status` | varchar | 140 | Status (`Active`, `Suspended`, `Left`) |
| `transporter` | varchar | 140 | Transporter |
| `employee` | varchar | 140 | Employee |
| `cell_number` | varchar | 140 | Cellphone Number |
| `license_number` | varchar | 140 | License Number |
| `issuing_date` | date |  | Issuing Date |
| `expiry_date` | date |  | Expiry Date |
| `address` | varchar | 140 | Address |
| `user` | varchar | 140 | User |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `transporter` | [`tabSupplier`](08-satinalma.md#tabsupplier) | matches name |
| `employee` | [`tabEmployee`](17-sirket-personel.md#tabemployee) | matches name |
| `address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `user` | [`tabUser`](19-sistem.md#tabuser) | matches name |
| `name` | [`tabDriving License Category`](#tabdriving-license-category) | matches parent, parentfield = 'driving_license_category' |

## tabDriving License Category

Licence categories of a driver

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
| `class` | varchar | 140 | Driver licence class |
| `description` | varchar | 140 | Description |
| `issuing_date` | date |  | Issuing Date |
| `expiry_date` | date |  | Expiry Date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabDriver`](#tabdriver) | matches name, parenttype = 'Driver' |

## tabVehicle

Vehicles

> `name` is taken from the `license_plate` field.

> Fields not in version 15: `company`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `license_plate` | varchar | 140 | License Plate |
| `make` | varchar | 140 | Make |
| `model` | varchar | 140 | Model |
| `last_odometer` | int |  | Odometer Value (Last) |
| `acquisition_date` | date |  | Acquisition Date |
| `location` | varchar | 140 | Location |
| `chassis_no` | varchar | 140 | Chassis No |
| `vehicle_value` | decimal | 21,9 | Vehicle Value |
| `employee` | varchar | 140 | Employee |
| `insurance_company` | varchar | 140 | Insurance Company |
| `policy_no` | varchar | 140 | Policy No |
| `start_date` | date |  | Start Date |
| `end_date` | date |  | End Date |
| `fuel_type` | varchar | 140 | Fuel Type (`Petrol`, `Diesel`, `Natural Gas`, `Electric`) |
| `uom` | varchar | 140 | Fuel UOM |
| `carbon_check_date` | date |  | Last Carbon Check |
| `color` | varchar | 140 | Color |
| `wheels` | int |  | Wheels |
| `doors` | int |  | Doors |
| `amended_from` | varchar | 140 | Amended From |
| `company` | varchar | 140 | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `employee` | [`tabEmployee`](17-sirket-personel.md#tabemployee) | matches name |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `amended_from` | [`tabVehicle`](#tabvehicle) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |

## tabIncoterm

International delivery terms

> `name` is taken from the `code` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `code` | varchar | 3 | Code |
| `title` | varchar | 140 | Title |
| `description` | longtext |  | Description |
