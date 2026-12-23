# Perakende Satış (POS) Modülü

[← Ana sayfa](../README.md) · 23 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`tabPOS Profile`](#tabpos-profile) | POS profilleri | 40 |
| [`tabPOS Profile User`](#tabpos-profile-user) | POS profilini kullanabilen kullanıcılar | 7 |
| [`tabPOS Payment Method`](#tabpos-payment-method) | POS profilindeki ödeme şekilleri | 8 |
| [`tabPOS Item Group`](#tabpos-item-group) | POS'ta gösterilen stok grupları | 6 |
| [`tabPOS Customer Group`](#tabpos-customer-group) | POS'ta gösterilen müşteri grupları | 6 |
| [`tabPOS Field`](#tabpos-field) | POS ekranındaki ek fatura alanları | 12 |
| [`tabPOS Search Fields`](#tabpos-search-fields) | POS stok aramasında kullanılan alanlar | 7 |
| [`tabPOS Invoice`](#tabpos-invoice) | POS faturası | 117 |
| [`tabPOS Invoice Item`](#tabpos-invoice-item) | POS faturasının stok satırları | 76 |
| [`tabPOS Invoice Reference`](#tabpos-invoice-reference) | Kapanış veya birleştirmedeki POS faturaları | 11 |
| [`tabSales Invoice Reference`](#tabsales-invoice-reference) | POS kapanışındaki satış faturaları | 11 |
| [`tabPOS Invoice Merge Log`](#tabpos-invoice-merge-log) | POS faturalarının satış faturasında birleştirilmesi | 12 |
| [`tabPOS Opening Entry`](#tabpos-opening-entry) | Kasa (POS) açılışı | 12 |
| [`tabPOS Opening Entry Detail`](#tabpos-opening-entry-detail) | Açılıştaki ödeme şekli tutarları | 7 |
| [`tabPOS Closing Entry`](#tabpos-closing-entry) | Kasa (POS) kapanışı | 17 |
| [`tabPOS Closing Entry Detail`](#tabpos-closing-entry-detail) | Kapanıştaki ödeme şekli tutarları | 10 |
| [`tabPOS Closing Entry Taxes`](#tabpos-closing-entry-taxes) | Kapanıştaki vergi toplamları | 7 |
| [`tabCashier Closing`](#tabcashier-closing) | Kasiyer kapanışı | 13 |
| [`tabCashier Closing Payments`](#tabcashier-closing-payments) | Kasiyer kapanışındaki ödemeler | 7 |
| [`tabLoyalty Program`](#tabloyalty-program) | Sadakat programları | 14 |
| [`tabLoyalty Program Collection`](#tabloyalty-program-collection) | Sadakat programının seviyeleri ve puan katsayıları | 8 |
| [`tabLoyalty Point Entry`](#tabloyalty-point-entry) | Müşterilerin puan hareketleri | 13 |
| [`tabLoyalty Point Entry Redemption`](#tabloyalty-point-entry-redemption) | Kullanılan puanların eşleşmesi | 8 |

## tabPOS Profile

POS profilleri

> `name` değerini kullanıcı yazar.

> Sürüm 15 içinde olmayan alanlar: `update_stock`, `utm_campaign`, `utm_source`, `utm_medium`, `set_grand_total_to_default_mop`, `action_on_new_invoice`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `disabled` | tinyint |  | Devre dışı |
| `customer` | varchar | 140 | Müşteri |
| `company` | varchar | 140 | Şirket |
| `country` | varchar | 140 | Ülke |
| `company_address` | varchar | 140 | Şirket adresi |
| `letter_head` | varchar | 140 | Antet |
| `tc_name` | varchar | 140 | Şartlar ve koşullar |
| `select_print_heading` | varchar | 140 | Baskı başlığı |
| `selling_price_list` | varchar | 140 | Fiyat listesi |
| `currency` | varchar | 140 | Para birimi |
| `write_off_account` | varchar | 140 | Silme (zarar yazma) hesabı |
| `write_off_cost_center` | varchar | 140 | Silme masraf merkezi |
| `account_for_change_amount` | varchar | 140 | Para üstü hesabı |
| `income_account` | varchar | 140 | Gelir hesabı |
| `expense_account` | varchar | 140 | Gider hesabı |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `taxes_and_charges` | varchar | 140 | Vergi ve masraflar |
| `apply_discount_on` | varchar | 140 | İndirimin uygulanacağı tutar (`Grand Total` Genel toplam, `Net Total` Net toplam) |
| `tax_category` | varchar | 140 | Vergi kategorisi |
| `print_format` | varchar | 140 | Baskı biçimi |
| `warehouse` | varchar | 140 | Depo |
| `ignore_pricing_rule` | tinyint |  | Fiyat kuralını uygulama |
| `update_stock` | tinyint |  | Stoku güncelle |
| `hide_unavailable_items` | tinyint |  | Olmayan ürünleri gizle |
| `hide_images` | tinyint |  | Resimleri gizle |
| `auto_add_item_to_cart` | tinyint |  | Süzülen stoku sepete otomatik ekle |
| `allow_rate_change` | tinyint |  | Kullanıcı fiyatı değiştirebilir |
| `allow_discount_change` | tinyint |  | Kullanıcı indirimi değiştirebilir |
| `validate_stock_on_save` | tinyint |  | Kaydederken stoku denetle |
| `write_off_limit` | decimal | 21,9 | Silme sınırı |
| `disable_rounded_total` | tinyint |  | Yuvarlanmış toplamı kapat |
| `utm_campaign` | varchar | 140 | Kampanya |
| `utm_source` | varchar | 140 | Kaynak |
| `utm_medium` | varchar | 140 | İletişim yolu |
| `print_receipt_on_order_complete` | tinyint |  | Sipariş bitince fiş yazdır |
| `project` | varchar | 140 | Proje |
| `set_grand_total_to_default_mop` | tinyint |  | Genel toplamı varsayılan ödeme şekline yaz |
| `action_on_new_invoice` | varchar | 140 | Yeni faturada yapılacak işlem (`Always Ask` Her seferinde sor, `Save Changes and Load New Invoice` Kaydet ve yeni fatura aç, `Discard Changes and Load New Invoice` Vazgeç ve yeni fatura aç) |
| `allow_partial_payment` | tinyint |  | Kısmi ödemeye izin ver |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `company_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `letter_head` | [`tabLetter Head`](18-adres-iletisim.md#tabletter-head) | name ile eşleşir |
| `tc_name` | [`tabTerms and Conditions`](06-satis.md#tabterms-and-conditions) | name ile eşleşir |
| `selling_price_list` | [`tabPrice List`](05-fiyat-iskonto.md#tabprice-list) | name ile eşleşir |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `write_off_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `write_off_cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `account_for_change_amount` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `income_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `taxes_and_charges` | [`tabSales Taxes and Charges Template`](02-fatura-vergi.md#tabsales-taxes-and-charges-template) | name ile eşleşir |
| `tax_category` | [`tabTax Category`](02-fatura-vergi.md#tabtax-category) | name ile eşleşir |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `name` | [`tabPOS Profile User`](#tabpos-profile-user) | parent ile eşleşir, parentfield = 'applicable_for_users' |
| `name` | [`tabPOS Payment Method`](#tabpos-payment-method) | parent ile eşleşir, parentfield = 'payments' |
| `name` | [`tabPOS Item Group`](#tabpos-item-group) | parent ile eşleşir, parentfield = 'item_groups' |
| `name` | [`tabPOS Customer Group`](#tabpos-customer-group) | parent ile eşleşir, parentfield = 'customer_groups' |

## tabPOS Profile User

POS profilini kullanabilen kullanıcılar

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
| `default` | tinyint |  | Varsayılan |
| `user` | varchar | 140 | Kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabPOS Profile`](#tabpos-profile) | name ile eşleşir, parenttype = 'POS Profile' |
| `user` | [`tabUser`](19-sistem.md#tabuser) | name ile eşleşir |

## tabPOS Payment Method

POS profilindeki ödeme şekilleri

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
| `default` | tinyint |  | Varsayılan |
| `mode_of_payment` | varchar | 140 | Ödeme şekli |
| `allow_in_returns` | tinyint |  | İadelerde kullanılabilir |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabPOS Profile`](#tabpos-profile) | name ile eşleşir, parenttype = 'POS Profile' |
| `mode_of_payment` | [`tabMode of Payment`](03-odeme-banka.md#tabmode-of-payment) | name ile eşleşir |

## tabPOS Item Group

POS'ta gösterilen stok grupları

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
| `parent` | [`tabPOS Profile`](#tabpos-profile) | name ile eşleşir, parenttype = 'POS Profile' |
| `item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | name ile eşleşir |

## tabPOS Customer Group

POS'ta gösterilen müşteri grupları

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
| `customer_group` | varchar | 140 | Müşteri grubu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabPOS Profile`](#tabpos-profile) | name ile eşleşir, parenttype = 'POS Profile' |
| `customer_group` | [`tabCustomer Group`](06-satis.md#tabcustomer-group) | name ile eşleşir |

## tabPOS Field

POS ekranındaki ek fatura alanları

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
| `fieldname` | varchar | 140 | Alan adı |
| `fieldtype` | varchar | 140 | Alan türü |
| `label` | varchar | 140 | Etiket |
| `options` | text |  | Seçenekler |
| `reqd` | tinyint |  | Zorunlu |
| `read_only` | tinyint |  | Salt okunur |
| `default_value` | varchar | 140 | Varsayılan değer |

## tabPOS Search Fields

POS stok aramasında kullanılan alanlar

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
| `fieldname` | varchar | 140 | Alan adı |
| `field` | varchar | 140 | Alan |

## tabPOS Invoice

POS faturası

> `name` numara serisinden gelir, örnek seri: `ACC-PSINV-.YYYY.-`

> Sürüm 15 içinde olmayan alanlar: `update_stock`, `utm_medium`, `utm_campaign`, `utm_source`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `naming_series` | varchar | 140 | Belge serisi |
| `customer` | varchar | 140 | Müşteri |
| `customer_name` | varchar | 140 | Müşteri adı |
| `tax_id` | varchar | 140 | Vergi numarası |
| `is_pos` | tinyint |  | Ödemeyi dahil et (POS) |
| `pos_profile` | varchar | 140 | POS profili |
| `is_return` | tinyint |  | İade mi (alacak dekontu)? |
| `company` | varchar | 140 | Şirket |
| `posting_date` | date |  | Tarih |
| `posting_time` | time | 6 | Kayıt saati |
| `set_posting_time` | tinyint |  | Kayıt tarihini ve saatini elle gir |
| `due_date` | date |  | Ödeme vadesi |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `return_against` | varchar | 140 | İade edilen belge |
| `update_billed_amount_in_sales_order` | tinyint |  | Satış siparişindeki faturalanan tutarı güncelle |
| `project` | varchar | 140 | Proje |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `po_no` | varchar | 140 | Müşterinin satınalma siparişi |
| `po_date` | date |  | Müşterinin satınalma siparişi tarihi |
| `customer_address` | varchar | 140 | Müşteri adresi |
| `address_display` | longtext |  | Adres |
| `contact_person` | varchar | 140 | İlgili kişi (görünen ad) |
| `contact_display` | text |  | İlgili kişi |
| `contact_mobile` | varchar | 140 | Cep numarası |
| `contact_email` | varchar | 140 | İlgili kişinin e-postası |
| `territory` | varchar | 140 | Bölge |
| `shipping_address_name` | varchar | 140 | Teslimat adresi adı |
| `shipping_address` | longtext |  | Teslimat adresi bilgisi |
| `company_address` | varchar | 140 | Şirket adresi adı |
| `company_address_display` | longtext |  | Şirket adresi |
| `currency` | varchar | 140 | Para birimi |
| `conversion_rate` | decimal | 21,9 | Döviz kuru |
| `selling_price_list` | varchar | 140 | Fiyat listesi |
| `price_list_currency` | varchar | 140 | Fiyat listesinin para birimi |
| `plc_conversion_rate` | decimal | 21,9 | Fiyat listesi kuru |
| `ignore_pricing_rule` | tinyint |  | Fiyat kuralını uygulama |
| `set_warehouse` | varchar | 140 | Kaynak depo |
| `update_stock` | tinyint |  | Stoku güncelle |
| `scan_barcode` | varchar | 140 | Barkod okutma alanı |
| `total_billing_amount` | decimal | 21,9 | Toplam fatura tutarı |
| `total_qty` | decimal | 21,9 | Toplam miktar |
| `base_total` | decimal | 21,9 | Toplam (şirket para birimi) |
| `base_net_total` | decimal | 21,9 | Net toplam (şirket para birimi) |
| `total` | decimal | 21,9 | Toplam |
| `net_total` | decimal | 21,9 | Net toplam |
| `total_net_weight` | decimal | 21,9 | Toplam net ağırlık |
| `taxes_and_charges` | varchar | 140 | Satış vergi ve masraf şablonu |
| `shipping_rule` | varchar | 140 | Kargo kuralı |
| `tax_category` | varchar | 140 | Vergi kategorisi |
| `other_charges_calculation` | longtext |  | Vergi ve masraf hesabı |
| `base_total_taxes_and_charges` | decimal | 21,9 | Vergi ve masraflar toplamı (şirket para birimi) |
| `total_taxes_and_charges` | decimal | 21,9 | Vergi ve masraflar toplamı |
| `loyalty_points` | int |  | Sadakat puanı |
| `loyalty_amount` | decimal | 21,9 | Sadakat puanı tutarı |
| `redeem_loyalty_points` | tinyint |  | Sadakat puanı kullan |
| `loyalty_program` | varchar | 140 | Sadakat programı |
| `loyalty_redemption_account` | varchar | 140 | Puan kullanım hesabı |
| `loyalty_redemption_cost_center` | varchar | 140 | Puan kullanımının masraf merkezi |
| `apply_discount_on` | varchar | 140 | Ek indirimin uygulanacağı tutar (`Grand Total` Genel toplam, `Net Total` Net toplam) |
| `base_discount_amount` | decimal | 21,9 | Ek indirim tutarı (şirket para birimi) |
| `additional_discount_percentage` | decimal | 21,9 | Ek indirim yüzdesi |
| `discount_amount` | decimal | 21,9 | Ek indirim tutarı |
| `base_grand_total` | decimal | 21,9 | Genel toplam (şirket para birimi) |
| `base_rounding_adjustment` | decimal | 21,9 | Yuvarlama düzeltmesi (şirket para birimi) |
| `base_rounded_total` | decimal | 21,9 | Yuvarlanmış toplam (şirket para birimi) |
| `base_in_words` | varchar | 140 | Yazıyla (şirket para birimi) |
| `grand_total` | decimal | 21,9 | Genel toplam |
| `rounding_adjustment` | decimal | 21,9 | Yuvarlama düzeltmesi |
| `rounded_total` | decimal | 21,9 | Yuvarlanmış toplam |
| `in_words` | varchar | 140 | Yazıyla |
| `total_advance` | decimal | 21,9 | Avans toplamı |
| `outstanding_amount` | decimal | 21,9 | Açık tutar |
| `allocate_advances_automatically` | tinyint |  | Avansları otomatik dağıt (FIFO) |
| `payment_terms_template` | varchar | 140 | Ödeme koşulu şablonu |
| `cash_bank_account` | varchar | 140 | Kasa veya banka hesabı |
| `base_paid_amount` | decimal | 21,9 | Ödenen tutar (şirket para birimi) |
| `paid_amount` | decimal | 21,9 | Ödenen tutar |
| `base_change_amount` | decimal | 21,9 | Para üstü (şirket para birimi) |
| `change_amount` | decimal | 21,9 | Para üstü |
| `account_for_change_amount` | varchar | 140 | Para üstü hesabı |
| `write_off_amount` | decimal | 21,9 | Silinen tutar |
| `base_write_off_amount` | decimal | 21,9 | Silinen tutar (şirket para birimi) |
| `write_off_outstanding_amount_automatically` | tinyint |  | Silinen açık tutar |
| `write_off_account` | varchar | 140 | Silme (zarar yazma) hesabı |
| `write_off_cost_center` | varchar | 140 | Silme masraf merkezi |
| `tc_name` | varchar | 140 | Koşullar |
| `terms` | longtext |  | Şartlar ve koşulların ayrıntısı |
| `letter_head` | varchar | 140 | Antet |
| `group_same_items` | tinyint |  | Aynı stokları grupla |
| `language` | varchar | 140 | Baskı dili |
| `select_print_heading` | varchar | 140 | Baskı başlığı |
| `inter_company_invoice_reference` | varchar | 140 | Şirketler arası fatura bağlantısı |
| `customer_group` | varchar | 140 | Müşteri grubu |
| `is_discounted` | tinyint |  | İskonto edildi mi? |
| `status` | varchar | 140 | Durum (`Draft` Taslak, `Return` İade, `Credit Note Issued` Alacak dekontu kesildi, `Consolidated` Birleştirildi, `Submitted` Onaylandı, `Paid` Ödendi, `Partly Paid` Kısmen ödendi, `Unpaid` Ödenmedi, `Partly Paid and Discounted` Kısmen ödendi ve iskonto edildi, `Unpaid and Discounted` Ödenmedi ve iskonto edildi, `Overdue and Discounted` Gecikti ve iskonto edildi, `Overdue` Gecikti, `Cancelled` İptal edildi) |
| `debit_to` | varchar | 140 | Borçlandırılan hesap |
| `party_account_currency` | varchar | 140 | Cari hesabın para birimi |
| `is_opening` | varchar | 140 | Açılış fişi mi? (`No` Hayır, `Yes` Evet) |
| `remarks` | text |  | Açıklamalar |
| `sales_partner` | varchar | 140 | Satış ortağı |
| `commission_rate` | decimal | 21,9 | Komisyon yüzdesi |
| `total_commission` | decimal | 21,9 | Toplam komisyon |
| `from_date` | date |  | Başlangıç tarihi |
| `to_date` | date |  | Bitiş tarihi bilgisi |
| `auto_repeat` | varchar | 140 | Otomatik tekrar kaydı |
| `against_income_account` | text |  | Karşı gelir hesabı |
| `consolidated_invoice` | varchar | 140 | Birleştirilmiş satış faturası |
| `coupon_code` | varchar | 140 | Kupon kodu |
| `amount_eligible_for_commission` | decimal | 21,9 | Komisyona esas tutar |
| `update_billed_amount_in_delivery_note` | tinyint |  | İrsaliyedeki faturalanan tutarı güncelle |
| `utm_medium` | varchar | 140 | İletişim yolu |
| `utm_campaign` | varchar | 140 | Kampanya |
| `utm_source` | varchar | 140 | Kaynak |
| `company_contact_person` | varchar | 140 | Şirketteki ilgili kişi |
| `title` | varchar | 140 | Başlık |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | name ile eşleşir |
| `pos_profile` | [`tabPOS Profile`](#tabpos-profile) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `amended_from` | [`tabPOS Invoice`](#tabpos-invoice) | name ile eşleşir |
| `return_against` | [`tabPOS Invoice`](#tabpos-invoice) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `customer_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | name ile eşleşir |
| `territory` | [`tabTerritory`](06-satis.md#tabterritory) | name ile eşleşir |
| `shipping_address_name` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `company_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `selling_price_list` | [`tabPrice List`](05-fiyat-iskonto.md#tabprice-list) | name ile eşleşir |
| `price_list_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `set_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `taxes_and_charges` | [`tabSales Taxes and Charges Template`](02-fatura-vergi.md#tabsales-taxes-and-charges-template) | name ile eşleşir |
| `shipping_rule` | [`tabShipping Rule`](05-fiyat-iskonto.md#tabshipping-rule) | name ile eşleşir |
| `tax_category` | [`tabTax Category`](02-fatura-vergi.md#tabtax-category) | name ile eşleşir |
| `loyalty_program` | [`tabLoyalty Program`](#tabloyalty-program) | name ile eşleşir |
| `loyalty_redemption_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `loyalty_redemption_cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `payment_terms_template` | [`tabPayment Terms Template`](03-odeme-banka.md#tabpayment-terms-template) | name ile eşleşir |
| `cash_bank_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `account_for_change_amount` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `write_off_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `write_off_cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `tc_name` | [`tabTerms and Conditions`](06-satis.md#tabterms-and-conditions) | name ile eşleşir |
| `letter_head` | [`tabLetter Head`](18-adres-iletisim.md#tabletter-head) | name ile eşleşir |
| `inter_company_invoice_reference` | [`tabPurchase Invoice`](02-fatura-vergi.md#tabpurchase-invoice) | name ile eşleşir |
| `customer_group` | [`tabCustomer Group`](06-satis.md#tabcustomer-group) | name ile eşleşir |
| `debit_to` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `party_account_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `sales_partner` | [`tabSales Partner`](06-satis.md#tabsales-partner) | name ile eşleşir |
| `auto_repeat` | [`tabAuto Repeat`](19-sistem.md#tabauto-repeat) | name ile eşleşir |
| `consolidated_invoice` | [`tabSales Invoice`](02-fatura-vergi.md#tabsales-invoice) | name ile eşleşir |
| `coupon_code` | [`tabCoupon Code`](05-fiyat-iskonto.md#tabcoupon-code) | name ile eşleşir |
| `company_contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | name ile eşleşir |
| `name` | [`tabPOS Invoice Item`](#tabpos-invoice-item) | parent ile eşleşir, parentfield = 'items' |
| `name` | [`tabPricing Rule Detail`](05-fiyat-iskonto.md#tabpricing-rule-detail) | parent ile eşleşir, parentfield = 'pricing_rules' |
| `name` | [`tabPacked Item`](10-stok-hareket.md#tabpacked-item) | parent ile eşleşir, parentfield = 'packed_items' |
| `name` | [`tabSales Invoice Timesheet`](02-fatura-vergi.md#tabsales-invoice-timesheet) | parent ile eşleşir, parentfield = 'timesheets' |
| `name` | [`tabSales Taxes and Charges`](02-fatura-vergi.md#tabsales-taxes-and-charges) | parent ile eşleşir, parentfield = 'taxes' |
| `name` | [`tabSales Invoice Advance`](02-fatura-vergi.md#tabsales-invoice-advance) | parent ile eşleşir, parentfield = 'advances' |
| `name` | [`tabPayment Schedule`](03-odeme-banka.md#tabpayment-schedule) | parent ile eşleşir, parentfield = 'payment_schedule' |
| `name` | [`tabSales Invoice Payment`](02-fatura-vergi.md#tabsales-invoice-payment) | parent ile eşleşir, parentfield = 'payments' |
| `name` | [`tabSales Team`](06-satis.md#tabsales-team) | parent ile eşleşir, parentfield = 'sales_team' |
| `name` | [`tabItem Wise Tax Detail`](02-fatura-vergi.md#tabitem-wise-tax-detail) | parent ile eşleşir, parentfield = 'item_wise_tax_details' |

## tabPOS Invoice Item

POS faturasının stok satırları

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
| `barcode` | varchar | 140 | Barkod |
| `item_code` | varchar | 140 | Stok |
| `item_name` | varchar | 140 | Stok adı |
| `customer_item_code` | varchar | 140 | Müşterinin stok kodu |
| `description` | longtext |  | Açıklama |
| `item_group` | varchar | 140 | Stok grubu |
| `brand` | varchar | 140 | Marka adı |
| `image` | text |  | Resim |
| `qty` | decimal | 21,9 | Toplam miktar değeri |
| `stock_uom` | varchar | 140 | Stok birimi |
| `uom` | varchar | 140 | Birim |
| `conversion_factor` | decimal | 21,9 | Birim çevrim katsayısı |
| `stock_qty` | decimal | 21,9 | Stok birimiyle miktar |
| `price_list_rate` | decimal | 21,9 | Liste fiyatı |
| `base_price_list_rate` | decimal | 21,9 | Liste fiyatı (şirket para birimi) |
| `margin_type` | varchar | 140 | Marj türü (`Percentage` Yüzde, `Amount` Tutar) |
| `margin_rate_or_amount` | decimal | 21,9 | Marj oranı veya tutarı |
| `rate_with_margin` | decimal | 21,9 | Marjlı fiyat |
| `discount_percentage` | decimal | 21,9 | Marjlı liste fiyatına uygulanan indirim yüzdesi |
| `discount_amount` | decimal | 21,9 | İndirim tutarı |
| `base_rate_with_margin` | decimal | 21,9 | Marjlı fiyat (şirket para birimi) |
| `rate` | decimal | 21,9 | Birim fiyat |
| `amount` | decimal | 21,9 | Tutar |
| `item_tax_template` | varchar | 140 | Stok vergi şablonu |
| `base_rate` | decimal | 21,9 | Birim fiyat (şirket para birimi) |
| `base_amount` | decimal | 21,9 | Tutar (şirket para birimi) |
| `pricing_rules` | text |  | Fiyat kuralları |
| `is_free_item` | tinyint |  | Bedelsiz mi? |
| `net_rate` | decimal | 21,9 | Net fiyat |
| `net_amount` | decimal | 21,9 | Net tutar |
| `base_net_rate` | decimal | 21,9 | Net fiyat (şirket para birimi) |
| `base_net_amount` | decimal | 21,9 | Net tutar (şirket para birimi) |
| `delivered_by_supplier` | tinyint |  | Tedarikçi teslim eder |
| `income_account` | varchar | 140 | Gelir hesabı |
| `is_fixed_asset` | tinyint |  | Sabit kıymet mi? |
| `asset` | varchar | 140 | Varlık |
| `finance_book` | varchar | 140 | Mali defter |
| `expense_account` | varchar | 140 | Gider hesabı |
| `deferred_revenue_account` | varchar | 140 | Ertelenmiş gelir hesabı |
| `service_stop_date` | date |  | Hizmetin durdurulma tarihi |
| `enable_deferred_revenue` | tinyint |  | Gelir ertelemeyi aç |
| `service_start_date` | date |  | Hizmet başlangıç tarihi |
| `service_end_date` | date |  | Hizmet bitiş tarihi |
| `weight_per_unit` | decimal | 21,9 | Birim başına ağırlık |
| `total_weight` | decimal | 21,9 | Toplam ağırlık |
| `weight_uom` | varchar | 140 | Ağırlık birimi |
| `warehouse` | varchar | 140 | Depo |
| `target_warehouse` | varchar | 140 | Müşteri deposu (isteğe bağlı) |
| `quality_inspection` | varchar | 140 | Kalite muayenesi |
| `batch_no` | varchar | 140 | Parti numarası |
| `incoming_rate` | decimal | 21,9 | Giriş birim maliyeti (maliyet) |
| `allow_zero_valuation_rate` | tinyint |  | Sıfır değerleme fiyatına izin ver |
| `serial_no` | text |  | Seri numarası |
| `item_tax_rate` | text |  | Stokun vergi oranı |
| `actual_batch_qty` | decimal | 21,9 | Depodaki kullanılabilir parti miktarı |
| `actual_qty` | decimal | 21,9 | Depodaki kullanılabilir miktar |
| `sales_order` | varchar | 140 | Satış siparişi |
| `so_detail` | varchar | 140 | Satış siparişi satırı |
| `delivery_note` | varchar | 140 | Satış irsaliyesi |
| `dn_detail` | varchar | 140 | Satış irsaliyesi satırı |
| `delivered_qty` | decimal | 21,9 | Teslim edilen miktar |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `page_break` | tinyint |  | Sayfa sonu |
| `project` | varchar | 140 | Proje |
| `pos_invoice_item` | varchar | 140 | POS faturası satırı |
| `grant_commission` | tinyint |  | Komisyon ver |
| `has_item_scanned` | tinyint |  | Stok okutuldu mu? |
| `serial_and_batch_bundle` | varchar | 140 | Seri ve parti paketi |
| `use_serial_batch_fields` | tinyint |  | Seri ve parti alanlarını kullan |
| `distributed_discount_amount` | decimal | 21,9 | Satıra dağıtılan indirim |
| `mapped_additional_discount_amount` | decimal | 21,9 | Stok birimi başına ek indirim |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabPOS Invoice`](#tabpos-invoice) | name ile eşleşir, parenttype = 'POS Invoice' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | name ile eşleşir |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `item_tax_template` | [`tabItem Tax Template`](02-fatura-vergi.md#tabitem-tax-template) | name ile eşleşir |
| `income_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `asset` | [`tabAsset`](14-duran-varlik.md#tabasset) | name ile eşleşir |
| `finance_book` | [`tabFinance Book`](01-genel-muhasebe.md#tabfinance-book) | name ile eşleşir |
| `expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `deferred_revenue_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `weight_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `target_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `quality_inspection` | [`tabQuality Inspection`](11-kalite.md#tabquality-inspection) | name ile eşleşir |
| `batch_no` | [`tabBatch`](10-stok-hareket.md#tabbatch) | name ile eşleşir |
| `sales_order` | [`tabSales Order`](06-satis.md#tabsales-order) | name ile eşleşir |
| `delivery_note` | [`tabDelivery Note`](10-stok-hareket.md#tabdelivery-note) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `serial_and_batch_bundle` | [`tabSerial and Batch Bundle`](10-stok-hareket.md#tabserial-and-batch-bundle) | name ile eşleşir |

## tabPOS Invoice Reference

Kapanış veya birleştirmedeki POS faturaları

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
| `pos_invoice` | varchar | 140 | POS faturası |
| `customer` | varchar | 140 | Müşteri |
| `posting_date` | date |  | Tarih |
| `grand_total` | decimal | 21,9 | Tutar |
| `is_return` | tinyint |  | İade mi? |
| `return_against` | varchar | 140 | İade edilen belge |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabPOS Closing Entry`](#tabpos-closing-entry) | name ile eşleşir, parenttype = 'POS Closing Entry' |
| `parent` | [`tabPOS Invoice Merge Log`](#tabpos-invoice-merge-log) | name ile eşleşir, parenttype = 'POS Invoice Merge Log' |
| `pos_invoice` | [`tabPOS Invoice`](#tabpos-invoice) | name ile eşleşir |
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | name ile eşleşir |
| `return_against` | [`tabPOS Invoice`](#tabpos-invoice) | name ile eşleşir |

## tabSales Invoice Reference

POS kapanışındaki satış faturaları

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
| `sales_invoice` | varchar | 140 | Satış faturası |
| `posting_date` | date |  | Tarih |
| `customer` | varchar | 140 | Müşteri |
| `is_return` | tinyint |  | İade mi? |
| `return_against` | varchar | 140 | İade edilen belge |
| `grand_total` | decimal | 21,9 | Tutar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabPOS Closing Entry`](#tabpos-closing-entry) | name ile eşleşir, parenttype = 'POS Closing Entry' |
| `sales_invoice` | [`tabSales Invoice`](02-fatura-vergi.md#tabsales-invoice) | name ile eşleşir |
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | name ile eşleşir |
| `return_against` | [`tabSales Invoice`](02-fatura-vergi.md#tabsales-invoice) | name ile eşleşir |

## tabPOS Invoice Merge Log

POS faturalarının satış faturasında birleştirilmesi

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `posting_date` | date |  | Kayıt tarihi |
| `customer` | varchar | 140 | Müşteri |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `consolidated_invoice` | varchar | 140 | Birleştirilmiş satış faturası |
| `consolidated_credit_note` | varchar | 140 | Birleştirilmiş alacak dekontu |
| `pos_closing_entry` | varchar | 140 | POS kapanış kaydı |
| `merge_invoices_based_on` | varchar | 140 | Fatura birleştirme esası (`Customer` Müşteri, `Customer Group` Müşteri grubu) |
| `customer_group` | varchar | 140 | Müşteri grubu |
| `posting_time` | time | 6 | Kayıt saati |
| `company` | varchar | 140 | Şirket |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | name ile eşleşir |
| `amended_from` | [`tabPOS Invoice Merge Log`](#tabpos-invoice-merge-log) | name ile eşleşir |
| `consolidated_invoice` | [`tabSales Invoice`](02-fatura-vergi.md#tabsales-invoice) | name ile eşleşir |
| `consolidated_credit_note` | [`tabSales Invoice`](02-fatura-vergi.md#tabsales-invoice) | name ile eşleşir |
| `pos_closing_entry` | [`tabPOS Closing Entry`](#tabpos-closing-entry) | name ile eşleşir |
| `customer_group` | [`tabCustomer Group`](06-satis.md#tabcustomer-group) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `name` | [`tabPOS Invoice Reference`](#tabpos-invoice-reference) | parent ile eşleşir, parentfield = 'pos_invoices' |

## tabPOS Opening Entry

Kasa (POS) açılışı

> `name` numara serisinden gelir, örnek seri: `POS-OPE-.YYYY.-.#####`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `period_start_date` | datetime | 6 | Dönem başlangıç tarihi |
| `period_end_date` | date |  | Dönem bitiş tarihi |
| `posting_date` | date |  | Kayıt tarihi |
| `company` | varchar | 140 | Şirket |
| `pos_profile` | varchar | 140 | POS profili |
| `user` | varchar | 140 | Kasiyer |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `set_posting_date` | tinyint |  | Kayıt tarihini elle belirle |
| `status` | varchar | 140 | Durum (`Draft` Taslak, `Open` Açık, `Closed` Kapatıldı, `Cancelled` İptal edildi) |
| `pos_closing_entry` | varchar | 140 | POS kapanış kaydı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `pos_profile` | [`tabPOS Profile`](#tabpos-profile) | name ile eşleşir |
| `user` | [`tabUser`](19-sistem.md#tabuser) | name ile eşleşir |
| `amended_from` | [`tabPOS Opening Entry`](#tabpos-opening-entry) | name ile eşleşir |
| `name` | [`tabPOS Opening Entry Detail`](#tabpos-opening-entry-detail) | parent ile eşleşir, parentfield = 'balance_details' |

## tabPOS Opening Entry Detail

Açılıştaki ödeme şekli tutarları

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
| `mode_of_payment` | varchar | 140 | Ödeme şekli |
| `opening_amount` | decimal | 21,9 | Açılış tutarı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabPOS Opening Entry`](#tabpos-opening-entry) | name ile eşleşir, parenttype = 'POS Opening Entry' |
| `mode_of_payment` | [`tabMode of Payment`](03-odeme-banka.md#tabmode-of-payment) | name ile eşleşir |

## tabPOS Closing Entry

Kasa (POS) kapanışı

> `name` numara serisinden gelir, örnek seri: `POS-CLO-.YYYY.-.#####`

> Sürüm 15 içinde olmayan alanlar: `total_taxes_and_charges`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `period_start_date` | datetime | 6 | Dönem başlangıç tarihi |
| `period_end_date` | datetime | 6 | Dönem bitiş tarihi |
| `posting_date` | date |  | Kayıt tarihi |
| `company` | varchar | 140 | Şirket |
| `pos_profile` | varchar | 140 | POS profili |
| `user` | varchar | 140 | Kasiyer |
| `grand_total` | decimal | 21,9 | Genel toplam |
| `net_total` | decimal | 21,9 | Net toplam |
| `total_quantity` | decimal | 21,9 | Toplam miktar |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `pos_opening_entry` | varchar | 140 | POS açılış kaydı |
| `status` | varchar | 140 | Durum (`Draft` Taslak, `Submitted` Onaylandı, `Queued` Kuyrukta, `Failed` Başarısız, `Cancelled` İptal edildi) |
| `error_message` | text |  | Hata |
| `posting_time` | time | 6 | Kayıt saati |
| `total_taxes_and_charges` | decimal | 21,9 | Vergi ve masraflar toplamı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `pos_profile` | [`tabPOS Profile`](#tabpos-profile) | name ile eşleşir |
| `user` | [`tabUser`](19-sistem.md#tabuser) | name ile eşleşir |
| `amended_from` | [`tabPOS Closing Entry`](#tabpos-closing-entry) | name ile eşleşir |
| `pos_opening_entry` | [`tabPOS Opening Entry`](#tabpos-opening-entry) | name ile eşleşir |
| `name` | [`tabPOS Closing Entry Detail`](#tabpos-closing-entry-detail) | parent ile eşleşir, parentfield = 'payment_reconciliation' |
| `name` | [`tabPOS Closing Entry Taxes`](#tabpos-closing-entry-taxes) | parent ile eşleşir, parentfield = 'taxes' |
| `name` | [`tabPOS Invoice Reference`](#tabpos-invoice-reference) | parent ile eşleşir, parentfield = 'pos_invoices' |
| `name` | [`tabSales Invoice Reference`](#tabsales-invoice-reference) | parent ile eşleşir, parentfield = 'sales_invoices' |

## tabPOS Closing Entry Detail

Kapanıştaki ödeme şekli tutarları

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
| `mode_of_payment` | varchar | 140 | Ödeme şekli |
| `expected_amount` | decimal | 21,9 | Beklenen tutar |
| `difference` | decimal | 21,9 | Fark |
| `opening_amount` | decimal | 21,9 | Açılış tutarı |
| `closing_amount` | decimal | 21,9 | Kapanış tutarı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabPOS Closing Entry`](#tabpos-closing-entry) | name ile eşleşir, parenttype = 'POS Closing Entry' |
| `mode_of_payment` | [`tabMode of Payment`](03-odeme-banka.md#tabmode-of-payment) | name ile eşleşir |

## tabPOS Closing Entry Taxes

Kapanıştaki vergi toplamları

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
| `amount` | decimal | 21,9 | Tutar |
| `account_head` | varchar | 140 | Hesap (vergi veya masraf satırının hesabı) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabPOS Closing Entry`](#tabpos-closing-entry) | name ile eşleşir, parenttype = 'POS Closing Entry' |
| `account_head` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |

## tabCashier Closing

Kasiyer kapanışı

> `name` numara serisinden gelir, örnek seri: `POS-CLO-`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `naming_series` | varchar | 140 | Belge serisi |
| `user` | varchar | 140 | Kullanıcı |
| `date` | date |  | Tarih |
| `from_time` | time | 6 | Başlangıç saati |
| `time` | time | 6 | Bitiş saati |
| `expense` | decimal | 21,9 | Gider tutarı |
| `custody` | decimal | 21,9 | Emanet tutar |
| `returns` | decimal | 21,9 | İadeler |
| `outstanding_amount` | decimal | 21,9 | Açık tutar |
| `net_amount` | decimal | 21,9 | Net tutar |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `user` | [`tabUser`](19-sistem.md#tabuser) | name ile eşleşir |
| `amended_from` | [`tabCashier Closing`](#tabcashier-closing) | name ile eşleşir |
| `name` | [`tabCashier Closing Payments`](#tabcashier-closing-payments) | parent ile eşleşir, parentfield = 'payments' |

## tabCashier Closing Payments

Kasiyer kapanışındaki ödemeler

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
| `mode_of_payment` | varchar | 140 | Ödeme şekli |
| `amount` | decimal | 21,9 | Tutar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabCashier Closing`](#tabcashier-closing) | name ile eşleşir, parenttype = 'Cashier Closing' |
| `mode_of_payment` | [`tabMode of Payment`](03-odeme-banka.md#tabmode-of-payment) | name ile eşleşir |

## tabLoyalty Program

Sadakat programları

> `name` değeri `loyalty_program_name` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `loyalty_program_name` | varchar | 140 | Sadakat programı adı |
| `loyalty_program_type` | varchar | 140 | Sadakat programı türü (`Single Tier Program` Tek seviyeli program, `Multiple Tier Program` Çok seviyeli program) |
| `from_date` | date |  | Başlangıç tarihi |
| `to_date` | date |  | Bitiş tarihi bilgisi |
| `customer_group` | varchar | 140 | Müşteri grubu |
| `customer_territory` | varchar | 140 | Müşterinin bölgesi |
| `auto_opt_in` | tinyint |  | Bütün müşterileri otomatik üye yap |
| `conversion_factor` | decimal | 21,9 | Çevrim katsayısı |
| `expiry_duration` | int |  | Geçerlilik süresi (gün) |
| `expense_account` | varchar | 140 | Gider hesabı |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `company` | varchar | 140 | Şirket |
| `project` | varchar | 140 | Proje |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `customer_group` | [`tabCustomer Group`](06-satis.md#tabcustomer-group) | name ile eşleşir |
| `customer_territory` | [`tabTerritory`](06-satis.md#tabterritory) | name ile eşleşir |
| `expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `name` | [`tabLoyalty Program Collection`](#tabloyalty-program-collection) | parent ile eşleşir, parentfield = 'collection_rules' |

## tabLoyalty Program Collection

Sadakat programının seviyeleri ve puan katsayıları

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
| `tier_name` | varchar | 140 | Seviye adı |
| `min_spent` | decimal | 21,9 | En az toplam harcama |
| `collection_factor` | decimal | 21,9 | Puan katsayısı (1 puan için harcama) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabLoyalty Program`](#tabloyalty-program) | name ile eşleşir, parenttype = 'Loyalty Program' |

## tabLoyalty Point Entry

Müşterilerin puan hareketleri

> Sürüm 15 içinde olmayan alanlar: `discretionary_reason`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `loyalty_program` | varchar | 140 | Sadakat programı |
| `loyalty_program_tier` | varchar | 140 | Sadakat programı seviyesi |
| `customer` | varchar | 140 | Müşteri |
| `redeem_against` | varchar | 140 | Puanın kullanıldığı kayıt |
| `loyalty_points` | int |  | Sadakat puanı |
| `purchase_amount` | decimal | 21,9 | Alış tutarı |
| `expiry_date` | date |  | Son kullanma tarihi |
| `posting_date` | date |  | Kayıt tarihi |
| `company` | varchar | 140 | Şirket |
| `invoice_type` | varchar | 140 | Fatura türü |
| `invoice` | varchar | 140 | Fatura; belge türü `invoice_type` alanında |
| `discretionary_reason` | varchar | 140 | Takdire bağlı işlem nedeni |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `loyalty_program` | [`tabLoyalty Program`](#tabloyalty-program) | name ile eşleşir |
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | name ile eşleşir |
| `redeem_against` | [`tabLoyalty Point Entry`](#tabloyalty-point-entry) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `invoice_type` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |

## tabLoyalty Point Entry Redemption

Kullanılan puanların eşleşmesi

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
| `sales_invoice` | varchar | 140 | Satış faturası |
| `redemption_date` | date |  | Kullanım tarihi |
| `redeemed_points` | int |  | Kullanılan puan |
