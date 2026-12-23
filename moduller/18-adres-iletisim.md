# Adres, Kişi ve İletişim Modülü

[← Ana sayfa](../README.md) · 20 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`tabAddress`](#tabaddress) | Adresler | 16 |
| [`tabContact`](#tabcontact) | İlgili kişiler | 23 |
| [`tabContact Email`](#tabcontact-email) | İlgili kişinin e-posta adresleri | 7 |
| [`tabContact Phone`](#tabcontact-phone) | İlgili kişinin telefonları | 8 |
| [`tabDynamic Link`](#tabdynamic-link) | Adres ve kişileri cari veya başka kayıtlara bağlar | 8 |
| [`tabGender`](#tabgender) | Cinsiyetler | 2 |
| [`tabSalutation`](#tabsalutation) | Hitap şekilleri | 2 |
| [`tabCountry`](#tabcountry) | Ülkeler | 6 |
| [`tabLanguage`](#tablanguage) | Diller | 10 |
| [`tabCommunication`](#tabcommunication) | Yazışmalar (e-posta ve diğerleri) | 35 |
| [`tabCommunication Link`](#tabcommunication-link) | Yazışmanın bağlı olduğu kayıtlar | 9 |
| [`tabEmail Queue`](#tabemail-queue) | Gönderim bekleyen ve gönderilen e-postalar | 22 |
| [`tabEmail Queue Recipient`](#tabemail-queue-recipient) | E-postanın alıcıları | 8 |
| [`tabEmail Template`](#tabemail-template) | E-posta şablonları | 6 |
| [`tabEvent`](#tabevent) | Takvim etkinlikleri | 33 |
| [`tabEvent Participants`](#tabevent-participants) | Etkinliğin katılımcıları | 9 |
| [`tabToDo`](#tabtodo) | Yapılacaklar ve atamalar | 14 |
| [`tabNote`](#tabnote) | Kullanıcı notları | 7 |
| [`tabComment`](#tabcomment) | Belge yorumları ve zaman akışı kayıtları | 12 |
| [`tabLetter Head`](#tabletter-head) | Antetler | 19 |

## tabAddress

Adresler

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `address_title` | varchar | 140 | Adres başlığı |
| `address_type` | varchar | 140 | Adres türü (`Billing` Fatura, `Shipping` Teslimat, `Office` Ofis, `Personal` Kişisel, `Plant` Tesis, `Postal` Posta, `Shop` Mağaza, `Subsidiary` Bağlı şirket, `Warehouse` Depo, `Current` Güncel, `Permanent` Daimî, `Other` Diğer) |
| `address_line1` | varchar | 240 | Adres satırı 1 |
| `address_line2` | varchar | 240 | Adres satırı 2 |
| `city` | varchar | 140 | İl veya ilçe |
| `county` | varchar | 140 | İlçe |
| `state` | varchar | 140 | İl veya eyalet |
| `country` | varchar | 140 | Ülke |
| `pincode` | varchar | 140 | Posta kodu |
| `email_id` | varchar | 140 | E-posta adresi |
| `phone` | varchar | 140 | Telefon |
| `fax` | varchar | 140 | Faks |
| `is_primary_address` | tinyint |  | Tercih edilen fatura adresi mi? |
| `is_shipping_address` | tinyint |  | Tercih edilen teslimat adresi mi? |
| `disabled` | tinyint |  | Devre dışı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `country` | [`tabCountry`](#tabcountry) | name ile eşleşir |
| `name` | [`tabDynamic Link`](#tabdynamic-link) | parent ile eşleşir, parentfield = 'links' |

## tabContact

İlgili kişiler

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `first_name` | varchar | 140 | Ad |
| `last_name` | varchar | 140 | Soyadı |
| `email_id` | varchar | 140 | E-posta adresi |
| `user` | varchar | 140 | Kullanıcı kimliği |
| `status` | varchar | 140 | Durum (`Passive` Pasif, `Open` Açık, `Replied` Yanıtlandı) |
| `salutation` | varchar | 140 | Hitap |
| `gender` | varchar | 140 | Cinsiyet |
| `phone` | varchar | 140 | Telefon |
| `image` | text |  | Resim |
| `is_primary_contact` | tinyint |  | Ana ilgili kişi mi? |
| `department` | varchar | 140 | Departman |
| `designation` | varchar | 140 | Unvan |
| `unsubscribed` | tinyint |  | Abonelikten çıktı |
| `middle_name` | varchar | 140 | İkinci ad |
| `address` | varchar | 140 | Adres |
| `mobile_no` | varchar | 140 | Cep numarası |
| `pulled_from_google_contacts` | tinyint |  | Google Kişiler'den alındı |
| `sync_with_google_contacts` | tinyint |  | Google Kişiler ile eşitle |
| `google_contacts` | varchar | 140 | Google Kişiler |
| `google_contacts_id` | varchar | 140 | Google Kişiler kimliği |
| `company_name` | varchar | 140 | Şirket adı |
| `full_name` | varchar | 140 | Adı soyadı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `user` | [`tabUser`](19-sistem.md#tabuser) | name ile eşleşir |
| `salutation` | [`tabSalutation`](#tabsalutation) | name ile eşleşir |
| `gender` | [`tabGender`](#tabgender) | name ile eşleşir |
| `address` | [`tabAddress`](#tabaddress) | name ile eşleşir |
| `name` | [`tabDynamic Link`](#tabdynamic-link) | parent ile eşleşir, parentfield = 'links' |
| `name` | [`tabContact Email`](#tabcontact-email) | parent ile eşleşir, parentfield = 'email_ids' |
| `name` | [`tabContact Phone`](#tabcontact-phone) | parent ile eşleşir, parentfield = 'phone_nos' |

## tabContact Email

İlgili kişinin e-posta adresleri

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
| `email_id` | varchar | 140 | E-posta kimliği |
| `is_primary` | tinyint |  | Ana kayıt mı? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabContact`](#tabcontact) | name ile eşleşir, parenttype = 'Contact' |

## tabContact Phone

İlgili kişinin telefonları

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
| `phone` | varchar | 140 | Numara |
| `is_primary_phone` | tinyint |  | Ana telefon mu? |
| `is_primary_mobile_no` | tinyint |  | Ana cep telefonu mu? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabContact`](#tabcontact) | name ile eşleşir, parenttype = 'Contact' |

## tabDynamic Link

Adres ve kişileri cari veya başka kayıtlara bağlar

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
| `link_doctype` | varchar | 140 | Bağlı belgenin türü |
| `link_name` | varchar | 140 | Bağlı kaydın adı; belge türü `link_doctype` alanında |
| `link_title` | varchar | 140 | Bağlı kaydın başlığı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabAddress`](#tabaddress) | name ile eşleşir, parenttype = 'Address' |
| `parent` | [`tabContact`](#tabcontact) | name ile eşleşir, parenttype = 'Contact' |
| `parent` | [`tabEvent`](#tabevent) | name ile eşleşir, parenttype = 'Event' |
| `link_doctype` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |

## tabGender

Cinsiyetler

> `name` değeri `gender` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `gender` | varchar | 140 | Cinsiyet |

## tabSalutation

Hitap şekilleri

> `name` değeri `salutation` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `salutation` | varchar | 140 | Hitap |

## tabCountry

Ülkeler

> `name` değeri `country_name` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `country_name` | varchar | 140 | Ülke adı |
| `date_format` | varchar | 140 | Tarih biçimi |
| `time_format` | varchar | 140 | Saat biçimi |
| `time_zones` | text |  | Saat dilimleri |
| `code` | varchar | 2 | Kod |

## tabLanguage

Diller

> `name` değeri `language_code` alanından gelir.

> Sürüm 15 içinde olmayan alanlar: `date_format`, `time_format`, `number_format`, `first_day_of_the_week`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `language_code` | varchar | 140 | Dil kodu |
| `language_name` | varchar | 140 | Dil adı |
| `flag` | varchar | 140 | Bayrak |
| `based_on` | varchar | 140 | Esas alınan |
| `enabled` | tinyint |  | Etkin |
| `date_format` | varchar | 140 | Tarih biçimi |
| `time_format` | varchar | 140 | Saat biçimi |
| `number_format` | varchar | 140 | Sayı biçimi |
| `first_day_of_the_week` | varchar | 140 | Haftanın ilk günü (`Sunday` Pazar, `Monday` Pazartesi, `Tuesday` Salı, `Wednesday` Çarşamba, `Thursday` Perşembe, `Friday` Cuma, `Saturday` Cumartesi) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `based_on` | [`tabLanguage`](#tablanguage) | name ile eşleşir |

## tabCommunication

Yazışmalar (e-posta ve diğerleri)

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `subject` | text |  | Konu |
| `communication_medium` | varchar | 140 | Tür (`Email` E-posta, `Chat` Yazışma, `Phone` Telefon, `SMS`, `Event` Etkinlik, `Meeting` Toplantı, `Visit` Ziyaret, `Other` Diğer) |
| `sender` | varchar | 255 | Başlangıç |
| `recipients` | longtext |  | Bitiş |
| `cc` | longtext |  | Kopya (CC) |
| `bcc` | longtext |  | Gizli kopya (BCC) |
| `phone_no` | varchar | 140 | Telefon numarası |
| `delivery_status` | varchar | 140 | Teslimat durumu (`Sent` Gönderildi, `Bounced` Geri döndü, `Opened` Açıldı, `Marked As Spam` İstenmeyen olarak işaretlendi, `Rejected` Ret, `Delayed` Gecikti, `Soft-Bounced` Geçici olarak geri döndü, `Clicked` Tıklandı, `Recipient Unsubscribed` Alıcı abonelikten çıktı, `Error` Hata, `Expired` Süresi doldu, `Sending` Gönderiliyor, `Read` Okundu, `Scheduled` Planlandı) |
| `content` | longtext |  | Mesaj |
| `text_content` | longtext |  | Metin içeriği |
| `communication_type` | varchar | 140 | İletişim türü (`Communication` Yazışma, `Automated Message` Otomatik mesaj) |
| `status` | varchar | 140 | Durum (`Open` Açık, `Replied` Yanıtlandı, `Closed` Kapatıldı, `Linked` Bağlandı) |
| `sent_or_received` | varchar | 140 | Gönderilen veya alınan (`Sent` Gönderildi, `Received` Teslim alındı) |
| `communication_date` | datetime | 6 | Tarih |
| `read_receipt` | tinyint |  | Okundu bilgisi gönderildi |
| `sender_full_name` | varchar | 140 | Gönderenin adı soyadı |
| `read_by_recipient` | tinyint |  | Alıcı okudu |
| `read_by_recipient_on` | datetime | 6 | Alıcının okuma zamanı |
| `reference_doctype` | varchar | 140 | Referans belgenin türü |
| `reference_name` | varchar | 140 | Referans kaydın adı; belge türü `reference_doctype` alanında |
| `reference_owner` | varchar | 140 | Referans kaydın sahibi |
| `email_account` | varchar | 140 | E-posta hesabı |
| `in_reply_to` | varchar | 140 | Yanıtlanan kayıt |
| `user` | varchar | 140 | Kullanıcı |
| `unread_notification_sent` | tinyint |  | Okunmadı bildirimi gönderildi |
| `seen` | tinyint |  | Görüldü |
| `_user_tags` | varchar | 140 | Kullanıcı etiketleri |
| `message_id` | text |  | Mesaj kimliği |
| `uid` | bigint |  | Tekil kimlik (UID) |
| `email_status` | varchar | 140 | E-posta durumu (`Open` Açık, `Spam` İstenmeyen, `Trash` Çöp) |
| `has_attachment` | tinyint |  | Ek dosyası var |
| `email_template` | varchar | 140 | E-posta şablonu |
| `imap_folder` | varchar | 140 | IMAP klasörü |
| `send_after` | datetime | 6 | Gönderim zamanı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `reference_doctype` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |
| `in_reply_to` | [`tabCommunication`](#tabcommunication) | name ile eşleşir |
| `user` | [`tabUser`](19-sistem.md#tabuser) | name ile eşleşir |
| `email_template` | [`tabEmail Template`](#tabemail-template) | name ile eşleşir |
| `name` | [`tabCommunication Link`](#tabcommunication-link) | parent ile eşleşir, parentfield = 'timeline_links' |

## tabCommunication Link

Yazışmanın bağlı olduğu kayıtlar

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
| `link_doctype` | varchar | 140 | Bağlı kaydın türü |
| `link_name` | varchar | 140 | Bağlı kaydın adı; belge türü `link_doctype` alanında |
| `link_title` | varchar | 140 | Bağlı kaydın başlığı |
| `communication_date` | datetime | 6 | İletişim tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabCommunication`](#tabcommunication) | name ile eşleşir, parenttype = 'Communication' |
| `link_doctype` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |

## tabEmail Queue

Gönderim bekleyen ve gönderilen e-postalar

> `name` rastgele üretilir, anlam taşımaz.

> Sürüm 15 içinde olmayan alanlar: `unsubscribe_params`, `raw_html`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `sender` | varchar | 140 | Gönderen |
| `show_as_cc` | text |  | Kopya (CC) alanında göster |
| `message` | longtext |  | Mesaj |
| `status` | varchar | 140 | Durum (`Not Sent` Gönderilmedi, `Sending` Gönderiliyor, `Sent` Gönderildi, `Partially Sent` Kısmen gönderildi, `Error` Hata) |
| `error` | longtext |  | Hata |
| `message_id` | text |  | Mesaj kimliği |
| `reference_doctype` | varchar | 140 | Referans belgenin türü |
| `reference_name` | varchar | 140 | Referans belgenin adı |
| `communication` | varchar | 140 | İletişim kaydı |
| `send_after` | datetime | 6 | Gönderim zamanı |
| `priority` | int |  | Öncelik |
| `add_unsubscribe_link` | tinyint |  | Abonelikten çıkma bağlantısı ekle |
| `unsubscribe_method` | varchar | 140 | Abonelikten çıkma yöntemi |
| `email_read_tracker_url` | text |  | E-posta okunma izleme adresi |
| `expose_recipients` | varchar | 140 | Alıcıları göster |
| `attachments` | longtext |  | Ek dosyalar |
| `retry` | int |  | Yeniden deneme |
| `email_account` | varchar | 140 | E-posta hesabı |
| `unsubscribe_params` | longtext |  | Abonelikten çıkma parametreleri |
| `raw_html` | tinyint |  | Ham HTML olarak gönder |
| `redact_message_after_send` | tinyint |  | Gönderdikten sonra mesajı gizle |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `reference_doctype` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |
| `communication` | [`tabCommunication`](#tabcommunication) | name ile eşleşir |
| `name` | [`tabEmail Queue Recipient`](#tabemail-queue-recipient) | parent ile eşleşir, parentfield = 'recipients' |

## tabEmail Queue Recipient

E-postanın alıcıları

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
| `recipient` | varchar | 140 | Alıcı |
| `status` | varchar | 140 | Durum (`Not Sent` Gönderilmedi, `Sent` Gönderildi) |
| `error` | longtext |  | Hata |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabEmail Queue`](#tabemail-queue) | name ile eşleşir, parenttype = 'Email Queue' |

## tabEmail Template

E-posta şablonları

> `name` değerini kullanıcı yazar.

> Sürüm 15 içinde olmayan alanlar: `reference_doctype`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `subject` | varchar | 140 | Konu |
| `reference_doctype` | varchar | 140 | Referans belge türü (DocType) |
| `response` | longtext |  | Yanıt |
| `use_html` | tinyint |  | HTML kullan |
| `response_html` | longtext |  | Yanıt |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `reference_doctype` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |

## tabEvent

Takvim etkinlikleri

> `name` numara serisinden gelir, örnek seri: `EV.#####`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `subject` | text |  | Konu |
| `event_category` | varchar | 140 | Etkinlik kategorisi (`Event` Etkinlik, `Meeting` Toplantı, `Call` Arama, `Sent/Received Email` Gönderilen veya alınan e-posta, `Other` Diğer) |
| `event_type` | varchar | 140 | Etkinlik türü (`Private` Özel, `Public` Herkese açık) |
| `send_reminder` | tinyint |  | Sabah hatırlatma e-postası gönder |
| `repeat_this_event` | tinyint |  | Etkinliği tekrarla |
| `starts_on` | datetime | 6 | Başladığı tarih |
| `ends_on` | datetime | 6 | Bittiği tarih |
| `all_day` | tinyint |  | Tüm gün |
| `repeat_on` | varchar | 140 | Tekrar biçimi (`Daily` Günlük, `Weekly` Haftalık, `Monthly` Aylık, `Quarterly` Üç aylık, `Half Yearly` Altı aylık, `Yearly` Yıllık) |
| `repeat_till` | date |  | Tekrarın son tarihi |
| `monday` | tinyint |  | Pazartesi |
| `tuesday` | tinyint |  | Salı |
| `wednesday` | tinyint |  | Çarşamba |
| `thursday` | tinyint |  | Perşembe |
| `friday` | tinyint |  | Cuma |
| `saturday` | tinyint |  | Cumartesi |
| `sunday` | tinyint |  | Pazar |
| `color` | varchar | 140 | Renk |
| `description` | longtext |  | Açıklama |
| `status` | varchar | 140 | Durum (`Open` Açık, `Completed` Tamamlandı, `Closed` Kapatıldı, `Cancelled` İptal edildi) |
| `google_calendar_id` | varchar | 140 | Google Takvim kimliği |
| `google_calendar_event_id` | varchar | 320 | Google Takvim etkinlik kimliği |
| `sync_with_google_calendar` | tinyint |  | Google Takvim ile eşitle |
| `google_calendar` | varchar | 140 | Google Takvim |
| `pulled_from_google_calendar` | tinyint |  | Google Takvim'den alındı |
| `sender` | varchar | 140 | Gönderen |
| `add_video_conferencing` | tinyint |  | Görüntülü görüşme ekle |
| `google_meet_link` | text |  | Google Meet bağlantısı |
| `reference_doctype` | varchar | 140 | Referans belgenin türü |
| `reference_docname` | varchar | 140 | Referans belge; belge türü `reference_doctype` alanında |
| `location` | varchar | 140 | Yer |
| `attending` | varchar | 140 | Katılım durumu (`Yes` Evet, `No` Hayır, `Maybe` Belki) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `reference_doctype` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |
| `name` | [`tabEvent Participants`](#tabevent-participants) | parent ile eşleşir, parentfield = 'event_participants' |
| `name` | [`tabDynamic Link`](#tabdynamic-link) | parent ile eşleşir, parentfield = 'links' |

## tabEvent Participants

Etkinliğin katılımcıları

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
| `reference_doctype` | varchar | 140 | Referans belgenin türü |
| `reference_docname` | varchar | 140 | Referans kaydın adı; belge türü `reference_doctype` alanında |
| `email` | varchar | 140 | E-posta |
| `attending` | varchar | 140 | Katılım durumu (`Yes` Evet, `No` Hayır, `Maybe` Belki) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabEvent`](#tabevent) | name ile eşleşir, parenttype = 'Event' |
| `reference_doctype` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |

## tabToDo

Yapılacaklar ve atamalar

> `name` rastgele üretilir, anlam taşımaz.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `status` | varchar | 140 | Durum (`Open` Açık, `Closed` Kapatıldı, `Cancelled` İptal edildi) |
| `priority` | varchar | 140 | Öncelik (`High` Yüksek, `Medium` Orta, `Low` Düşük) |
| `color` | varchar | 140 | Renk |
| `date` | date |  | Vade tarihi |
| `description` | longtext |  | Açıklama |
| `reference_type` | varchar | 140 | Referans türü |
| `reference_name` | varchar | 140 | Referans kaydın adı; belge türü `reference_type` alanında |
| `role` | varchar | 140 | Rol |
| `assigned_by` | varchar | 140 | Atayan kişi |
| `assigned_by_full_name` | varchar | 140 | Atayanın adı soyadı |
| `sender` | varchar | 140 | Gönderen |
| `assignment_rule` | varchar | 140 | Atama kuralı |
| `allocated_to` | varchar | 140 | Atanan kişi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `reference_type` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |
| `role` | [`tabRole`](19-sistem.md#tabrole) | name ile eşleşir |
| `assigned_by` | [`tabUser`](19-sistem.md#tabuser) | name ile eşleşir |
| `allocated_to` | [`tabUser`](19-sistem.md#tabuser) | name ile eşleşir |

## tabNote

Kullanıcı notları

> `name` rastgele üretilir, anlam taşımaz.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `title` | varchar | 140 | Başlık |
| `public` | tinyint |  | Herkese açık |
| `notify_on_login` | tinyint |  | Girişte açılır pencereyle bildir |
| `notify_on_every_login` | tinyint |  | Her girişte bildir |
| `expire_notification_on` | datetime | 6 | Bildirimin son tarihi |
| `content` | longtext |  | İçerik |

## tabComment

Belge yorumları ve zaman akışı kayıtları

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `comment_type` | varchar | 140 | Yorum türü (`Comment` Yorum, `Like` Beğeni, `Info` Bilgi, `Label` Etiket, `Workflow` İş akışı, `Created` Oluşturuldu, `Submitted` Onaylandı, `Cancelled` İptal edildi, `Updated` Güncellendi, `Deleted` Silindi, `Assigned` Atandı, `Assignment Completed` Atama tamamlandı ve 9 kod daha) |
| `comment_email` | varchar | 140 | Yorumu yazanın e-postası |
| `subject` | text |  | Konu |
| `comment_by` | varchar | 140 | Yorumu yazan |
| `published` | tinyint |  | Yayımlandı |
| `seen` | tinyint |  | Görüldü |
| `reference_doctype` | varchar | 140 | Referans belgenin türü |
| `reference_name` | varchar | 140 | Referans kaydın adı; belge türü `reference_doctype` alanında |
| `reference_owner` | varchar | 140 | Referans kaydın sahibi |
| `content` | longtext |  | İçerik |
| `ip_address` | varchar | 140 | IP adresi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `reference_doctype` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |

## tabLetter Head

Antetler

> `name` değeri `letter_head_name` alanından gelir.

> Sürüm 15 içinde olmayan alanlar: `custom_css`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `letter_head_name` | varchar | 140 | Antet adı |
| `source` | varchar | 140 | Antetin türü (`Image` Resim, `HTML`) |
| `disabled` | tinyint |  | Devre dışı |
| `is_default` | tinyint |  | Varsayılan antet |
| `image` | text |  | Resim |
| `content` | longtext |  | Üst bölüm HTML'i |
| `footer` | longtext |  | Alt bölüm HTML'i |
| `align` | varchar | 140 | Hizalama (`Left` Ayrıldı, `Right` Sağ, `Center` Orta) |
| `image_height` | decimal | 21,9 | Resim yüksekliği (piksel) |
| `image_width` | decimal | 21,9 | Resim genişliği (piksel) |
| `footer_image` | text |  | Resim |
| `footer_image_height` | decimal | 21,9 | Resim yüksekliği (piksel) |
| `footer_image_width` | decimal | 21,9 | Resim genişliği (piksel) |
| `footer_align` | varchar | 140 | Hizalama (`Left` Ayrıldı, `Right` Sağ, `Center` Orta) |
| `footer_source` | varchar | 140 | Alt bölümün türü (`Image` Resim, `HTML`) |
| `header_script` | longtext |  | Üst bölüm betiği |
| `footer_script` | longtext |  | Alt bölüm betiği |
| `custom_css` | longtext |  | Özel CSS |
