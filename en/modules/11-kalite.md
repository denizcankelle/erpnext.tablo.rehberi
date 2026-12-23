# Quality

[← Home](../README.md) · [Türkçe](../../moduller/11-kalite.md) · 21 tables

| Table | Description |
|---|---|
| [`tabQuality Inspection`](#tabquality-inspection) | Quality inspection |
| [`tabQuality Inspection Reading`](#tabquality-inspection-reading) | Readings of a quality inspection |
| [`tabQuality Inspection Template`](#tabquality-inspection-template) | Quality inspection templates |
| [`tabQuality Inspection Parameter`](#tabquality-inspection-parameter) | Quality parameters |
| [`tabQuality Inspection Parameter Group`](#tabquality-inspection-parameter-group) | Quality parameter groups |
| [`tabQuality Goal`](#tabquality-goal) | Quality goals |
| [`tabQuality Goal Objective`](#tabquality-goal-objective) | Measurable objectives of a quality goal |
| [`tabQuality Procedure`](#tabquality-procedure) | Quality procedures |
| [`tabQuality Procedure Process`](#tabquality-procedure-process) | Steps of a quality procedure |
| [`tabQuality Review`](#tabquality-review) | Quality reviews |
| [`tabQuality Review Objective`](#tabquality-review-objective) | Objectives reviewed |
| [`tabQuality Action`](#tabquality-action) | Quality actions (corrective and preventive) |
| [`tabQuality Action Resolution`](#tabquality-action-resolution) | Resolution steps of a quality action |
| [`tabQuality Meeting`](#tabquality-meeting) | Quality meetings |
| [`tabQuality Meeting Agenda`](#tabquality-meeting-agenda) | Agenda of a quality meeting |
| [`tabQuality Meeting Minutes`](#tabquality-meeting-minutes) | Minutes of a quality meeting |
| [`tabQuality Feedback`](#tabquality-feedback) | Quality feedback |
| [`tabQuality Feedback Parameter`](#tabquality-feedback-parameter) | Ratings given in the feedback |
| [`tabQuality Feedback Template`](#tabquality-feedback-template) | Feedback templates |
| [`tabQuality Feedback Template Parameter`](#tabquality-feedback-template-parameter) | Parameters of a feedback template |
| [`tabNon Conformance`](#tabnon-conformance) | Non-conformance records |

## tabQuality Inspection

Quality inspection

> `name` comes from a naming series, for example `MAT-QA-.YYYY.-`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `naming_series` | varchar | 140 | Series |
| `report_date` | date |  | Report Date |
| `inspection_type` | varchar | 140 | Inspection Type (`Incoming`, `Outgoing`, `In Process`) |
| `reference_type` | varchar | 140 | Reference Type (`Purchase Receipt`, `Purchase Invoice`, `Subcontracting Receipt`, `Delivery Note`, `Sales Invoice`, `Stock Entry`, `Job Card`) |
| `reference_name` | varchar | 140 | Reference Name; document type is in `reference_type` |
| `item_code` | varchar | 140 | Item Code |
| `item_serial_no` | varchar | 140 | Item Serial No |
| `batch_no` | varchar | 140 | Batch No |
| `sample_size` | decimal | 21,9 | Sample Size |
| `item_name` | varchar | 140 | Item Name |
| `description` | text |  | Description |
| `inspected_by` | varchar | 140 | Inspected By |
| `verified_by` | varchar | 140 | Verified By |
| `bom_no` | varchar | 140 | BOM No |
| `remarks` | text |  | Remarks |
| `amended_from` | varchar | 140 | Amended From |
| `quality_inspection_template` | varchar | 140 | Quality Inspection Template |
| `status` | varchar | 140 | Status (`Accepted`, `Rejected`, `Cancelled`) |
| `manual_inspection` | tinyint |  | Manual Inspection |
| `child_row_reference` | varchar | 140 | Child Row Reference |
| `company` | varchar | 140 | Company |
| `letter_head` | varchar | 140 | Letter Head |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `item_serial_no` | [`tabSerial No`](10-stok-hareket.md#tabserial-no) | matches name |
| `batch_no` | [`tabBatch`](10-stok-hareket.md#tabbatch) | matches name |
| `inspected_by` | [`tabUser`](19-sistem.md#tabuser) | matches name |
| `bom_no` | [`tabBOM`](12-uretim.md#tabbom) | matches name |
| `amended_from` | [`tabQuality Inspection`](#tabquality-inspection) | matches name |
| `quality_inspection_template` | [`tabQuality Inspection Template`](#tabquality-inspection-template) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `letter_head` | [`tabLetter Head`](18-adres-iletisim.md#tabletter-head) | matches name |
| `name` | [`tabQuality Inspection Reading`](#tabquality-inspection-reading) | matches parent, parentfield = 'readings' |

## tabQuality Inspection Reading

Readings of a quality inspection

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
| `reading_1` | varchar | 140 | Reading 1 |
| `reading_2` | varchar | 140 | Reading 2 |
| `reading_3` | varchar | 140 | Reading 3 |
| `reading_4` | varchar | 140 | Reading 4 |
| `reading_5` | varchar | 140 | Reading 5 |
| `reading_6` | varchar | 140 | Reading 6 |
| `reading_7` | varchar | 140 | Reading 7 |
| `reading_8` | varchar | 140 | Reading 8 |
| `reading_9` | varchar | 140 | Reading 9 |
| `reading_10` | varchar | 140 | Reading 10 |
| `status` | varchar | 140 | Status (`Accepted`, `Rejected`) |
| `acceptance_formula` | longtext |  | Acceptance Criteria Formula |
| `formula_based_criteria` | tinyint |  | Formula Based Criteria |
| `min_value` | decimal | 21,9 | Minimum Value |
| `max_value` | decimal | 21,9 | Maximum Value |
| `reading_value` | varchar | 140 | Reading Value |
| `manual_inspection` | tinyint |  | Manual Inspection |
| `numeric` | tinyint |  | Numeric |
| `parameter_group` | varchar | 140 | Parameter Group |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabQuality Inspection`](#tabquality-inspection) | matches name, parenttype = 'Quality Inspection' |
| `specification` | [`tabQuality Inspection Parameter`](#tabquality-inspection-parameter) | matches name |
| `parameter_group` | [`tabQuality Inspection Parameter Group`](#tabquality-inspection-parameter-group) | matches name |

## tabQuality Inspection Template

Quality inspection templates

> `name` is taken from the `quality_inspection_template_name` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `quality_inspection_template_name` | varchar | 140 | Quality Inspection Template Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `name` | [`tabItem Quality Inspection Parameter`](09-stok-tanim.md#tabitem-quality-inspection-parameter) | matches parent, parentfield = 'item_quality_inspection_parameter' |

## tabQuality Inspection Parameter

Quality parameters

> `name` is taken from the `parameter` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `parameter` | varchar | 140 | Parameter |
| `description` | longtext |  | Description |
| `parameter_group` | varchar | 140 | Parameter Group |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parameter_group` | [`tabQuality Inspection Parameter Group`](#tabquality-inspection-parameter-group) | matches name |

## tabQuality Inspection Parameter Group

Quality parameter groups

> `name` is taken from the `group_name` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `group_name` | varchar | 140 | Parameter Group Name |

## tabQuality Goal

Quality goals

> `name` is taken from the `goal` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `frequency` | varchar | 140 | Monitoring Frequency (`None`, `Daily`, `Weekly`, `Monthly`, `Quarterly`) |
| `procedure` | varchar | 140 | Procedure |
| `date` | varchar | 140 | Date |
| `weekday` | varchar | 140 | Weekday (`Monday`, `Tuesday`, `Wednesday`, `Thursday`, `Friday`, `Saturday`, `Sunday`) |
| `goal` | varchar | 140 | Goal |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `procedure` | [`tabQuality Procedure`](#tabquality-procedure) | matches name |
| `name` | [`tabQuality Goal Objective`](#tabquality-goal-objective) | matches parent, parentfield = 'objectives' |

## tabQuality Goal Objective

Measurable objectives of a quality goal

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
| `objective` | text |  | Objective |
| `target` | varchar | 140 | Target |
| `uom` | varchar | 140 | UOM |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabQuality Goal`](#tabquality-goal) | matches name, parenttype = 'Quality Goal' |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |

## tabQuality Procedure

Quality procedures

> `name` is taken from the `quality_procedure_name` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `parent_quality_procedure` | varchar | 140 | Parent Procedure |
| `is_group` | tinyint |  | Is Group |
| `lft` | int |  | Left Index |
| `rgt` | int |  | Right Index |
| `old_parent` | varchar | 140 | Previous parent (system) |
| `quality_procedure_name` | varchar | 140 | Quality Procedure |
| `process_owner` | varchar | 140 | Process Owner |
| `process_owner_full_name` | varchar | 140 | Process Owner Full Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent_quality_procedure` | [`tabQuality Procedure`](#tabquality-procedure) | matches name |
| `process_owner` | [`tabUser`](19-sistem.md#tabuser) | matches name |
| `name` | [`tabQuality Procedure Process`](#tabquality-procedure-process) | matches parent, parentfield = 'processes' |

## tabQuality Procedure Process

Steps of a quality procedure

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
| `process_description` | longtext |  | Process Description |
| `procedure` | varchar | 140 | Sub Procedure |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabQuality Procedure`](#tabquality-procedure) | matches name, parenttype = 'Quality Procedure' |
| `procedure` | [`tabQuality Procedure`](#tabquality-procedure) | matches name |

## tabQuality Review

Quality reviews

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `date` | date |  | Date |
| `procedure` | varchar | 140 | Procedure |
| `additional_information` | text |  | Additional Information |
| `status` | varchar | 140 | Status (`Open`, `Passed`, `Failed`) |
| `goal` | varchar | 140 | Goal |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `procedure` | [`tabQuality Procedure`](#tabquality-procedure) | matches name |
| `goal` | [`tabQuality Goal`](#tabquality-goal) | matches name |
| `name` | [`tabQuality Review Objective`](#tabquality-review-objective) | matches parent, parentfield = 'reviews' |

## tabQuality Review Objective

Objectives reviewed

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
| `objective` | text |  | Objective |
| `target` | varchar | 140 | Target |
| `uom` | varchar | 140 | UOM |
| `review` | longtext |  | Review |
| `status` | varchar | 140 | Status (`Open`, `Passed`, `Failed`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabQuality Review`](#tabquality-review) | matches name, parenttype = 'Quality Review' |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |

## tabQuality Action

Quality actions (corrective and preventive)

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `goal` | varchar | 140 | Goal |
| `date` | date |  | Date |
| `procedure` | varchar | 140 | Procedure |
| `status` | varchar | 140 | Status (`Open`, `Completed`) |
| `corrective_preventive` | varchar | 140 | Corrective/Preventive (`Corrective`, `Preventive`) |
| `review` | varchar | 140 | Review |
| `feedback` | varchar | 140 | Feedback |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `goal` | [`tabQuality Goal`](#tabquality-goal) | matches name |
| `procedure` | [`tabQuality Procedure`](#tabquality-procedure) | matches name |
| `review` | [`tabQuality Review`](#tabquality-review) | matches name |
| `feedback` | [`tabQuality Feedback`](#tabquality-feedback) | matches name |
| `name` | [`tabQuality Action Resolution`](#tabquality-action-resolution) | matches parent, parentfield = 'resolutions' |

## tabQuality Action Resolution

Resolution steps of a quality action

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
| `problem` | longtext |  | Problem |
| `resolution` | longtext |  | Resolution |
| `status` | varchar | 140 | Status (`Open`, `Completed`) |
| `responsible` | varchar | 140 | Responsible |
| `completion_by` | date |  | Completion By |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabQuality Action`](#tabquality-action) | matches name, parenttype = 'Quality Action' |
| `responsible` | [`tabUser`](19-sistem.md#tabuser) | matches name |

## tabQuality Meeting

Quality meetings

> `name` comes from a naming series, for example `QA-MEET-.YY.-.MM.-.DD.-.###`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `status` | varchar | 140 | Status (`Open`, `Closed`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `name` | [`tabQuality Meeting Minutes`](#tabquality-meeting-minutes) | matches parent, parentfield = 'minutes' |
| `name` | [`tabQuality Meeting Agenda`](#tabquality-meeting-agenda) | matches parent, parentfield = 'agenda' |

## tabQuality Meeting Agenda

Agenda of a quality meeting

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
| `agenda` | longtext |  | Agenda |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabQuality Meeting`](#tabquality-meeting) | matches name, parenttype = 'Quality Meeting' |

## tabQuality Meeting Minutes

Minutes of a quality meeting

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
| `minute` | longtext |  | Minute |
| `document_type` | varchar | 140 | Document Type (`Quality Review`, `Quality Action`, `Quality Feedback`) |
| `document_name` | varchar | 140 | Document Name; document type is in `document_type` |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabQuality Meeting`](#tabquality-meeting) | matches name, parenttype = 'Quality Meeting' |

## tabQuality Feedback

Quality feedback

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `template` | varchar | 140 | Template |
| `document_type` | varchar | 140 | Type (`User`, `Customer`) |
| `document_name` | varchar | 140 | Feedback By; document type is in `document_type` |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `template` | [`tabQuality Feedback Template`](#tabquality-feedback-template) | matches name |
| `name` | [`tabQuality Feedback Parameter`](#tabquality-feedback-parameter) | matches parent, parentfield = 'parameters' |

## tabQuality Feedback Parameter

Ratings given in the feedback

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
| `parameter` | varchar | 140 | Parameter |
| `rating` | varchar | 140 | Rating |
| `feedback` | longtext |  | Feedback |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabQuality Feedback`](#tabquality-feedback) | matches name, parenttype = 'Quality Feedback' |

## tabQuality Feedback Template

Feedback templates

> `name` is taken from the `template` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `template` | varchar | 140 | Template Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `name` | [`tabQuality Feedback Template Parameter`](#tabquality-feedback-template-parameter) | matches parent, parentfield = 'parameters' |

## tabQuality Feedback Template Parameter

Parameters of a feedback template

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
| `parameter` | varchar | 140 | Parameter |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabQuality Feedback Template`](#tabquality-feedback-template) | matches name, parenttype = 'Quality Feedback Template' |

## tabNon Conformance

Non-conformance records

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `subject` | varchar | 140 | Subject |
| `procedure` | varchar | 140 | Procedure |
| `status` | varchar | 140 | Status (`Open`, `Resolved`, `Cancelled`) |
| `details` | longtext |  | Details |
| `process_owner` | varchar | 140 | Process Owner |
| `full_name` | varchar | 140 | Full Name |
| `corrective_action` | longtext |  | Corrective Action |
| `preventive_action` | longtext |  | Preventive Action |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `procedure` | [`tabQuality Procedure`](#tabquality-procedure) | matches name |
