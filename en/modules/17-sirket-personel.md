# Company and Employees

[← Home](../README.md) · [Türkçe](../../moduller/17-sirket-personel.md) · 19 tables

| Table | Description |
|---|---|
| [`tabCompany`](#tabcompany) | Companies and their default accounts |
| [`tabBranch`](#tabbranch) | Branches |
| [`tabDepartment`](#tabdepartment) | Departments |
| [`tabDesignation`](#tabdesignation) | Designations |
| [`tabEmployee`](#tabemployee) | Employees |
| [`tabEmployee Education`](#tabemployee-education) | Education of an employee |
| [`tabEmployee External Work History`](#tabemployee-external-work-history) | Previous work experience of an employee |
| [`tabEmployee Internal Work History`](#tabemployee-internal-work-history) | Internal work history of an employee |
| [`tabEmployee Group`](#tabemployee-group) | Employee groups |
| [`tabEmployee Group Table`](#tabemployee-group-table) | Members of an employee group |
| [`tabHoliday List`](#tabholiday-list) | Holiday lists |
| [`tabHoliday`](#tabholiday) | Days in a holiday list |
| [`tabEmail Digest`](#tabemail-digest) | Email digest settings |
| [`tabEmail Digest Recipient`](#tabemail-digest-recipient) | Recipients of an email digest |
| [`tabWebsite Item Group`](#tabwebsite-item-group) | Item groups shown on the website |
| [`tabTransaction Deletion Record`](#tabtransaction-deletion-record) | Bulk deletion of company transactions |
| [`tabTransaction Deletion Record Details`](#tabtransaction-deletion-record-details) | Deleted document types and counts |
| [`tabTransaction Deletion Record Item`](#tabtransaction-deletion-record-item) | Document types excluded from deletion |
| [`tabTransaction Deletion Record To Delete`](#tabtransaction-deletion-record-to-delete) | Document types to be deleted |

## tabCompany

Companies and their default accounts

> `name` is taken from the `company_name` field.

> Fields not in version 15: `default_purchase_price_variance_account`, `default_manufacturing_variance_account`, `default_warehouse`, `sample_retention_warehouse`, `expenses_added_to_stock_account`, `expenses_added_to_stock_contra_account`, `reporting_currency`, `purchase_expense_account`, `purchase_expense_contra_account`, `service_expense_account`, `enable_item_wise_inventory_account`, `valuation_method`, `default_wip_warehouse`, `default_fg_warehouse`, `default_scrap_warehouse`, `accounts_frozen_till_date`, `role_allowed_for_frozen_entries`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `company_name` | varchar | 140 | Company |
| `abbr` | varchar | 140 | Abbr |
| `is_group` | tinyint |  | Is Group |
| `default_finance_book` | varchar | 140 | Default Finance Book |
| `domain` | varchar | 140 | Domain |
| `parent_company` | varchar | 140 | Parent Company |
| `company_logo` | text |  | Company Logo |
| `company_description` | longtext |  | Company Description |
| `sales_monthly_history` | text |  | Sales Monthly History |
| `transactions_annual_history` | longtext |  | Transactions Annual History |
| `monthly_sales_target` | decimal | 21,9 | Monthly Sales Target |
| `total_monthly_sales` | decimal | 21,9 | Total Monthly Sales |
| `default_currency` | varchar | 140 | Default Currency |
| `default_letter_head` | varchar | 140 | Default Letter Head |
| `default_holiday_list` | varchar | 140 | Default Holiday List |
| `default_warehouse_for_sales_return` | varchar | 140 | Default Warehouse for Sales Return |
| `country` | varchar | 140 | Country |
| `create_chart_of_accounts_based_on` | varchar | 140 | Create Chart Of Accounts Based On (`Standard Template`, `Existing Company`) |
| `chart_of_accounts` | varchar | 140 | Chart Of Accounts Template |
| `existing_company` | varchar | 140 | Existing Company |
| `tax_id` | varchar | 140 | Tax ID |
| `date_of_establishment` | date |  | Date of Establishment |
| `default_bank_account` | varchar | 140 | Default Bank Account |
| `default_cash_account` | varchar | 140 | Default Cash Account |
| `default_receivable_account` | varchar | 140 | Default Receivable Account |
| `round_off_account` | varchar | 140 | Round Off Account |
| `round_off_cost_center` | varchar | 140 | Round Off Cost Center |
| `write_off_account` | varchar | 140 | Write Off Account |
| `exchange_gain_loss_account` | varchar | 140 | Exchange Gain / Loss Account |
| `unrealized_exchange_gain_loss_account` | varchar | 140 | Unrealized Exchange Gain/Loss Account |
| `allow_account_creation_against_child_company` | tinyint |  | Allow Account Creation Against Child Company |
| `default_payable_account` | varchar | 140 | Default Payable Account |
| `default_expense_account` | varchar | 140 | Default Cost of Goods Sold Account |
| `default_income_account` | varchar | 140 | Default Income Account |
| `default_deferred_revenue_account` | varchar | 140 | Default Deferred Revenue Account |
| `default_deferred_expense_account` | varchar | 140 | Default Deferred Expense Account |
| `cost_center` | varchar | 140 | Default Cost Center |
| `credit_limit` | decimal | 21,9 | Credit Limit |
| `payment_terms` | varchar | 140 | Default Payment Terms Template |
| `enable_perpetual_inventory` | tinyint |  | Enable Perpetual Inventory |
| `default_inventory_account` | varchar | 140 | Default Inventory Account |
| `stock_adjustment_account` | varchar | 140 | Stock Adjustment Account |
| `default_purchase_price_variance_account` | varchar | 140 | Default Purchase Price Variance Account |
| `default_manufacturing_variance_account` | varchar | 140 | Default Manufacturing Variance Account |
| `stock_received_but_not_billed` | varchar | 140 | Stock Received But Not Billed |
| `accumulated_depreciation_account` | varchar | 140 | Accumulated Depreciation Account |
| `depreciation_expense_account` | varchar | 140 | Depreciation Expense Account |
| `series_for_depreciation_entry` | varchar | 140 | Series for Asset Depreciation Entry (Journal Entry) |
| `disposal_account` | varchar | 140 | Gain/Loss Account on Asset Disposal |
| `depreciation_cost_center` | varchar | 140 | Asset Depreciation Cost Center |
| `capital_work_in_progress_account` | varchar | 140 | Capital Work In Progress Account |
| `asset_received_but_not_billed` | varchar | 140 | Asset Received But Not Billed |
| `exception_budget_approver_role` | varchar | 140 | Exception Budget Approver Role |
| `date_of_incorporation` | date |  | Date of Incorporation |
| `date_of_commencement` | date |  | Date of Commencement |
| `phone_no` | varchar | 140 | Phone No |
| `fax` | varchar | 140 | Fax |
| `email` | varchar | 140 | Email |
| `website` | varchar | 140 | Website |
| `registration_details` | longtext |  | Registration Details |
| `lft` | int |  | Left value in the tree |
| `rgt` | int |  | Right value in the tree |
| `old_parent` | varchar | 140 | Previous parent (system) |
| `default_selling_terms` | varchar | 140 | Default Selling Terms |
| `default_buying_terms` | varchar | 140 | Default Buying Terms |
| `default_in_transit_warehouse` | varchar | 140 | Default In-Transit Warehouse |
| `default_warehouse` | varchar | 140 | Default Warehouse |
| `sample_retention_warehouse` | varchar | 140 | Sample Retention Warehouse |
| `unrealized_profit_loss_account` | varchar | 140 | Unrealized Profit / Loss Account |
| `default_discount_account` | varchar | 140 | Default Payment Discount Account |
| `enable_provisional_accounting_for_non_stock_items` | tinyint |  | Enable Provisional Accounting For Non Stock Items |
| `default_provisional_account` | varchar | 140 | Default Provisional Account |
| `default_advance_received_account` | varchar | 140 | Default Advance Received Account |
| `default_advance_paid_account` | varchar | 140 | Default Advance Paid Account |
| `book_advance_payments_in_separate_party_account` | tinyint |  | Book Advance Payments in Separate Party Account |
| `auto_exchange_rate_revaluation` | tinyint |  | Auto Create Exchange Rate Revaluation |
| `auto_err_frequency` | varchar | 140 | Frequency (`Daily`, `Weekly`, `Monthly`) |
| `submit_err_jv` | tinyint |  | Submit ERR Journals? |
| `expenses_added_to_stock_account` | varchar | 140 | Expenses Added To Stock Account |
| `expenses_added_to_stock_contra_account` | varchar | 140 | Expenses Added To Stock Contra Account |
| `reconcile_on_advance_payment_date` | tinyint |  | Reconcile on Advance Payment Date |
| `default_operating_cost_account` | varchar | 140 | Default Operating Cost Account |
| `round_off_for_opening` | varchar | 140 | Round Off for Opening |
| `reconciliation_takes_effect_on` | varchar | 140 | Reconciliation Takes Effect On (`Advance Payment Date`, `Oldest Of Invoice Or Advance`, `Reconciliation Date`) |
| `reporting_currency` | varchar | 140 | Reporting Currency |
| `purchase_expense_account` | varchar | 140 | Purchase Expense Account |
| `purchase_expense_contra_account` | varchar | 140 | Purchase Expense Contra Account |
| `service_expense_account` | varchar | 140 | Service Expense Account |
| `enable_item_wise_inventory_account` | tinyint |  | Enable Item-wise Inventory Account |
| `valuation_method` | varchar | 140 | Default Stock Valuation Method (`FIFO`, `Moving Average`, `LIFO`) |
| `default_wip_warehouse` | varchar | 140 | Default Work In Progress Warehouse |
| `default_fg_warehouse` | varchar | 140 | Default Finished Goods Warehouse |
| `default_scrap_warehouse` | varchar | 140 | Default Scrap Warehouse |
| `default_sales_contact` | varchar | 140 | Default Sales Contact |
| `accounts_frozen_till_date` | date |  | Accounts Frozen Till Date |
| `role_allowed_for_frozen_entries` | varchar | 140 | Roles Allowed to Set and Edit Frozen Account Entries |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `default_finance_book` | [`tabFinance Book`](01-genel-muhasebe.md#tabfinance-book) | matches name |
| `parent_company` | [`tabCompany`](#tabcompany) | matches name |
| `default_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `default_letter_head` | [`tabLetter Head`](18-adres-iletisim.md#tabletter-head) | matches name |
| `default_holiday_list` | [`tabHoliday List`](#tabholiday-list) | matches name |
| `default_warehouse_for_sales_return` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `country` | [`tabCountry`](18-adres-iletisim.md#tabcountry) | matches name |
| `existing_company` | [`tabCompany`](#tabcompany) | matches name |
| `default_bank_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `default_cash_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `default_receivable_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `round_off_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `round_off_cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `write_off_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `exchange_gain_loss_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `unrealized_exchange_gain_loss_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `default_payable_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `default_expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `default_income_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `default_deferred_revenue_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `default_deferred_expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `payment_terms` | [`tabPayment Terms Template`](03-odeme-banka.md#tabpayment-terms-template) | matches name |
| `default_inventory_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `stock_adjustment_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `default_purchase_price_variance_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `default_manufacturing_variance_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `stock_received_but_not_billed` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `accumulated_depreciation_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `depreciation_expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `disposal_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `depreciation_cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | matches name |
| `capital_work_in_progress_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `asset_received_but_not_billed` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `exception_budget_approver_role` | [`tabRole`](19-sistem.md#tabrole) | matches name |
| `default_selling_terms` | [`tabTerms and Conditions`](06-satis.md#tabterms-and-conditions) | matches name |
| `default_buying_terms` | [`tabTerms and Conditions`](06-satis.md#tabterms-and-conditions) | matches name |
| `default_in_transit_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `default_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `sample_retention_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `unrealized_profit_loss_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `default_discount_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `default_provisional_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `default_advance_received_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `default_advance_paid_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `expenses_added_to_stock_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `expenses_added_to_stock_contra_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `default_operating_cost_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `round_off_for_opening` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `reporting_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `purchase_expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `purchase_expense_contra_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `service_expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | matches name |
| `default_wip_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `default_fg_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `default_scrap_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | matches name |
| `default_sales_contact` | [`tabContact`](18-adres-iletisim.md#tabcontact) | matches name |
| `role_allowed_for_frozen_entries` | [`tabRole`](19-sistem.md#tabrole) | matches name |

## tabBranch

Branches

> `name` is taken from the `branch` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `branch` | varchar | 140 | Branch |

## tabDepartment

Departments

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `department_name` | varchar | 140 | Department |
| `parent_department` | varchar | 140 | Parent Department |
| `company` | varchar | 140 | Company |
| `is_group` | tinyint |  | Is Group |
| `disabled` | tinyint |  | Disabled |
| `lft` | int |  | Left value in the tree |
| `rgt` | int |  | Right value in the tree |
| `old_parent` | varchar | 140 | Previous parent |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent_department` | [`tabDepartment`](#tabdepartment) | matches name |
| `company` | [`tabCompany`](#tabcompany) | matches name |

## tabDesignation

Designations

> `name` is taken from the `designation_name` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `designation_name` | varchar | 140 | Designation |
| `description` | text |  | Description |

## tabEmployee

Employees

> `name` comes from a naming series, for example `HR-EMP-`

> Fields not in version 15: `create_user_automatically`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `employee` | varchar | 140 | Employee |
| `naming_series` | varchar | 140 | Series |
| `salutation` | varchar | 140 | Salutation |
| `first_name` | varchar | 140 | First Name |
| `middle_name` | varchar | 140 | Middle Name |
| `last_name` | varchar | 140 | Last Name |
| `employee_name` | varchar | 140 | Full Name |
| `image` | text |  | Image |
| `company` | varchar | 140 | Company |
| `status` | varchar | 140 | Status (`Active`, `Inactive`, `Suspended`, `Left`) |
| `employee_number` | varchar | 140 | Employee Number |
| `gender` | varchar | 140 | Gender |
| `date_of_birth` | date |  | Date of Birth |
| `date_of_joining` | date |  | Date of Joining |
| `emergency_phone_number` | varchar | 140 | Emergency Phone |
| `person_to_be_contacted` | varchar | 140 | Emergency Contact Name |
| `relation` | varchar | 140 | Relation |
| `user_id` | varchar | 140 | User ID |
| `create_user_permission` | tinyint |  | Create User Permission |
| `create_user_automatically` | tinyint |  | Create User Automatically |
| `scheduled_confirmation_date` | date |  | Offer Date |
| `final_confirmation_date` | date |  | Confirmation Date |
| `contract_end_date` | date |  | Contract End Date |
| `notice_number_of_days` | int |  | Notice (days) |
| `date_of_retirement` | date |  | Date Of Retirement |
| `department` | varchar | 140 | Department |
| `designation` | varchar | 140 | Designation |
| `reports_to` | varchar | 140 | Reports to |
| `branch` | varchar | 140 | Branch |
| `holiday_list` | varchar | 140 | Holiday List |
| `salary_mode` | varchar | 140 | Salary Mode (`Bank`, `Cash`, `Cheque`) |
| `bank_name` | varchar | 140 | Bank Name |
| `bank_ac_no` | varchar | 140 | Bank A/C No. |
| `cell_number` | varchar | 140 | Mobile |
| `prefered_contact_email` | varchar | 140 | Preferred Contact Email (`Company Email`, `Personal Email`, `User ID`) |
| `prefered_email` | varchar | 140 | Preferred Email |
| `company_email` | varchar | 140 | Company Email |
| `personal_email` | varchar | 140 | Personal Email |
| `unsubscribed` | tinyint |  | Unsubscribed |
| `permanent_accommodation_type` | varchar | 140 | Permanent Address Is (`Rented`, `Owned`) |
| `permanent_address` | text |  | Permanent Address |
| `current_accommodation_type` | varchar | 140 | Current Address Is (`Rented`, `Owned`) |
| `current_address` | text |  | Current Address |
| `bio` | longtext |  | Bio / Cover Letter |
| `passport_number` | varchar | 140 | Passport Number |
| `date_of_issue` | date |  | Date of Issue |
| `valid_upto` | date |  | Valid Up To |
| `place_of_issue` | varchar | 140 | Place of Issue |
| `marital_status` | varchar | 140 | Marital Status (`Single`, `Married`, `Divorced`, `Widowed`) |
| `blood_group` | varchar | 140 | Blood Group |
| `family_background` | text |  | Family Background |
| `health_details` | text |  | Health Details |
| `resignation_letter_date` | date |  | Resignation Letter Date |
| `relieving_date` | date |  | Relieving Date |
| `reason_for_leaving` | text |  | Reason for Leaving |
| `leave_encashed` | varchar | 140 | Leave Encashed? (`Yes`, `No`) |
| `encashment_date` | date |  | Encashment Date |
| `held_on` | date |  | Exit Interview Held On |
| `new_workplace` | varchar | 140 | New Workplace |
| `feedback` | text |  | Feedback |
| `lft` | int |  | Left value in the tree |
| `rgt` | int |  | Right value in the tree |
| `old_parent` | varchar | 140 | Previous parent |
| `attendance_device_id` | varchar | 140 | Attendance Device ID (Biometric/RF tag ID) |
| `salary_currency` | varchar | 140 | Salary Currency |
| `ctc` | decimal | 21,9 | Cost to Company (CTC) |
| `iban` | varchar | 140 | IBAN |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `salutation` | [`tabSalutation`](18-adres-iletisim.md#tabsalutation) | matches name |
| `company` | [`tabCompany`](#tabcompany) | matches name |
| `gender` | [`tabGender`](18-adres-iletisim.md#tabgender) | matches name |
| `user_id` | [`tabUser`](19-sistem.md#tabuser) | matches name |
| `department` | [`tabDepartment`](#tabdepartment) | matches name |
| `designation` | [`tabDesignation`](#tabdesignation) | matches name |
| `reports_to` | [`tabEmployee`](#tabemployee) | matches name |
| `branch` | [`tabBranch`](#tabbranch) | matches name |
| `holiday_list` | [`tabHoliday List`](#tabholiday-list) | matches name |
| `salary_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `name` | [`tabEmployee Education`](#tabemployee-education) | matches parent, parentfield = 'education' |
| `name` | [`tabEmployee External Work History`](#tabemployee-external-work-history) | matches parent, parentfield = 'external_work_history' |
| `name` | [`tabEmployee Internal Work History`](#tabemployee-internal-work-history) | matches parent, parentfield = 'internal_work_history' |

## tabEmployee Education

Education of an employee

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
| `school_univ` | text |  | School/University |
| `qualification` | varchar | 140 | Qualification |
| `level` | varchar | 140 | Level (`Graduate`, `Post Graduate`, `Under Graduate`) |
| `year_of_passing` | int |  | Year of Passing |
| `class_per` | varchar | 140 | Class / Percentage |
| `maj_opt_subj` | text |  | Major/Optional Subjects |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabEmployee`](#tabemployee) | matches name, parenttype = 'Employee' |

## tabEmployee External Work History

Previous work experience of an employee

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
| `designation` | varchar | 140 | Designation |
| `salary` | decimal | 21,9 | Salary |
| `address` | text |  | Address |
| `contact` | varchar | 140 | Contact |
| `total_experience` | varchar | 140 | Total Experience |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabEmployee`](#tabemployee) | matches name, parenttype = 'Employee' |

## tabEmployee Internal Work History

Internal work history of an employee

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
| `branch` | varchar | 140 | Branch |
| `department` | varchar | 140 | Department |
| `designation` | varchar | 140 | Designation |
| `from_date` | date |  | From Date |
| `to_date` | date |  | To Date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabEmployee`](#tabemployee) | matches name, parenttype = 'Employee' |
| `branch` | [`tabBranch`](#tabbranch) | matches name |
| `department` | [`tabDepartment`](#tabdepartment) | matches name |
| `designation` | [`tabDesignation`](#tabdesignation) | matches name |

## tabEmployee Group

Employee groups

> `name` is taken from the `employee_group_name` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `employee_group_name` | varchar | 140 | Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `name` | [`tabEmployee Group Table`](#tabemployee-group-table) | matches parent, parentfield = 'employee_list' |

## tabEmployee Group Table

Members of an employee group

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
| `employee` | varchar | 140 | Employee |
| `employee_name` | varchar | 140 | Employee Name |
| `user_id` | varchar | 140 | ERPNext User ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabEmployee Group`](#tabemployee-group) | matches name, parenttype = 'Employee Group' |
| `employee` | [`tabEmployee`](#tabemployee) | matches name |

## tabHoliday List

Holiday lists

> `name` is taken from the `holiday_list_name` field.

> Fields not in version 15: `is_half_day`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `holiday_list_name` | varchar | 140 | Holiday List Name |
| `from_date` | date |  | From Date |
| `to_date` | date |  | To Date |
| `total_holidays` | decimal | 21,9 | Total Holidays |
| `weekly_off` | varchar | 140 | Weekly Off (`Sunday`, `Monday`, `Tuesday`, `Wednesday`, `Thursday`, `Friday`, `Saturday`) |
| `color` | varchar | 140 | Color |
| `country` | varchar | 140 | Country |
| `subdivision` | varchar | 140 | Subdivision |
| `is_half_day` | tinyint |  | Is Half Day |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `name` | [`tabHoliday`](#tabholiday) | matches parent, parentfield = 'holidays' |

## tabHoliday

Days in a holiday list

> Child table; it is linked to its parent document by the `parent` field.

> Fields not in version 15: `is_half_day`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `parent` | varchar | 140 | Name of the parent record |
| `parenttype` | varchar | 140 | Document type of the parent record |
| `parentfield` | varchar | 140 | Name of the child table field on the parent |
| `idx` | int |  | Line number |
| `holiday_date` | date |  | Date |
| `description` | longtext |  | Description |
| `weekly_off` | tinyint |  | Weekly Off |
| `is_half_day` | tinyint |  | Is Half Day |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabHoliday List`](#tabholiday-list) | matches name, parenttype = 'Holiday List' |

## tabEmail Digest

Email digest settings

> The user types the `name` value.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `enabled` | tinyint |  | Enabled |
| `company` | varchar | 140 | For Company |
| `frequency` | varchar | 140 | How frequently? (`Daily`, `Weekly`, `Monthly`) |
| `next_send` | varchar | 140 | Next email will be sent on: |
| `income` | tinyint |  | New Income |
| `expenses_booked` | tinyint |  | New Expenses |
| `income_year_to_date` | tinyint |  | Annual Income |
| `expense_year_to_date` | tinyint |  | Annual Expenses |
| `bank_balance` | tinyint |  | Bank Balance |
| `credit_balance` | tinyint |  | Bank Credit Balance |
| `invoiced_amount` | tinyint |  | Receivables |
| `payables` | tinyint |  | Payables |
| `sales_orders_to_bill` | tinyint |  | Sales Orders to Bill |
| `purchase_orders_to_bill` | tinyint |  | Purchase Orders to Bill |
| `sales_order` | tinyint |  | New Sales Orders |
| `purchase_order` | tinyint |  | New Purchase Orders |
| `sales_orders_to_deliver` | tinyint |  | Sales Orders to Deliver |
| `purchase_orders_to_receive` | tinyint |  | Purchase Orders to Receive |
| `sales_invoice` | tinyint |  | New Sales Invoice |
| `purchase_invoice` | tinyint |  | New Purchase Invoice |
| `new_quotations` | tinyint |  | New Quotations |
| `pending_quotations` | tinyint |  | Open Quotations |
| `issue` | tinyint |  | Open Issues |
| `project` | tinyint |  | Open Projects |
| `purchase_orders_items_overdue` | tinyint |  | Purchase Orders Items Overdue |
| `calendar_events` | tinyint |  | Upcoming Calendar Events |
| `todo_list` | tinyint |  | Open To Do |
| `notifications` | tinyint |  | Open Notifications |
| `add_quote` | tinyint |  | Add Quote |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company` | [`tabCompany`](#tabcompany) | matches name |
| `name` | [`tabEmail Digest Recipient`](#tabemail-digest-recipient) | matches parent, parentfield = 'recipients' |

## tabEmail Digest Recipient

Recipients of an email digest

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
| `recipient` | varchar | 140 | Recipient |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabEmail Digest`](#tabemail-digest) | matches name, parenttype = 'Email Digest' |
| `recipient` | [`tabUser`](19-sistem.md#tabuser) | matches name |

## tabWebsite Item Group

Item groups shown on the website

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

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | matches name |

## tabTransaction Deletion Record

Bulk deletion of company transactions

> `name` comes from a naming series, for example `TDL.####`

> Fields not in version 15: `delete_bin_data_status`, `delete_leads_and_addresses_status`, `reset_company_default_values_status`, `clear_notifications_status`, `initialize_doctypes_table_status`, `delete_transactions_status`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `company` | varchar | 140 | Company |
| `amended_from` | varchar | 140 | Amended From |
| `status` | varchar | 140 | Status (`Queued`, `Running`, `Failed`, `Completed`, `Cancelled`) |
| `delete_bin_data_status` | varchar | 140 | Rebuild Bins (`Pending`, `Completed`, `Skipped`) |
| `delete_leads_and_addresses_status` | varchar | 140 | Delete Leads, Addresses and Contacts (`Pending`, `Completed`, `Skipped`) |
| `reset_company_default_values_status` | varchar | 140 | Reset Company Default Values (`Pending`, `Completed`, `Skipped`) |
| `clear_notifications_status` | varchar | 140 | Clear Notifications (`Pending`, `Completed`, `Skipped`) |
| `initialize_doctypes_table_status` | varchar | 140 | Initialize Summary Table (`Pending`, `Completed`, `Skipped`) |
| `delete_transactions_status` | varchar | 140 | Delete Transactions (`Pending`, `Completed`, `Skipped`) |
| `error_log` | longtext |  | Error Log |
| `process_in_single_transaction` | tinyint |  | Process in Single Transaction |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company` | [`tabCompany`](#tabcompany) | matches name |
| `amended_from` | [`tabTransaction Deletion Record`](#tabtransaction-deletion-record) | matches name |
| `name` | [`tabTransaction Deletion Record Details`](#tabtransaction-deletion-record-details) | matches parent, parentfield = 'doctypes' |
| `name` | [`tabTransaction Deletion Record To Delete`](#tabtransaction-deletion-record-to-delete) | matches parent, parentfield = 'doctypes_to_delete' |
| `name` | [`tabTransaction Deletion Record Item`](#tabtransaction-deletion-record-item) | matches parent, parentfield = 'doctypes_to_be_ignored' |

## tabTransaction Deletion Record Details

Deleted document types and counts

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
| `doctype_name` | varchar | 140 | DocType |
| `docfield_name` | varchar | 140 | DocField |
| `no_of_docs` | int |  | No of Docs |
| `done` | tinyint |  | Done |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabTransaction Deletion Record`](#tabtransaction-deletion-record) | matches name, parenttype = 'Transaction Deletion Record' |
| `doctype_name` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |

## tabTransaction Deletion Record Item

Document types excluded from deletion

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
| `doctype_name` | varchar | 140 | DocType |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabTransaction Deletion Record`](#tabtransaction-deletion-record) | matches name, parenttype = 'Transaction Deletion Record' |
| `doctype_name` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |

## tabTransaction Deletion Record To Delete

Document types to be deleted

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
| `doctype_name` | varchar | 140 | DocType |
| `company_field` | varchar | 140 | Company Field |
| `document_count` | int |  | Document Count |
| `child_doctypes` | text |  | Child DocTypes |
| `deleted` | tinyint |  | Deleted |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabTransaction Deletion Record`](#tabtransaction-deletion-record) | matches name, parenttype = 'Transaction Deletion Record' |
| `doctype_name` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |
