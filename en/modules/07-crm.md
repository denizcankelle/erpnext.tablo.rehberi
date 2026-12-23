# CRM

[← Home](../README.md) · [Türkçe](../../moduller/07-crm.md) · 26 tables

| Table | Description |
|---|---|
| [`tabLead`](#tablead) | Leads |
| [`tabProspect`](#tabprospect) | Prospects |
| [`tabProspect Lead`](#tabprospect-lead) | Leads linked to a prospect |
| [`tabProspect Opportunity`](#tabprospect-opportunity) | Opportunities of a prospect |
| [`tabOpportunity`](#tabopportunity) | Opportunities |
| [`tabOpportunity Item`](#tabopportunity-item) | Item lines of an opportunity |
| [`tabOpportunity Type`](#tabopportunity-type) | Opportunity types |
| [`tabOpportunity Lost Reason`](#tabopportunity-lost-reason) | Reasons for losing opportunities |
| [`tabOpportunity Lost Reason Detail`](#tabopportunity-lost-reason-detail) | Lost reason detail lines |
| [`tabLost Reason Detail`](#tablost-reason-detail) | Lost reasons selected on an opportunity |
| [`tabSales Stage`](#tabsales-stage) | Sales stages |
| [`tabMarket Segment`](#tabmarket-segment) | Market segments |
| [`tabCompetitor`](#tabcompetitor) | Competitors |
| [`tabCompetitor Detail`](#tabcompetitor-detail) | Competitors selected on a document |
| [`tabCRM Note`](#tabcrm-note) | Notes on leads, prospects and opportunities |
| [`tabCampaign`](#tabcampaign) | Marketing campaigns |
| [`tabCampaign Email Schedule`](#tabcampaign-email-schedule) | Email schedule of a campaign |
| [`tabEmail Campaign`](#tabemail-campaign) | Email campaigns assigned to recipients |
| [`tabAppointment`](#tabappointment) | Customer appointments |
| [`tabAppointment Booking Slots`](#tabappointment-booking-slots) | Bookable appointment slots |
| [`tabAvailability Of Slots`](#tabavailability-of-slots) | Available appointment times by day |
| [`tabContract`](#tabcontract) | Contracts |
| [`tabContract Fulfilment Checklist`](#tabcontract-fulfilment-checklist) | Fulfilment checklist of a contract |
| [`tabContract Template`](#tabcontract-template) | Contract templates |
| [`tabContract Template Fulfilment Terms`](#tabcontract-template-fulfilment-terms) | Fulfilment terms of a contract template |
| [`tabFrappe CRM Allowed User`](#tabfrappe-crm-allowed-user) | Users allowed in the Frappe CRM integration |

## tabLead

Leads

> `name` comes from a naming series, for example `CRM-LEAD-.YYYY.-`

> Fields not in version 15: `utm_content`, `utm_source`, `utm_medium`, `utm_campaign`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `naming_series` | varchar | 140 | Series |
| `lead_name` | varchar | 140 | Full Name |
| `company_name` | varchar | 140 | Organization Name |
| `email_id` | varchar | 140 | Email |
| `lead_owner` | varchar | 140 | Lead Owner |
| `status` | varchar | 140 | Status (`Lead`, `Open`, `Replied`, `Opportunity`, `Quotation`, `Lost Quotation`, `Interested`, `Converted`, `Do Not Contact`) |
| `salutation` | varchar | 140 | Salutation |
| `gender` | varchar | 140 | Gender |
| `customer` | varchar | 140 | From Customer |
| `image` | text |  | Image |
| `phone` | varchar | 140 | Phone |
| `mobile_no` | varchar | 140 | Mobile No |
| `fax` | varchar | 140 | Fax |
| `type` | varchar | 140 | Lead Type (`Client`, `Channel Partner`, `Consultant`) |
| `market_segment` | varchar | 140 | Market Segment |
| `industry` | varchar | 140 | Industry |
| `request_type` | varchar | 140 | Request Type (`Product Enquiry`, `Request for Information`, `Suggestions`, `Other`) |
| `company` | varchar | 140 | Company |
| `website` | varchar | 140 | Website |
| `territory` | varchar | 140 | Territory |
| `unsubscribed` | tinyint |  | Unsubscribed |
| `blog_subscriber` | tinyint |  | Blog Subscriber |
| `title` | varchar | 140 | Title |
| `language` | varchar | 140 | Print Language |
| `first_name` | varchar | 140 | First Name |
| `middle_name` | varchar | 140 | Middle Name |
| `last_name` | varchar | 140 | Last Name |
| `no_of_employees` | varchar | 140 | No of Employees |
| `whatsapp_no` | varchar | 140 | WhatsApp |
| `phone_ext` | varchar | 140 | Phone Ext. |
| `qualified_by` | varchar | 140 | Qualified By |
| `qualified_on` | date |  | Qualified on |
| `qualification_status` | varchar | 140 | Qualification Status (`Unqualified`, `In Process`, `Qualified`) |
| `job_title` | varchar | 140 | Job Title |
| `annual_revenue` | decimal | 21,9 | Annual Revenue |
| `disabled` | tinyint |  | Disabled |
| `city` | varchar | 140 | City |
| `state` | varchar | 140 | State/Province |
| `country` | varchar | 140 | Country |
| `utm_content` | varchar | 140 | Content |
| `utm_source` | varchar | 140 | Source |
| `utm_medium` | varchar | 140 | Medium |
| `utm_campaign` | varchar | 140 | Campaign |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `lead_owner` | [`tabUser`](19-sistem.md#tabuser) | matches name |
| `salutation` | [`tabSalutation`](18-adres-iletisim.md#tabsalutation) | matches name |
| `gender` | [`tabGender`](18-adres-iletisim.md#tabgender) | matches name |
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | matches name |
| `market_segment` | [`tabMarket Segment`](#tabmarket-segment) | matches name |
| `industry` | [`tabIndustry Type`](06-satis.md#tabindustry-type) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `territory` | [`tabTerritory`](06-satis.md#tabterritory) | matches name |
| `language` | [`tabLanguage`](18-adres-iletisim.md#tablanguage) | matches name |
| `qualified_by` | [`tabUser`](19-sistem.md#tabuser) | matches name |
| `country` | [`tabCountry`](18-adres-iletisim.md#tabcountry) | matches name |
| `name` | [`tabCRM Note`](#tabcrm-note) | matches parent, parentfield = 'notes' |

## tabProspect

Prospects

> `name` is taken from the `company_name` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `company_name` | varchar | 140 | Company Name |
| `industry` | varchar | 140 | Industry |
| `market_segment` | varchar | 140 | Market Segment |
| `customer_group` | varchar | 140 | Customer Group |
| `territory` | varchar | 140 | Territory |
| `no_of_employees` | varchar | 140 | No of Employees |
| `annual_revenue` | decimal | 21,9 | Annual Revenue |
| `fax` | varchar | 140 | Fax |
| `website` | varchar | 140 | Website |
| `prospect_owner` | varchar | 140 | Prospect Owner |
| `company` | varchar | 140 | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `industry` | [`tabIndustry Type`](06-satis.md#tabindustry-type) | matches name |
| `market_segment` | [`tabMarket Segment`](#tabmarket-segment) | matches name |
| `customer_group` | [`tabCustomer Group`](06-satis.md#tabcustomer-group) | matches name |
| `territory` | [`tabTerritory`](06-satis.md#tabterritory) | matches name |
| `prospect_owner` | [`tabUser`](19-sistem.md#tabuser) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `name` | [`tabProspect Opportunity`](#tabprospect-opportunity) | matches parent, parentfield = 'opportunities' |
| `name` | [`tabProspect Lead`](#tabprospect-lead) | matches parent, parentfield = 'leads' |
| `name` | [`tabCRM Note`](#tabcrm-note) | matches parent, parentfield = 'notes' |

## tabProspect Lead

Leads linked to a prospect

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
| `lead` | varchar | 140 | Lead |
| `lead_name` | varchar | 140 | Lead Name |
| `status` | varchar | 140 | Status |
| `email` | varchar | 140 | Email |
| `mobile_no` | varchar | 140 | Mobile No |
| `lead_owner` | varchar | 140 | Lead Owner |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabProspect`](#tabprospect) | matches name, parenttype = 'Prospect' |
| `lead` | [`tabLead`](#tablead) | matches name |

## tabProspect Opportunity

Opportunities of a prospect

> Child table; it is linked to its parent document by the `parent` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | bigint |  | Record name (primary key) |
| `parent` | varchar | 140 | Name of the parent record |
| `parenttype` | varchar | 140 | Document type of the parent record |
| `parentfield` | varchar | 140 | Name of the child table field on the parent |
| `idx` | int |  | Line number |
| `opportunity` | varchar | 140 | Opportunity |
| `amount` | decimal | 21,9 | Amount |
| `stage` | varchar | 140 | Stage |
| `probability` | decimal | 21,9 | Probability |
| `expected_closing` | date |  | Closing |
| `currency` | varchar | 140 | Currency |
| `deal_owner` | varchar | 140 | Deal Owner |
| `contact_person` | varchar | 140 | Contact Person |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabProspect`](#tabprospect) | matches name, parenttype = 'Prospect' |
| `opportunity` | [`tabOpportunity`](#tabopportunity) | matches name |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | matches name |

## tabOpportunity

Opportunities

> `name` comes from a naming series, for example `CRM-OPP-.YYYY.-`

> Fields not in version 15: `utm_source`, `utm_campaign`, `utm_medium`, `utm_content`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `naming_series` | varchar | 140 | Series |
| `opportunity_from` | varchar | 140 | Opportunity From |
| `party_name` | varchar | 140 | Party; document type is in `opportunity_from` |
| `customer_name` | varchar | 140 | Customer Name |
| `title` | varchar | 140 | Title |
| `opportunity_type` | varchar | 140 | Opportunity Type |
| `status` | varchar | 140 | Status (`Open`, `Quotation`, `Converted`, `Lost`, `Replied`, `Closed`) |
| `order_lost_reason` | text |  | Detailed Reason |
| `lost_on` | date |  | Lost On |
| `expected_closing` | date |  | Expected Closing Date |
| `currency` | varchar | 140 | Currency |
| `opportunity_amount` | decimal | 21,9 | Opportunity Amount |
| `sales_stage` | varchar | 140 | Sales Stage |
| `probability` | decimal | 21,9 | Probability (%) |
| `customer_address` | varchar | 140 | Customer / Lead Address |
| `address_display` | longtext |  | Address |
| `territory` | varchar | 140 | Territory |
| `customer_group` | varchar | 140 | Customer Group |
| `contact_person` | varchar | 140 | Contact Person |
| `contact_display` | text |  | Contact |
| `contact_email` | varchar | 140 | Contact Email |
| `contact_mobile` | varchar | 140 | Contact Mobile |
| `company` | varchar | 140 | Company |
| `transaction_date` | date |  | Opportunity Date |
| `amended_from` | varchar | 140 | Amended From |
| `first_response_time` | decimal | 21,9 | First Response Time |
| `language` | varchar | 140 | Print Language |
| `base_opportunity_amount` | decimal | 21,9 | Opportunity Amount (Company Currency) |
| `base_total` | decimal | 21,9 | Total (Company Currency) |
| `total` | decimal | 21,9 | Total |
| `conversion_rate` | decimal | 21,9 | Exchange Rate |
| `no_of_employees` | varchar | 140 | No of Employees |
| `annual_revenue` | decimal | 21,9 | Annual Revenue |
| `industry` | varchar | 140 | Industry |
| `market_segment` | varchar | 140 | Market Segment |
| `opportunity_owner` | varchar | 140 | Opportunity Owner |
| `website` | varchar | 140 | Website |
| `whatsapp` | varchar | 140 | WhatsApp |
| `phone` | varchar | 140 | Phone |
| `phone_ext` | varchar | 140 | Phone Ext. |
| `job_title` | varchar | 140 | Job Title |
| `city` | varchar | 140 | City |
| `state` | varchar | 140 | State/Province |
| `country` | varchar | 140 | Country |
| `utm_source` | varchar | 140 | Source |
| `utm_campaign` | varchar | 140 | Campaign |
| `utm_medium` | varchar | 140 | Medium |
| `utm_content` | varchar | 140 | Content |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `opportunity_from` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |
| `opportunity_type` | [`tabOpportunity Type`](#tabopportunity-type) | matches name |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | matches name |
| `sales_stage` | [`tabSales Stage`](#tabsales-stage) | matches name |
| `customer_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | matches name |
| `territory` | [`tabTerritory`](06-satis.md#tabterritory) | matches name |
| `customer_group` | [`tabCustomer Group`](06-satis.md#tabcustomer-group) | matches name |
| `contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | matches name |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | matches name |
| `amended_from` | [`tabOpportunity`](#tabopportunity) | matches name |
| `language` | [`tabLanguage`](18-adres-iletisim.md#tablanguage) | matches name |
| `industry` | [`tabIndustry Type`](06-satis.md#tabindustry-type) | matches name |
| `market_segment` | [`tabMarket Segment`](#tabmarket-segment) | matches name |
| `opportunity_owner` | [`tabUser`](19-sistem.md#tabuser) | matches name |
| `country` | [`tabCountry`](18-adres-iletisim.md#tabcountry) | matches name |
| `name` | [`tabOpportunity Item`](#tabopportunity-item) | matches parent, parentfield = 'items' |
| `name` | [`tabOpportunity Lost Reason Detail`](#tabopportunity-lost-reason-detail) | matches parent, parentfield = 'lost_reasons' |
| `name` | [`tabCompetitor Detail`](#tabcompetitor-detail) | matches parent, parentfield = 'competitors' |
| `name` | [`tabCRM Note`](#tabcrm-note) | matches parent, parentfield = 'notes' |

## tabOpportunity Item

Item lines of an opportunity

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
| `qty` | decimal | 21,9 | Qty |
| `item_group` | varchar | 140 | Item Group |
| `brand` | varchar | 140 | Brand |
| `uom` | varchar | 140 | UOM |
| `item_name` | varchar | 140 | Item Name |
| `description` | longtext |  | Description |
| `image` | text |  | Image |
| `rate` | decimal | 21,9 | Rate |
| `base_amount` | decimal | 21,9 | Amount (Company Currency) |
| `amount` | decimal | 21,9 | Amount |
| `base_rate` | decimal | 21,9 | Rate (Company Currency) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabOpportunity`](#tabopportunity) | matches name, parenttype = 'Opportunity' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | matches name |
| `item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | matches name |
| `brand` | [`tabBrand`](09-stok-tanim.md#tabbrand) | matches name |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | matches name |

## tabOpportunity Type

Opportunity types

> The user types the `name` value.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `description` | text |  | Description |

## tabOpportunity Lost Reason

Reasons for losing opportunities

> `name` is taken from the `lost_reason` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `lost_reason` | varchar | 140 | Lost Reason |

## tabOpportunity Lost Reason Detail

Lost reason detail lines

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
| `lost_reason` | varchar | 140 | Opportunity Lost Reason |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabOpportunity`](#tabopportunity) | matches name, parenttype = 'Opportunity' |
| `lost_reason` | [`tabOpportunity Lost Reason`](#tabopportunity-lost-reason) | matches name |

## tabLost Reason Detail

Lost reasons selected on an opportunity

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
| `lost_reason` | varchar | 140 | Opportunity Lost Reason |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `lost_reason` | [`tabOpportunity Lost Reason`](#tabopportunity-lost-reason) | matches name |

## tabSales Stage

Sales stages

> `name` is taken from the `stage_name` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `stage_name` | varchar | 140 | Stage Name |

## tabMarket Segment

Market segments

> `name` is taken from the `market_segment` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `market_segment` | varchar | 140 | Market Segment |

## tabCompetitor

Competitors

> `name` is taken from the `competitor_name` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `competitor_name` | varchar | 140 | Competitor Name |
| `website` | varchar | 140 | Website |

## tabCompetitor Detail

Competitors selected on a document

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
| `competitor` | varchar | 140 | Competitor |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabOpportunity`](#tabopportunity) | matches name, parenttype = 'Opportunity' |
| `parent` | [`tabQuotation`](06-satis.md#tabquotation) | matches name, parenttype = 'Quotation' |
| `competitor` | [`tabCompetitor`](#tabcompetitor) | matches name |

## tabCRM Note

Notes on leads, prospects and opportunities

> Child table; it is linked to its parent document by the `parent` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | bigint |  | Record name (primary key) |
| `parent` | varchar | 140 | Name of the parent record |
| `parenttype` | varchar | 140 | Document type of the parent record |
| `parentfield` | varchar | 140 | Name of the child table field on the parent |
| `idx` | int |  | Line number |
| `note` | longtext |  | Note |
| `added_by` | varchar | 140 | Added By |
| `added_on` | datetime | 6 | Added On |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabLead`](#tablead) | matches name, parenttype = 'Lead' |
| `parent` | [`tabOpportunity`](#tabopportunity) | matches name, parenttype = 'Opportunity' |
| `parent` | [`tabProspect`](#tabprospect) | matches name, parenttype = 'Prospect' |
| `added_by` | [`tabUser`](19-sistem.md#tabuser) | matches name |

## tabCampaign

Marketing campaigns

> `name` comes from a naming series, for example `SAL-CAM-.YYYY.-`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `campaign_name` | varchar | 140 | Campaign Name |
| `naming_series` | varchar | 140 | Naming Series |
| `description` | text |  | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `name` | [`tabCampaign Email Schedule`](#tabcampaign-email-schedule) | matches parent, parentfield = 'campaign_schedules' |

## tabCampaign Email Schedule

Email schedule of a campaign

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
| `send_after_days` | int |  | Send After (days) |
| `email_template` | varchar | 140 | Email Template |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabCampaign`](#tabcampaign) | matches name, parenttype = 'Campaign' |
| `email_template` | [`tabEmail Template`](18-adres-iletisim.md#tabemail-template) | matches name |

## tabEmail Campaign

Email campaigns assigned to recipients

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `campaign_name` | varchar | 140 | Campaign |
| `status` | varchar | 140 | Status (`Scheduled`, `In Progress`, `Completed`, `Unsubscribed`) |
| `start_date` | date |  | Start Date |
| `end_date` | date |  | End Date |
| `email_campaign_for` | varchar | 140 | Email Campaign For (`Lead`, `Contact`, `Email Group`) |
| `recipient` | varchar | 140 | Recipient; document type is in `email_campaign_for` |
| `sender` | varchar | 140 | Sender |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `campaign_name` | [`tabCampaign`](#tabcampaign) | matches name |
| `sender` | [`tabUser`](19-sistem.md#tabuser) | matches name |

## tabAppointment

Customer appointments

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `customer_name` | varchar | 140 | Name |
| `customer_phone_number` | varchar | 140 | Phone Number |
| `customer_skype` | varchar | 140 | Skype ID |
| `customer_details` | longtext |  | Details |
| `scheduled_time` | datetime | 6 | Scheduled Time |
| `status` | varchar | 140 | Status (`Open`, `Unverified`, `Closed`) |
| `calendar_event` | varchar | 140 | Calendar Event |
| `customer_email` | varchar | 140 | Email |
| `appointment_with` | varchar | 140 | Appointment With |
| `party` | varchar | 140 | Party; document type is in `appointment_with` |
| `created_through_portal` | tinyint |  | Created through Portal |
| `email_verified` | tinyint |  | Email Verified |
| `verification_token` | varchar | 140 | Verification Token |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `calendar_event` | [`tabEvent`](18-adres-iletisim.md#tabevent) | matches name |
| `appointment_with` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |

## tabAppointment Booking Slots

Bookable appointment slots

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
| `day_of_week` | varchar | 140 | Day Of Week (`Sunday`, `Monday`, `Tuesday`, `Wednesday`, `Thursday`, `Friday`, `Saturday`) |
| `from_time` | time | 6 | From Time |
| `to_time` | time | 6 | To Time |

## tabAvailability Of Slots

Available appointment times by day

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
| `day_of_week` | varchar | 140 | Day Of Week (`Sunday`, `Monday`, `Tuesday`, `Wednesday`, `Thursday`, `Friday`, `Saturday`) |
| `from_time` | time | 6 | From Time |
| `to_time` | time | 6 | To Time |

## tabContract

Contracts

> `name` comes from a naming series, for example `CON-.YYYY.-.#####`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `party_type` | varchar | 140 | Party Type (`Customer`, `Supplier`, `Employee`) |
| `is_signed` | tinyint |  | Signed |
| `party_name` | varchar | 140 | Party Name; document type is in `party_type` |
| `party_user` | varchar | 140 | Party User |
| `status` | varchar | 140 | Status (`Unsigned`, `Active`, `Inactive`, `Cancelled`) |
| `fulfilment_status` | varchar | 140 | Fulfilment Status (`N/A`, `Unfulfilled`, `Partially Fulfilled`, `Fulfilled`, `Lapsed`) |
| `start_date` | date |  | Start Date |
| `end_date` | date |  | End Date |
| `signee` | varchar | 140 | Signee |
| `signed_on` | datetime | 6 | Signed On |
| `ip_address` | varchar | 140 | IP Address |
| `contract_template` | varchar | 140 | Contract Template |
| `contract_terms` | longtext |  | Contract Terms |
| `requires_fulfilment` | tinyint |  | Requires Fulfilment |
| `fulfilment_deadline` | date |  | Fulfilment Deadline |
| `document_type` | varchar | 140 | Document Type (`Quotation`, `Project`, `Sales Order`, `Purchase Order`, `Sales Invoice`, `Purchase Invoice`) |
| `document_name` | varchar | 140 | Document Name; document type is in `document_type` |
| `amended_from` | varchar | 140 | Amended From |
| `signee_company` | longtext |  | Signee (Company) |
| `signed_by_company` | varchar | 140 | Signed By (Company) |
| `party_full_name` | varchar | 140 | Party Full Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `party_user` | [`tabUser`](19-sistem.md#tabuser) | matches name |
| `contract_template` | [`tabContract Template`](#tabcontract-template) | matches name |
| `amended_from` | [`tabContract`](#tabcontract) | matches name |
| `signed_by_company` | [`tabUser`](19-sistem.md#tabuser) | matches name |
| `name` | [`tabContract Fulfilment Checklist`](#tabcontract-fulfilment-checklist) | matches parent, parentfield = 'fulfilment_terms' |

## tabContract Fulfilment Checklist

Fulfilment checklist of a contract

> Child table; it is linked to its parent document by the `parent` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `docstatus` | tinyint |  | Approval status (0 draft, 1 submitted, 2 cancelled) |
| `parent` | varchar | 140 | Name of the parent record |
| `parenttype` | varchar | 140 | Document type of the parent record |
| `parentfield` | varchar | 140 | Name of the child table field on the parent |
| `idx` | int |  | Line number |
| `fulfilled` | tinyint |  | Fulfilled |
| `requirement` | varchar | 140 | Requirement |
| `notes` | text |  | Notes |
| `amended_from` | varchar | 140 | Amended From |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabContract`](#tabcontract) | matches name, parenttype = 'Contract' |
| `amended_from` | [`tabContract Fulfilment Checklist`](#tabcontract-fulfilment-checklist) | matches name |

## tabContract Template

Contract templates

> `name` is taken from the `title` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `title` | varchar | 140 | Title |
| `contract_terms` | longtext |  | Contract Terms and Conditions |
| `requires_fulfilment` | tinyint |  | Requires Fulfilment |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `name` | [`tabContract Template Fulfilment Terms`](#tabcontract-template-fulfilment-terms) | matches parent, parentfield = 'fulfilment_terms' |

## tabContract Template Fulfilment Terms

Fulfilment terms of a contract template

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
| `requirement` | varchar | 140 | Requirement |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabContract Template`](#tabcontract-template) | matches name, parenttype = 'Contract Template' |

## tabFrappe CRM Allowed User

Users allowed in the Frappe CRM integration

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

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user` | [`tabUser`](19-sistem.md#tabuser) | matches name |
