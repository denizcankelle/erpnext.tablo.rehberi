# Şirket ve Çalışanlar Modülü

[← Ana sayfa](../README.md) · 19 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`tabCompany`](#tabcompany) | Şirketler ve varsayılan hesapları | 97 |
| [`tabBranch`](#tabbranch) | Şubeler | 2 |
| [`tabDepartment`](#tabdepartment) | Departmanlar | 9 |
| [`tabDesignation`](#tabdesignation) | Unvanlar | 3 |
| [`tabEmployee`](#tabemployee) | Çalışanlar | 68 |
| [`tabEmployee Education`](#tabemployee-education) | Çalışanın eğitim bilgileri | 11 |
| [`tabEmployee External Work History`](#tabemployee-external-work-history) | Çalışanın önceki iş deneyimi | 11 |
| [`tabEmployee Internal Work History`](#tabemployee-internal-work-history) | Çalışanın şirket içi görev geçmişi | 10 |
| [`tabEmployee Group`](#tabemployee-group) | Çalışan grupları | 2 |
| [`tabEmployee Group Table`](#tabemployee-group-table) | Çalışan grubunun üyeleri | 8 |
| [`tabHoliday List`](#tabholiday-list) | Tatil listeleri | 10 |
| [`tabHoliday`](#tabholiday) | Tatil listesindeki günler | 9 |
| [`tabEmail Digest`](#tabemail-digest) | Özet e-postası ayarları | 30 |
| [`tabEmail Digest Recipient`](#tabemail-digest-recipient) | Özet e-postasını alanlar | 6 |
| [`tabWebsite Item Group`](#tabwebsite-item-group) | Web sitesinde gösterilen stok grupları | 6 |
| [`tabTransaction Deletion Record`](#tabtransaction-deletion-record) | Şirket hareketlerinin toplu silinmesi | 13 |
| [`tabTransaction Deletion Record Details`](#tabtransaction-deletion-record-details) | Silinen belge türleri ve adetleri | 9 |
| [`tabTransaction Deletion Record Item`](#tabtransaction-deletion-record-item) | Silinmeyecek belge türleri | 6 |
| [`tabTransaction Deletion Record To Delete`](#tabtransaction-deletion-record-to-delete) | Silinecek belge türleri | 10 |

## tabCompany

Şirketler ve varsayılan hesapları

> `name` değeri `company_name` alanından gelir.

> Sürüm 15 içinde olmayan alanlar: `default_purchase_price_variance_account`, `default_manufacturing_variance_account`, `default_warehouse`, `sample_retention_warehouse`, `expenses_added_to_stock_account`, `expenses_added_to_stock_contra_account`, `reporting_currency`, `purchase_expense_account`, `purchase_expense_contra_account`, `service_expense_account`, `enable_item_wise_inventory_account`, `valuation_method`, `default_wip_warehouse`, `default_fg_warehouse`, `default_scrap_warehouse`, `accounts_frozen_till_date`, `role_allowed_for_frozen_entries`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `company_name` | varchar | 140 | Şirket |
| `abbr` | varchar | 140 | Kısaltma |
| `is_group` | tinyint |  | Üst (grup) kayıt mı? |
| `default_finance_book` | varchar | 140 | Varsayılan mali defter |
| `domain` | varchar | 140 | Alan (domain) |
| `parent_company` | varchar | 140 | Üst şirket |
| `company_logo` | text |  | Şirket logosu |
| `company_description` | longtext |  | Şirket açıklaması |
| `sales_monthly_history` | text |  | Aylık satış geçmişi |
| `transactions_annual_history` | longtext |  | Yıllık işlem geçmişi |
| `monthly_sales_target` | decimal | 21,9 | Aylık satış hedefi |
| `total_monthly_sales` | decimal | 21,9 | Aylık toplam satış |
| `default_currency` | varchar | 140 | Varsayılan para birimi |
| `default_letter_head` | varchar | 140 | Varsayılan antet |
| `default_holiday_list` | varchar | 140 | Varsayılan tatil listesi |
| `default_warehouse_for_sales_return` | varchar | 140 | Satış iadeleri için varsayılan depo |
| `country` | varchar | 140 | Ülke |
| `create_chart_of_accounts_based_on` | varchar | 140 | Hesap planı oluşturmada esas alınan (`Standard Template` Standart şablon, `Existing Company` Var olan şirket) |
| `chart_of_accounts` | varchar | 140 | Hesap planı şablonu |
| `existing_company` | varchar | 140 | Var olan şirket |
| `tax_id` | varchar | 140 | Vergi numarası |
| `date_of_establishment` | date |  | Kuruluş tarihi |
| `default_bank_account` | varchar | 140 | Varsayılan banka hesabı |
| `default_cash_account` | varchar | 140 | Varsayılan kasa hesabı |
| `default_receivable_account` | varchar | 140 | Varsayılan alıcılar hesabı |
| `round_off_account` | varchar | 140 | Yuvarlama hesabı |
| `round_off_cost_center` | varchar | 140 | Yuvarlama masraf merkezi |
| `write_off_account` | varchar | 140 | Silme (zarar yazma) hesabı |
| `exchange_gain_loss_account` | varchar | 140 | Kur farkı hesabı |
| `unrealized_exchange_gain_loss_account` | varchar | 140 | Gerçekleşmemiş kur farkı hesabı |
| `allow_account_creation_against_child_company` | tinyint |  | Alt şirkette hesap açılmasına izin ver |
| `default_payable_account` | varchar | 140 | Varsayılan satıcılar hesabı |
| `default_expense_account` | varchar | 140 | Varsayılan satılan mal maliyeti hesabı |
| `default_income_account` | varchar | 140 | Varsayılan gelir hesabı |
| `default_deferred_revenue_account` | varchar | 140 | Varsayılan ertelenmiş gelir hesabı |
| `default_deferred_expense_account` | varchar | 140 | Varsayılan ertelenmiş gider hesabı |
| `cost_center` | varchar | 140 | Varsayılan masraf merkezi |
| `credit_limit` | decimal | 21,9 | Kredi limiti |
| `payment_terms` | varchar | 140 | Varsayılan ödeme koşulu şablonu |
| `enable_perpetual_inventory` | tinyint |  | Sürekli envanteri aç |
| `default_inventory_account` | varchar | 140 | Varsayılan stok hesabı |
| `stock_adjustment_account` | varchar | 140 | Stok düzeltme hesabı |
| `default_purchase_price_variance_account` | varchar | 140 | Varsayılan alış fiyat farkı hesabı |
| `default_manufacturing_variance_account` | varchar | 140 | Varsayılan üretim farkı hesabı |
| `stock_received_but_not_billed` | varchar | 140 | Teslim alınan, faturası gelmeyen stok hesabı |
| `accumulated_depreciation_account` | varchar | 140 | Birikmiş amortisman hesabı |
| `depreciation_expense_account` | varchar | 140 | Amortisman gideri hesabı |
| `series_for_depreciation_entry` | varchar | 140 | Varlık amortisman fişinin serisi |
| `disposal_account` | varchar | 140 | Varlık satışından kâr veya zarar hesabı |
| `depreciation_cost_center` | varchar | 140 | Varlık amortismanının masraf merkezi |
| `capital_work_in_progress_account` | varchar | 140 | Yapılmakta olan yatırımlar hesabı |
| `asset_received_but_not_billed` | varchar | 140 | Teslim alınan, faturası gelmeyen varlık hesabı |
| `exception_budget_approver_role` | varchar | 140 | Bütçe aşımını onaylayan rol |
| `date_of_incorporation` | date |  | Şirketleşme tarihi |
| `date_of_commencement` | date |  | Faaliyete başlama tarihi |
| `phone_no` | varchar | 140 | Telefon numarası |
| `fax` | varchar | 140 | Faks |
| `email` | varchar | 140 | E-posta |
| `website` | varchar | 140 | Web sitesi |
| `registration_details` | longtext |  | Kayıt ayrıntıları |
| `lft` | int |  | Ağaçtaki sol sıra değeri |
| `rgt` | int |  | Ağaçtaki sağ sıra değeri |
| `old_parent` | varchar | 140 | Önceki üst kayıt (sistem) |
| `default_selling_terms` | varchar | 140 | Varsayılan satış koşulları |
| `default_buying_terms` | varchar | 140 | Varsayılan alış koşulları |
| `default_in_transit_warehouse` | varchar | 140 | Varsayılan yoldaki mal deposu |
| `default_warehouse` | varchar | 140 | Varsayılan depo |
| `sample_retention_warehouse` | varchar | 140 | Numune saklama deposu |
| `unrealized_profit_loss_account` | varchar | 140 | Gerçekleşmemiş kâr veya zarar hesabı |
| `default_discount_account` | varchar | 140 | Varsayılan ödeme indirimi hesabı |
| `enable_provisional_accounting_for_non_stock_items` | tinyint |  | Stok dışı kalemlerde karşılık kaydını aç |
| `default_provisional_account` | varchar | 140 | Varsayılan karşılık hesabı |
| `default_advance_received_account` | varchar | 140 | Alınan avanslar için varsayılan hesap |
| `default_advance_paid_account` | varchar | 140 | Verilen avanslar için varsayılan hesap |
| `book_advance_payments_in_separate_party_account` | tinyint |  | Avansları ayrı cari hesapta izle |
| `auto_exchange_rate_revaluation` | tinyint |  | Kur değerlemesini otomatik oluştur |
| `auto_err_frequency` | varchar | 140 | Sıklık (`Daily` Günlük, `Weekly` Haftalık, `Monthly` Aylık) |
| `submit_err_jv` | tinyint |  | Kur değerleme fişlerini onayla |
| `expenses_added_to_stock_account` | varchar | 140 | Stoka eklenen giderler hesabı |
| `expenses_added_to_stock_contra_account` | varchar | 140 | Stoka eklenen giderlerin karşı hesabı |
| `reconcile_on_advance_payment_date` | tinyint |  | Avans tarihinde mutabakat yap |
| `default_operating_cost_account` | varchar | 140 | Varsayılan operasyon maliyeti hesabı |
| `round_off_for_opening` | varchar | 140 | Açılış yuvarlama hesabı |
| `reconciliation_takes_effect_on` | varchar | 140 | Mutabakatın esas alındığı tarih (`Advance Payment Date` Avans ödeme tarihi, `Oldest Of Invoice Or Advance` Fatura ve avansın eskisi, `Reconciliation Date` Mutabakat tarihi) |
| `reporting_currency` | varchar | 140 | Raporlama para birimi |
| `purchase_expense_account` | varchar | 140 | Alış gideri hesabı |
| `purchase_expense_contra_account` | varchar | 140 | Alış gideri karşı hesabı |
| `service_expense_account` | varchar | 140 | Hizmet gideri hesabı |
| `enable_item_wise_inventory_account` | tinyint |  | Stok bazında stok hesabını aç |
| `valuation_method` | varchar | 140 | Varsayılan stok değerleme yöntemi (`FIFO` İlk giren ilk çıkar, `Moving Average` Hareketli ortalama, `LIFO` Son giren ilk çıkar) |
| `default_wip_warehouse` | varchar | 140 | Varsayılan yarı mamul deposu |
| `default_fg_warehouse` | varchar | 140 | Varsayılan mamul deposu |
| `default_scrap_warehouse` | varchar | 140 | Varsayılan hurda deposu |
| `default_sales_contact` | varchar | 140 | Varsayılan satış ilgilisi |
| `accounts_frozen_till_date` | date |  | Hesapların dondurulduğu son tarih |
| `role_allowed_for_frozen_entries` | varchar | 140 | Dondurulmuş kayıtları değiştirebilen roller |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `default_finance_book` | [`tabFinance Book`](01-genel-muhasebe.md#tabfinance-book) | name ile eşleşir |
| `parent_company` | [`tabCompany`](#tabcompany) | name ile eşleşir |
| `default_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `default_letter_head` | [`tabLetter Head`](18-adres-iletisim.md#tabletter-head) | name ile eşleşir |
| `default_holiday_list` | [`tabHoliday List`](#tabholiday-list) | name ile eşleşir |
| `default_warehouse_for_sales_return` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `country` | [`tabCountry`](18-adres-iletisim.md#tabcountry) | name ile eşleşir |
| `existing_company` | [`tabCompany`](#tabcompany) | name ile eşleşir |
| `default_bank_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `default_cash_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `default_receivable_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `round_off_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `round_off_cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `write_off_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `exchange_gain_loss_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `unrealized_exchange_gain_loss_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `default_payable_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `default_expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `default_income_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `default_deferred_revenue_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `default_deferred_expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `payment_terms` | [`tabPayment Terms Template`](03-odeme-banka.md#tabpayment-terms-template) | name ile eşleşir |
| `default_inventory_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `stock_adjustment_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `default_purchase_price_variance_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `default_manufacturing_variance_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `stock_received_but_not_billed` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `accumulated_depreciation_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `depreciation_expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `disposal_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `depreciation_cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `capital_work_in_progress_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `asset_received_but_not_billed` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `exception_budget_approver_role` | [`tabRole`](19-sistem.md#tabrole) | name ile eşleşir |
| `default_selling_terms` | [`tabTerms and Conditions`](06-satis.md#tabterms-and-conditions) | name ile eşleşir |
| `default_buying_terms` | [`tabTerms and Conditions`](06-satis.md#tabterms-and-conditions) | name ile eşleşir |
| `default_in_transit_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `default_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `sample_retention_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `unrealized_profit_loss_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `default_discount_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `default_provisional_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `default_advance_received_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `default_advance_paid_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `expenses_added_to_stock_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `expenses_added_to_stock_contra_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `default_operating_cost_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `round_off_for_opening` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `reporting_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `purchase_expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `purchase_expense_contra_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `service_expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `default_wip_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `default_fg_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `default_scrap_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `default_sales_contact` | [`tabContact`](18-adres-iletisim.md#tabcontact) | name ile eşleşir |
| `role_allowed_for_frozen_entries` | [`tabRole`](19-sistem.md#tabrole) | name ile eşleşir |

## tabBranch

Şubeler

> `name` değeri `branch` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `branch` | varchar | 140 | Şube |

## tabDepartment

Departmanlar

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `department_name` | varchar | 140 | Departman |
| `parent_department` | varchar | 140 | Üst departman |
| `company` | varchar | 140 | Şirket |
| `is_group` | tinyint |  | Üst (grup) kayıt mı? |
| `disabled` | tinyint |  | Devre dışı |
| `lft` | int |  | Ağaçtaki sol sıra değeri |
| `rgt` | int |  | Ağaçtaki sağ sıra değeri |
| `old_parent` | varchar | 140 | Önceki üst kayıt |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent_department` | [`tabDepartment`](#tabdepartment) | name ile eşleşir |
| `company` | [`tabCompany`](#tabcompany) | name ile eşleşir |

## tabDesignation

Unvanlar

> `name` değeri `designation_name` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `designation_name` | varchar | 140 | Unvan |
| `description` | text |  | Açıklama |

## tabEmployee

Çalışanlar

> `name` numara serisinden gelir, örnek seri: `HR-EMP-`

> Sürüm 15 içinde olmayan alanlar: `create_user_automatically`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `employee` | varchar | 140 | Çalışan |
| `naming_series` | varchar | 140 | Belge serisi |
| `salutation` | varchar | 140 | Hitap |
| `first_name` | varchar | 140 | Ad |
| `middle_name` | varchar | 140 | İkinci ad |
| `last_name` | varchar | 140 | Soyadı |
| `employee_name` | varchar | 140 | Adı soyadı |
| `image` | text |  | Resim |
| `company` | varchar | 140 | Şirket |
| `status` | varchar | 140 | Durum (`Active` Etkin, `Inactive` Pasif, `Suspended` Askıya alındı, `Left` Ayrıldı) |
| `employee_number` | varchar | 140 | Sicil numarası |
| `gender` | varchar | 140 | Cinsiyet |
| `date_of_birth` | date |  | Doğum tarihi |
| `date_of_joining` | date |  | İşe giriş tarihi |
| `emergency_phone_number` | varchar | 140 | Acil durum telefonu |
| `person_to_be_contacted` | varchar | 140 | Acil durumda aranacak kişi |
| `relation` | varchar | 140 | Yakınlık |
| `user_id` | varchar | 140 | Kullanıcı kimliği |
| `create_user_permission` | tinyint |  | Kullanıcı izni oluştur |
| `create_user_automatically` | tinyint |  | Kullanıcıyı otomatik oluştur |
| `scheduled_confirmation_date` | date |  | Teklif tarihi |
| `final_confirmation_date` | date |  | Onay tarihi |
| `contract_end_date` | date |  | Sözleşme bitiş tarihi |
| `notice_number_of_days` | int |  | İhbar süresi (gün) |
| `date_of_retirement` | date |  | Emeklilik tarihi |
| `department` | varchar | 140 | Departman |
| `designation` | varchar | 140 | Unvan |
| `reports_to` | varchar | 140 | Bağlı olduğu yönetici |
| `branch` | varchar | 140 | Şube |
| `holiday_list` | varchar | 140 | Tatil listesi |
| `salary_mode` | varchar | 140 | Maaş ödeme şekli (`Bank` Banka, `Cash` Nakit, `Cheque` Çek) |
| `bank_name` | varchar | 140 | Banka adı |
| `bank_ac_no` | varchar | 140 | Banka hesap numarası |
| `cell_number` | varchar | 140 | Cep telefonu numarası |
| `prefered_contact_email` | varchar | 140 | Tercih edilen iletişim e-postası (`Company Email` Şirket e-postası, `Personal Email` Kişisel e-posta, `User ID` Kullanıcı kimliği) |
| `prefered_email` | varchar | 140 | Tercih edilen e-posta |
| `company_email` | varchar | 140 | Şirket e-postası |
| `personal_email` | varchar | 140 | Kişisel e-posta |
| `unsubscribed` | tinyint |  | Abonelikten çıktı |
| `permanent_accommodation_type` | varchar | 140 | Daimî adresin türü (`Rented` Kiralık, `Owned` Kendi mülkü) |
| `permanent_address` | text |  | Daimî adres |
| `current_accommodation_type` | varchar | 140 | Güncel adresin türü (`Rented` Kiralık, `Owned` Kendi mülkü) |
| `current_address` | text |  | Güncel adres |
| `bio` | longtext |  | Özgeçmiş veya ön yazı |
| `passport_number` | varchar | 140 | Pasaport numarası |
| `date_of_issue` | date |  | Düzenlenme tarihi |
| `valid_upto` | date |  | Geçerli olduğu son tarih |
| `place_of_issue` | varchar | 140 | Veriliş yeri |
| `marital_status` | varchar | 140 | Medeni hâl (`Single` Bekâr, `Married` Evli, `Divorced` Boşanmış, `Widowed` Dul) |
| `blood_group` | varchar | 140 | Kan grubu |
| `family_background` | text |  | Aile bilgileri |
| `health_details` | text |  | Sağlık bilgileri |
| `resignation_letter_date` | date |  | İstifa mektubunun tarihi |
| `relieving_date` | date |  | İşten ayrılış tarihi |
| `reason_for_leaving` | text |  | Ayrılma nedeni |
| `leave_encashed` | varchar | 140 | İzin ücreti ödendi mi? (`Yes` Evet, `No` Hayır) |
| `encashment_date` | date |  | İzin paraya çevirme tarihi |
| `held_on` | date |  | Çıkış görüşmesi tarihi |
| `new_workplace` | varchar | 140 | Yeni iş yeri |
| `feedback` | text |  | Geri bildirim |
| `lft` | int |  | Ağaçtaki sol sıra değeri |
| `rgt` | int |  | Ağaçtaki sağ sıra değeri |
| `old_parent` | varchar | 140 | Önceki üst kayıt |
| `attendance_device_id` | varchar | 140 | Devam takip cihazı kimliği (biyometrik/RF) |
| `salary_currency` | varchar | 140 | Maaşın para birimi |
| `ctc` | decimal | 21,9 | Şirkete toplam maliyeti (CTC) |
| `iban` | varchar | 140 | IBAN |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `salutation` | [`tabSalutation`](18-adres-iletisim.md#tabsalutation) | name ile eşleşir |
| `company` | [`tabCompany`](#tabcompany) | name ile eşleşir |
| `gender` | [`tabGender`](18-adres-iletisim.md#tabgender) | name ile eşleşir |
| `user_id` | [`tabUser`](19-sistem.md#tabuser) | name ile eşleşir |
| `department` | [`tabDepartment`](#tabdepartment) | name ile eşleşir |
| `designation` | [`tabDesignation`](#tabdesignation) | name ile eşleşir |
| `reports_to` | [`tabEmployee`](#tabemployee) | name ile eşleşir |
| `branch` | [`tabBranch`](#tabbranch) | name ile eşleşir |
| `holiday_list` | [`tabHoliday List`](#tabholiday-list) | name ile eşleşir |
| `salary_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `name` | [`tabEmployee Education`](#tabemployee-education) | parent ile eşleşir, parentfield = 'education' |
| `name` | [`tabEmployee External Work History`](#tabemployee-external-work-history) | parent ile eşleşir, parentfield = 'external_work_history' |
| `name` | [`tabEmployee Internal Work History`](#tabemployee-internal-work-history) | parent ile eşleşir, parentfield = 'internal_work_history' |

## tabEmployee Education

Çalışanın eğitim bilgileri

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
| `school_univ` | text |  | Okul veya üniversite |
| `qualification` | varchar | 140 | Öğrenim düzeyi |
| `level` | varchar | 140 | Düzey (`Graduate` Lisans, `Post Graduate` Lisansüstü, `Under Graduate` Önlisans veya altı) |
| `year_of_passing` | int |  | Mezuniyet yılı |
| `class_per` | varchar | 140 | Derece veya yüzde |
| `maj_opt_subj` | text |  | Ana ve seçmeli dersler |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabEmployee`](#tabemployee) | name ile eşleşir, parenttype = 'Employee' |

## tabEmployee External Work History

Çalışanın önceki iş deneyimi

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
| `company_name` | varchar | 140 | Şirket |
| `designation` | varchar | 140 | Unvan |
| `salary` | decimal | 21,9 | Maaş |
| `address` | text |  | Adres |
| `contact` | varchar | 140 | İlgili kişi |
| `total_experience` | varchar | 140 | Toplam deneyim |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabEmployee`](#tabemployee) | name ile eşleşir, parenttype = 'Employee' |

## tabEmployee Internal Work History

Çalışanın şirket içi görev geçmişi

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
| `branch` | varchar | 140 | Şube |
| `department` | varchar | 140 | Departman |
| `designation` | varchar | 140 | Unvan |
| `from_date` | date |  | Başlangıç tarihi |
| `to_date` | date |  | Bitiş tarihi bilgisi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabEmployee`](#tabemployee) | name ile eşleşir, parenttype = 'Employee' |
| `branch` | [`tabBranch`](#tabbranch) | name ile eşleşir |
| `department` | [`tabDepartment`](#tabdepartment) | name ile eşleşir |
| `designation` | [`tabDesignation`](#tabdesignation) | name ile eşleşir |

## tabEmployee Group

Çalışan grupları

> `name` değeri `employee_group_name` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `employee_group_name` | varchar | 140 | Adı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `name` | [`tabEmployee Group Table`](#tabemployee-group-table) | parent ile eşleşir, parentfield = 'employee_list' |

## tabEmployee Group Table

Çalışan grubunun üyeleri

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
| `employee` | varchar | 140 | Çalışan |
| `employee_name` | varchar | 140 | Çalışan adı |
| `user_id` | varchar | 140 | ERPNext kullanıcısı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabEmployee Group`](#tabemployee-group) | name ile eşleşir, parenttype = 'Employee Group' |
| `employee` | [`tabEmployee`](#tabemployee) | name ile eşleşir |

## tabHoliday List

Tatil listeleri

> `name` değeri `holiday_list_name` alanından gelir.

> Sürüm 15 içinde olmayan alanlar: `is_half_day`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `holiday_list_name` | varchar | 140 | Tatil listesi adı |
| `from_date` | date |  | Başlangıç tarihi |
| `to_date` | date |  | Bitiş tarihi bilgisi |
| `total_holidays` | decimal | 21,9 | Toplam tatil günü |
| `weekly_off` | varchar | 140 | Hafta tatili (`Sunday` Pazar, `Monday` Pazartesi, `Tuesday` Salı, `Wednesday` Çarşamba, `Thursday` Perşembe, `Friday` Cuma, `Saturday` Cumartesi) |
| `color` | varchar | 140 | Renk |
| `country` | varchar | 140 | Ülke |
| `subdivision` | varchar | 140 | Alt bölüm |
| `is_half_day` | tinyint |  | Yarım gün mü? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `name` | [`tabHoliday`](#tabholiday) | parent ile eşleşir, parentfield = 'holidays' |

## tabHoliday

Tatil listesindeki günler

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

> Sürüm 15 içinde olmayan alanlar: `is_half_day`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `parent` | varchar | 140 | Bağlı olduğu kaydın adı |
| `parenttype` | varchar | 140 | Bağlı olduğu belge türü |
| `parentfield` | varchar | 140 | Üst belgedeki satır alanının adı |
| `idx` | int |  | Satır sırası |
| `holiday_date` | date |  | Tarih |
| `description` | longtext |  | Açıklama |
| `weekly_off` | tinyint |  | Hafta tatili |
| `is_half_day` | tinyint |  | Yarım gün mü? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabHoliday List`](#tabholiday-list) | name ile eşleşir, parenttype = 'Holiday List' |

## tabEmail Digest

Özet e-postası ayarları

> `name` değerini kullanıcı yazar.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `enabled` | tinyint |  | Etkin |
| `company` | varchar | 140 | İlgili şirket |
| `frequency` | varchar | 140 | Gönderim sıklığı (`Daily` Günlük, `Weekly` Haftalık, `Monthly` Aylık) |
| `next_send` | varchar | 140 | Sonraki e-postanın gönderileceği tarih |
| `income` | tinyint |  | Yeni gelirler |
| `expenses_booked` | tinyint |  | Yeni giderler |
| `income_year_to_date` | tinyint |  | Yıllık gelir |
| `expense_year_to_date` | tinyint |  | Yıllık gider |
| `bank_balance` | tinyint |  | Banka bakiyesi |
| `credit_balance` | tinyint |  | Banka alacak bakiyesi |
| `invoiced_amount` | tinyint |  | Alacaklar |
| `payables` | tinyint |  | Borçlar |
| `sales_orders_to_bill` | tinyint |  | Faturalanacak satış siparişleri |
| `purchase_orders_to_bill` | tinyint |  | Faturalanacak satınalma siparişleri |
| `sales_order` | tinyint |  | Yeni satış siparişleri |
| `purchase_order` | tinyint |  | Yeni satınalma siparişleri |
| `sales_orders_to_deliver` | tinyint |  | Teslim edilecek satış siparişleri |
| `purchase_orders_to_receive` | tinyint |  | Teslim alınacak satınalma siparişleri |
| `sales_invoice` | tinyint |  | Yeni satış faturaları |
| `purchase_invoice` | tinyint |  | Yeni alış faturaları |
| `new_quotations` | tinyint |  | Yeni teklifler |
| `pending_quotations` | tinyint |  | Açık teklifler |
| `issue` | tinyint |  | Açık destek kayıtları |
| `project` | tinyint |  | Açık projeler |
| `purchase_orders_items_overdue` | tinyint |  | Geciken satınalma siparişi satırları |
| `calendar_events` | tinyint |  | Yaklaşan takvim etkinlikleri |
| `todo_list` | tinyint |  | Açık yapılacaklar |
| `notifications` | tinyint |  | Açık bildirimler |
| `add_quote` | tinyint |  | Özlü söz ekle |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `company` | [`tabCompany`](#tabcompany) | name ile eşleşir |
| `name` | [`tabEmail Digest Recipient`](#tabemail-digest-recipient) | parent ile eşleşir, parentfield = 'recipients' |

## tabEmail Digest Recipient

Özet e-postasını alanlar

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

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabEmail Digest`](#tabemail-digest) | name ile eşleşir, parenttype = 'Email Digest' |
| `recipient` | [`tabUser`](19-sistem.md#tabuser) | name ile eşleşir |

## tabWebsite Item Group

Web sitesinde gösterilen stok grupları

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
| `item_group` | varchar | 140 | Stok grubu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | name ile eşleşir |

## tabTransaction Deletion Record

Şirket hareketlerinin toplu silinmesi

> `name` numara serisinden gelir, örnek seri: `TDL.####`

> Sürüm 15 içinde olmayan alanlar: `delete_bin_data_status`, `delete_leads_and_addresses_status`, `reset_company_default_values_status`, `clear_notifications_status`, `initialize_doctypes_table_status`, `delete_transactions_status`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `company` | varchar | 140 | Şirket |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `status` | varchar | 140 | Durum (`Queued` Kuyrukta, `Running` Çalışıyor, `Failed` Başarısız, `Completed` Tamamlandı, `Cancelled` İptal edildi) |
| `delete_bin_data_status` | varchar | 140 | Stok miktarları yeniden kuruldu (`Pending` Bekliyor, `Completed` Tamamlandı, `Skipped` Atlandı) |
| `delete_leads_and_addresses_status` | varchar | 140 | Adaylar, adresler ve ilgili kişiler silindi (`Pending` Bekliyor, `Completed` Tamamlandı, `Skipped` Atlandı) |
| `reset_company_default_values_status` | varchar | 140 | Şirket varsayılanları sıfırlandı (`Pending` Bekliyor, `Completed` Tamamlandı, `Skipped` Atlandı) |
| `clear_notifications_status` | varchar | 140 | Bildirimler temizlendi (`Pending` Bekliyor, `Completed` Tamamlandı, `Skipped` Atlandı) |
| `initialize_doctypes_table_status` | varchar | 140 | Özet tablosu hazırlandı (`Pending` Bekliyor, `Completed` Tamamlandı, `Skipped` Atlandı) |
| `delete_transactions_status` | varchar | 140 | Hareketler silindi (`Pending` Bekliyor, `Completed` Tamamlandı, `Skipped` Atlandı) |
| `error_log` | longtext |  | Hata kaydı |
| `process_in_single_transaction` | tinyint |  | Tek işlemde çalıştır |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `company` | [`tabCompany`](#tabcompany) | name ile eşleşir |
| `amended_from` | [`tabTransaction Deletion Record`](#tabtransaction-deletion-record) | name ile eşleşir |
| `name` | [`tabTransaction Deletion Record Details`](#tabtransaction-deletion-record-details) | parent ile eşleşir, parentfield = 'doctypes' |
| `name` | [`tabTransaction Deletion Record To Delete`](#tabtransaction-deletion-record-to-delete) | parent ile eşleşir, parentfield = 'doctypes_to_delete' |
| `name` | [`tabTransaction Deletion Record Item`](#tabtransaction-deletion-record-item) | parent ile eşleşir, parentfield = 'doctypes_to_be_ignored' |

## tabTransaction Deletion Record Details

Silinen belge türleri ve adetleri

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
| `doctype_name` | varchar | 140 | Belge türü (DocType) |
| `docfield_name` | varchar | 140 | Belge alanı |
| `no_of_docs` | int |  | Belge adedi |
| `done` | tinyint |  | Bitti |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabTransaction Deletion Record`](#tabtransaction-deletion-record) | name ile eşleşir, parenttype = 'Transaction Deletion Record' |
| `doctype_name` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |

## tabTransaction Deletion Record Item

Silinmeyecek belge türleri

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
| `doctype_name` | varchar | 140 | Belge türü (DocType) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabTransaction Deletion Record`](#tabtransaction-deletion-record) | name ile eşleşir, parenttype = 'Transaction Deletion Record' |
| `doctype_name` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |

## tabTransaction Deletion Record To Delete

Silinecek belge türleri

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

> Sürüm 15 içinde yok, 16 ile geldi.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `parent` | varchar | 140 | Bağlı olduğu kaydın adı |
| `parenttype` | varchar | 140 | Bağlı olduğu belge türü |
| `parentfield` | varchar | 140 | Üst belgedeki satır alanının adı |
| `idx` | int |  | Satır sırası |
| `doctype_name` | varchar | 140 | Belge türü (DocType) |
| `company_field` | varchar | 140 | Şirket alanı |
| `document_count` | int |  | Belge sayısı |
| `child_doctypes` | text |  | Alt belge türleri |
| `deleted` | tinyint |  | Silindi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabTransaction Deletion Record`](#tabtransaction-deletion-record) | name ile eşleşir, parenttype = 'Transaction Deletion Record' |
| `doctype_name` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |
