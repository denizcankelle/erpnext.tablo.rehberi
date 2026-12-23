# Sistem, Yetki ve İş Akışı Modülü

[← Ana sayfa](../README.md) · 27 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`tabDocType`](#tabdoctype) | Belge türü tanımları (tabloların sözlüğü) | 12 |
| [`tabModule Def`](#tabmodule-def) | Modüller | 6 |
| [`tabUser`](#tabuser) | Kullanıcılar | 72 |
| [`tabRole`](#tabrole) | Roller | 8 |
| [`tabHas Role`](#tabhas-role) | Kullanıcı ve diğer kayıtlara verilen roller | 6 |
| [`tabRole Profile`](#tabrole-profile) | Rol profilleri | 2 |
| [`tabUser Permission`](#tabuser-permission) | Kayıt düzeyinde kullanıcı kısıtları | 8 |
| [`tabUser Group`](#tabuser-group) | Kullanıcı grupları | 1 |
| [`tabUser Group Member`](#tabuser-group-member) | Kullanıcı grubunun üyeleri | 6 |
| [`tabDocShare`](#tabdocshare) | Belge paylaşımları | 10 |
| [`tabFile`](#tabfile) | Dosya ekleri | 18 |
| [`tabVersion`](#tabversion) | Belge değişiklik geçmişi | 4 |
| [`tabDeleted Document`](#tabdeleted-document) | Silinen belgelerin kopyaları | 6 |
| [`tabTag Link`](#tabtag-link) | Belgelere verilen etiketler | 5 |
| [`tabWorkflow`](#tabworkflow) | İş akışı tanımları | 9 |
| [`tabWorkflow State`](#tabworkflow-state) | İş akışı durumları | 4 |
| [`tabWorkflow Document State`](#tabworkflow-document-state) | İş akışındaki belge durumları | 17 |
| [`tabWorkflow Transition`](#tabworkflow-transition) | İş akışı geçişleri ve yetkili roller | 14 |
| [`tabWorkflow Action`](#tabworkflow-action) | Onay bekleyen iş akışı işlemleri | 8 |
| [`tabAuto Repeat`](#tabauto-repeat) | Belgelerin otomatik tekrarlanması | 19 |
| [`tabNotification Log`](#tabnotification-log) | Kullanıcı bildirimleri | 17 |
| [`tabScheduled Job Type`](#tabscheduled-job-type) | Zamanlanmış iş tanımları | 9 |
| [`tabScheduled Job Log`](#tabscheduled-job-log) | Zamanlanmış işlerin çalışma günlüğü | 5 |
| [`tabWebhook Request Log`](#tabwebhook-request-log) | Webhook isteklerinin günlüğü | 10 |
| [`tabActivity Log`](#tabactivity-log) | Kullanıcı giriş çıkışları ve sistem etkinlikleri | 16 |
| [`tabAccess Log`](#tabaccess-log) | Dışa aktarma ve rapor erişim günlüğü | 11 |
| [`tabError Log`](#taberror-log) | Hata günlüğü | 9 |

## tabDocType

Belge türü tanımları (tabloların sözlüğü)

> `name` değerini kullanıcı yazar.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `module` | varchar | 140 | Modül |
| `is_submittable` | tinyint |  | Onaylanabilir mi? |
| `istable` | tinyint |  | Alt tablo mu? |
| `issingle` | tinyint |  | Tek kayıtlı ayar mı? |
| `custom` | tinyint |  | Sonradan mı eklendi? |
| `autoname` | varchar | 140 | Otomatik adlandırma kuralı |
| `description` | text |  | Açıklama |
| `title_field` | varchar | 140 | Başlık alanı |
| `engine` | varchar | 140 | Veritabanı motoru |
| `is_tree` | tinyint |  | Ağaç yapısında mı? |
| `is_virtual` | tinyint |  | Sanal mı? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `module` | [`tabModule Def`](#tabmodule-def) | name ile eşleşir |

## tabModule Def

Modüller

> `name` değeri `module_name` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `module_name` | varchar | 140 | Modül adı |
| `app_name` | varchar | 140 | Uygulama adı |
| `restrict_to_domain` | varchar | 140 | Alanla sınırla |
| `custom` | tinyint |  | Özel |
| `package` | varchar | 140 | Paket |

## tabUser

Kullanıcılar

> Sürüm 15 içinde olmayan alanlar: `send_read_receipt`, `code_editor_type`, `show_my_space`, `dock_mode`, `show_absolute_datetime_in_timeline`, `report_split_view`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `enabled` | tinyint |  | Etkin |
| `email` | varchar | 140 | E-posta |
| `first_name` | varchar | 140 | Ad |
| `middle_name` | varchar | 140 | İkinci ad |
| `last_name` | varchar | 140 | Soyadı |
| `full_name` | varchar | 140 | Adı soyadı |
| `send_welcome_email` | tinyint |  | Hoş geldin e-postası gönder |
| `unsubscribed` | tinyint |  | Abonelikten çıktı |
| `username` | varchar | 140 | Kullanıcı adı |
| `language` | varchar | 140 | Dil |
| `time_zone` | varchar | 140 | Saat dilimi |
| `user_image` | text |  | Kullanıcı resmi |
| `role_profile_name` | varchar | 140 | Rol profili |
| `gender` | varchar | 140 | Cinsiyet |
| `phone` | varchar | 140 | Telefon |
| `mobile_no` | varchar | 140 | Cep numarası |
| `birth_date` | date |  | Doğum tarihi |
| `location` | varchar | 140 | Yer |
| `banner_image` | text |  | Kapak resmi |
| `interest` | text |  | İlgi alanları |
| `bio` | text |  | Özgeçmiş |
| `mute_sounds` | tinyint |  | Sesleri kapat |
| `new_password` | text |  | Yeni parola belirle |
| `logout_all_sessions` | tinyint |  | Parola değişince bütün cihazlardan çık |
| `reset_password_key` | varchar | 140 | Parola sıfırlama anahtarı |
| `last_password_reset_date` | date |  | Son parola değiştirme tarihi |
| `redirect_url` | text |  | Yönlendirme adresi |
| `document_follow_notify` | tinyint |  | Takip ettiğim belgeler için bildirim gönder |
| `document_follow_frequency` | varchar | 140 | Sıklık (`Hourly` Saatlik, `Daily` Günlük, `Weekly` Haftalık) |
| `thread_notify` | tinyint |  | E-posta yazışmaları için bildirim gönder |
| `send_me_a_copy` | tinyint |  | Giden e-postaların kopyasını bana gönder |
| `send_read_receipt` | tinyint |  | Okundu bilgisi gönder |
| `allowed_in_mentions` | tinyint |  | Bahsetmelerde kullanılabilir |
| `email_signature` | longtext |  | E-posta imzası |
| `home_settings` | longtext |  | Ana sayfa ayarları |
| `simultaneous_sessions` | int |  | Aynı anda açık oturum sayısı |
| `user_type` | varchar | 140 | Kullanıcı türü |
| `login_after` | int |  | En erken giriş saati |
| `login_before` | int |  | En geç giriş saati |
| `restrict_ip` | text |  | IP kısıtı |
| `bypass_restrict_ip_check_if_2fa_enabled` | tinyint |  | İki adımlı doğrulama açıksa IP kısıtını atla |
| `last_login` | varchar | 140 | Son giriş zamanı |
| `last_ip` | varchar | 140 | Son IP adresi |
| `last_active` | datetime | 6 | Son etkinlik zamanı |
| `last_known_versions` | text |  | Bilinen son sürümler |
| `api_key` | varchar | 140 | API anahtarı |
| `api_secret` | text |  | API gizli anahtarı |
| `desk_theme` | varchar | 140 | Masaüstü teması (`Light` Açık, `Dark` Koyu, `Automatic` Otomatik) |
| `module_profile` | varchar | 140 | Modül profili |
| `last_reset_password_key_generated_on` | datetime | 6 | Son parola sıfırlama anahtarının zamanı |
| `follow_created_documents` | tinyint |  | Oluşturduğum belgeleri otomatik takip et |
| `follow_commented_documents` | tinyint |  | Yorum yaptığım belgeleri otomatik takip et |
| `follow_liked_documents` | tinyint |  | Beğendiğim belgeleri otomatik takip et |
| `follow_shared_documents` | tinyint |  | Benimle paylaşılan belgeleri otomatik takip et |
| `follow_assigned_documents` | tinyint |  | Bana atanan belgeleri otomatik takip et |
| `onboarding_status` | text |  | İlk kurulum durumu |
| `default_workspace` | varchar | 140 | Varsayılan çalışma alanı |
| `code_editor_type` | varchar | 140 | Kod düzenleyici türü |
| `default_app` | varchar | 140 | Varsayılan uygulama |
| `search_bar` | tinyint |  | Arama çubuğu |
| `notifications` | tinyint |  | Bildirimleri göster |
| `show_my_space` | tinyint |  | Çalışma alanımı göster |
| `dock_mode` | varchar | 140 | Rampa (`Floating` Yüzen, `Pinned` Sabitlenmiş) |
| `bulk_actions` | tinyint |  | Toplu işlemler |
| `view_switcher` | tinyint |  | Görünüm değiştirici |
| `form_sidebar` | tinyint |  | Kenar çubuğu |
| `timeline` | tinyint |  | Zaman akışı |
| `dashboard` | tinyint |  | Pano |
| `show_absolute_datetime_in_timeline` | tinyint |  | Zaman akışında tam tarih göster |
| `report_split_view` | tinyint |  | Raporlarda bölünmüş görünüm |
| `form_navigation_buttons` | tinyint |  | Gezinme düğmelerini göster |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `language` | [`tabLanguage`](18-adres-iletisim.md#tablanguage) | name ile eşleşir |
| `role_profile_name` | [`tabRole Profile`](#tabrole-profile) | name ile eşleşir |
| `gender` | [`tabGender`](18-adres-iletisim.md#tabgender) | name ile eşleşir |
| `name` | [`tabHas Role`](#tabhas-role) | parent ile eşleşir, parentfield = 'roles' |

## tabRole

Roller

> `name` değeri `role_name` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `role_name` | varchar | 140 | Rol adı |
| `home_page` | varchar | 140 | Giriş sayfası |
| `restrict_to_domain` | varchar | 140 | Alanla sınırla |
| `disabled` | tinyint |  | Devre dışı |
| `is_custom` | tinyint |  | Özel rol mü? |
| `desk_access` | tinyint |  | Masaüstüne erişebilir |
| `two_factor_auth` | tinyint |  | İki adımlı doğrulama |

## tabHas Role

Kullanıcı ve diğer kayıtlara verilen roller

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

> `name` rastgele üretilir, anlam taşımaz.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `parent` | varchar | 140 | Bağlı olduğu kaydın adı |
| `parenttype` | varchar | 140 | Bağlı olduğu belge türü |
| `parentfield` | varchar | 140 | Üst belgedeki satır alanının adı |
| `idx` | int |  | Satır sırası |
| `role` | varchar | 140 | Rol |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabRole Profile`](#tabrole-profile) | name ile eşleşir, parenttype = 'Role Profile' |
| `parent` | [`tabUser`](#tabuser) | name ile eşleşir, parenttype = 'User' |
| `role` | [`tabRole`](#tabrole) | name ile eşleşir |

## tabRole Profile

Rol profilleri

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `role_profile` | varchar | 140 | Rol adı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `name` | [`tabHas Role`](#tabhas-role) | parent ile eşleşir, parentfield = 'roles' |

## tabUser Permission

Kayıt düzeyinde kullanıcı kısıtları

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `user` | varchar | 140 | Kullanıcı |
| `allow` | varchar | 140 | Kısıtlanan belge türü |
| `for_value` | varchar | 140 | İzin verilen kayıt; belge türü `allow` alanında |
| `is_default` | tinyint |  | Varsayılan mı? |
| `apply_to_all_doctypes` | tinyint |  | Bütün belge türlerine uygula |
| `applicable_for` | varchar | 140 | Geçerli olduğu taraf |
| `hide_descendants` | tinyint |  | Alt kayıtları gizle |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `user` | [`tabUser`](#tabuser) | name ile eşleşir |
| `allow` | [`tabDocType`](#tabdoctype) | name ile eşleşir |
| `applicable_for` | [`tabDocType`](#tabdoctype) | name ile eşleşir |

## tabUser Group

Kullanıcı grupları

> `name` değerini kullanıcı yazar.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `name` | [`tabUser Group Member`](#tabuser-group-member) | parent ile eşleşir, parentfield = 'user_group_members' |

## tabUser Group Member

Kullanıcı grubunun üyeleri

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `parent` | varchar | 140 | Bağlı olduğu kaydın adı |
| `parenttype` | varchar | 140 | Bağlı olduğu belge türü |
| `parentfield` | varchar | 140 | Üst belgedeki satır alanının adı |
| `idx` | int |  | Satır sırası |
| `user` | varchar | 140 | Kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabUser Group`](#tabuser-group) | name ile eşleşir, parenttype = 'User Group' |
| `user` | [`tabUser`](#tabuser) | name ile eşleşir |

## tabDocShare

Belge paylaşımları

> `name` rastgele üretilir, anlam taşımaz.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `user` | varchar | 140 | Kullanıcı |
| `share_doctype` | varchar | 140 | Belge türü |
| `share_name` | varchar | 140 | Belge adı; belge türü `share_doctype` alanında |
| `read` | tinyint |  | Okuma izni |
| `write` | tinyint |  | Yazma izni |
| `share` | tinyint |  | Paylaşma izni |
| `everyone` | tinyint |  | Herkesle paylaşıldı |
| `notify_by_email` | tinyint |  | E-postayla bildir |
| `submit` | tinyint |  | Onaylama izni |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `user` | [`tabUser`](#tabuser) | name ile eşleşir |
| `share_doctype` | [`tabDocType`](#tabdoctype) | name ile eşleşir |

## tabFile

Dosya ekleri

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `file_name` | varchar | 140 | Dosya adı |
| `is_private` | tinyint |  | Özel mi? |
| `is_home_folder` | tinyint |  | Ana klasör mü? |
| `is_attachments_folder` | tinyint |  | Ekler klasörü mü? |
| `file_size` | bigint |  | Dosya boyutu |
| `file_url` | longtext |  | Dosya adresi |
| `thumbnail_url` | text |  | Küçük resmin adresi |
| `folder` | varchar | 255 | Klasör |
| `is_folder` | tinyint |  | Klasör mü? |
| `attached_to_doctype` | varchar | 140 | Eklendiği belge türü |
| `attached_to_name` | varchar | 140 | Eklendiği belge |
| `attached_to_field` | varchar | 140 | Eklendiği alan |
| `old_parent` | varchar | 140 | Önceki üst kayıt (sistem) |
| `content_hash` | varchar | 140 | İçerik özeti (hash) |
| `uploaded_to_dropbox` | tinyint |  | Dropbox'a yüklendi |
| `uploaded_to_google_drive` | tinyint |  | Google Drive'a yüklendi |
| `file_type` | varchar | 140 | Dosya türü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `folder` | [`tabFile`](#tabfile) | name ile eşleşir |
| `attached_to_doctype` | [`tabDocType`](#tabdoctype) | name ile eşleşir |

## tabVersion

Belge değişiklik geçmişi

> `name` rastgele üretilir, anlam taşımaz.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `ref_doctype` | varchar | 140 | Belge türü (DocType) |
| `docname` | varchar | 140 | Belge adı |
| `data` | longtext |  | Veri |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ref_doctype` | [`tabDocType`](#tabdoctype) | name ile eşleşir |

## tabDeleted Document

Silinen belgelerin kopyaları

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `deleted_name` | varchar | 140 | Silinen kaydın adı |
| `deleted_doctype` | varchar | 140 | Silinen belgenin türü |
| `restored` | tinyint |  | Geri yüklendi |
| `new_name` | varchar | 140 | Yeni ad |
| `data` | longtext |  | Veri |

## tabTag Link

Belgelere verilen etiketler

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `title` | varchar | 140 | Belge başlığı |
| `tag` | varchar | 140 | Belge etiketi |
| `document_type` | varchar | 140 | Belge türü |
| `document_name` | varchar | 140 | Belge adı; belge türü `document_type` alanında |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `document_type` | [`tabDocType`](#tabdoctype) | name ile eşleşir |

## tabWorkflow

İş akışı tanımları

> `name` değeri `workflow_name` alanından gelir.

> Sürüm 15 içinde olmayan alanlar: `enable_action_confirmation`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `workflow_name` | varchar | 140 | İş akışı adı |
| `document_type` | varchar | 140 | Belge türü |
| `is_active` | tinyint |  | Etkin mi? |
| `override_status` | tinyint |  | Durumu değiştirme |
| `send_email_alert` | tinyint |  | E-posta uyarısı gönder |
| `enable_action_confirmation` | tinyint |  | İşlem onayını iste |
| `workflow_state_field` | varchar | 140 | İş akışı durum alanı |
| `workflow_data` | longtext |  | İş akışı verisi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `document_type` | [`tabDocType`](#tabdoctype) | name ile eşleşir |
| `name` | [`tabWorkflow Document State`](#tabworkflow-document-state) | parent ile eşleşir, parentfield = 'states' |
| `name` | [`tabWorkflow Transition`](#tabworkflow-transition) | parent ile eşleşir, parentfield = 'transitions' |

## tabWorkflow State

İş akışı durumları

> `name` değeri `workflow_state_name` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `workflow_state_name` | varchar | 140 | Durum (eyalet) |
| `icon` | varchar | 140 | Simge adı |
| `style` | varchar | 140 | Biçem (`Primary` Birincil, `Info` Bilgi, `Success` Başarılı, `Warning` Uyarı, `Danger` Tehlike, `Inverse` Ters renk) |

## tabWorkflow Document State

İş akışındaki belge durumları

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

> Sürüm 15 içinde olmayan alanlar: `evaluate_as_expression`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `parent` | varchar | 140 | Bağlı olduğu kaydın adı |
| `parenttype` | varchar | 140 | Bağlı olduğu belge türü |
| `parentfield` | varchar | 140 | Üst belgedeki satır alanının adı |
| `idx` | int |  | Satır sırası |
| `state` | varchar | 140 | Durum (eyalet) |
| `doc_status` | varchar | 140 | Belge onay durumu |
| `update_field` | varchar | 140 | Güncellenecek alan |
| `update_value` | varchar | 140 | Yazılacak değer |
| `allow_edit` | varchar | 140 | Düzenleyebilen rol |
| `message` | text |  | Mesaj |
| `next_action_email_template` | varchar | 140 | Sonraki işlem e-posta şablonu |
| `is_optional_state` | tinyint |  | İsteğe bağlı durum mu? |
| `workflow_builder_id` | varchar | 140 | İş akışı tasarım kimliği |
| `avoid_status_override` | tinyint |  | Durumu değiştirme |
| `send_email` | tinyint |  | Bu durumda e-posta gönder |
| `evaluate_as_expression` | tinyint |  | İfade olarak hesapla |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabWorkflow`](#tabworkflow) | name ile eşleşir, parenttype = 'Workflow' |
| `state` | [`tabWorkflow State`](#tabworkflow-state) | name ile eşleşir |
| `allow_edit` | [`tabRole`](#tabrole) | name ile eşleşir |
| `next_action_email_template` | [`tabEmail Template`](18-adres-iletisim.md#tabemail-template) | name ile eşleşir |

## tabWorkflow Transition

İş akışı geçişleri ve yetkili roller

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

> Sürüm 15 içinde olmayan alanlar: `transition_tasks`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `parent` | varchar | 140 | Bağlı olduğu kaydın adı |
| `parenttype` | varchar | 140 | Bağlı olduğu belge türü |
| `parentfield` | varchar | 140 | Üst belgedeki satır alanının adı |
| `idx` | int |  | Satır sırası |
| `state` | varchar | 140 | Durum (eyalet) |
| `action` | varchar | 140 | İşlem adı |
| `next_state` | varchar | 140 | Sonraki durum |
| `allowed` | varchar | 140 | Yetkili rol |
| `allow_self_approval` | tinyint |  | Kendi belgesini onaylayabilir |
| `condition` | longtext |  | Koşul |
| `workflow_builder_id` | varchar | 140 | İş akışı tasarım kimliği |
| `send_email_to_creator` | tinyint |  | Oluşturana e-posta gönder |
| `transition_tasks` | varchar | 140 | Geçiş görevleri |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabWorkflow`](#tabworkflow) | name ile eşleşir, parenttype = 'Workflow' |
| `state` | [`tabWorkflow State`](#tabworkflow-state) | name ile eşleşir |
| `next_state` | [`tabWorkflow State`](#tabworkflow-state) | name ile eşleşir |
| `allowed` | [`tabRole`](#tabrole) | name ile eşleşir |

## tabWorkflow Action

Onay bekleyen iş akışı işlemleri

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `status` | varchar | 140 | Durum (`Open` Açık, `Completed` Tamamlandı) |
| `reference_name` | varchar | 140 | Referans kaydın adı; belge türü `reference_doctype` alanında |
| `reference_doctype` | varchar | 140 | Referans belgenin türü |
| `user` | varchar | 140 | Kullanıcı |
| `workflow_state` | varchar | 140 | İş akışı durumu |
| `completed_by` | varchar | 140 | Tamamlayan kullanıcı |
| `completed_by_role` | varchar | 140 | Tamamlayanın rolü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `reference_doctype` | [`tabDocType`](#tabdoctype) | name ile eşleşir |
| `user` | [`tabUser`](#tabuser) | name ile eşleşir |
| `completed_by` | [`tabUser`](#tabuser) | name ile eşleşir |
| `completed_by_role` | [`tabRole`](#tabrole) | name ile eşleşir |

## tabAuto Repeat

Belgelerin otomatik tekrarlanması

> Sürüm 15 içinde olmayan alanlar: `generate_separate_documents_for_each_assignee`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `reference_doctype` | varchar | 140 | Referans belgenin türü |
| `reference_document` | varchar | 140 | Referans belgesi; belge türü `reference_doctype` alanında |
| `start_date` | date |  | Başlama tarihi |
| `end_date` | date |  | Bitiş tarihi |
| `disabled` | tinyint |  | Devre dışı |
| `frequency` | varchar | 140 | Sıklık (`Daily` Günlük, `Weekly` Haftalık, `Fortnightly` On beş günde bir, `Monthly` Aylık, `Quarterly` Üç aylık, `Half-yearly` Altı aylık, `Yearly` Yıllık) |
| `repeat_on_day` | int |  | Tekrar günü |
| `next_schedule_date` | date |  | Sonraki tarih |
| `notify_by_email` | tinyint |  | E-postayla bildir |
| `recipients` | text |  | Alıcı adresleri |
| `template` | varchar | 140 | Şablon |
| `subject` | varchar | 140 | Konu |
| `message` | text |  | Mesaj |
| `print_format` | varchar | 140 | Baskı biçimi |
| `status` | varchar | 140 | Durum (`Active` Etkin, `Disabled` Devre dışı, `Completed` Tamamlandı) |
| `repeat_on_last_day` | tinyint |  | Ayın son gününde tekrarla |
| `submit_on_creation` | tinyint |  | Oluşturunca onayla |
| `generate_separate_documents_for_each_assignee` | tinyint |  | Her görevliye ayrı belge oluştur |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `reference_doctype` | [`tabDocType`](#tabdoctype) | name ile eşleşir |
| `template` | [`tabEmail Template`](18-adres-iletisim.md#tabemail-template) | name ile eşleşir |

## tabNotification Log

Kullanıcı bildirimleri

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `type` | varchar | 140 | Tür |
| `title` | text |  | Başlık |
| `description` | longtext |  | Açıklama |
| `document_type` | varchar | 140 | Belge türü |
| `document_name` | varchar | 140 | Belge adı |
| `source_doctype` | varchar | 140 | Kaynak belgenin türü |
| `source_name` | varchar | 140 | Kaynak belgenin adı; belge türü `source_doctype` alanında |
| `app` | varchar | 140 | Uygulama |
| `link` | text |  | Bağlantı |
| `for_user` | varchar | 140 | Bildirimin gittiği kullanıcı |
| `from_user` | varchar | 140 | Bildirimi doğuran kullanıcı |
| `read` | tinyint |  | Okuma izni |
| `attached_file` | longtext |  | Ekli dosya |
| `subject` | text |  | Konu |
| `email_content` | longtext |  | Mesaj |
| `email_header` | varchar | 140 | E-posta başlığı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `document_type` | [`tabDocType`](#tabdoctype) | name ile eşleşir |
| `source_doctype` | [`tabDocType`](#tabdoctype) | name ile eşleşir |
| `for_user` | [`tabUser`](#tabuser) | name ile eşleşir |
| `from_user` | [`tabUser`](#tabuser) | name ile eşleşir |

## tabScheduled Job Type

Zamanlanmış iş tanımları

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `method` | varchar | 140 | Yöntem |
| `stopped` | tinyint |  | Durduruldu |
| `create_log` | tinyint |  | Günlük tut |
| `last_execution` | datetime | 6 | Son çalışma |
| `cron_format` | varchar | 140 | Cron ifadesi |
| `frequency` | varchar | 140 | Sıklık (`All` Tümü, `Hourly` Saatlik, `Hourly Long` Saatlik (uzun iş), `Hourly Maintenance` Saatlik bakım, `Daily` Günlük, `Daily Long` Günlük (uzun iş), `Daily Maintenance` Günlük bakım, `Weekly` Haftalık, `Weekly Long` Haftalık (uzun iş), `Monthly` Aylık, `Monthly Long` Aylık (uzun iş), `Cron` Cron ifadesi, `Yearly` Yıllık, `Annual` Yıllık) |
| `server_script` | varchar | 140 | Sunucu betiği |
| `scheduler_event` | varchar | 140 | Zamanlayıcı olayı |

## tabScheduled Job Log

Zamanlanmış işlerin çalışma günlüğü

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `status` | varchar | 140 | Durum (`Scheduled` Planlandı, `Complete` Tamamla, `Failed` Başarısız) |
| `details` | longtext |  | Ayrıntılar |
| `scheduled_job_type` | varchar | 140 | Zamanlanmış iş |
| `debug_log` | longtext |  | Hata ayıklama günlüğü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `scheduled_job_type` | [`tabScheduled Job Type`](#tabscheduled-job-type) | name ile eşleşir |

## tabWebhook Request Log

Webhook isteklerinin günlüğü

> `name` rastgele üretilir, anlam taşımaz.

> Sürüm 15 içinde olmayan alanlar: `reference_doctype`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `url` | text |  | Web adresi |
| `headers` | longtext |  | Üst bilgiler (headers) |
| `response` | longtext |  | Yanıt |
| `data` | longtext |  | Veri |
| `user` | varchar | 140 | Kullanıcı |
| `reference_document` | varchar | 140 | Referans belgesi |
| `error` | text |  | Hata |
| `webhook` | varchar | 140 | Webhook tanımı |
| `reference_doctype` | varchar | 140 | Referans belge türü (DocType) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `user` | [`tabUser`](#tabuser) | name ile eşleşir |

## tabActivity Log

Kullanıcı giriş çıkışları ve sistem etkinlikleri

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `subject` | text |  | Konu |
| `content` | longtext |  | Mesaj |
| `communication_date` | datetime | 6 | Tarih |
| `operation` | varchar | 140 | Operasyon (`Login` Giriş, `Logout` Çıkış, `Impersonate` Başka kullanıcı olarak giriş) |
| `status` | varchar | 140 | Durum (`Success` Başarılı, `Failed` Başarısız, `Linked` Bağlandı, `Closed` Kapatıldı) |
| `reference_doctype` | varchar | 140 | Referans belgenin türü |
| `reference_name` | varchar | 140 | Referans kaydın adı; belge türü `reference_doctype` alanında |
| `reference_owner` | varchar | 140 | Referans kaydın sahibi |
| `timeline_doctype` | varchar | 140 | Zaman akışındaki belge türü |
| `timeline_name` | varchar | 140 | Zaman akışındaki belge; belge türü `timeline_doctype` alanında |
| `link_doctype` | varchar | 140 | Bağlı kaydın türü |
| `link_name` | varchar | 140 | Bağlı kaydın adı; belge türü `link_doctype` alanında |
| `user` | varchar | 140 | Kullanıcı |
| `full_name` | varchar | 140 | Adı soyadı |
| `ip_address` | varchar | 140 | IP adresi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `reference_doctype` | [`tabDocType`](#tabdoctype) | name ile eşleşir |
| `timeline_doctype` | [`tabDocType`](#tabdoctype) | name ile eşleşir |
| `link_doctype` | [`tabDocType`](#tabdoctype) | name ile eşleşir |
| `user` | [`tabUser`](#tabuser) | name ile eşleşir |

## tabAccess Log

Dışa aktarma ve rapor erişim günlüğü

> `name` rastgele üretilir, anlam taşımaz.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `export_from` | varchar | 140 | Dışa aktarılan belge türü |
| `user` | varchar | 140 | Kullanıcı |
| `timestamp` | datetime | 6 | Zaman damgası |
| `reference_document` | varchar | 140 | Referans belgesi |
| `file_type` | varchar | 140 | Dosya türü |
| `report_name` | varchar | 140 | Rapor adı |
| `page` | longtext |  | HTML sayfası |
| `method` | varchar | 140 | Yöntem |
| `filters` | longtext |  | Süzgeçler |
| `columns` | longtext |  | Sütunlar veya alanlar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `user` | [`tabUser`](#tabuser) | name ile eşleşir |

## tabError Log

Hata günlüğü

> Sürüm 15 içinde olmayan alanlar: `metadata`, `fingerprint`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `seen` | tinyint |  | Görüldü |
| `method` | varchar | 140 | Başlık |
| `error` | longtext |  | Hata |
| `reference_doctype` | varchar | 140 | Referans belge türü (DocType) |
| `reference_name` | varchar | 140 | Referans kaydın adı |
| `trace_id` | varchar | 140 | İzleme kimliği |
| `metadata` | longtext |  | Üst veri |
| `fingerprint` | varchar | 140 | Hatanın parmak izi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `reference_doctype` | [`tabDocType`](#tabdoctype) | name ile eşleşir |
