# Projects and Timesheets

[← Home](../README.md) · [Türkçe](../../moduller/15-proje.md) · 14 tables

| Table | Description |
|---|---|
| [`tabProject`](#tabproject) | Projects |
| [`tabProject Type`](#tabproject-type) | Project types |
| [`tabProject User`](#tabproject-user) | Users of a project |
| [`tabProject Update`](#tabproject-update) | Project progress updates |
| [`tabProject Template`](#tabproject-template) | Project templates |
| [`tabProject Template Task`](#tabproject-template-task) | Tasks of a project template |
| [`tabTask`](#tabtask) | Tasks |
| [`tabTask Type`](#tabtask-type) | Task types |
| [`tabTask Depends On`](#tabtask-depends-on) | Tasks a task depends on |
| [`tabDependent Task`](#tabdependent-task) | Tasks waiting on a task |
| [`tabTimesheet`](#tabtimesheet) | Time Sheet |
| [`tabTimesheet Detail`](#tabtimesheet-detail) | Lines of a timesheet |
| [`tabActivity Type`](#tabactivity-type) | Activity types |
| [`tabActivity Cost`](#tabactivity-cost) | Activity cost by employee |

## tabProject

Projects

> `name` comes from a naming series, for example `PROJ-.####`

> Fields not in version 15: `overview_dashboard`, `costing_dashboard`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `overview_dashboard` | varchar | 140 | Overview Dashboard |
| `project_name` | varchar | 140 | Project Name |
| `status` | varchar | 140 | Status (`Open`, `On hold`, `Completed`, `Cancelled`) |
| `project_type` | varchar | 140 | Project Type |
| `is_active` | varchar | 140 | Is Active (`Yes`, `No`) |
| `percent_complete_method` | varchar | 140 | % Complete Method (`Manual`, `Task Completion`, `Task Progress`, `Task Weight`) |
| `percent_complete` | decimal | 21,9 | % Completed |
| `project_template` | varchar | 140 | From Template |
| `expected_start_date` | date |  | Expected Start Date |
| `expected_end_date` | date |  | Expected End Date |
| `priority` | varchar | 140 | Priority (`Low`, `Medium`, `High`) |
| `department` | varchar | 140 | Department |
| `customer` | varchar | 140 | Customer |
| `sales_order` | varchar | 140 | Sales Order |
| `copied_from` | varchar | 140 | Copied From |
| `notes` | longtext |  | Notes |
| `actual_start_date` | date |  | Actual Start Date (via Timesheet) |
| `actual_time` | decimal | 21,9 | Actual Time in Hours (via Timesheet) |
| `actual_end_date` | date |  | Actual End Date (via Timesheet) |
| `estimated_costing` | decimal | 21,9 | Estimated Cost |
| `total_costing_amount` | decimal | 21,9 | Total Costing Amount (via Timesheet) |
| `total_purchase_cost` | decimal | 21,9 | Total Purchase Cost (via Purchase Invoice) |
| `company` | varchar | 140 | Company |
| `total_sales_amount` | decimal | 21,9 | Total Sales amount (via Sales Order) |
| `total_billable_amount` | decimal | 21,9 | Total Billable Amount (via Timesheet) |
| `total_billed_amount` | decimal | 21,9 | Total Billed amount (via Sales Invoice) |
| `total_consumed_material_cost` | decimal | 21,9 | Total Consumed Material Cost |
| `cost_center` | varchar | 140 | Default Cost Center |
| `gross_margin` | decimal | 21,9 | Gross Margin |
| `per_gross_margin` | decimal | 21,9 | Gross Margin % |
| `collect_progress` | tinyint |  | Email users for progress updates |
| `holiday_list` | varchar | 140 | Holiday List |
| `frequency` | varchar | 140 | Frequency to collect progress (`Hourly`, `Twice Daily`, `Daily`, `Weekly`) |
| `from_time` | time | 6 | From Time |
| `to_time` | time | 6 | To Time |
| `first_email` | time | 6 | Time of the first email |
| `second_email` | time | 6 | Time of the second email |
| `daily_time_to_send` | time | 6 | Daily time to send |
| `day_to_send` | varchar | 140 | Day to Send (`Monday`, `Tuesday`, `Wednesday`, `Thursday`, `Friday`, `Saturday`, `Sunday`) |
| `weekly_time_to_send` | time | 6 | Weekly time to send |
| `message` | text |  | Message |
| `naming_series` | varchar | 140 | Series |
| `subject` | varchar | 140 | Subject |
| `costing_dashboard` | varchar | 140 | Costing Dashboard |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `project_type` | [`tabProject Type`](#tabproject-type) | matches name |
| `project_template` | [`tabProject Template`](#tabproject-template) | matches name |
| `department` | [`tabDepartment`](17-sirket-personel.md#tabdepartment) | matches name |
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | matches name |
| `sales_order` | [`tabSales Order`](06-satis.md#tabsales-order) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `holiday_list` | [`tabHoliday List`](17-sirket-personel.md#tabholiday-list) | matches name |
| `name` | [`tabProject User`](#tabproject-user) | matches parent, parentfield = 'users' |

## tabProject Type

Project types

> `name` is taken from the `project_type` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `project_type` | varchar | 140 | Project Type |
| `description` | text |  | Description |

## tabProject User

Users of a project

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
| `user` | varchar | 140 | User |
| `email` | varchar | 140 | Email |
| `image` | varchar | 140 | Image |
| `full_name` | varchar | 140 | Full Name |
| `welcome_email_sent` | tinyint |  | Welcome email sent |
| `view_attachments` | tinyint |  | View attachments |
| `hide_timesheets` | tinyint |  | Hide timesheets |
| `project_status` | text |  | Project Status |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabProject`](#tabproject) | matches name, parenttype = 'Project' |
| `parent` | [`tabProject Update`](#tabproject-update) | matches name, parenttype = 'Project Update' |
| `user` | [`tabUser`](19-sistem.md#tabuser) | matches name |

## tabProject Update

Project progress updates

> `name` comes from a naming series, for example `PROJ-UPD-.YYYY.-`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `naming_series` | varchar | 140 | Series |
| `project` | varchar | 140 | Project |
| `sent` | tinyint |  | Sent |
| `date` | date |  | Date |
| `time` | time | 6 | Time |
| `amended_from` | varchar | 140 | Amended From |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `project` | [`tabProject`](#tabproject) | matches name |
| `amended_from` | [`tabProject Update`](#tabproject-update) | matches name |
| `name` | [`tabProject User`](#tabproject-user) | matches parent, parentfield = 'users' |

## tabProject Template

Project templates

> The user types the `name` value.

> Fields not in version 15: `disabled`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `project_type` | varchar | 140 | Project Type |
| `disabled` | tinyint |  | Disabled |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `project_type` | [`tabProject Type`](#tabproject-type) | matches name |
| `name` | [`tabProject Template Task`](#tabproject-template-task) | matches parent, parentfield = 'tasks' |

## tabProject Template Task

Tasks of a project template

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
| `task` | varchar | 140 | Task |
| `subject` | varchar | 140 | Subject |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabProject Template`](#tabproject-template) | matches name, parenttype = 'Project Template' |
| `task` | [`tabTask`](#tabtask) | matches name |

## tabTask

Tasks

> `name` comes from a naming series, for example `TASK-.YYYY.-.#####`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `subject` | varchar | 140 | Subject |
| `project` | varchar | 140 | Project |
| `issue` | varchar | 140 | Issue |
| `type` | varchar | 140 | Type |
| `is_group` | tinyint |  | Is Group |
| `status` | varchar | 140 | Status (`Open`, `Working`, `Pending Review`, `Overdue`, `Template`, `Completed`, `Cancelled`) |
| `priority` | varchar | 140 | Priority (`Low`, `Medium`, `High`, `Urgent`) |
| `color` | varchar | 140 | Color |
| `parent_task` | varchar | 140 | Parent Task |
| `exp_start_date` | datetime | 6 | Expected Start Date |
| `expected_time` | decimal | 21,9 | Expected Time (in hours) |
| `task_weight` | decimal | 21,9 | Weight |
| `exp_end_date` | datetime | 6 | Expected End Date |
| `progress` | decimal | 21,9 | % Progress |
| `is_milestone` | tinyint |  | Is Milestone |
| `description` | longtext |  | Task Description |
| `depends_on_tasks` | longtext |  | Depends on Tasks |
| `act_start_date` | date |  | Actual Start Date (via Timesheet) |
| `actual_time` | decimal | 21,9 | Actual Time in Hours (via Timesheet) |
| `act_end_date` | date |  | Actual End Date (via Timesheet) |
| `total_costing_amount` | decimal | 21,9 | Total Costing Amount (via Timesheet) |
| `total_billing_amount` | decimal | 21,9 | Total Billable Amount (via Timesheet) |
| `review_date` | date |  | Review Date |
| `closing_date` | date |  | Closing Date |
| `department` | varchar | 140 | Department |
| `company` | varchar | 140 | Company |
| `lft` | int |  | Left value in the tree |
| `rgt` | int |  | Right value in the tree |
| `old_parent` | varchar | 140 | Previous parent |
| `completed_by` | varchar | 140 | Completed By |
| `is_template` | tinyint |  | Is Template |
| `start` | int |  | Begin On (Days) |
| `duration` | int |  | Duration (Days) |
| `completed_on` | date |  | Completed On |
| `template_task` | varchar | 140 | Template Task |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `project` | [`tabProject`](#tabproject) | matches name |
| `issue` | [`tabIssue`](16-servis.md#tabissue) | matches name |
| `type` | [`tabTask Type`](#tabtask-type) | matches name |
| `parent_task` | [`tabTask`](#tabtask) | matches name |
| `department` | [`tabDepartment`](17-sirket-personel.md#tabdepartment) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `completed_by` | [`tabUser`](19-sistem.md#tabuser) | matches name |
| `name` | [`tabTask Depends On`](#tabtask-depends-on) | matches parent, parentfield = 'depends_on' |

## tabTask Type

Task types

> The user types the `name` value.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `weight` | decimal | 21,9 | Weight |
| `description` | text |  | Description |

## tabTask Depends On

Tasks a task depends on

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
| `task` | varchar | 140 | Task |
| `subject` | text |  | Subject |
| `project` | text |  | Project |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabTask`](#tabtask) | matches name, parenttype = 'Task' |
| `task` | [`tabTask`](#tabtask) | matches name |

## tabDependent Task

Tasks waiting on a task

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
| `task` | varchar | 140 | Task |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `task` | [`tabTask`](#tabtask) | matches name |

## tabTimesheet

Time Sheet

> `name` comes from a naming series, for example `TS-.YYYY.-`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `title` | varchar | 140 | Title |
| `naming_series` | varchar | 140 | Series |
| `company` | varchar | 140 | Company |
| `sales_invoice` | varchar | 140 | Sales invoice |
| `status` | varchar | 140 | Status (`Draft`, `Submitted`, `Partially Billed`, `Billed`, `Payslip`, `Completed`, `Cancelled`) |
| `employee` | varchar | 140 | Employee |
| `employee_name` | varchar | 140 | Employee Name |
| `department` | varchar | 140 | Department |
| `user` | varchar | 140 | User |
| `start_date` | date |  | Start Date |
| `end_date` | date |  | End Date |
| `total_hours` | decimal | 21,9 | Total Working Hours |
| `total_billable_hours` | decimal | 21,9 | Total Billable Hours |
| `total_billed_hours` | decimal | 21,9 | Total Billed Hours |
| `total_costing_amount` | decimal | 21,9 | Total Costing Amount |
| `total_billable_amount` | decimal | 21,9 | Total Billable Amount |
| `total_billed_amount` | decimal | 21,9 | Total Billed Amount |
| `per_billed` | decimal | 21,9 | % Amount Billed |
| `note` | longtext |  | Note |
| `amended_from` | varchar | 140 | Amended From |
| `parent_project` | varchar | 140 | Project |
| `customer` | varchar | 140 | Customer |
| `currency` | varchar | 140 | Currency |
| `base_total_costing_amount` | decimal | 21,9 | Base Total Costing Amount |
| `base_total_billable_amount` | decimal | 21,9 | Base Total Billable Amount |
| `base_total_billed_amount` | decimal | 21,9 | Base Total Billed Amount |
| `exchange_rate` | decimal | 21,9 | Exchange Rate |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `sales_invoice` | [`tabSales Invoice`](02-fatura-vergi.md#tabsales-invoice) | matches name |
| `employee` | [`tabEmployee`](17-sirket-personel.md#tabemployee) | matches name |
| `department` | [`tabDepartment`](17-sirket-personel.md#tabdepartment) | matches name |
| `user` | [`tabUser`](19-sistem.md#tabuser) | matches name |
| `amended_from` | [`tabTimesheet`](#tabtimesheet) | matches name |
| `parent_project` | [`tabProject`](#tabproject) | matches name |
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | matches name |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `name` | [`tabTimesheet Detail`](#tabtimesheet-detail) | matches parent, parentfield = 'time_logs' |

## tabTimesheet Detail

Lines of a timesheet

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
| `activity_type` | varchar | 140 | Activity Type |
| `from_time` | datetime | 6 | From Time |
| `expected_hours` | decimal | 21,9 | Expected Hrs |
| `hours` | decimal | 21,9 | Hrs |
| `to_time` | datetime | 6 | To Time |
| `completed` | tinyint |  | Completed |
| `project` | varchar | 140 | Project |
| `task` | varchar | 140 | Task |
| `billing_hours` | decimal | 21,9 | Billing Hours |
| `billing_rate` | decimal | 21,9 | Billing Rate |
| `billing_amount` | decimal | 21,9 | Billing Amount |
| `costing_rate` | decimal | 21,9 | Costing Rate |
| `costing_amount` | decimal | 21,9 | Costing Amount |
| `sales_invoice` | varchar | 140 | Sales invoice |
| `is_billable` | tinyint |  | Is Billable |
| `project_name` | varchar | 140 | Project Name |
| `description` | text |  | Description |
| `base_billing_rate` | decimal | 21,9 | Billing Rate |
| `base_billing_amount` | decimal | 21,9 | Billing Amount |
| `base_costing_rate` | decimal | 21,9 | Costing Rate |
| `base_costing_amount` | decimal | 21,9 | Costing Amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabTimesheet`](#tabtimesheet) | matches name, parenttype = 'Timesheet' |
| `activity_type` | [`tabActivity Type`](#tabactivity-type) | matches name |
| `project` | [`tabProject`](#tabproject) | matches name |
| `task` | [`tabTask`](#tabtask) | matches name |
| `sales_invoice` | [`tabSales Invoice`](02-fatura-vergi.md#tabsales-invoice) | matches name |

## tabActivity Type

Activity types

> `name` is taken from the `activity_type` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `activity_type` | varchar | 140 | Activity Type |
| `costing_rate` | decimal | 21,9 | Default Costing Rate |
| `billing_rate` | decimal | 21,9 | Default Billing Rate |
| `disabled` | tinyint |  | Disabled |

## tabActivity Cost

Activity cost by employee

> `name` comes from a naming series, for example `PROJ-ACC-.#####`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `activity_type` | varchar | 140 | Activity Type |
| `employee` | varchar | 140 | Employee |
| `employee_name` | varchar | 140 | Employee Name |
| `department` | varchar | 140 | Department |
| `billing_rate` | decimal | 21,9 | Billing Rate |
| `costing_rate` | decimal | 21,9 | Costing Rate |
| `title` | varchar | 140 | Title |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `activity_type` | [`tabActivity Type`](#tabactivity-type) | matches name |
| `employee` | [`tabEmployee`](17-sirket-personel.md#tabemployee) | matches name |
| `department` | [`tabDepartment`](17-sirket-personel.md#tabdepartment) | matches name |
