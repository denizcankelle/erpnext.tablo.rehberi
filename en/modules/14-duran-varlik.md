# Fixed Assets

[← Home](../README.md) · [Türkçe](../../moduller/14-duran-varlik.md) · 26 tables

| Table | Description |
|---|---|
| [`tabAsset`](#tabasset) | Fixed asset master |
| [`tabAsset Category`](#tabasset-category) | Fixed asset categories |
| [`tabAsset Category Account`](#tabasset-category-account) | Accounting accounts of an asset category |
| [`tabAsset Finance Book`](#tabasset-finance-book) | Depreciation settings of an asset by finance book |
| [`tabAsset Depreciation Schedule`](#tabasset-depreciation-schedule) | Depreciation schedule of an asset |
| [`tabDepreciation Schedule`](#tabdepreciation-schedule) | Period lines of a depreciation schedule |
| [`tabAsset Shift Factor`](#tabasset-shift-factor) | Depreciation factors by shift |
| [`tabAsset Shift Allocation`](#tabasset-shift-allocation) | Shifts of an asset by period |
| [`tabAsset Movement`](#tabasset-movement) | Location and custodian movement of assets |
| [`tabAsset Movement Item`](#tabasset-movement-item) | Assets in a movement |
| [`tabAsset Value Adjustment`](#tabasset-value-adjustment) | Asset value adjustment |
| [`tabAsset Capitalization`](#tabasset-capitalization) | Capitalization of costs into an asset |
| [`tabAsset Capitalization Asset Item`](#tabasset-capitalization-asset-item) | Assets consumed in a capitalization |
| [`tabAsset Capitalization Service Item`](#tabasset-capitalization-service-item) | Services included in a capitalization |
| [`tabAsset Capitalization Stock Item`](#tabasset-capitalization-stock-item) | Stock items consumed in a capitalization |
| [`tabAsset Repair`](#tabasset-repair) | Asset repairs |
| [`tabAsset Repair Consumed Item`](#tabasset-repair-consumed-item) | Stock items used in a repair |
| [`tabAsset Repair Purchase Invoice`](#tabasset-repair-purchase-invoice) | Purchase invoices of a repair |
| [`tabAsset Maintenance`](#tabasset-maintenance) | Asset maintenance plan |
| [`tabAsset Maintenance Task`](#tabasset-maintenance-task) | Tasks in a maintenance plan |
| [`tabAsset Maintenance Log`](#tabasset-maintenance-log) | Asset maintenance performed |
| [`tabAsset Maintenance Team`](#tabasset-maintenance-team) | Maintenance teams |
| [`tabMaintenance Team Member`](#tabmaintenance-team-member) | Members of a maintenance team |
| [`tabAsset Activity`](#tabasset-activity) | Activity log of an asset |
| [`tabLocation`](#tablocation) | Locations of assets |
| [`tabLinked Location`](#tablinked-location) | Linked locations |

## tabAsset

Fixed asset master

> `name` comes from a naming series, for example `ACC-ASS-.YYYY.-`

> Fields not in version 15: `net_purchase_amount`, `asset_type`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `naming_series` | varchar | 140 | Series |
| `asset_name` | varchar | 140 | Asset Name |
| `item_code` | varchar | 140 | Item Code |
| `asset_category` | varchar | 140 | Asset Category |
| `asset_owner` | varchar | 140 | Asset Owner (`Company`, `Supplier`, `Customer`) |
| `asset_owner_company` | varchar | 140 | Asset Owner Company |
| `supplier` | varchar | 140 | Supplier |
| `customer` | varchar | 140 | Customer |
| `image` | text |  | Image |
| `company` | varchar | 140 | Company |
| `location` | varchar | 140 | Location |
| `custodian` | varchar | 140 | Custodian |
| `cost_center` | varchar | 140 | Cost Center |
| `department` | varchar | 140 | Department |
| `purchase_date` | date |  | Purchase Date |
| `disposal_date` | date |  | Disposal Date |
| `journal_entry_for_scrap` | varchar | 140 | Journal Entry for Scrap |
| `available_for_use_date` | date |  | Available for Use Date |
| `calculate_depreciation` | tinyint |  | Calculate Depreciation |
| `opening_accumulated_depreciation` | decimal | 21,9 | Opening Accumulated Depreciation |
| `depreciation_method` | varchar | 140 | Depreciation Method (`Straight Line`, `Double Declining Balance`, `Written Down Value`, `Manual`) |
| `value_after_depreciation` | decimal | 21,9 | Value After Depreciation |
| `total_number_of_depreciations` | int |  | Total Number of Depreciations |
| `frequency_of_depreciation` | int |  | Frequency of Depreciation (Months) |
| `next_depreciation_date` | date |  | Next Depreciation Date |
| `policy_number` | varchar | 140 | Policy number |
| `insurer` | varchar | 140 | Insurer |
| `insured_value` | varchar | 140 | Insured value |
| `insurance_start_date` | date |  | Insurance Start Date |
| `insurance_end_date` | date |  | Insurance End Date |
| `comprehensive_insurance` | varchar | 140 | Comprehensive Insurance |
| `maintenance_required` | tinyint |  | Maintenance Required |
| `status` | varchar | 140 | Status (`Draft`, `Submitted`, `Cancelled`, `Partially Depreciated`, `Fully Depreciated`, `Sold`, `Scrapped`, `In Maintenance`, `Out of Order`, `Issue`, `Receipt`, `Capitalized`, `Work In Progress`) |
| `booked_fixed_asset` | tinyint |  | Booked Fixed Asset |
| `purchase_receipt` | varchar | 140 | Purchase Receipt |
| `purchase_invoice` | varchar | 140 | Purchase invoice |
| `default_finance_book` | varchar | 140 | Default Finance Book |
| `amended_from` | varchar | 140 | Amended From |
| `split_from` | varchar | 140 | Split From |
| `asset_quantity` | int |  | Asset Quantity |
| `depr_entry_posting_status` | varchar | 140 | Depreciation Entry Posting Status (`Successful`, `Failed`) |
| `is_fully_depreciated` | tinyint |  | Is Fully Depreciated |
| `total_asset_cost` | decimal | 21,9 | Total Asset Cost |
| `additional_asset_cost` | decimal | 21,9 | Additional Asset Cost |
| `value_adjustment_amount` | decimal | 21,9 | Value Adjustment Amount |
| `purchase_amount` | decimal | 21,9 | Purchase Amount |
| `opening_number_of_booked_depreciations` | int |  | Opening Number of Booked Depreciations |
| `purchase_receipt_item` | varchar | 140 | Purchase Receipt Item |
| `purchase_invoice_item` | varchar | 140 | Purchase Invoice Item |
| `net_purchase_amount` | decimal | 21,9 | Net Purchase Amount |
| `asset_type` | varchar | 140 | Asset Type (`Existing Asset`, `Composite Asset`, `Composite Component`) |
| `item_name` | varchar | 140 | Item Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `asset_category` | [`tabAsset Category`](#tabasset-category) | matches name |
| `asset_owner_company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `supplier` | [`tabSupplier`](08-satinalma.md#tabsupplier) | matches name |
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `location` | [`tabLocation`](#tablocation) | matches name |
| `custodian` | [`tabEmployee`](17-sirket-personel.md#tabemployee) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `department` | [`tabDepartment`](17-sirket-personel.md#tabdepartment) | matches name |
| `journal_entry_for_scrap` | [`tabJournal Entry`](01-genel-muhasebe.md#tabjournal-entry) | matches name |
| `purchase_receipt` | [`tabPurchase Receipt`](10-stok-hareket.md#tabpurchase-receipt) | matches name |
| `purchase_invoice` | [`tabPurchase Invoice`](02-fatura-vergi.md#tabpurchase-invoice) | matches name |
| `default_finance_book` | [`tabFinance Book`](01-genel-muhasebe.md#tabfinance-book) | matches name |
| `amended_from` | [`tabAsset`](#tabasset) | matches name |
| `split_from` | [`tabAsset`](#tabasset) | matches name |
| `name` | [`tabAsset Finance Book`](#tabasset-finance-book) | matches parent, parentfield = 'finance_books' |

## tabAsset Category

Fixed asset categories

> `name` is taken from the `asset_category_name` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `asset_category_name` | varchar | 140 | Asset Category Name |
| `enable_cwip_accounting` | tinyint |  | Enable Capital Work in Progress Accounting |
| `non_depreciable_category` | tinyint |  | Non Depreciable Category |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `name` | [`tabAsset Finance Book`](#tabasset-finance-book) | matches parent, parentfield = 'finance_books' |
| `name` | [`tabAsset Category Account`](#tabasset-category-account) | matches parent, parentfield = 'accounts' |

## tabAsset Category Account

Accounting accounts of an asset category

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
| `company_name` | varchar | 140 | Company |
| `fixed_asset_account` | varchar | 140 | Fixed Asset Account |
| `accumulated_depreciation_account` | varchar | 140 | Accumulated Depreciation Account |
| `depreciation_expense_account` | varchar | 140 | Depreciation Expense Account |
| `capital_work_in_progress_account` | varchar | 140 | Capital Work In Progress Account |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabAsset Category`](#tabasset-category) | matches name, parenttype = 'Asset Category' |
| `company_name` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `fixed_asset_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `accumulated_depreciation_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `depreciation_expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `capital_work_in_progress_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |

## tabAsset Finance Book

Depreciation settings of an asset by finance book

> Child table; it is linked to its parent document by the `parent` field.

> Fields not in version 15: `increase_in_asset_life`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `parent` | varchar | 140 | Name of the parent record |
| `parenttype` | varchar | 140 | Document type of the parent record |
| `parentfield` | varchar | 140 | Name of the child table field on the parent |
| `idx` | int |  | Line number |
| `finance_book` | varchar | 140 | Finance Book |
| `depreciation_method` | varchar | 140 | Depreciation Method (`Straight Line`, `Double Declining Balance`, `Written Down Value`, `Manual`) |
| `total_number_of_depreciations` | int |  | Total Number of Depreciations |
| `frequency_of_depreciation` | int |  | Frequency of Depreciation (Months) |
| `depreciation_start_date` | date |  | Depreciation Posting Date |
| `expected_value_after_useful_life` | decimal | 21,9 | Salvage Value |
| `value_after_depreciation` | decimal | 21,9 | Value After Depreciation |
| `value_adjustment_amount` | decimal | 21,9 | Value Adjustment Amount |
| `rate_of_depreciation` | decimal | 21,9 | Rate of Depreciation (%) |
| `is_rate_of_depreciation_entered` | tinyint |  | Is Rate of Depreciation Entered |
| `salvage_value_percentage` | decimal | 21,9 | Salvage Value Percentage |
| `daily_prorata_based` | tinyint |  | Depreciate based on daily pro-rata |
| `shift_based` | tinyint |  | Depreciate based on shifts |
| `total_number_of_booked_depreciations` | int |  | Total Number of Booked Depreciations |
| `increase_in_asset_life` | int |  | Increase In Asset Life (Months) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabAsset`](#tabasset) | matches name, parenttype = 'Asset' |
| `parent` | [`tabAsset Category`](#tabasset-category) | matches name, parenttype = 'Asset Category' |
| `finance_book` | [`tabFinance Book`](01-genel-muhasebe.md#tabfinance-book) | matches name |

## tabAsset Depreciation Schedule

Depreciation schedule of an asset

> `name` comes from a naming series, for example `ACC-ADS-.YYYY.-`

> Fields not in version 15: `value_after_depreciation`, `net_purchase_amount`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `asset` | varchar | 140 | Asset |
| `naming_series` | varchar | 140 | Naming Series |
| `amended_from` | varchar | 140 | Amended From |
| `finance_book` | varchar | 140 | Finance Book |
| `depreciation_method` | varchar | 140 | Depreciation Method (`Straight Line`, `Double Declining Balance`, `Written Down Value`, `Manual`) |
| `rate_of_depreciation` | decimal | 21,9 | Rate of Depreciation |
| `total_number_of_depreciations` | int |  | Total Number of Depreciations |
| `notes` | text |  | Notes |
| `status` | varchar | 140 | Status (`Draft`, `Active`, `Cancelled`) |
| `frequency_of_depreciation` | int |  | Frequency of Depreciation (Months) |
| `expected_value_after_useful_life` | decimal | 21,9 | Expected Value After Useful Life |
| `finance_book_id` | int |  | Finance Book Id |
| `opening_accumulated_depreciation` | decimal | 21,9 | Opening Accumulated Depreciation |
| `opening_number_of_booked_depreciations` | int |  | Opening Number of Booked Depreciations |
| `daily_prorata_based` | tinyint |  | Depreciate based on daily pro-rata |
| `shift_based` | tinyint |  | Depreciate based on shifts |
| `company` | varchar | 140 | Company |
| `value_after_depreciation` | decimal | 21,9 | Value After Depreciation |
| `net_purchase_amount` | decimal | 21,9 | Net Purchase Amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `asset` | [`tabAsset`](#tabasset) | matches name |
| `amended_from` | [`tabAsset Depreciation Schedule`](#tabasset-depreciation-schedule) | matches name |
| `finance_book` | [`tabFinance Book`](01-genel-muhasebe.md#tabfinance-book) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `name` | [`tabDepreciation Schedule`](#tabdepreciation-schedule) | matches parent, parentfield = 'depreciation_schedule' |

## tabDepreciation Schedule

Period lines of a depreciation schedule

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
| `schedule_date` | date |  | Schedule Date |
| `depreciation_amount` | decimal | 21,9 | Depreciation Amount |
| `accumulated_depreciation_amount` | decimal | 21,9 | Accumulated Depreciation Amount |
| `journal_entry` | varchar | 140 | Journal Entry |
| `shift` | varchar | 140 | Shift |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabAsset Depreciation Schedule`](#tabasset-depreciation-schedule) | matches name, parenttype = 'Asset Depreciation Schedule' |
| `parent` | [`tabAsset Shift Allocation`](#tabasset-shift-allocation) | matches name, parenttype = 'Asset Shift Allocation' |
| `journal_entry` | [`tabJournal Entry`](01-genel-muhasebe.md#tabjournal-entry) | matches name |
| `shift` | [`tabAsset Shift Factor`](#tabasset-shift-factor) | matches name |

## tabAsset Shift Factor

Depreciation factors by shift

> `name` is taken from the `shift_name` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `shift_name` | varchar | 140 | Shift Name |
| `shift_factor` | decimal | 21,9 | Shift Factor |
| `default` | tinyint |  | Default |

## tabAsset Shift Allocation

Shifts of an asset by period

> `name` comes from a naming series, for example `ACC-ASA-.YYYY.-`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `amended_from` | varchar | 140 | Amended From |
| `asset` | varchar | 140 | Asset |
| `finance_book` | varchar | 140 | Finance Book |
| `previous_depreciation_schedule` | varchar | 140 | Previous Depreciation Schedule |
| `naming_series` | varchar | 140 | Naming Series |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `amended_from` | [`tabAsset Shift Allocation`](#tabasset-shift-allocation) | matches name |
| `asset` | [`tabAsset`](#tabasset) | matches name |
| `finance_book` | [`tabFinance Book`](01-genel-muhasebe.md#tabfinance-book) | matches name |
| `previous_depreciation_schedule` | [`tabAsset Depreciation Schedule`](#tabasset-depreciation-schedule) | matches name |
| `name` | [`tabDepreciation Schedule`](#tabdepreciation-schedule) | matches parent, parentfield = 'depreciation_schedule' |

## tabAsset Movement

Location and custodian movement of assets

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `company` | varchar | 140 | Company |
| `purpose` | varchar | 140 | Purpose (`Issue`, `Receipt`, `Transfer`, `Transfer and Issue`) |
| `transaction_date` | datetime | 6 | Transaction Date |
| `reference_doctype` | varchar | 140 | Reference Document Type |
| `reference_name` | varchar | 140 | Reference Document Name; document type is in `reference_doctype` |
| `amended_from` | varchar | 140 | Amended From |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `reference_doctype` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |
| `amended_from` | [`tabAsset Movement`](#tabasset-movement) | matches name |
| `name` | [`tabAsset Movement Item`](#tabasset-movement-item) | matches parent, parentfield = 'assets' |

## tabAsset Movement Item

Assets in a movement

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
| `asset` | varchar | 140 | Asset |
| `asset_name` | varchar | 140 | Asset Name |
| `source_location` | varchar | 140 | Source Location |
| `target_location` | varchar | 140 | Target Location |
| `from_employee` | varchar | 140 | From Employee |
| `to_employee` | varchar | 140 | To Employee |
| `company` | varchar | 140 | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabAsset Movement`](#tabasset-movement) | matches name, parenttype = 'Asset Movement' |
| `asset` | [`tabAsset`](#tabasset) | matches name |
| `source_location` | [`tabLocation`](#tablocation) | matches name |
| `target_location` | [`tabLocation`](#tablocation) | matches name |
| `from_employee` | [`tabEmployee`](17-sirket-personel.md#tabemployee) | matches name |
| `to_employee` | [`tabEmployee`](17-sirket-personel.md#tabemployee) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |

## tabAsset Value Adjustment

Asset value adjustment

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `company` | varchar | 140 | Company |
| `asset` | varchar | 140 | Asset |
| `asset_category` | varchar | 140 | Asset Category |
| `finance_book` | varchar | 140 | Finance Book |
| `journal_entry` | varchar | 140 | Journal Entry |
| `date` | date |  | Date |
| `current_asset_value` | decimal | 21,9 | Current Asset Value |
| `new_asset_value` | decimal | 21,9 | New Asset Value |
| `difference_amount` | decimal | 21,9 | Difference Amount |
| `cost_center` | varchar | 140 | Cost Center |
| `amended_from` | varchar | 140 | Amended From |
| `difference_account` | varchar | 140 | Difference Account |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `asset` | [`tabAsset`](#tabasset) | matches name |
| `finance_book` | [`tabFinance Book`](01-genel-muhasebe.md#tabfinance-book) | matches name |
| `journal_entry` | [`tabJournal Entry`](01-genel-muhasebe.md#tabjournal-entry) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `amended_from` | [`tabAsset Value Adjustment`](#tabasset-value-adjustment) | matches name |
| `difference_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |

## tabAsset Capitalization

Capitalization of costs into an asset

> `name` comes from a naming series, for example `ACC-ASC-.YYYY.-`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `title` | varchar | 140 | Title |
| `target_item_code` | varchar | 140 | Target Item Code |
| `target_asset` | varchar | 140 | Target Asset |
| `target_asset_name` | varchar | 140 | Asset Name |
| `company` | varchar | 140 | Company |
| `posting_date` | date |  | Posting Date |
| `posting_time` | time | 6 | Posting Time |
| `set_posting_time` | tinyint |  | Edit Posting Date and Time |
| `naming_series` | varchar | 140 | Series |
| `amended_from` | varchar | 140 | Amended From |
| `stock_items_total` | decimal | 21,9 | Consumed Stock Total Value |
| `asset_items_total` | decimal | 21,9 | Consumed Asset Total Value |
| `finance_book` | varchar | 140 | Finance Book |
| `service_items_total` | decimal | 21,9 | Service Expense Total Amount |
| `total_value` | decimal | 21,9 | Total Value |
| `target_incoming_rate` | decimal | 21,9 | Target Incoming Rate |
| `cost_center` | varchar | 140 | Cost Center |
| `project` | varchar | 140 | Project |
| `target_fixed_asset_account` | varchar | 140 | Target Fixed Asset Account |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `target_item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `target_asset` | [`tabAsset`](#tabasset) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `amended_from` | [`tabAsset Capitalization`](#tabasset-capitalization) | matches name |
| `finance_book` | [`tabFinance Book`](01-genel-muhasebe.md#tabfinance-book) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `target_fixed_asset_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `name` | [`tabAsset Capitalization Stock Item`](#tabasset-capitalization-stock-item) | matches parent, parentfield = 'stock_items' |
| `name` | [`tabAsset Capitalization Asset Item`](#tabasset-capitalization-asset-item) | matches parent, parentfield = 'asset_items' |
| `name` | [`tabAsset Capitalization Service Item`](#tabasset-capitalization-service-item) | matches parent, parentfield = 'service_items' |

## tabAsset Capitalization Asset Item

Assets consumed in a capitalization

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
| `asset` | varchar | 140 | Asset |
| `asset_name` | varchar | 140 | Asset Name |
| `item_code` | varchar | 140 | Item Code |
| `item_name` | varchar | 140 | Item Name |
| `asset_value` | decimal | 21,9 | Asset Value |
| `fixed_asset_account` | varchar | 140 | Fixed Asset Account |
| `cost_center` | varchar | 140 | Cost Center |
| `project` | varchar | 140 | Project |
| `finance_book` | varchar | 140 | Finance Book |
| `current_asset_value` | decimal | 21,9 | Current Asset Value |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabAsset Capitalization`](#tabasset-capitalization) | matches name, parenttype = 'Asset Capitalization' |
| `asset` | [`tabAsset`](#tabasset) | matches name |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `fixed_asset_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `finance_book` | [`tabFinance Book`](01-genel-muhasebe.md#tabfinance-book) | matches name |

## tabAsset Capitalization Service Item

Services included in a capitalization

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
| `expense_account` | varchar | 140 | Expense Account |
| `qty` | decimal | 21,9 | Qty |
| `uom` | varchar | 140 | UOM |
| `rate` | decimal | 21,9 | Rate |
| `amount` | decimal | 21,9 | Amount |
| `cost_center` | varchar | 140 | Cost Center |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabAsset Capitalization`](#tabasset-capitalization) | matches name, parenttype = 'Asset Capitalization' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |

## tabAsset Capitalization Stock Item

Stock items consumed in a capitalization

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
| `batch_no` | varchar | 140 | Batch No |
| `stock_qty` | decimal | 21,9 | Quantity |
| `stock_uom` | varchar | 140 | Stock UOM |
| `valuation_rate` | decimal | 21,9 | Valuation Rate |
| `amount` | decimal | 21,9 | Amount |
| `serial_no` | text |  | Serial No |
| `item_code` | varchar | 140 | Item Code |
| `item_name` | varchar | 140 | Item Name |
| `actual_qty` | decimal | 21,9 | Actual Qty in Warehouse |
| `cost_center` | varchar | 140 | Cost Center |
| `serial_and_batch_bundle` | varchar | 140 | Serial and Batch Bundle |
| `use_serial_batch_fields` | tinyint |  | Use Serial No / Batch Fields |
| `purchase_receipt_item` | varchar | 140 | Purchase Receipt Item |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabAsset Capitalization`](#tabasset-capitalization) | matches name, parenttype = 'Asset Capitalization' |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `batch_no` | [`tabBatch`](10-stok-hareket.md#tabbatch) | matches name |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `serial_and_batch_bundle` | [`tabSerial and Batch Bundle`](10-stok-hareket.md#tabserial-and-batch-bundle) | matches name |

## tabAsset Repair

Asset repairs

> `name` comes from a naming series, for example `ACC-ASR-.YYYY.-`

> Fields not in version 15: `consumed_items_cost`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `naming_series` | varchar | 140 | Series |
| `failure_date` | datetime | 6 | Failure Date |
| `completion_date` | datetime | 6 | Completion Date |
| `repair_status` | varchar | 140 | Repair Status (`Pending`, `Completed`, `Cancelled`) |
| `description` | longtext |  | Error Description |
| `actions_performed` | longtext |  | Actions performed |
| `downtime` | varchar | 140 | Downtime |
| `repair_cost` | decimal | 21,9 | Repair Cost |
| `amended_from` | varchar | 140 | Amended From |
| `asset` | varchar | 140 | Asset |
| `asset_name` | varchar | 140 | Asset Name |
| `capitalize_repair_cost` | tinyint |  | Capitalize Repair Cost |
| `cost_center` | varchar | 140 | Cost Center |
| `project` | varchar | 140 | Project |
| `total_repair_cost` | decimal | 21,9 | Total Repair Cost |
| `increase_in_asset_life` | int |  | Increase In Asset Life(Months) |
| `asset_value_updated` | tinyint |  | Asset Value Updated |
| `company` | varchar | 140 | Company |
| `consumed_items_cost` | decimal | 21,9 | Consumed Items Cost |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `amended_from` | [`tabAsset Repair`](#tabasset-repair) | matches name |
| `asset` | [`tabAsset`](#tabasset) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `name` | [`tabAsset Repair Consumed Item`](#tabasset-repair-consumed-item) | matches parent, parentfield = 'stock_items' |
| `name` | [`tabAsset Repair Purchase Invoice`](#tabasset-repair-purchase-invoice) | matches parent, parentfield = 'invoices' |

## tabAsset Repair Consumed Item

Stock items used in a repair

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
| `valuation_rate` | decimal | 21,9 | Valuation Rate |
| `consumed_quantity` | varchar | 140 | Consumed Quantity |
| `total_value` | decimal | 21,9 | Total Value |
| `serial_no` | text |  | Serial No |
| `item_code` | varchar | 140 | Item |
| `serial_and_batch_bundle` | varchar | 140 | Serial and Batch Bundle |
| `warehouse` | varchar | 140 | Warehouse |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabAsset Repair`](#tabasset-repair) | matches name, parenttype = 'Asset Repair' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `serial_and_batch_bundle` | [`tabSerial and Batch Bundle`](10-stok-hareket.md#tabserial-and-batch-bundle) | matches name |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |

## tabAsset Repair Purchase Invoice

Purchase invoices of a repair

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
| `purchase_invoice` | varchar | 140 | Purchase invoice |
| `expense_account` | varchar | 140 | Expense Account |
| `repair_cost` | decimal | 21,9 | Repair Cost |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabAsset Repair`](#tabasset-repair) | matches name, parenttype = 'Asset Repair' |
| `purchase_invoice` | [`tabPurchase Invoice`](02-fatura-vergi.md#tabpurchase-invoice) | matches name |
| `expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |

## tabAsset Maintenance

Asset maintenance plan

> `name` is taken from the `asset_name` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `asset_name` | varchar | 140 | Asset Name |
| `asset_category` | varchar | 140 | Asset Category |
| `item_code` | varchar | 140 | Item Code |
| `item_name` | varchar | 140 | Item Name |
| `company` | varchar | 140 | Company |
| `maintenance_team` | varchar | 140 | Maintenance Team |
| `maintenance_manager` | varchar | 140 | Maintenance Manager |
| `maintenance_manager_name` | varchar | 140 | Maintenance Manager Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `asset_name` | [`tabAsset`](#tabasset) | matches name |
| `asset_category` | [`tabAsset Category`](#tabasset-category) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `maintenance_team` | [`tabAsset Maintenance Team`](#tabasset-maintenance-team) | matches name |
| `name` | [`tabAsset Maintenance Task`](#tabasset-maintenance-task) | matches parent, parentfield = 'asset_maintenance_tasks' |

## tabAsset Maintenance Task

Tasks in a maintenance plan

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
| `maintenance_task` | varchar | 140 | Maintenance Task |
| `maintenance_type` | varchar | 140 | Maintenance Type (`Preventive Maintenance`, `Calibration`) |
| `maintenance_status` | varchar | 140 | Maintenance Status (`Planned`, `Overdue`, `Cancelled`) |
| `start_date` | date |  | Start Date |
| `periodicity` | varchar | 140 | Periodicity (`Daily`, `Weekly`, `Monthly`, `Quarterly`, `Half-yearly`, `Yearly`, `2 Yearly`, `3 Yearly`) |
| `end_date` | date |  | End Date |
| `certificate_required` | tinyint |  | Certificate Required |
| `assign_to` | varchar | 140 | Assign To |
| `assign_to_name` | varchar | 140 | Assign to Name |
| `next_due_date` | date |  | Next Due Date |
| `last_completion_date` | date |  | Last Completion Date |
| `description` | longtext |  | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabAsset Maintenance`](#tabasset-maintenance) | matches name, parenttype = 'Asset Maintenance' |
| `assign_to` | [`tabUser`](19-sistem.md#tabuser) | matches name |

## tabAsset Maintenance Log

Asset maintenance performed

> `name` comes from a naming series, for example `ACC-AML-.YYYY.-`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `asset_maintenance` | varchar | 140 | Asset Maintenance |
| `naming_series` | varchar | 140 | Series |
| `asset_name` | varchar | 140 | Asset Name |
| `item_code` | varchar | 140 | Item Code |
| `item_name` | varchar | 140 | Item Name |
| `task` | varchar | 140 | Task |
| `maintenance_type` | varchar | 140 | Maintenance Type |
| `periodicity` | varchar | 140 | Periodicity |
| `assign_to_name` | varchar | 140 | Assign To |
| `due_date` | date |  | Due Date |
| `completion_date` | date |  | Completion Date |
| `maintenance_status` | varchar | 140 | Maintenance Status (`Planned`, `Completed`, `Cancelled`, `Overdue`) |
| `has_certificate` | tinyint |  | Has Certificate |
| `certificate_attachement` | text |  | Certificate |
| `description` | varchar | 140 | Description |
| `actions_performed` | longtext |  | Actions performed |
| `amended_from` | varchar | 140 | Amended From |
| `task_name` | varchar | 140 | Task Name |
| `task_assignee_email` | varchar | 140 | Task Assignee Email |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `asset_maintenance` | [`tabAsset Maintenance`](#tabasset-maintenance) | matches name |
| `task` | [`tabAsset Maintenance Task`](#tabasset-maintenance-task) | matches name |
| `amended_from` | [`tabAsset Maintenance Log`](#tabasset-maintenance-log) | matches name |

## tabAsset Maintenance Team

Maintenance teams

> `name` is taken from the `maintenance_team_name` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `maintenance_team_name` | varchar | 140 | Maintenance Team Name |
| `maintenance_manager` | varchar | 140 | Maintenance Manager |
| `maintenance_manager_name` | varchar | 140 | Maintenance Manager Name |
| `company` | varchar | 140 | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `maintenance_manager` | [`tabUser`](19-sistem.md#tabuser) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `name` | [`tabMaintenance Team Member`](#tabmaintenance-team-member) | matches parent, parentfield = 'maintenance_team_members' |

## tabMaintenance Team Member

Members of a maintenance team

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
| `team_member` | varchar | 140 | Team Member |
| `full_name` | varchar | 140 | Full Name |
| `maintenance_role` | varchar | 140 | Maintenance Role |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabAsset Maintenance Team`](#tabasset-maintenance-team) | matches name, parenttype = 'Asset Maintenance Team' |
| `team_member` | [`tabUser`](19-sistem.md#tabuser) | matches name |
| `maintenance_role` | [`tabRole`](19-sistem.md#tabrole) | matches name |

## tabAsset Activity

Activity log of an asset

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `asset` | varchar | 140 | Asset |
| `subject` | text |  | Subject |
| `date` | datetime | 6 | Date |
| `user` | varchar | 140 | User |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `asset` | [`tabAsset`](#tabasset) | matches name |
| `user` | [`tabUser`](19-sistem.md#tabuser) | matches name |

## tabLocation

Locations of assets

> `name` is taken from the `location_name` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `location_name` | varchar | 140 | Location Name |
| `parent_location` | varchar | 140 | Parent Location |
| `is_container` | tinyint |  | Is Container |
| `is_group` | tinyint |  | Is Group |
| `latitude` | decimal | 21,9 | Latitude |
| `longitude` | decimal | 21,9 | Longitude |
| `area` | decimal | 21,9 | Area |
| `area_uom` | varchar | 140 | Area UOM |
| `location` | longtext |  | Location |
| `lft` | int |  | Left value in the tree |
| `rgt` | int |  | Right value in the tree |
| `old_parent` | varchar | 140 | Previous parent |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent_location` | [`tabLocation`](#tablocation) | matches name |
| `area_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |

## tabLinked Location

Linked locations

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
| `location` | varchar | 140 | Location |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `location` | [`tabLocation`](#tablocation) | matches name |
