# System, Permissions and Workflow

[← Home](../README.md) · [Türkçe](../../moduller/19-sistem.md) · 27 tables

| Table | Description |
|---|---|
| [`tabDocType`](#tabdoctype) | DocType definitions (data dictionary) |
| [`tabModule Def`](#tabmodule-def) | Modules |
| [`tabUser`](#tabuser) | Users |
| [`tabRole`](#tabrole) | Roles |
| [`tabHas Role`](#tabhas-role) | Roles assigned to users and other records |
| [`tabRole Profile`](#tabrole-profile) | Role profiles |
| [`tabUser Permission`](#tabuser-permission) | Record-level user restrictions |
| [`tabUser Group`](#tabuser-group) | User groups |
| [`tabUser Group Member`](#tabuser-group-member) | Members of a user group |
| [`tabDocShare`](#tabdocshare) | Document shares |
| [`tabFile`](#tabfile) | File attachments |
| [`tabVersion`](#tabversion) | Document change history |
| [`tabDeleted Document`](#tabdeleted-document) | Copies of deleted documents |
| [`tabTag Link`](#tabtag-link) | Tags on documents |
| [`tabWorkflow`](#tabworkflow) | Workflow definitions |
| [`tabWorkflow State`](#tabworkflow-state) | Workflow states |
| [`tabWorkflow Document State`](#tabworkflow-document-state) | Document states in a workflow |
| [`tabWorkflow Transition`](#tabworkflow-transition) | Workflow transitions and allowed roles |
| [`tabWorkflow Action`](#tabworkflow-action) | Workflow actions awaiting approval |
| [`tabAuto Repeat`](#tabauto-repeat) | Automatic repetition of documents |
| [`tabNotification Log`](#tabnotification-log) | User notifications |
| [`tabScheduled Job Type`](#tabscheduled-job-type) | Scheduled job definitions |
| [`tabScheduled Job Log`](#tabscheduled-job-log) | Execution log of scheduled jobs |
| [`tabWebhook Request Log`](#tabwebhook-request-log) | Log of webhook requests |
| [`tabActivity Log`](#tabactivity-log) | User logins and system activity |
| [`tabAccess Log`](#tabaccess-log) | Log of exports and report access |
| [`tabError Log`](#taberror-log) | Error log |

## tabDocType

DocType definitions (data dictionary)

> The user types the `name` value.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `module` | varchar | 140 | Module |
| `is_submittable` | tinyint |  | Is Submittable |
| `istable` | tinyint |  | Is Child Table |
| `issingle` | tinyint |  | Is Single |
| `custom` | tinyint |  | Custom? |
| `autoname` | varchar | 140 | Auto Name |
| `description` | text |  | Description |
| `title_field` | varchar | 140 | Title Field |
| `engine` | varchar | 140 | Database Engine |
| `is_tree` | tinyint |  | Is Tree |
| `is_virtual` | tinyint |  | Is Virtual |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `module` | [`tabModule Def`](#tabmodule-def) | matches name |

## tabModule Def

Modules

> `name` is taken from the `module_name` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `module_name` | varchar | 140 | Module Name |
| `app_name` | varchar | 140 | App Name |
| `restrict_to_domain` | varchar | 140 | Restrict To Domain |
| `custom` | tinyint |  | Custom |
| `package` | varchar | 140 | Package |

## tabUser

Users

> Fields not in version 15: `send_read_receipt`, `code_editor_type`, `show_my_space`, `dock_mode`, `show_absolute_datetime_in_timeline`, `report_split_view`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `enabled` | tinyint |  | Enabled |
| `email` | varchar | 140 | Email |
| `first_name` | varchar | 140 | First Name |
| `middle_name` | varchar | 140 | Middle Name |
| `last_name` | varchar | 140 | Last Name |
| `full_name` | varchar | 140 | Full Name |
| `send_welcome_email` | tinyint |  | Send Welcome Email |
| `unsubscribed` | tinyint |  | Unsubscribed |
| `username` | varchar | 140 | Username |
| `language` | varchar | 140 | Language |
| `time_zone` | varchar | 140 | Time Zone |
| `user_image` | text |  | User Image |
| `role_profile_name` | varchar | 140 | Role Profile |
| `gender` | varchar | 140 | Gender |
| `phone` | varchar | 140 | Phone |
| `mobile_no` | varchar | 140 | Mobile No |
| `birth_date` | date |  | Date of Birth |
| `location` | varchar | 140 | Location |
| `banner_image` | text |  | Banner Image |
| `interest` | text |  | Interests |
| `bio` | text |  | Bio |
| `mute_sounds` | tinyint |  | Mute Sounds |
| `new_password` | text |  | Set New Password |
| `logout_all_sessions` | tinyint |  | Logout From All Devices After Changing Password |
| `reset_password_key` | varchar | 140 | Reset Password Key |
| `last_password_reset_date` | date |  | Last Password Reset Date |
| `redirect_url` | text |  | Redirect URL |
| `document_follow_notify` | tinyint |  | Send Notifications For Documents Followed By Me |
| `document_follow_frequency` | varchar | 140 | Frequency (`Hourly`, `Daily`, `Weekly`) |
| `thread_notify` | tinyint |  | Send Notifications For Email Threads |
| `send_me_a_copy` | tinyint |  | Send Me A Copy of Outgoing Emails |
| `send_read_receipt` | tinyint |  | Send Read Receipt |
| `allowed_in_mentions` | tinyint |  | Allowed In Mentions |
| `email_signature` | longtext |  | Email Signature |
| `home_settings` | longtext |  | Home Settings |
| `simultaneous_sessions` | int |  | Simultaneous Sessions |
| `user_type` | varchar | 140 | User Type |
| `login_after` | int |  | Login After |
| `login_before` | int |  | Login Before |
| `restrict_ip` | text |  | Restrict IP |
| `bypass_restrict_ip_check_if_2fa_enabled` | tinyint |  | Bypass Restricted IP Address Check If Two Factor Auth Enabled |
| `last_login` | varchar | 140 | Last Login |
| `last_ip` | varchar | 140 | Last IP |
| `last_active` | datetime | 6 | Last Active |
| `last_known_versions` | text |  | Last Known Versions |
| `api_key` | varchar | 140 | API Key |
| `api_secret` | text |  | API Secret |
| `desk_theme` | varchar | 140 | Desk Theme (`Light`, `Dark`, `Automatic`) |
| `module_profile` | varchar | 140 | Module Profile |
| `last_reset_password_key_generated_on` | datetime | 6 | Last Reset Password Key Generated On |
| `follow_created_documents` | tinyint |  | Auto follow documents that you create |
| `follow_commented_documents` | tinyint |  | Auto follow documents that you comment on |
| `follow_liked_documents` | tinyint |  | Auto follow documents that you Like |
| `follow_shared_documents` | tinyint |  | Auto follow documents that are shared with you |
| `follow_assigned_documents` | tinyint |  | Auto follow documents that are assigned to you |
| `onboarding_status` | text |  | Onboarding Status |
| `default_workspace` | varchar | 140 | Default Workspace |
| `code_editor_type` | varchar | 140 | Code Editor Type |
| `default_app` | varchar | 140 | Default App |
| `search_bar` | tinyint |  | Search Bar |
| `notifications` | tinyint |  | Notifications |
| `show_my_space` | tinyint |  | Show My Space |
| `dock_mode` | varchar | 140 | Dock (`Floating`, `Pinned`) |
| `bulk_actions` | tinyint |  | Bulk Actions |
| `view_switcher` | tinyint |  | View Switcher |
| `form_sidebar` | tinyint |  | Sidebar |
| `timeline` | tinyint |  | Timeline |
| `dashboard` | tinyint |  | Dashboard |
| `show_absolute_datetime_in_timeline` | tinyint |  | Show absolute datetime in timeline |
| `report_split_view` | tinyint |  | Split view in reports |
| `form_navigation_buttons` | tinyint |  | Show navigation buttons |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `language` | [`tabLanguage`](18-adres-iletisim.md#tablanguage) | matches name |
| `role_profile_name` | [`tabRole Profile`](#tabrole-profile) | matches name |
| `gender` | [`tabGender`](18-adres-iletisim.md#tabgender) | matches name |
| `name` | [`tabHas Role`](#tabhas-role) | matches parent, parentfield = 'roles' |

## tabRole

Roles

> `name` is taken from the `role_name` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `role_name` | varchar | 140 | Role Name |
| `home_page` | varchar | 140 | Home Page |
| `restrict_to_domain` | varchar | 140 | Restrict To Domain |
| `disabled` | tinyint |  | Disabled |
| `is_custom` | tinyint |  | Is Custom |
| `desk_access` | tinyint |  | Desk Access |
| `two_factor_auth` | tinyint |  | Two Factor Authentication |

## tabHas Role

Roles assigned to users and other records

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
| `role` | varchar | 140 | Role |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabRole Profile`](#tabrole-profile) | matches name, parenttype = 'Role Profile' |
| `parent` | [`tabUser`](#tabuser) | matches name, parenttype = 'User' |
| `role` | [`tabRole`](#tabrole) | matches name |

## tabRole Profile

Role profiles

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `role_profile` | varchar | 140 | Role Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `name` | [`tabHas Role`](#tabhas-role) | matches parent, parentfield = 'roles' |

## tabUser Permission

Record-level user restrictions

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `user` | varchar | 140 | User |
| `allow` | varchar | 140 | Allow |
| `for_value` | varchar | 140 | For Value; document type is in `allow` |
| `is_default` | tinyint |  | Is Default |
| `apply_to_all_doctypes` | tinyint |  | Apply To All Document Types |
| `applicable_for` | varchar | 140 | Applicable For |
| `hide_descendants` | tinyint |  | Hide Descendants |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user` | [`tabUser`](#tabuser) | matches name |
| `allow` | [`tabDocType`](#tabdoctype) | matches name |
| `applicable_for` | [`tabDocType`](#tabdoctype) | matches name |

## tabUser Group

User groups

> The user types the `name` value.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `name` | [`tabUser Group Member`](#tabuser-group-member) | matches parent, parentfield = 'user_group_members' |

## tabUser Group Member

Members of a user group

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
| `parent` | [`tabUser Group`](#tabuser-group) | matches name, parenttype = 'User Group' |
| `user` | [`tabUser`](#tabuser) | matches name |

## tabDocShare

Document shares

> `name` is random and has no meaning.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `user` | varchar | 140 | User |
| `share_doctype` | varchar | 140 | Document Type |
| `share_name` | varchar | 140 | Document Name; document type is in `share_doctype` |
| `read` | tinyint |  | Read |
| `write` | tinyint |  | Write |
| `share` | tinyint |  | Share |
| `everyone` | tinyint |  | Everyone |
| `notify_by_email` | tinyint |  | Notify by Email |
| `submit` | tinyint |  | Submit |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user` | [`tabUser`](#tabuser) | matches name |
| `share_doctype` | [`tabDocType`](#tabdoctype) | matches name |

## tabFile

File attachments

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `file_name` | varchar | 140 | File Name |
| `is_private` | tinyint |  | Is Private |
| `is_home_folder` | tinyint |  | Is Home Folder |
| `is_attachments_folder` | tinyint |  | Is Attachments Folder |
| `file_size` | bigint |  | File Size |
| `file_url` | longtext |  | File URL |
| `thumbnail_url` | text |  | Thumbnail URL |
| `folder` | varchar | 255 | Folder |
| `is_folder` | tinyint |  | Is Folder |
| `attached_to_doctype` | varchar | 140 | Attached To DocType |
| `attached_to_name` | varchar | 140 | Attached To Name |
| `attached_to_field` | varchar | 140 | Attached To Field |
| `old_parent` | varchar | 140 | Previous parent (system) |
| `content_hash` | varchar | 140 | Content Hash |
| `uploaded_to_dropbox` | tinyint |  | Uploaded To Dropbox |
| `uploaded_to_google_drive` | tinyint |  | Uploaded To Google Drive |
| `file_type` | varchar | 140 | File Type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `folder` | [`tabFile`](#tabfile) | matches name |
| `attached_to_doctype` | [`tabDocType`](#tabdoctype) | matches name |

## tabVersion

Document change history

> `name` is random and has no meaning.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `ref_doctype` | varchar | 140 | DocType |
| `docname` | varchar | 140 | Document Name |
| `data` | longtext |  | Data |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ref_doctype` | [`tabDocType`](#tabdoctype) | matches name |

## tabDeleted Document

Copies of deleted documents

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `deleted_name` | varchar | 140 | Deleted Name |
| `deleted_doctype` | varchar | 140 | Deleted DocType |
| `restored` | tinyint |  | Restored |
| `new_name` | varchar | 140 | New Name |
| `data` | longtext |  | Data |

## tabTag Link

Tags on documents

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `title` | varchar | 140 | Document Title |
| `tag` | varchar | 140 | Document Tag |
| `document_type` | varchar | 140 | Document Type |
| `document_name` | varchar | 140 | Document Name; document type is in `document_type` |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `document_type` | [`tabDocType`](#tabdoctype) | matches name |

## tabWorkflow

Workflow definitions

> `name` is taken from the `workflow_name` field.

> Fields not in version 15: `enable_action_confirmation`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `workflow_name` | varchar | 140 | Workflow Name |
| `document_type` | varchar | 140 | Document Type |
| `is_active` | tinyint |  | Is Active |
| `override_status` | tinyint |  | Don't Override Status |
| `send_email_alert` | tinyint |  | Send Email Alert |
| `enable_action_confirmation` | tinyint |  | Enable Action Confirmation |
| `workflow_state_field` | varchar | 140 | Workflow State Field |
| `workflow_data` | longtext |  | Workflow Data |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `document_type` | [`tabDocType`](#tabdoctype) | matches name |
| `name` | [`tabWorkflow Document State`](#tabworkflow-document-state) | matches parent, parentfield = 'states' |
| `name` | [`tabWorkflow Transition`](#tabworkflow-transition) | matches parent, parentfield = 'transitions' |

## tabWorkflow State

Workflow states

> `name` is taken from the `workflow_state_name` field.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `workflow_state_name` | varchar | 140 | State |
| `icon` | varchar | 140 | Icon |
| `style` | varchar | 140 | Style (`Primary`, `Info`, `Success`, `Warning`, `Danger`, `Inverse`) |

## tabWorkflow Document State

Document states in a workflow

> Child table; it is linked to its parent document by the `parent` field.

> Fields not in version 15: `evaluate_as_expression`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `parent` | varchar | 140 | Name of the parent record |
| `parenttype` | varchar | 140 | Document type of the parent record |
| `parentfield` | varchar | 140 | Name of the child table field on the parent |
| `idx` | int |  | Line number |
| `state` | varchar | 140 | State |
| `doc_status` | varchar | 140 | Doc Status |
| `update_field` | varchar | 140 | Update Field |
| `update_value` | varchar | 140 | Update Value |
| `allow_edit` | varchar | 140 | Only Allow Edit For |
| `message` | text |  | Message |
| `next_action_email_template` | varchar | 140 | Next Action Email Template |
| `is_optional_state` | tinyint |  | Is Optional State |
| `workflow_builder_id` | varchar | 140 | Workflow Builder ID |
| `avoid_status_override` | tinyint |  | Don't Override Status |
| `send_email` | tinyint |  | Send Email On State |
| `evaluate_as_expression` | tinyint |  | Evaluate as Expression |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabWorkflow`](#tabworkflow) | matches name, parenttype = 'Workflow' |
| `state` | [`tabWorkflow State`](#tabworkflow-state) | matches name |
| `allow_edit` | [`tabRole`](#tabrole) | matches name |
| `next_action_email_template` | [`tabEmail Template`](18-adres-iletisim.md#tabemail-template) | matches name |

## tabWorkflow Transition

Workflow transitions and allowed roles

> Child table; it is linked to its parent document by the `parent` field.

> Fields not in version 15: `transition_tasks`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `parent` | varchar | 140 | Name of the parent record |
| `parenttype` | varchar | 140 | Document type of the parent record |
| `parentfield` | varchar | 140 | Name of the child table field on the parent |
| `idx` | int |  | Line number |
| `state` | varchar | 140 | State |
| `action` | varchar | 140 | Action |
| `next_state` | varchar | 140 | Next State |
| `allowed` | varchar | 140 | Allowed |
| `allow_self_approval` | tinyint |  | Allow Self Approval |
| `condition` | longtext |  | Condition |
| `workflow_builder_id` | varchar | 140 | Workflow Builder ID |
| `send_email_to_creator` | tinyint |  | Send Email To Creator |
| `transition_tasks` | varchar | 140 | Transition Tasks |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`tabWorkflow`](#tabworkflow) | matches name, parenttype = 'Workflow' |
| `state` | [`tabWorkflow State`](#tabworkflow-state) | matches name |
| `next_state` | [`tabWorkflow State`](#tabworkflow-state) | matches name |
| `allowed` | [`tabRole`](#tabrole) | matches name |

## tabWorkflow Action

Workflow actions awaiting approval

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `status` | varchar | 140 | Status (`Open`, `Completed`) |
| `reference_name` | varchar | 140 | Reference Name; document type is in `reference_doctype` |
| `reference_doctype` | varchar | 140 | Reference Document Type |
| `user` | varchar | 140 | User |
| `workflow_state` | varchar | 140 | Workflow State |
| `completed_by` | varchar | 140 | Completed By User |
| `completed_by_role` | varchar | 140 | Completed By Role |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `reference_doctype` | [`tabDocType`](#tabdoctype) | matches name |
| `user` | [`tabUser`](#tabuser) | matches name |
| `completed_by` | [`tabUser`](#tabuser) | matches name |
| `completed_by_role` | [`tabRole`](#tabrole) | matches name |

## tabAuto Repeat

Automatic repetition of documents

> Fields not in version 15: `generate_separate_documents_for_each_assignee`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `reference_doctype` | varchar | 140 | Reference Document Type |
| `reference_document` | varchar | 140 | Reference Document; document type is in `reference_doctype` |
| `start_date` | date |  | Start Date |
| `end_date` | date |  | End Date |
| `disabled` | tinyint |  | Disabled |
| `frequency` | varchar | 140 | Frequency (`Daily`, `Weekly`, `Fortnightly`, `Monthly`, `Quarterly`, `Half-yearly`, `Yearly`) |
| `repeat_on_day` | int |  | Repeat on Day |
| `next_schedule_date` | date |  | Next Schedule Date |
| `notify_by_email` | tinyint |  | Notify by Email |
| `recipients` | text |  | Recipients |
| `template` | varchar | 140 | Template |
| `subject` | varchar | 140 | Subject |
| `message` | text |  | Message |
| `print_format` | varchar | 140 | Print Format |
| `status` | varchar | 140 | Status (`Active`, `Disabled`, `Completed`) |
| `repeat_on_last_day` | tinyint |  | Repeat on Last Day of the Month |
| `submit_on_creation` | tinyint |  | Submit on Creation |
| `generate_separate_documents_for_each_assignee` | tinyint |  | Generate Separate Documents For Each Assignee |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `reference_doctype` | [`tabDocType`](#tabdoctype) | matches name |
| `template` | [`tabEmail Template`](18-adres-iletisim.md#tabemail-template) | matches name |

## tabNotification Log

User notifications

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `type` | varchar | 140 | Type |
| `title` | text |  | Title |
| `description` | longtext |  | Description |
| `document_type` | varchar | 140 | Document Type |
| `document_name` | varchar | 140 | Document Name |
| `source_doctype` | varchar | 140 | Source Document Type |
| `source_name` | varchar | 140 | Source Document Name; document type is in `source_doctype` |
| `app` | varchar | 140 | App |
| `link` | text |  | Link |
| `for_user` | varchar | 140 | For User |
| `from_user` | varchar | 140 | From User |
| `read` | tinyint |  | Read |
| `attached_file` | longtext |  | Attached File |
| `subject` | text |  | Subject |
| `email_content` | longtext |  | Message |
| `email_header` | varchar | 140 | Email Header |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `document_type` | [`tabDocType`](#tabdoctype) | matches name |
| `source_doctype` | [`tabDocType`](#tabdoctype) | matches name |
| `for_user` | [`tabUser`](#tabuser) | matches name |
| `from_user` | [`tabUser`](#tabuser) | matches name |

## tabScheduled Job Type

Scheduled job definitions

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `method` | varchar | 140 | Method |
| `stopped` | tinyint |  | Stopped |
| `create_log` | tinyint |  | Create Log |
| `last_execution` | datetime | 6 | Last Execution |
| `cron_format` | varchar | 140 | Cron Format |
| `frequency` | varchar | 140 | Frequency (`All`, `Hourly`, `Hourly Long`, `Hourly Maintenance`, `Daily`, `Daily Long`, `Daily Maintenance`, `Weekly`, `Weekly Long`, `Monthly`, `Monthly Long`, `Cron`, `Yearly`, `Annual`) |
| `server_script` | varchar | 140 | Server Script |
| `scheduler_event` | varchar | 140 | Scheduler Event |

## tabScheduled Job Log

Execution log of scheduled jobs

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `status` | varchar | 140 | Status (`Scheduled`, `Complete`, `Failed`) |
| `details` | longtext |  | Details |
| `scheduled_job_type` | varchar | 140 | Scheduled Job |
| `debug_log` | longtext |  | Debug Log |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `scheduled_job_type` | [`tabScheduled Job Type`](#tabscheduled-job-type) | matches name |

## tabWebhook Request Log

Log of webhook requests

> `name` is random and has no meaning.

> Fields not in version 15: `reference_doctype`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `url` | text |  | URL |
| `headers` | longtext |  | Headers |
| `response` | longtext |  | Response |
| `data` | longtext |  | Data |
| `user` | varchar | 140 | User |
| `reference_document` | varchar | 140 | Reference Document |
| `error` | text |  | Error |
| `webhook` | varchar | 140 | Webhook |
| `reference_doctype` | varchar | 140 | Reference Doctype |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user` | [`tabUser`](#tabuser) | matches name |

## tabActivity Log

User logins and system activity

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `subject` | text |  | Subject |
| `content` | longtext |  | Message |
| `communication_date` | datetime | 6 | Date |
| `operation` | varchar | 140 | Operation (`Login`, `Logout`, `Impersonate`) |
| `status` | varchar | 140 | Status (`Success`, `Failed`, `Linked`, `Closed`) |
| `reference_doctype` | varchar | 140 | Reference Document Type |
| `reference_name` | varchar | 140 | Reference Name; document type is in `reference_doctype` |
| `reference_owner` | varchar | 140 | Reference Owner |
| `timeline_doctype` | varchar | 140 | Timeline DocType |
| `timeline_name` | varchar | 140 | Timeline Name; document type is in `timeline_doctype` |
| `link_doctype` | varchar | 140 | Link DocType |
| `link_name` | varchar | 140 | Link Name; document type is in `link_doctype` |
| `user` | varchar | 140 | User |
| `full_name` | varchar | 140 | Full Name |
| `ip_address` | varchar | 140 | IP Address |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `reference_doctype` | [`tabDocType`](#tabdoctype) | matches name |
| `timeline_doctype` | [`tabDocType`](#tabdoctype) | matches name |
| `link_doctype` | [`tabDocType`](#tabdoctype) | matches name |
| `user` | [`tabUser`](#tabuser) | matches name |

## tabAccess Log

Log of exports and report access

> `name` is random and has no meaning.

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `export_from` | varchar | 140 | Export From |
| `user` | varchar | 140 | User |
| `timestamp` | datetime | 6 | Timestamp |
| `reference_document` | varchar | 140 | Reference Document |
| `file_type` | varchar | 140 | File Type |
| `report_name` | varchar | 140 | Report Name |
| `page` | longtext |  | HTML Page |
| `method` | varchar | 140 | Method |
| `filters` | longtext |  | Filters |
| `columns` | longtext |  | Columns / Fields |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user` | [`tabUser`](#tabuser) | matches name |

## tabError Log

Error log

> Fields not in version 15: `metadata`, `fingerprint`

**Primary key:** `name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 140 | Record name (primary key) |
| `seen` | tinyint |  | Seen |
| `method` | varchar | 140 | Title |
| `error` | longtext |  | Error |
| `reference_doctype` | varchar | 140 | Reference Doctype |
| `reference_name` | varchar | 140 | Reference Name |
| `trace_id` | varchar | 140 | Trace ID |
| `metadata` | longtext |  | Metadata |
| `fingerprint` | varchar | 140 | Fingerprint |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `reference_doctype` | [`tabDocType`](#tabdoctype) | matches name |
