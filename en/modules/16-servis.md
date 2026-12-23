# Support and Maintenance

[← Home](../README.md) · [Türkçe](../../moduller/16-servis.md) · 18 tables

| Table | Description |
|---|---|
| [`tabIssue`](#tabissue) | Support issues |
| [`tabIssue Type`](#tabissue-type) | Issue types |
| [`tabIssue Priority`](#tabissue-priority) | Issue priorities |
| [`tabService Level Agreement`](#tabservice-level-agreement) | Service level agreements (SLA) |
| [`tabService Level Priority`](#tabservice-level-priority) | Response and resolution times by priority |
| [`tabService Day`](#tabservice-day) | Support days and hours |
| [`tabPause SLA On Status`](#tabpause-sla-on-status) | Statuses that pause the SLA clock |
| [`tabSLA Fulfilled On Status`](#tabsla-fulfilled-on-status) | Statuses on which the SLA is fulfilled |
| [`tabSupport Search Source`](#tabsupport-search-source) | Sources of the support search |
| [`tabWarranty Claim`](#tabwarranty-claim) | Warranty claims |
| [`tabMaintenance Schedule`](#tabmaintenance-schedule) | Customer maintenance schedule |
| [`tabMaintenance Schedule Item`](#tabmaintenance-schedule-item) | Items in a maintenance schedule |
| [`tabMaintenance Schedule Detail`](#tabmaintenance-schedule-detail) | Planned maintenance dates |
| [`tabMaintenance Visit`](#tabmaintenance-visit) | Maintenance visit |
| [`tabMaintenance Visit Purpose`](#tabmaintenance-visit-purpose) | Work done during a visit |
| [`tabCommunication Medium`](#tabcommunication-medium) | Support communication channels |
| [`tabCommunication Medium Timeslot`](#tabcommunication-medium-timeslot) | Working hours of a channel by day |
| [`tabVideo`](#tabvideo) | Video records |

## tabIssue

Support issues

> `name` comes from a naming series, for example `ISS-.YYYY.-`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `naming_series` | varchar | 140 | Series |
| `subject` | varchar | 140 | Subject |
| `customer` | varchar | 140 | Customer |
| `raised_by` | varchar | 140 | Raised By (Email) |
| `status` | varchar | 140 | Status (`Open`, `Replied`, `On Hold`, `Resolved`, `Closed`) |
| `priority` | varchar | 140 | Priority |
| `issue_type` | varchar | 140 | Issue Type |
| `description` | longtext |  | Description |
| `service_level_agreement` | varchar | 140 | Service Level Agreement |
| `response_by` | datetime | 6 | Response By |
| `first_responded_on` | datetime | 6 | First Responded On |
| `lead` | varchar | 140 | Lead |
| `contact` | varchar | 140 | Contact |
| `email_account` | varchar | 140 | Email Account |
| `customer_name` | varchar | 140 | Customer Name |
| `project` | varchar | 140 | Project |
| `company` | varchar | 140 | Company |
| `resolution_details` | longtext |  | Resolution Details |
| `opening_date` | date |  | Opening Date |
| `opening_time` | time | 6 | Opening Time |
| `content_type` | varchar | 140 | Content Type |
| `attachment` | text |  | Attachment |
| `via_customer_portal` | tinyint |  | Via Customer Portal |
| `service_level_agreement_creation` | datetime | 6 | Service Level Agreement Creation |
| `issue_split_from` | varchar | 140 | Issue Split From |
| `avg_response_time` | decimal | 21,9 | Average Response Time |
| `resolution_time` | decimal | 21,9 | Resolution Time |
| `user_resolution_time` | decimal | 21,9 | User Resolution Time |
| `on_hold_since` | datetime | 6 | On Hold Since |
| `total_hold_time` | decimal | 21,9 | Total Hold Time |
| `agreement_status` | varchar | 140 | Service Level Agreement Status (`First Response Due`, `Resolution Due`, `Fulfilled`, `Failed`) |
| `first_response_time` | decimal | 21,9 | First Response Time |
| `sla_resolution_by` | datetime | 6 | Resolution By |
| `sla_resolution_date` | datetime | 6 | Resolution Date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | matches name |
| `priority` | [`tabIssue Priority`](#tabissue-priority) | matches name |
| `issue_type` | [`tabIssue Type`](#tabissue-type) | matches name |
| `service_level_agreement` | [`tabService Level Agreement`](#tabservice-level-agreement) | matches name |
| `lead` | [`tabLead`](07-crm.md#tablead) | matches name |
| `contact` | [`tabContact`](18-adres-iletisim.md#tabcontact) | matches name |
| `project` | [`tabProject`](15-proje.md#tabproject) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `issue_split_from` | [`tabIssue`](#tabissue) | matches name |

## tabIssue Type

Issue types

> The user types the `name` value.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `description` | text |  | Description |

## tabIssue Priority

Issue priorities

> The user types the `name` value.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `description` | text |  | Description |

## tabService Level Agreement

Service level agreements (SLA)

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `service_level` | varchar | 140 | Service Level Name |
| `holiday_list` | varchar | 140 | Holiday List |
| `start_date` | date |  | Start Date |
| `end_date` | date |  | End Date |
| `entity` | varchar | 140 | Entity; document type is in `entity_type` |
| `entity_type` | varchar | 140 | Entity Type (`Customer`, `Customer Group`, `Territory`) |
| `default_service_level_agreement` | tinyint |  | Default Service Level Agreement |
| `default_priority` | varchar | 140 | Default Priority |
| `document_type` | varchar | 140 | Apply On |
| `enabled` | tinyint |  | Enabled |
| `apply_sla_for_resolution` | tinyint |  | Apply SLA for Resolution Time |
| `condition` | longtext |  | Condition |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `holiday_list` | [`tabHoliday List`](17-sirket-personel.md#tabholiday-list) | matches name |
| `default_priority` | [`tabIssue Priority`](#tabissue-priority) | matches name |
| `document_type` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |
| `name` | [`tabService Day`](#tabservice-day) | matches parent, parentfield = 'support_and_resolution' |
| `name` | [`tabService Level Priority`](#tabservice-level-priority) | matches parent, parentfield = 'priorities' |
| `name` | [`tabPause SLA On Status`](#tabpause-sla-on-status) | matches parent, parentfield = 'pause_sla_on' |
| `name` | [`tabSLA Fulfilled On Status`](#tabsla-fulfilled-on-status) | matches parent, parentfield = 'sla_fulfilled_on' |

## tabService Level Priority

Response and resolution times by priority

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
| `priority` | varchar | 140 | Priority |
| `resolution_time` | decimal | 21,9 | Resolution Time |
| `default_priority` | tinyint |  | Default Priority |
| `response_time` | decimal | 21,9 | First Response Time |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabService Level Agreement`](#tabservice-level-agreement) | matches name, parenttype = 'Service Level Agreement' |
| `priority` | [`tabIssue Priority`](#tabissue-priority) | matches name |

## tabService Day

Support days and hours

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
| `workday` | varchar | 140 | Workday (`Monday`, `Tuesday`, `Wednesday`, `Thursday`, `Friday`, `Saturday`, `Sunday`) |
| `start_time` | time | 6 | Start Time |
| `end_time` | time | 6 | End Time |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabService Level Agreement`](#tabservice-level-agreement) | matches name, parenttype = 'Service Level Agreement' |

## tabPause SLA On Status

Statuses that pause the SLA clock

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
| `status` | varchar | 140 | Status |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabService Level Agreement`](#tabservice-level-agreement) | matches name, parenttype = 'Service Level Agreement' |

## tabSLA Fulfilled On Status

Statuses on which the SLA is fulfilled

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
| `status` | varchar | 140 | Status |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabService Level Agreement`](#tabservice-level-agreement) | matches name, parenttype = 'Service Level Agreement' |

## tabSupport Search Source

Sources of the support search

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
| `source_name` | varchar | 140 | Source Name |
| `source_type` | varchar | 140 | Source Type (`API`, `Link`) |
| `base_url` | varchar | 140 | Base URL |
| `query_route` | varchar | 140 | Query Route String |
| `search_term_param_name` | varchar | 140 | Search Term Param Name |
| `response_result_key_path` | varchar | 140 | Response Result Key Path |
| `post_route` | varchar | 140 | Post Route String |
| `post_route_key_list` | varchar | 140 | Post Route Key List |
| `post_title_key` | varchar | 140 | Post Title Key |
| `post_description_key` | varchar | 140 | Post Description Key |
| `source_doctype` | varchar | 140 | Source DocType |
| `result_title_field` | varchar | 140 | Result Title Field |
| `result_preview_field` | varchar | 140 | Result Preview Field |
| `result_route_field` | varchar | 140 | Result Route Field |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `source_doctype` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |

## tabWarranty Claim

Warranty claims

> `name` comes from a naming series, for example `SER-WRN-.YYYY.-`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `naming_series` | varchar | 140 | Series |
| `status` | varchar | 140 | Status (`Open`, `Closed`, `Work In Progress`, `Cancelled`) |
| `complaint_date` | date |  | Issue Date |
| `serial_no` | varchar | 140 | Serial No |
| `customer` | varchar | 140 | Customer |
| `complaint` | longtext |  | Issue |
| `item_code` | varchar | 140 | Item Code |
| `item_name` | varchar | 140 | Item Name |
| `description` | text |  | Description |
| `warranty_amc_status` | varchar | 140 | Warranty / AMC Status (`Under Warranty`, `Out of Warranty`, `Under AMC`, `Out of AMC`) |
| `warranty_expiry_date` | date |  | Warranty Expiry Date |
| `amc_expiry_date` | date |  | AMC Expiry Date |
| `resolution_date` | datetime | 6 | Resolution Date |
| `resolved_by` | varchar | 140 | Resolved By |
| `resolution_details` | text |  | Resolution Details |
| `customer_name` | varchar | 140 | Customer Name |
| `contact_person` | varchar | 140 | Contact Person |
| `contact_display` | text |  | Contact |
| `contact_mobile` | varchar | 140 | Mobile No |
| `contact_email` | varchar | 140 | Contact Email |
| `territory` | varchar | 140 | Territory |
| `customer_group` | varchar | 140 | Customer Group |
| `customer_address` | varchar | 140 | Customer Address |
| `address_display` | longtext |  | Address |
| `service_address` | text |  | Service Address |
| `company` | varchar | 140 | Company |
| `complaint_raised_by` | varchar | 140 | Raised By |
| `from_company` | varchar | 140 | From Company |
| `amended_from` | varchar | 140 | Amended From |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `serial_no` | [`tabSerial No`](10-stok-hareket.md#tabserial-no) | matches name |
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | matches name |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `resolved_by` | [`tabUser`](19-sistem.md#tabuser) | matches name |
| `contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | matches name |
| `territory` | [`tabTerritory`](06-satis.md#tabterritory) | matches name |
| `customer_group` | [`tabCustomer Group`](06-satis.md#tabcustomer-group) | matches name |
| `customer_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `amended_from` | [`tabWarranty Claim`](#tabwarranty-claim) | matches name |

## tabMaintenance Schedule

Customer maintenance schedule

> `name` comes from a naming series, for example `MAT-MSH-.YYYY.-`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `naming_series` | varchar | 140 | Series |
| `customer` | varchar | 140 | Customer |
| `status` | varchar | 140 | Status (`Draft`, `Submitted`, `Cancelled`) |
| `transaction_date` | date |  | Transaction Date |
| `customer_name` | varchar | 140 | Customer Name |
| `contact_person` | varchar | 140 | Contact Person |
| `contact_mobile` | varchar | 140 | Mobile No |
| `contact_email` | varchar | 140 | Contact Email |
| `contact_display` | text |  | Contact |
| `customer_address` | varchar | 140 | Customer Address |
| `address_display` | longtext |  | Address |
| `territory` | varchar | 140 | Territory |
| `customer_group` | varchar | 140 | Customer Group |
| `company` | varchar | 140 | Company |
| `amended_from` | varchar | 140 | Amended From |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | matches name |
| `contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | matches name |
| `customer_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `territory` | [`tabTerritory`](06-satis.md#tabterritory) | matches name |
| `customer_group` | [`tabCustomer Group`](06-satis.md#tabcustomer-group) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `amended_from` | [`tabMaintenance Schedule`](#tabmaintenance-schedule) | matches name |
| `name` | [`tabMaintenance Schedule Item`](#tabmaintenance-schedule-item) | matches parent, parentfield = 'items' |
| `name` | [`tabMaintenance Schedule Detail`](#tabmaintenance-schedule-detail) | matches parent, parentfield = 'schedules' |

## tabMaintenance Schedule Item

Items in a maintenance schedule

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
| `description` | longtext |  | Description |
| `start_date` | date |  | Start Date |
| `end_date` | date |  | End Date |
| `periodicity` | varchar | 140 | Periodicity (`Weekly`, `Monthly`, `Quarterly`, `Half Yearly`, `Yearly`, `Random`) |
| `no_of_visits` | int |  | No of Visits |
| `sales_person` | varchar | 140 | Sales Person |
| `serial_no` | text |  | Serial No |
| `sales_order` | varchar | 140 | Sales Order |
| `serial_and_batch_bundle` | varchar | 140 | Serial and Batch Bundle |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabMaintenance Schedule`](#tabmaintenance-schedule) | matches name, parenttype = 'Maintenance Schedule' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `sales_person` | [`tabSales Person`](06-satis.md#tabsales-person) | matches name |
| `sales_order` | [`tabSales Order`](06-satis.md#tabsales-order) | matches name |
| `serial_and_batch_bundle` | [`tabSerial and Batch Bundle`](10-stok-hareket.md#tabserial-and-batch-bundle) | matches name |

## tabMaintenance Schedule Detail

Planned maintenance dates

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
| `scheduled_date` | date |  | Scheduled Date |
| `actual_date` | date |  | Actual Date |
| `sales_person` | varchar | 140 | Sales Person |
| `serial_no` | text |  | Serial No |
| `completion_status` | varchar | 140 | Completion Status (`Pending`, `Partially Completed`, `Fully Completed`) |
| `item_reference` | varchar | 140 | Item Reference |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabMaintenance Schedule`](#tabmaintenance-schedule) | matches name, parenttype = 'Maintenance Schedule' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `sales_person` | [`tabSales Person`](06-satis.md#tabsales-person) | matches name |
| `item_reference` | [`tabMaintenance Schedule Item`](#tabmaintenance-schedule-item) | matches name |

## tabMaintenance Visit

Maintenance visit

> `name` comes from a naming series, for example `MAT-MVS-.YYYY.-`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `naming_series` | varchar | 140 | Series |
| `customer` | varchar | 140 | Customer |
| `customer_name` | varchar | 140 | Customer Name |
| `address_display` | longtext |  | Address |
| `contact_display` | text |  | Contact |
| `contact_mobile` | varchar | 140 | Mobile No |
| `contact_email` | varchar | 140 | Contact Email |
| `mntc_date` | date |  | Maintenance Date |
| `mntc_time` | time | 6 | Maintenance Time |
| `completion_status` | varchar | 140 | Completion Status (`Partially Completed`, `Fully Completed`) |
| `maintenance_type` | varchar | 140 | Maintenance Type (`Scheduled`, `Unscheduled`, `Breakdown`) |
| `customer_feedback` | text |  | Customer Feedback |
| `status` | varchar | 140 | Status (`Draft`, `Cancelled`, `Submitted`) |
| `amended_from` | varchar | 140 | Amended From |
| `company` | varchar | 140 | Company |
| `customer_address` | varchar | 140 | Customer Address |
| `contact_person` | varchar | 140 | Contact Person |
| `territory` | varchar | 140 | Territory |
| `customer_group` | varchar | 140 | Customer Group |
| `maintenance_schedule` | varchar | 140 | Maintenance Schedule |
| `maintenance_schedule_detail` | varchar | 140 | Maintenance Schedule Detail |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | matches name |
| `amended_from` | [`tabMaintenance Visit`](#tabmaintenance-visit) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `customer_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | matches name |
| `territory` | [`tabTerritory`](06-satis.md#tabterritory) | matches name |
| `customer_group` | [`tabCustomer Group`](06-satis.md#tabcustomer-group) | matches name |
| `maintenance_schedule` | [`tabMaintenance Schedule`](#tabmaintenance-schedule) | matches name |
| `maintenance_schedule_detail` | [`tabMaintenance Schedule Detail`](#tabmaintenance-schedule-detail) | matches name |
| `name` | [`tabMaintenance Visit Purpose`](#tabmaintenance-visit-purpose) | matches parent, parentfield = 'purposes' |

## tabMaintenance Visit Purpose

Work done during a visit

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
| `serial_no` | varchar | 140 | Serial No |
| `description` | longtext |  | Description |
| `service_person` | varchar | 140 | Sales Person |
| `work_done` | text |  | Work Done |
| `prevdoc_doctype` | varchar | 140 | Document Type |
| `prevdoc_docname` | varchar | 140 | Against Document No; document type is in `prevdoc_doctype` |
| `maintenance_schedule_detail` | varchar | 140 | Maintenance Schedule Detail |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabMaintenance Visit`](#tabmaintenance-visit) | matches name, parenttype = 'Maintenance Visit' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `serial_no` | [`tabSerial No`](10-stok-hareket.md#tabserial-no) | matches name |
| `service_person` | [`tabSales Person`](06-satis.md#tabsales-person) | matches name |
| `prevdoc_doctype` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |

## tabCommunication Medium

Support communication channels

> The user types the `name` value.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `communication_medium_type` | varchar | 140 | Communication Medium Type (`Voice`, `Email`, `Chat`) |
| `catch_all` | varchar | 140 | Catch All |
| `provider` | varchar | 140 | Provider |
| `disabled` | tinyint |  | Disabled |
| `communication_channel` | varchar | 140 | Communication Channel |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `catch_all` | [`tabEmployee Group`](17-sirket-personel.md#tabemployee-group) | matches name |
| `provider` | [`tabSupplier`](08-satinalma.md#tabsupplier) | matches name |
| `name` | [`tabCommunication Medium Timeslot`](#tabcommunication-medium-timeslot) | matches parent, parentfield = 'timeslots' |

## tabCommunication Medium Timeslot

Working hours of a channel by day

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
| `day_of_week` | varchar | 140 | Day Of Week (`Monday`, `Tuesday`, `Wednesday`, `Thursday`, `Friday`, `Saturday`, `Sunday`) |
| `from_time` | time | 6 | From Time |
| `to_time` | time | 6 | To Time |
| `employee_group` | varchar | 140 | Employee Group |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabCommunication Medium`](#tabcommunication-medium) | matches name, parenttype = 'Communication Medium' |
| `employee_group` | [`tabEmployee Group`](17-sirket-personel.md#tabemployee-group) | matches name |

## tabVideo

Video records

> `name` is taken from the `title` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `title` | varchar | 140 | Title |
| `provider` | varchar | 140 | Provider (`YouTube`, `Vimeo`) |
| `url` | varchar | 140 | URL |
| `publish_date` | date |  | Publish Date |
| `duration` | decimal | 21,9 | Duration |
| `description` | longtext |  | Description |
| `like_count` | decimal | 21,9 | Likes |
| `view_count` | decimal | 21,9 | Views |
| `dislike_count` | decimal | 21,9 | Dislikes |
| `comment_count` | decimal | 21,9 | Comments |
| `image` | text |  | Image |
| `youtube_video_id` | varchar | 140 | Youtube ID |
