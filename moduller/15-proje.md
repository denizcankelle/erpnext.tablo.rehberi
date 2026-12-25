# Proje ve Zaman Çizelgesi Modülü

[← Ana sayfa](../README.md) · 14 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`tabProject`](#tabproject) | Projeler | 45 |
| [`tabProject Type`](#tabproject-type) | Proje türleri | 3 |
| [`tabProject User`](#tabproject-user) | Projenin kullanıcıları | 13 |
| [`tabProject Update`](#tabproject-update) | Proje ilerleme bildirimleri | 8 |
| [`tabProject Template`](#tabproject-template) | Proje şablonları | 3 |
| [`tabProject Template Task`](#tabproject-template-task) | Proje şablonunun görevleri | 7 |
| [`tabTask`](#tabtask) | Görevler | 36 |
| [`tabTask Type`](#tabtask-type) | Görev türleri | 3 |
| [`tabTask Depends On`](#tabtask-depends-on) | Görevin bağlı olduğu görevler | 8 |
| [`tabDependent Task`](#tabdependent-task) | Görevi bekleyen görevler | 6 |
| [`tabTimesheet`](#tabtimesheet) | Zaman çizelgesi | 29 |
| [`tabTimesheet Detail`](#tabtimesheet-detail) | Zaman çizelgesinin satırları | 26 |
| [`tabActivity Type`](#tabactivity-type) | Aktivite türleri | 5 |
| [`tabActivity Cost`](#tabactivity-cost) | Çalışan bazında aktivite maliyeti | 8 |

## tabProject

Projeler

> `name` numara serisinden gelir, örnek seri: `PROJ-.####`

> Sürüm 15 içinde olmayan alanlar: `overview_dashboard`, `costing_dashboard`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `overview_dashboard` | varchar | 140 | Genel durum panosu |
| `project_name` | varchar | 140 | Proje adı |
| `status` | varchar | 140 | Durum (`Open` Açık, `On hold` Beklemede, `Completed` Tamamlandı, `Cancelled` İptal edildi) |
| `project_type` | varchar | 140 | Proje türü |
| `is_active` | varchar | 140 | Etkin mi? (`Yes` Evet, `No` Hayır) |
| `percent_complete_method` | varchar | 140 | Tamamlanma yüzdesinin hesaplanma yöntemi (`Manual` Elle, `Task Completion` Biten görev sayısı, `Task Progress` Görev ilerlemesi, `Task Weight` Görev ağırlığı) |
| `percent_complete` | decimal | 21,9 | Tamamlanma yüzdesi |
| `project_template` | varchar | 140 | Kaynak şablon |
| `expected_start_date` | date |  | Beklenen başlangıç tarihi |
| `expected_end_date` | date |  | Beklenen bitiş tarihi |
| `priority` | varchar | 140 | Öncelik (`Low` Düşük, `Medium` Orta, `High` Yüksek) |
| `department` | varchar | 140 | Departman |
| `customer` | varchar | 140 | Müşteri |
| `sales_order` | varchar | 140 | Satış siparişi |
| `copied_from` | varchar | 140 | Kopyalandığı kayıt |
| `notes` | longtext |  | Notlar |
| `actual_start_date` | date |  | Gerçekleşen başlangıç tarihi (zaman çizelgesinden) |
| `actual_time` | decimal | 21,9 | Gerçekleşen süre, saat (zaman çizelgesinden) |
| `actual_end_date` | date |  | Gerçekleşen bitiş tarihi (zaman çizelgesinden) |
| `estimated_costing` | decimal | 21,9 | Tahmini maliyet |
| `total_costing_amount` | decimal | 21,9 | Toplam maliyet tutarı (zaman çizelgesinden) |
| `total_purchase_cost` | decimal | 21,9 | Toplam alış maliyeti (alış faturasından) |
| `company` | varchar | 140 | Şirket |
| `total_sales_amount` | decimal | 21,9 | Toplam satış tutarı (satış siparişinden) |
| `total_billable_amount` | decimal | 21,9 | Faturalanabilir toplam tutar (zaman çizelgesinden) |
| `total_billed_amount` | decimal | 21,9 | Faturalanan toplam tutar (satış faturasından) |
| `total_consumed_material_cost` | decimal | 21,9 | Tüketilen malzemenin toplam maliyeti |
| `cost_center` | varchar | 140 | Varsayılan masraf merkezi |
| `gross_margin` | decimal | 21,9 | Brüt kâr |
| `per_gross_margin` | decimal | 21,9 | Brüt kâr yüzdesi |
| `collect_progress` | tinyint |  | İlerleme için kullanıcılara e-posta gönder |
| `holiday_list` | varchar | 140 | Tatil listesi |
| `frequency` | varchar | 140 | İlerleme toplama sıklığı (`Hourly` Saatlik, `Twice Daily` Günde iki kez, `Daily` Günlük, `Weekly` Haftalık) |
| `from_time` | time | 6 | Başlangıç saati |
| `to_time` | time | 6 | Bitiş saati |
| `first_email` | time | 6 | İlk e-postanın saati |
| `second_email` | time | 6 | İkinci e-postanın saati |
| `daily_time_to_send` | time | 6 | Günlük gönderim saati |
| `day_to_send` | varchar | 140 | Gönderim günü (`Monday` Pazartesi, `Tuesday` Salı, `Wednesday` Çarşamba, `Thursday` Perşembe, `Friday` Cuma, `Saturday` Cumartesi, `Sunday` Pazar) |
| `weekly_time_to_send` | time | 6 | Haftalık gönderim saati |
| `message` | text |  | Mesaj |
| `naming_series` | varchar | 140 | Belge serisi |
| `subject` | varchar | 140 | Konu |
| `costing_dashboard` | varchar | 140 | Maliyet panosu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `project_type` | [`tabProject Type`](#tabproject-type) | name ile eşleşir |
| `project_template` | [`tabProject Template`](#tabproject-template) | name ile eşleşir |
| `department` | [`tabDepartment`](17-sirket-personel.md#tabdepartment) | name ile eşleşir |
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | name ile eşleşir |
| `sales_order` | [`tabSales Order`](06-satis.md#tabsales-order) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `holiday_list` | [`tabHoliday List`](17-sirket-personel.md#tabholiday-list) | name ile eşleşir |
| `name` | [`tabProject User`](#tabproject-user) | parent ile eşleşir, parentfield = 'users' |

## tabProject Type

Proje türleri

> `name` değeri `project_type` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `project_type` | varchar | 140 | Proje türü |
| `description` | text |  | Açıklama |

## tabProject User

Projenin kullanıcıları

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
| `email` | varchar | 140 | E-posta |
| `image` | varchar | 140 | Resim |
| `full_name` | varchar | 140 | Adı soyadı |
| `welcome_email_sent` | tinyint |  | Hoş geldin e-postası gönderildi |
| `view_attachments` | tinyint |  | Ekleri görebilir |
| `hide_timesheets` | tinyint |  | Zaman çizelgelerini gizle |
| `project_status` | text |  | Proje durumu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabProject`](#tabproject) | name ile eşleşir, parenttype = 'Project' |
| `parent` | [`tabProject Update`](#tabproject-update) | name ile eşleşir, parenttype = 'Project Update' |
| `user` | [`tabUser`](19-sistem.md#tabuser) | name ile eşleşir |

## tabProject Update

Proje ilerleme bildirimleri

> `name` numara serisinden gelir, örnek seri: `PROJ-UPD-.YYYY.-`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `naming_series` | varchar | 140 | Belge serisi |
| `project` | varchar | 140 | Proje |
| `sent` | tinyint |  | Gönderildi |
| `date` | date |  | Tarih |
| `time` | time | 6 | Saat bilgisi |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `project` | [`tabProject`](#tabproject) | name ile eşleşir |
| `amended_from` | [`tabProject Update`](#tabproject-update) | name ile eşleşir |
| `name` | [`tabProject User`](#tabproject-user) | parent ile eşleşir, parentfield = 'users' |

## tabProject Template

Proje şablonları

> `name` değerini kullanıcı yazar.

> Sürüm 15 içinde olmayan alanlar: `disabled`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `project_type` | varchar | 140 | Proje türü |
| `disabled` | tinyint |  | Devre dışı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `project_type` | [`tabProject Type`](#tabproject-type) | name ile eşleşir |
| `name` | [`tabProject Template Task`](#tabproject-template-task) | parent ile eşleşir, parentfield = 'tasks' |

## tabProject Template Task

Proje şablonunun görevleri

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
| `task` | varchar | 140 | Görev |
| `subject` | varchar | 140 | Konu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabProject Template`](#tabproject-template) | name ile eşleşir, parenttype = 'Project Template' |
| `task` | [`tabTask`](#tabtask) | name ile eşleşir |

## tabTask

Görevler

> `name` numara serisinden gelir, örnek seri: `TASK-.YYYY.-.#####`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `subject` | varchar | 140 | Konu |
| `project` | varchar | 140 | Proje |
| `issue` | varchar | 140 | Destek kaydı |
| `type` | varchar | 140 | Tür |
| `is_group` | tinyint |  | Üst (grup) kayıt mı? |
| `status` | varchar | 140 | Durum (`Open` Açık, `Working` Çalışılıyor, `Pending Review` İnceleme bekliyor, `Overdue` Gecikti, `Template` Şablon, `Completed` Tamamlandı, `Cancelled` İptal edildi) |
| `priority` | varchar | 140 | Öncelik (`Low` Düşük, `Medium` Orta, `High` Yüksek, `Urgent` Acil) |
| `color` | varchar | 140 | Renk |
| `parent_task` | varchar | 140 | Üst görev |
| `exp_start_date` | datetime | 6 | Beklenen başlangıç tarihi |
| `expected_time` | decimal | 21,9 | Beklenen süre (saat) |
| `task_weight` | decimal | 21,9 | Ağırlık |
| `exp_end_date` | datetime | 6 | Beklenen bitiş tarihi |
| `progress` | decimal | 21,9 | İlerleme yüzdesi |
| `is_milestone` | tinyint |  | Kilometre taşı mı? |
| `description` | longtext |  | Görev açıklaması |
| `depends_on_tasks` | longtext |  | Bağlı olduğu görevler |
| `act_start_date` | date |  | Gerçekleşen başlangıç tarihi (zaman çizelgesinden) |
| `actual_time` | decimal | 21,9 | Gerçekleşen süre, saat (zaman çizelgesinden) |
| `act_end_date` | date |  | Gerçekleşen bitiş tarihi (zaman çizelgesinden) |
| `total_costing_amount` | decimal | 21,9 | Toplam maliyet tutarı (zaman çizelgesinden) |
| `total_billing_amount` | decimal | 21,9 | Faturalanabilir toplam tutar (zaman çizelgesinden) |
| `review_date` | date |  | İnceleme tarihi |
| `closing_date` | date |  | Kapanış tarihi |
| `department` | varchar | 140 | Departman |
| `company` | varchar | 140 | Şirket |
| `lft` | int |  | Ağaçtaki sol sıra değeri |
| `rgt` | int |  | Ağaçtaki sağ sıra değeri |
| `old_parent` | varchar | 140 | Önceki üst kayıt |
| `completed_by` | varchar | 140 | Tamamlayan |
| `is_template` | tinyint |  | Şablon mu? |
| `start` | int |  | Başlama süresi (gün) |
| `duration` | int |  | Süre (gün) |
| `completed_on` | date |  | Tamamlanma tarihi |
| `template_task` | varchar | 140 | Şablon görev |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `project` | [`tabProject`](#tabproject) | name ile eşleşir |
| `issue` | [`tabIssue`](16-servis.md#tabissue) | name ile eşleşir |
| `type` | [`tabTask Type`](#tabtask-type) | name ile eşleşir |
| `parent_task` | [`tabTask`](#tabtask) | name ile eşleşir |
| `department` | [`tabDepartment`](17-sirket-personel.md#tabdepartment) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `completed_by` | [`tabUser`](19-sistem.md#tabuser) | name ile eşleşir |
| `name` | [`tabTask Depends On`](#tabtask-depends-on) | parent ile eşleşir, parentfield = 'depends_on' |

## tabTask Type

Görev türleri

> `name` değerini kullanıcı yazar.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `weight` | decimal | 21,9 | Ağırlık |
| `description` | text |  | Açıklama |

## tabTask Depends On

Görevin bağlı olduğu görevler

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
| `task` | varchar | 140 | Görev |
| `subject` | text |  | Konu |
| `project` | text |  | Proje |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabTask`](#tabtask) | name ile eşleşir, parenttype = 'Task' |
| `task` | [`tabTask`](#tabtask) | name ile eşleşir |

## tabDependent Task

Görevi bekleyen görevler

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
| `task` | varchar | 140 | Görev |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `task` | [`tabTask`](#tabtask) | name ile eşleşir |

## tabTimesheet

Zaman çizelgesi

> `name` numara serisinden gelir, örnek seri: `TS-.YYYY.-`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `title` | varchar | 140 | Başlık |
| `naming_series` | varchar | 140 | Belge serisi |
| `company` | varchar | 140 | Şirket |
| `sales_invoice` | varchar | 140 | Satış faturası |
| `status` | varchar | 140 | Durum (`Draft` Taslak, `Submitted` Onaylandı, `Partially Billed` Kısmen faturalandı, `Billed` Faturalandı, `Payslip` Bordrolandı, `Completed` Tamamlandı, `Cancelled` İptal edildi) |
| `employee` | varchar | 140 | Çalışan |
| `employee_name` | varchar | 140 | Çalışan adı |
| `department` | varchar | 140 | Departman |
| `user` | varchar | 140 | Kullanıcı |
| `start_date` | date |  | Başlama tarihi |
| `end_date` | date |  | Bitiş tarihi |
| `total_hours` | decimal | 21,9 | Toplam çalışma saati |
| `total_billable_hours` | decimal | 21,9 | Faturalanabilir toplam saat |
| `total_billed_hours` | decimal | 21,9 | Faturalanan toplam saat |
| `total_costing_amount` | decimal | 21,9 | Toplam maliyet tutarı |
| `total_billable_amount` | decimal | 21,9 | Faturalanabilir toplam tutar |
| `total_billed_amount` | decimal | 21,9 | Faturalanan toplam tutar |
| `per_billed` | decimal | 21,9 | Faturalanan tutar yüzdesi |
| `note` | longtext |  | Not |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `parent_project` | varchar | 140 | Proje |
| `customer` | varchar | 140 | Müşteri |
| `currency` | varchar | 140 | Para birimi |
| `base_total_costing_amount` | decimal | 21,9 | Maliyet toplamı (şirket para birimi) |
| `base_total_billable_amount` | decimal | 21,9 | Faturalanabilir toplam (şirket para birimi) |
| `base_total_billed_amount` | decimal | 21,9 | Faturalanan toplam (şirket para birimi) |
| `exchange_rate` | decimal | 21,9 | Döviz kuru |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `sales_invoice` | [`tabSales Invoice`](02-fatura-vergi.md#tabsales-invoice) | name ile eşleşir |
| `employee` | [`tabEmployee`](17-sirket-personel.md#tabemployee) | name ile eşleşir |
| `department` | [`tabDepartment`](17-sirket-personel.md#tabdepartment) | name ile eşleşir |
| `user` | [`tabUser`](19-sistem.md#tabuser) | name ile eşleşir |
| `amended_from` | [`tabTimesheet`](#tabtimesheet) | name ile eşleşir |
| `parent_project` | [`tabProject`](#tabproject) | name ile eşleşir |
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | name ile eşleşir |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `name` | [`tabTimesheet Detail`](#tabtimesheet-detail) | parent ile eşleşir, parentfield = 'time_logs' |

## tabTimesheet Detail

Zaman çizelgesinin satırları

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
| `activity_type` | varchar | 140 | Aktivite türü |
| `from_time` | datetime | 6 | Başlangıç saati |
| `expected_hours` | decimal | 21,9 | Beklenen saat |
| `hours` | decimal | 21,9 | Saat |
| `to_time` | datetime | 6 | Bitiş saati |
| `completed` | tinyint |  | Tamamlandı |
| `project` | varchar | 140 | Proje |
| `task` | varchar | 140 | Görev |
| `billing_hours` | decimal | 21,9 | Faturalanan saat |
| `billing_rate` | decimal | 21,9 | Fatura birim ücreti |
| `billing_amount` | decimal | 21,9 | Fatura tutarı |
| `costing_rate` | decimal | 21,9 | Maliyet birim ücreti |
| `costing_amount` | decimal | 21,9 | Maliyet tutarı |
| `sales_invoice` | varchar | 140 | Satış faturası |
| `is_billable` | tinyint |  | Faturalanabilir mi? |
| `project_name` | varchar | 140 | Proje adı |
| `description` | text |  | Açıklama |
| `base_billing_rate` | decimal | 21,9 | Fatura birim ücreti |
| `base_billing_amount` | decimal | 21,9 | Fatura tutarı |
| `base_costing_rate` | decimal | 21,9 | Maliyet birim ücreti |
| `base_costing_amount` | decimal | 21,9 | Maliyet tutarı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabTimesheet`](#tabtimesheet) | name ile eşleşir, parenttype = 'Timesheet' |
| `activity_type` | [`tabActivity Type`](#tabactivity-type) | name ile eşleşir |
| `project` | [`tabProject`](#tabproject) | name ile eşleşir |
| `task` | [`tabTask`](#tabtask) | name ile eşleşir |
| `sales_invoice` | [`tabSales Invoice`](02-fatura-vergi.md#tabsales-invoice) | name ile eşleşir |

## tabActivity Type

Aktivite türleri

> `name` değeri `activity_type` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `activity_type` | varchar | 140 | Aktivite türü |
| `costing_rate` | decimal | 21,9 | Varsayılan maliyet birim ücreti |
| `billing_rate` | decimal | 21,9 | Varsayılan fatura birim ücreti |
| `disabled` | tinyint |  | Devre dışı |

## tabActivity Cost

Çalışan bazında aktivite maliyeti

> `name` numara serisinden gelir, örnek seri: `PROJ-ACC-.#####`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `activity_type` | varchar | 140 | Aktivite türü |
| `employee` | varchar | 140 | Çalışan |
| `employee_name` | varchar | 140 | Çalışan adı |
| `department` | varchar | 140 | Departman |
| `billing_rate` | decimal | 21,9 | Fatura birim ücreti |
| `costing_rate` | decimal | 21,9 | Maliyet birim ücreti |
| `title` | varchar | 140 | Başlık |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `activity_type` | [`tabActivity Type`](#tabactivity-type) | name ile eşleşir |
| `employee` | [`tabEmployee`](17-sirket-personel.md#tabemployee) | name ile eşleşir |
| `department` | [`tabDepartment`](17-sirket-personel.md#tabdepartment) | name ile eşleşir |
