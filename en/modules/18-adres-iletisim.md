# Addresses, Contacts and Communication

[← Home](../README.md) · [Türkçe](../../moduller/18-adres-iletisim.md) · 20 tables

| Table | Description |
|---|---|
| [`tabAddress`](#tabaddress) | Addresses |
| [`tabContact`](#tabcontact) | Contacts |
| [`tabContact Email`](#tabcontact-email) | Email addresses of a contact |
| [`tabContact Phone`](#tabcontact-phone) | Phone numbers of a contact |
| [`tabDynamic Link`](#tabdynamic-link) | Links addresses and contacts to parties and other records |
| [`tabGender`](#tabgender) | Genders |
| [`tabSalutation`](#tabsalutation) | Salutations |
| [`tabCountry`](#tabcountry) | Countries |
| [`tabLanguage`](#tablanguage) | Languages |
| [`tabCommunication`](#tabcommunication) | Communications (email and others) |
| [`tabCommunication Link`](#tabcommunication-link) | Records a communication is linked to |
| [`tabEmail Queue`](#tabemail-queue) | Queued and sent emails |
| [`tabEmail Queue Recipient`](#tabemail-queue-recipient) | Recipients of an email |
| [`tabEmail Template`](#tabemail-template) | Email templates |
| [`tabEvent`](#tabevent) | Calendar events |
| [`tabEvent Participants`](#tabevent-participants) | Participants of an event |
| [`tabToDo`](#tabtodo) | To-dos and assignments |
| [`tabNote`](#tabnote) | User notes |
| [`tabComment`](#tabcomment) | Document comments and timeline entries |
| [`tabLetter Head`](#tabletter-head) | Letter heads |

## tabAddress

Addresses

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `address_title` | varchar | 140 | Address Title |
| `address_type` | varchar | 140 | Address Type (`Billing`, `Shipping`, `Office`, `Personal`, `Plant`, `Postal`, `Shop`, `Subsidiary`, `Warehouse`, `Current`, `Permanent`, `Other`) |
| `address_line1` | varchar | 240 | Address Line 1 |
| `address_line2` | varchar | 240 | Address Line 2 |
| `city` | varchar | 140 | City/Town |
| `county` | varchar | 140 | County |
| `state` | varchar | 140 | State/Province |
| `country` | varchar | 140 | Country |
| `pincode` | varchar | 140 | Postal Code |
| `email_id` | varchar | 140 | Email Address |
| `phone` | varchar | 140 | Phone |
| `fax` | varchar | 140 | Fax |
| `is_primary_address` | tinyint |  | Preferred Billing Address |
| `is_shipping_address` | tinyint |  | Preferred Shipping Address |
| `disabled` | tinyint |  | Disabled |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `country` | [`tabCountry`](#tabcountry) | matches name |
| `name` | [`tabDynamic Link`](#tabdynamic-link) | matches parent, parentfield = 'links' |

## tabContact

Contacts

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `first_name` | varchar | 140 | First Name |
| `last_name` | varchar | 140 | Last Name |
| `email_id` | varchar | 140 | Email Address |
| `user` | varchar | 140 | User ID |
| `status` | varchar | 140 | Status (`Passive`, `Open`, `Replied`) |
| `salutation` | varchar | 140 | Salutation |
| `gender` | varchar | 140 | Gender |
| `phone` | varchar | 140 | Phone |
| `image` | text |  | Image |
| `is_primary_contact` | tinyint |  | Is Primary Contact |
| `department` | varchar | 140 | Department |
| `designation` | varchar | 140 | Designation |
| `unsubscribed` | tinyint |  | Unsubscribed |
| `middle_name` | varchar | 140 | Middle Name |
| `address` | varchar | 140 | Address |
| `mobile_no` | varchar | 140 | Mobile No |
| `pulled_from_google_contacts` | tinyint |  | Pulled from Google Contacts |
| `sync_with_google_contacts` | tinyint |  | Sync with Google Contacts |
| `google_contacts` | varchar | 140 | Google Contacts |
| `google_contacts_id` | varchar | 140 | Google Contacts Id |
| `company_name` | varchar | 140 | Company Name |
| `full_name` | varchar | 140 | Full Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user` | [`tabUser`](19-sistem.md#tabuser) | matches name |
| `salutation` | [`tabSalutation`](#tabsalutation) | matches name |
| `gender` | [`tabGender`](#tabgender) | matches name |
| `address` | [`tabAddress`](#tabaddress) | matches name |
| `name` | [`tabDynamic Link`](#tabdynamic-link) | matches parent, parentfield = 'links' |
| `name` | [`tabContact Email`](#tabcontact-email) | matches parent, parentfield = 'email_ids' |
| `name` | [`tabContact Phone`](#tabcontact-phone) | matches parent, parentfield = 'phone_nos' |

## tabContact Email

Email addresses of a contact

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
| `email_id` | varchar | 140 | Email ID |
| `is_primary` | tinyint |  | Is Primary |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabContact`](#tabcontact) | matches name, parenttype = 'Contact' |

## tabContact Phone

Phone numbers of a contact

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
| `phone` | varchar | 140 | Number |
| `is_primary_phone` | tinyint |  | Is Primary Phone |
| `is_primary_mobile_no` | tinyint |  | Is Primary Mobile |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabContact`](#tabcontact) | matches name, parenttype = 'Contact' |

## tabDynamic Link

Links addresses and contacts to parties and other records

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
| `link_doctype` | varchar | 140 | Against Doctype |
| `link_name` | varchar | 140 | Link Name; document type is in `link_doctype` |
| `link_title` | varchar | 140 | Link Title |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabAddress`](#tabaddress) | matches name, parenttype = 'Address' |
| `parent` | [`tabContact`](#tabcontact) | matches name, parenttype = 'Contact' |
| `parent` | [`tabEvent`](#tabevent) | matches name, parenttype = 'Event' |
| `link_doctype` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |

## tabGender

Genders

> `name` is taken from the `gender` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `gender` | varchar | 140 | Gender |

## tabSalutation

Salutations

> `name` is taken from the `salutation` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `salutation` | varchar | 140 | Salutation |

## tabCountry

Countries

> `name` is taken from the `country_name` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `country_name` | varchar | 140 | Country Name |
| `date_format` | varchar | 140 | Date Format |
| `time_format` | varchar | 140 | Time format |
| `time_zones` | text |  | Time Zones |
| `code` | varchar | 2 | Code |

## tabLanguage

Languages

> `name` is taken from the `language_code` field.

> Fields not in version 15: `date_format`, `time_format`, `number_format`, `first_day_of_the_week`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `language_code` | varchar | 140 | Language Code |
| `language_name` | varchar | 140 | Language Name |
| `flag` | varchar | 140 | Flag |
| `based_on` | varchar | 140 | Based On |
| `enabled` | tinyint |  | Enabled |
| `date_format` | varchar | 140 | Date Format |
| `time_format` | varchar | 140 | Time format |
| `number_format` | varchar | 140 | Number Format |
| `first_day_of_the_week` | varchar | 140 | First Day of the Week (`Sunday`, `Monday`, `Tuesday`, `Wednesday`, `Thursday`, `Friday`, `Saturday`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `based_on` | [`tabLanguage`](#tablanguage) | matches name |

## tabCommunication

Communications (email and others)

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `subject` | text |  | Subject |
| `communication_medium` | varchar | 140 | Type (`Email`, `Chat`, `Phone`, `SMS`, `Event`, `Meeting`, `Visit`, `Other`) |
| `sender` | varchar | 255 | From |
| `recipients` | longtext |  | To |
| `cc` | longtext |  | CC |
| `bcc` | longtext |  | BCC |
| `phone_no` | varchar | 140 | Phone No |
| `delivery_status` | varchar | 140 | Delivery Status (`Sent`, `Bounced`, `Opened`, `Marked As Spam`, `Rejected`, `Delayed`, `Soft-Bounced`, `Clicked`, `Recipient Unsubscribed`, `Error`, `Expired`, `Sending`, `Read`, `Scheduled`) |
| `content` | longtext |  | Message |
| `text_content` | longtext |  | Text Content |
| `communication_type` | varchar | 140 | Communication Type (`Communication`, `Automated Message`) |
| `status` | varchar | 140 | Status (`Open`, `Replied`, `Closed`, `Linked`) |
| `sent_or_received` | varchar | 140 | Sent or Received (`Sent`, `Received`) |
| `communication_date` | datetime | 6 | Date |
| `read_receipt` | tinyint |  | Sent Read Receipt |
| `sender_full_name` | varchar | 140 | From Full Name |
| `read_by_recipient` | tinyint |  | Read by Recipient |
| `read_by_recipient_on` | datetime | 6 | Read by Recipient On |
| `reference_doctype` | varchar | 140 | Reference Document Type |
| `reference_name` | varchar | 140 | Reference Name; document type is in `reference_doctype` |
| `reference_owner` | varchar | 140 | Reference Owner |
| `email_account` | varchar | 140 | Email Account |
| `in_reply_to` | varchar | 140 | In Reply To |
| `user` | varchar | 140 | User |
| `unread_notification_sent` | tinyint |  | Unread Notification Sent |
| `seen` | tinyint |  | Seen |
| `_user_tags` | varchar | 140 | User Tags |
| `message_id` | text |  | Message ID |
| `uid` | bigint |  | Unique ID (UID) |
| `email_status` | varchar | 140 | Email Status (`Open`, `Spam`, `Trash`) |
| `has_attachment` | tinyint |  | Has Attachment |
| `email_template` | varchar | 140 | Email Template |
| `imap_folder` | varchar | 140 | IMAP Folder |
| `send_after` | datetime | 6 | Send After |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `reference_doctype` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |
| `in_reply_to` | [`tabCommunication`](#tabcommunication) | matches name |
| `user` | [`tabUser`](19-sistem.md#tabuser) | matches name |
| `email_template` | [`tabEmail Template`](#tabemail-template) | matches name |
| `name` | [`tabCommunication Link`](#tabcommunication-link) | matches parent, parentfield = 'timeline_links' |

## tabCommunication Link

Records a communication is linked to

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
| `link_doctype` | varchar | 140 | Link DocType |
| `link_name` | varchar | 140 | Link Name; document type is in `link_doctype` |
| `link_title` | varchar | 140 | Link Title |
| `communication_date` | datetime | 6 | Communication Date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabCommunication`](#tabcommunication) | matches name, parenttype = 'Communication' |
| `link_doctype` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |

## tabEmail Queue

Queued and sent emails

> `name` is random and has no meaning.

> Fields not in version 15: `unsubscribe_params`, `raw_html`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `sender` | varchar | 140 | Sender |
| `show_as_cc` | text |  | Show as cc |
| `message` | longtext |  | Message |
| `status` | varchar | 140 | Status (`Not Sent`, `Sending`, `Sent`, `Partially Sent`, `Error`) |
| `error` | longtext |  | Error |
| `message_id` | text |  | Message ID |
| `reference_doctype` | varchar | 140 | Reference Document Type |
| `reference_name` | varchar | 140 | Reference DocName |
| `communication` | varchar | 140 | Communication |
| `send_after` | datetime | 6 | Send After |
| `priority` | int |  | Priority |
| `add_unsubscribe_link` | tinyint |  | Add Unsubscribe Link |
| `unsubscribe_method` | varchar | 140 | Unsubscribe Method |
| `email_read_tracker_url` | text |  | Email Read Tracker URL |
| `expose_recipients` | varchar | 140 | Expose Recipients |
| `attachments` | longtext |  | Attachments |
| `retry` | int |  | Retry |
| `email_account` | varchar | 140 | Email Account |
| `unsubscribe_params` | longtext |  | Unsubscribe Params |
| `raw_html` | tinyint |  | Send As Raw HTML |
| `redact_message_after_send` | tinyint |  | Redact Message After Send |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `reference_doctype` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |
| `communication` | [`tabCommunication`](#tabcommunication) | matches name |
| `name` | [`tabEmail Queue Recipient`](#tabemail-queue-recipient) | matches parent, parentfield = 'recipients' |

## tabEmail Queue Recipient

Recipients of an email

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
| `status` | varchar | 140 | Status (`Not Sent`, `Sent`) |
| `error` | longtext |  | Error |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabEmail Queue`](#tabemail-queue) | matches name, parenttype = 'Email Queue' |

## tabEmail Template

Email templates

> The user types the `name` value.

> Fields not in version 15: `reference_doctype`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `subject` | varchar | 140 | Subject |
| `reference_doctype` | varchar | 140 | Reference Doctype |
| `response` | longtext |  | Response |
| `use_html` | tinyint |  | Use HTML |
| `response_html` | longtext |  | Response |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `reference_doctype` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |

## tabEvent

Calendar events

> `name` comes from a naming series, for example `EV.#####`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `subject` | text |  | Subject |
| `event_category` | varchar | 140 | Event Category (`Event`, `Meeting`, `Call`, `Sent/Received Email`, `Other`) |
| `event_type` | varchar | 140 | Event Type (`Private`, `Public`) |
| `send_reminder` | tinyint |  | Send an email reminder in the morning |
| `repeat_this_event` | tinyint |  | Repeat this Event |
| `starts_on` | datetime | 6 | Starts on |
| `ends_on` | datetime | 6 | Ends on |
| `all_day` | tinyint |  | All Day |
| `repeat_on` | varchar | 140 | Repeat On (`Daily`, `Weekly`, `Monthly`, `Quarterly`, `Half Yearly`, `Yearly`) |
| `repeat_till` | date |  | Repeat Till |
| `monday` | tinyint |  | Monday |
| `tuesday` | tinyint |  | Tuesday |
| `wednesday` | tinyint |  | Wednesday |
| `thursday` | tinyint |  | Thursday |
| `friday` | tinyint |  | Friday |
| `saturday` | tinyint |  | Saturday |
| `sunday` | tinyint |  | Sunday |
| `color` | varchar | 140 | Color |
| `description` | longtext |  | Description |
| `status` | varchar | 140 | Status (`Open`, `Completed`, `Closed`, `Cancelled`) |
| `google_calendar_id` | varchar | 140 | Google Calendar ID |
| `google_calendar_event_id` | varchar | 320 | Google Calendar Event ID |
| `sync_with_google_calendar` | tinyint |  | Sync with Google Calendar |
| `google_calendar` | varchar | 140 | Google Calendar |
| `pulled_from_google_calendar` | tinyint |  | Pulled from Google Calendar |
| `sender` | varchar | 140 | Sender |
| `add_video_conferencing` | tinyint |  | Add Video Conferencing |
| `google_meet_link` | text |  | Google Meet Link |
| `reference_doctype` | varchar | 140 | Reference Document Type |
| `reference_docname` | varchar | 140 | Reference Doc; document type is in `reference_doctype` |
| `location` | varchar | 140 | Location |
| `attending` | varchar | 140 | Attending (`Yes`, `No`, `Maybe`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `reference_doctype` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |
| `name` | [`tabEvent Participants`](#tabevent-participants) | matches parent, parentfield = 'event_participants' |
| `name` | [`tabDynamic Link`](#tabdynamic-link) | matches parent, parentfield = 'links' |

## tabEvent Participants

Participants of an event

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
| `reference_doctype` | varchar | 140 | Reference Document Type |
| `reference_docname` | varchar | 140 | Reference Name; document type is in `reference_doctype` |
| `email` | varchar | 140 | Email |
| `attending` | varchar | 140 | Attending (`Yes`, `No`, `Maybe`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabEvent`](#tabevent) | matches name, parenttype = 'Event' |
| `reference_doctype` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |

## tabToDo

To-dos and assignments

> `name` is random and has no meaning.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `status` | varchar | 140 | Status (`Open`, `Closed`, `Cancelled`) |
| `priority` | varchar | 140 | Priority (`High`, `Medium`, `Low`) |
| `color` | varchar | 140 | Color |
| `date` | date |  | Due Date |
| `description` | longtext |  | Description |
| `reference_type` | varchar | 140 | Reference Type |
| `reference_name` | varchar | 140 | Reference Name; document type is in `reference_type` |
| `role` | varchar | 140 | Role |
| `assigned_by` | varchar | 140 | Assigned By |
| `assigned_by_full_name` | varchar | 140 | Assigned By Full Name |
| `sender` | varchar | 140 | Sender |
| `assignment_rule` | varchar | 140 | Assignment Rule |
| `allocated_to` | varchar | 140 | Allocated To |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `reference_type` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |
| `role` | [`tabRole`](19-sistem.md#tabrole) | matches name |
| `assigned_by` | [`tabUser`](19-sistem.md#tabuser) | matches name |
| `allocated_to` | [`tabUser`](19-sistem.md#tabuser) | matches name |

## tabNote

User notes

> `name` is random and has no meaning.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `title` | varchar | 140 | Title |
| `public` | tinyint |  | Public |
| `notify_on_login` | tinyint |  | Notify users with a popup when they log in |
| `notify_on_every_login` | tinyint |  | Notify Users On Every Login |
| `expire_notification_on` | datetime | 6 | Expire Notification On |
| `content` | longtext |  | Content |

## tabComment

Document comments and timeline entries

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `comment_type` | varchar | 140 | Comment Type (`Comment`, `Like`, `Info`, `Label`, `Workflow`, `Created`, `Submitted`, `Cancelled`, `Updated`, `Deleted`, `Assigned`, `Assignment Completed` and 9 more) |
| `comment_email` | varchar | 140 | Comment Email |
| `subject` | text |  | Subject |
| `comment_by` | varchar | 140 | Comment By |
| `published` | tinyint |  | Published |
| `seen` | tinyint |  | Seen |
| `reference_doctype` | varchar | 140 | Reference Document Type |
| `reference_name` | varchar | 140 | Reference Name; document type is in `reference_doctype` |
| `reference_owner` | varchar | 140 | Reference Owner |
| `content` | longtext |  | Content |
| `ip_address` | varchar | 140 | IP Address |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `reference_doctype` | [`tabDocType`](19-sistem.md#tabdoctype) | matches name |

## tabLetter Head

Letter heads

> `name` is taken from the `letter_head_name` field.

> Fields not in version 15: `custom_css`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `letter_head_name` | varchar | 140 | Letter Head Name |
| `source` | varchar | 140 | Letter Head Based On (`Image`, `HTML`) |
| `disabled` | tinyint |  | Disabled |
| `is_default` | tinyint |  | Default Letter Head |
| `image` | text |  | Image |
| `content` | longtext |  | Header HTML |
| `footer` | longtext |  | Footer HTML |
| `align` | varchar | 140 | Align (`Left`, `Right`, `Center`) |
| `image_height` | decimal | 21,9 | Image Height (px) |
| `image_width` | decimal | 21,9 | Image Width (px) |
| `footer_image` | text |  | Image |
| `footer_image_height` | decimal | 21,9 | Image Height (px) |
| `footer_image_width` | decimal | 21,9 | Image Width (px) |
| `footer_align` | varchar | 140 | Align (`Left`, `Right`, `Center`) |
| `footer_source` | varchar | 140 | Footer Based On (`Image`, `HTML`) |
| `header_script` | longtext |  | Header Script |
| `footer_script` | longtext |  | Footer Script |
| `custom_css` | longtext |  | Custom CSS |
