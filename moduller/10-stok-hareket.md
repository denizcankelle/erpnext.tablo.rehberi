# Stok Hareketleri ve Depo Modülü

[← Ana sayfa](../README.md) · 42 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`tabStock Ledger Entry`](#tabstock-ledger-entry) | Stok hareketleri (giriş, çıkış, bakiye ve maliyet) | 31 |
| [`tabBin`](#tabbin) | Stok ve depo bazında güncel miktarlar | 17 |
| [`tabStock Entry`](#tabstock-entry) | Stok fişi (giriş, çıkış, aktarım, üretim) | 57 |
| [`tabStock Entry Detail`](#tabstock-entry-detail) | Stok fişinin satırları | 60 |
| [`tabStock Entry Type`](#tabstock-entry-type) | Stok fişi türleri | 4 |
| [`tabMaterial Request`](#tabmaterial-request) | Malzeme talebi (satın alma, aktarım, üretim) | 25 |
| [`tabMaterial Request Item`](#tabmaterial-request-item) | Malzeme talebinin stok satırları | 46 |
| [`tabPurchase Receipt`](#tabpurchase-receipt) | Alış irsaliyesi (mal kabul) | 94 |
| [`tabPurchase Receipt Item`](#tabpurchase-receipt-item) | Alış irsaliyesinin stok satırları | 98 |
| [`tabDelivery Note`](#tabdelivery-note) | Satış irsaliyesi (sevk) | 104 |
| [`tabDelivery Note Item`](#tabdelivery-note-item) | Satış irsaliyesinin stok satırları | 78 |
| [`tabPacked Item`](#tabpacked-item) | Satış belgelerindeki ürün paketinin bileşenleri | 35 |
| [`tabStock Reconciliation`](#tabstock-reconciliation) | Sayım ve stok düzeltme fişi | 16 |
| [`tabStock Reconciliation Item`](#tabstock-reconciliation-item) | Sayım fişinin satırları | 28 |
| [`tabStock Reservation Entry`](#tabstock-reservation-entry) | Stok rezervasyonları | 24 |
| [`tabBatch`](#tabbatch) | Partiler (lot) | 19 |
| [`tabSerial No`](#tabserial-no) | Seri numaraları | 25 |
| [`tabSerial and Batch Bundle`](#tabserial-and-batch-bundle) | Belge satırının seri ve parti paketi | 23 |
| [`tabSerial and Batch Entry`](#tabserial-and-batch-entry) | Paketteki seri ve parti satırları | 25 |
| [`tabPick List`](#tabpick-list) | Depo toplama listesi | 22 |
| [`tabPick List Item`](#tabpick-list-item) | Toplama listesinin stok ve konum satırları | 30 |
| [`tabPutaway Rule`](#tabputaway-rule) | Depoya yerleştirme kuralları | 12 |
| [`tabPacking Slip`](#tabpacking-slip) | Çeki (ambalaj) listesi | 12 |
| [`tabPacking Slip Item`](#tabpacking-slip-item) | Çeki listesinin stok satırları | 16 |
| [`tabShipment`](#tabshipment) | Kargo gönderisi | 45 |
| [`tabShipment Delivery Note`](#tabshipment-delivery-note) | Gönderideki irsaliyeler | 7 |
| [`tabShipment Parcel`](#tabshipment-parcel) | Gönderideki koliler | 10 |
| [`tabShipment Parcel Template`](#tabshipment-parcel-template) | Koli ölçüsü şablonları | 6 |
| [`tabDelivery Trip`](#tabdelivery-trip) | Araçla teslimat seferi | 16 |
| [`tabDelivery Stop`](#tabdelivery-stop) | Teslimat seferinin durakları | 21 |
| [`tabLanded Cost Voucher`](#tablanded-cost-voucher) | Ek alış maliyeti (navlun, gümrük) dağıtım fişi | 9 |
| [`tabLanded Cost Item`](#tablanded-cost-item) | Ek maliyetin dağıtıldığı stoklar | 17 |
| [`tabLanded Cost Purchase Receipt`](#tablanded-cost-purchase-receipt) | Ek maliyet verilen alış belgeleri | 10 |
| [`tabLanded Cost Taxes and Charges`](#tablanded-cost-taxes-and-charges) | Ek maliyet kalemleri | 21 |
| [`tabLanded Cost Vendor Invoice`](#tablanded-cost-vendor-invoice) | Ek maliyetin tedarikçi faturaları | 7 |
| [`tabRepost Item Valuation`](#tabrepost-item-valuation) | Stok maliyetinin yeniden hesaplanması | 29 |
| [`tabStock Closing Entry`](#tabstock-closing-entry) | Stok dönem kapanışı | 8 |
| [`tabStock Closing Balance`](#tabstock-closing-balance) | Kapanıştaki stok bakiyeleri | 18 |
| [`tabDriver`](#tabdriver) | Sürücüler | 12 |
| [`tabDriving License Category`](#tabdriving-license-category) | Sürücünün ehliyet sınıfları | 9 |
| [`tabVehicle`](#tabvehicle) | Araçlar | 22 |
| [`tabIncoterm`](#tabincoterm) | Uluslararası teslim şekilleri | 4 |

## tabStock Ledger Entry

Stok hareketleri (giriş, çıkış, bakiye ve maliyet)

> `name` rastgele üretilir, anlam taşımaz.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `item_code` | varchar | 140 | Stok kodu |
| `serial_no` | longtext |  | Seri numarası |
| `batch_no` | varchar | 140 | Parti numarası |
| `warehouse` | varchar | 140 | Depo |
| `posting_date` | date |  | Kayıt tarihi |
| `posting_time` | time | 6 | Kayıt saati |
| `voucher_type` | varchar | 140 | Fiş türü |
| `voucher_no` | varchar | 140 | Fiş numarası; belge türü `voucher_type` alanında |
| `voucher_detail_no` | varchar | 140 | Fiş satırının numarası |
| `actual_qty` | decimal | 21,9 | Hareket miktarı (giriş artı, çıkış eksi) |
| `incoming_rate` | decimal | 21,9 | Giriş birim maliyeti |
| `outgoing_rate` | decimal | 21,9 | Çıkış birim maliyeti |
| `stock_uom` | varchar | 140 | Stok birimi |
| `qty_after_transaction` | decimal | 21,9 | İşlemden sonraki miktar |
| `valuation_rate` | decimal | 21,9 | Ortalama fiyat |
| `stock_value` | decimal | 21,9 | Kalan stok değeri |
| `stock_value_difference` | decimal | 21,9 | Hareketin stok değerine etkisi |
| `stock_queue` | longtext |  | FIFO stok sırası (miktar, fiyat) |
| `project` | varchar | 140 | Proje |
| `company` | varchar | 140 | Şirket |
| `fiscal_year` | varchar | 140 | Mali yıl |
| `is_cancelled` | tinyint |  | İptal edildi mi? Raporda `is_cancelled = 0` süzün |
| `dependant_sle_voucher_detail_no` | varchar | 140 | Bağlı stok hareketinin fiş satırı |
| `recalculate_rate` | tinyint |  | Giriş ve çıkış maliyetini yeniden hesapla |
| `serial_and_batch_bundle` | varchar | 140 | Seri ve parti paketi |
| `has_batch_no` | tinyint |  | Parti takibi var |
| `has_serial_no` | tinyint |  | Seri numarası takibi var |
| `is_adjustment_entry` | tinyint |  | Düzeltme kaydı mı? |
| `auto_created_serial_and_batch_bundle` | tinyint |  | Otomatik oluşan seri ve parti paketi |
| `posting_datetime` | datetime | 6 | Kayıt tarihi ve saati |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `voucher_type` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `serial_and_batch_bundle` | [`tabSerial and Batch Bundle`](#tabserial-and-batch-bundle) | name ile eşleşir |

## tabBin

Stok ve depo bazında güncel miktarlar

> `name` rastgele üretilir, anlam taşımaz.

> Sürüm 15 içinde olmayan alanlar: `company`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `warehouse` | varchar | 140 | Depo |
| `item_code` | varchar | 140 | Stok kodu |
| `reserved_qty` | decimal | 21,9 | Rezerve miktar |
| `actual_qty` | decimal | 21,9 | Depodaki güncel miktar |
| `ordered_qty` | decimal | 21,9 | Sipariş edilen miktar |
| `indented_qty` | decimal | 21,9 | Talep edilen miktar |
| `planned_qty` | decimal | 21,9 | Planlanan miktar |
| `projected_qty` | decimal | 21,9 | Öngörülen miktar |
| `reserved_qty_for_production` | decimal | 21,9 | Üretim için rezerve miktar |
| `reserved_qty_for_sub_contract` | decimal | 21,9 | Fason için rezerve miktar |
| `stock_uom` | varchar | 140 | Birim |
| `company` | varchar | 140 | Şirket |
| `valuation_rate` | decimal | 21,9 | Değerleme fiyatı |
| `stock_value` | decimal | 21,9 | Stok değeri |
| `reserved_qty_for_production_plan` | decimal | 21,9 | Üretim planı için rezerve miktar |
| `reserved_stock` | decimal | 21,9 | Rezerve stok |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |

## tabStock Entry

Stok fişi (giriş, çıkış, aktarım, üretim)

> `name` numara serisinden gelir, örnek seri: `MAT-STE-.YYYY.-`

> Sürüm 15 içinde olmayan alanlar: `is_additional_transfer_entry`, `subcontracting_inward_order`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `naming_series` | varchar | 140 | Belge serisi |
| `stock_entry_type` | varchar | 140 | Stok fişi türü |
| `outgoing_stock_entry` | varchar | 140 | Stok fişi (yoldaki mal çıkışı) |
| `source_stock_entry` | varchar | 140 | Kaynak stok fişi (üretim) |
| `purpose` | varchar | 140 | İşlemin amacı (`Material Issue` Malzeme çıkışı, `Material Receipt` Malzeme girişi, `Material Transfer` Malzeme aktarımı, `Material Transfer for Manufacture` Üretim için malzeme aktarımı, `Material Consumption for Manufacture` Üretimde malzeme tüketimi, `Manufacture` Üretim, `Repack` Yeniden paketleme, `Send to Subcontractor` Fasoncuya gönderim, `Disassemble` Söküm, `Receive from Customer` Müşteriden alım, `Return Raw Material to Customer` Hammaddeyi müşteriye iade, `Subcontracting Delivery` Fason teslimat, `Subcontracting Return` Fason iade) |
| `company` | varchar | 140 | Şirket |
| `work_order` | varchar | 140 | İş emri |
| `purchase_order` | varchar | 140 | Satınalma siparişi |
| `subcontracting_order` | varchar | 140 | Fason siparişi |
| `delivery_note_no` | varchar | 140 | İrsaliye numarası |
| `sales_invoice_no` | varchar | 140 | Satış faturası numarası |
| `purchase_receipt_no` | varchar | 140 | Alış irsaliyesi numarası |
| `posting_date` | date |  | Kayıt tarihi |
| `posting_time` | time | 6 | Kayıt saati |
| `set_posting_time` | tinyint |  | Kayıt tarihini ve saatini elle gir |
| `inspection_required` | tinyint |  | Muayene gerekli |
| `from_bom` | tinyint |  | Kaynak ürün ağacı |
| `bom_no` | varchar | 140 | Ürün ağacı numarası |
| `fg_completed_qty` | decimal | 21,9 | Üretilen mamul miktarı |
| `use_multi_level_bom` | tinyint |  | Çok düzeyli ürün ağacı kullan |
| `from_warehouse` | varchar | 140 | Varsayılan kaynak depo |
| `source_warehouse_address` | varchar | 140 | Kaynak depo adres kaydı |
| `source_address_display` | longtext |  | Kaynak deponun adresi |
| `to_warehouse` | varchar | 140 | Varsayılan hedef depo |
| `target_warehouse_address` | varchar | 140 | Hedef depo adres kaydı |
| `target_address_display` | longtext |  | Hedef deponun adresi |
| `scan_barcode` | varchar | 140 | Barkod okutma alanı |
| `total_incoming_value` | decimal | 21,9 | Toplam giriş değeri |
| `total_outgoing_value` | decimal | 21,9 | Toplam çıkış değeri |
| `value_difference` | decimal | 21,9 | Toplam değer farkı (giriş - çıkış) |
| `total_additional_costs` | decimal | 21,9 | Ek maliyetler toplamı |
| `supplier` | varchar | 140 | Tedarikçi |
| `supplier_name` | varchar | 140 | Tedarikçi adı |
| `supplier_address` | varchar | 140 | Tedarikçi adresi |
| `address_display` | longtext |  | Adres |
| `select_print_heading` | varchar | 140 | Baskı başlığı |
| `letter_head` | varchar | 140 | Antet |
| `is_opening` | varchar | 140 | Açılış kaydı mı? (`No` Hayır, `Yes` Evet) |
| `project` | varchar | 140 | Proje |
| `remarks` | text |  | Açıklamalar |
| `per_transferred` | decimal | 21,9 | Aktarılma yüzdesi |
| `total_amount` | decimal | 21,9 | Toplam tutar |
| `job_card` | varchar | 140 | İş kartı |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `credit_note` | varchar | 140 | Alacak dekontu |
| `pick_list` | varchar | 140 | Toplama listesi |
| `add_to_transit` | tinyint |  | Yoldaki mal olarak kaydet |
| `apply_putaway_rule` | tinyint |  | Yerleştirme kuralını uygula |
| `is_return` | tinyint |  | İade mi? |
| `process_loss_qty` | decimal | 21,9 | Proses fire miktarı |
| `process_loss_percentage` | decimal | 21,9 | Proses fire yüzdesi |
| `asset_repair` | varchar | 140 | Varlık onarımı |
| `is_additional_transfer_entry` | tinyint |  | Ek aktarım fişi mi? |
| `subcontracting_inward_order` | varchar | 140 | Fason giriş siparişi |
| `cost_center` | varchar | 140 | Masraf merkezi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `stock_entry_type` | [`tabStock Entry Type`](#tabstock-entry-type) | name ile eşleşir |
| `outgoing_stock_entry` | [`tabStock Entry`](#tabstock-entry) | name ile eşleşir |
| `source_stock_entry` | [`tabStock Entry`](#tabstock-entry) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `work_order` | [`tabWork Order`](12-uretim.md#tabwork-order) | name ile eşleşir |
| `purchase_order` | [`tabPurchase Order`](08-satinalma.md#tabpurchase-order) | name ile eşleşir |
| `subcontracting_order` | [`tabSubcontracting Order`](13-fason.md#tabsubcontracting-order) | name ile eşleşir |
| `delivery_note_no` | [`tabDelivery Note`](#tabdelivery-note) | name ile eşleşir |
| `sales_invoice_no` | [`tabSales Invoice`](02-fatura-vergi.md#tabsales-invoice) | name ile eşleşir |
| `purchase_receipt_no` | [`tabPurchase Receipt`](#tabpurchase-receipt) | name ile eşleşir |
| `bom_no` | [`tabBOM`](12-uretim.md#tabbom) | name ile eşleşir |
| `from_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `source_warehouse_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `to_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `target_warehouse_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `supplier` | [`tabSupplier`](08-satinalma.md#tabsupplier) | name ile eşleşir |
| `supplier_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `letter_head` | [`tabLetter Head`](18-adres-iletisim.md#tabletter-head) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `job_card` | [`tabJob Card`](12-uretim.md#tabjob-card) | name ile eşleşir |
| `amended_from` | [`tabStock Entry`](#tabstock-entry) | name ile eşleşir |
| `credit_note` | [`tabJournal Entry`](01-genel-muhasebe.md#tabjournal-entry) | name ile eşleşir |
| `pick_list` | [`tabPick List`](#tabpick-list) | name ile eşleşir |
| `asset_repair` | [`tabAsset Repair`](14-duran-varlik.md#tabasset-repair) | name ile eşleşir |
| `subcontracting_inward_order` | [`tabSubcontracting Inward Order`](13-fason.md#tabsubcontracting-inward-order) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `name` | [`tabStock Entry Detail`](#tabstock-entry-detail) | parent ile eşleşir, parentfield = 'items' |
| `name` | [`tabLanded Cost Taxes and Charges`](#tablanded-cost-taxes-and-charges) | parent ile eşleşir, parentfield = 'additional_costs' |

## tabStock Entry Detail

Stok fişinin satırları

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

> `name` rastgele üretilir, anlam taşımaz.

> Sürüm 15 içinde olmayan alanlar: `landed_cost_voucher_amount`, `customer_provided_item_cost`, `scio_detail`, `against_fg`, `secondary_item_type`, `bom_secondary_item`, `valuation_type`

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
| `s_warehouse` | varchar | 140 | Kaynak depo |
| `t_warehouse` | varchar | 140 | Hedef depo |
| `item_code` | varchar | 140 | Stok kodu |
| `item_name` | varchar | 140 | Stok adı |
| `description` | longtext |  | Açıklama |
| `image` | text |  | Resim |
| `qty` | decimal | 21,9 | Miktar |
| `basic_rate` | decimal | 21,9 | Temel fiyat (stok biriminde) |
| `basic_amount` | decimal | 21,9 | Temel tutar |
| `additional_cost` | decimal | 21,9 | Ek maliyet |
| `amount` | decimal | 21,9 | Tutar |
| `valuation_rate` | decimal | 21,9 | Değerleme fiyatı |
| `uom` | varchar | 140 | Birim |
| `conversion_factor` | decimal | 21,9 | Çevrim katsayısı |
| `stock_uom` | varchar | 140 | Stok birimi |
| `transfer_qty` | decimal | 21,9 | Stok birimiyle miktar |
| `retain_sample` | tinyint |  | Numune sakla |
| `sample_quantity` | int |  | Numune miktarı |
| `serial_no` | text |  | Seri numarası |
| `batch_no` | varchar | 140 | Parti numarası |
| `quality_inspection` | varchar | 140 | Kalite muayenesi |
| `expense_account` | varchar | 140 | Fark hesabı |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `allow_zero_valuation_rate` | tinyint |  | Sıfır değerleme fiyatına izin ver |
| `actual_qty` | decimal | 21,9 | Kaynak veya hedef depodaki gerçek miktar |
| `bom_no` | varchar | 140 | Ürün ağacı numarası |
| `allow_alternative_item` | tinyint |  | Alternatif stoka izin ver |
| `material_request` | varchar | 140 | Malzeme talebi |
| `material_request_item` | varchar | 140 | Malzeme talebi satırı |
| `pick_list_item` | varchar | 140 | Toplama listesi satırı |
| `original_item` | varchar | 140 | Asıl stok |
| `subcontracted_item` | varchar | 140 | Fason stok |
| `against_stock_entry` | varchar | 140 | Bağlı stok fişi |
| `ste_detail` | varchar | 140 | Stok fişi satırı |
| `transferred_qty` | decimal | 21,9 | Aktarılan miktar |
| `item_group` | varchar | 140 | Stok grubu |
| `reference_purchase_receipt` | varchar | 140 | Referans alış irsaliyesi |
| `project` | varchar | 140 | Proje |
| `po_detail` | varchar | 140 | Satınalma siparişinde verilen malzeme |
| `sco_rm_detail` | varchar | 140 | Fason siparişinde verilen malzeme |
| `set_basic_rate_manually` | tinyint |  | Temel fiyatı elle gir |
| `putaway_rule` | varchar | 140 | Yerleştirme kuralı |
| `is_finished_item` | tinyint |  | Mamul satırı mı? |
| `job_card_item` | varchar | 140 | İş kartı satırı |
| `has_item_scanned` | tinyint |  | Stok okutuldu mu? |
| `serial_and_batch_bundle` | varchar | 140 | Seri ve parti paketi |
| `use_serial_batch_fields` | tinyint |  | Seri ve parti alanlarını kullan |
| `landed_cost_voucher_amount` | decimal | 21,9 | Ek alış maliyeti tutarı |
| `customer_provided_item_cost` | decimal | 21,9 | Müşterinin verdiği malzemenin maliyeti |
| `scio_detail` | varchar | 140 | Fason giriş siparişi satırı |
| `against_fg` | varchar | 140 | Bağlı mamul |
| `secondary_item_type` | varchar | 140 | Tür (`Co-Product` Ortak ürün, `By-Product` Yan ürün, `Scrap` Hurda, `Additional Finished Good` Ek mamul) |
| `bom_secondary_item` | varchar | 140 | Ürün ağacının ikincil ürünü |
| `valuation_type` | varchar | 140 | Değerleme türü (`Valuation Rate` Değerleme fiyatı, `% of Component Cost` Bileşen maliyetinin yüzdesi, `Manual` Elle) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabStock Entry`](#tabstock-entry) | name ile eşleşir, parenttype = 'Stock Entry' |
| `s_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `t_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `batch_no` | [`tabBatch`](#tabbatch) | name ile eşleşir |
| `quality_inspection` | [`tabQuality Inspection`](11-kalite.md#tabquality-inspection) | name ile eşleşir |
| `expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `bom_no` | [`tabBOM`](12-uretim.md#tabbom) | name ile eşleşir |
| `material_request` | [`tabMaterial Request`](#tabmaterial-request) | name ile eşleşir |
| `material_request_item` | [`tabMaterial Request Item`](#tabmaterial-request-item) | name ile eşleşir |
| `pick_list_item` | [`tabPick List Item`](#tabpick-list-item) | name ile eşleşir |
| `original_item` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `subcontracted_item` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `against_stock_entry` | [`tabStock Entry`](#tabstock-entry) | name ile eşleşir |
| `reference_purchase_receipt` | [`tabPurchase Receipt`](#tabpurchase-receipt) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `putaway_rule` | [`tabPutaway Rule`](#tabputaway-rule) | name ile eşleşir |
| `serial_and_batch_bundle` | [`tabSerial and Batch Bundle`](#tabserial-and-batch-bundle) | name ile eşleşir |
| `against_fg` | [`tabSubcontracting Inward Order Item`](13-fason.md#tabsubcontracting-inward-order-item) | name ile eşleşir |

## tabStock Entry Type

Stok fişi türleri

> `name` değerini kullanıcı yazar.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `purpose` | varchar | 140 | İşlemin amacı (`Material Issue` Malzeme çıkışı, `Material Receipt` Malzeme girişi, `Material Transfer` Malzeme aktarımı, `Material Transfer for Manufacture` Üretim için malzeme aktarımı, `Material Consumption for Manufacture` Üretimde malzeme tüketimi, `Manufacture` Üretim, `Repack` Yeniden paketleme, `Send to Subcontractor` Fasoncuya gönderim, `Disassemble` Söküm, `Receive from Customer` Müşteriden alım, `Return Raw Material to Customer` Hammaddeyi müşteriye iade, `Subcontracting Delivery` Fason teslimat, `Subcontracting Return` Fason iade) |
| `add_to_transit` | tinyint |  | Yoldaki mal olarak kaydet |
| `is_standard` | tinyint |  | Standart mı? |

## tabMaterial Request

Malzeme talebi (satın alma, aktarım, üretim)

> `name` numara serisinden gelir, örnek seri: `MAT-MR-.YYYY.-`

> Sürüm 15 içinde olmayan alanlar: `auto_created_via_reorder`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `naming_series` | varchar | 140 | Belge serisi |
| `title` | varchar | 140 | Başlık |
| `material_request_type` | varchar | 140 | İşlemin amacı (`Purchase` Alış, `Material Transfer` Malzeme aktarımı, `Material Issue` Malzeme çıkışı, `Manufacture` Üretim, `Subcontracting` Fason, `Customer Provided` Müşteri verdi) |
| `customer` | varchar | 140 | Müşteri |
| `schedule_date` | date |  | İstenen tarih |
| `company` | varchar | 140 | Şirket |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `scan_barcode` | varchar | 140 | Barkod okutma alanı |
| `transaction_date` | date |  | İşlem tarihi |
| `status` | varchar | 140 | Durum (`Draft` Taslak, `Submitted` Onaylandı, `Stopped` Durduruldu, `Cancelled` İptal edildi, `Pending` Bekliyor, `Partially Ordered` Kısmen sipariş edildi, `Partially Received` Kısmen teslim alındı, `Ordered` Sipariş edildi, `Issued` Verildi, `Transferred` Aktarıldı, `Received` Teslim alındı) |
| `per_ordered` | decimal | 21,9 | Sipariş edilen yüzde |
| `per_received` | decimal | 21,9 | Teslim alınan yüzde |
| `letter_head` | varchar | 140 | Antet |
| `select_print_heading` | varchar | 140 | Baskı başlığı |
| `tc_name` | varchar | 140 | Koşullar |
| `terms` | longtext |  | Şartlar ve koşullar metni |
| `job_card` | varchar | 140 | İş kartı |
| `set_warehouse` | varchar | 140 | Hedef depoyu toplu ata |
| `set_from_warehouse` | varchar | 140 | Kaynak depoyu toplu ata |
| `transfer_status` | varchar | 140 | Aktarım durumu (`Not Started` Başlamadı, `In Transit` Yolda, `Completed` Tamamlandı) |
| `work_order` | varchar | 140 | İş emri |
| `buying_price_list` | varchar | 140 | Fiyat listesi |
| `auto_created_via_reorder` | tinyint |  | Otomatik oluşturuldu (yeniden sipariş) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `amended_from` | [`tabMaterial Request`](#tabmaterial-request) | name ile eşleşir |
| `letter_head` | [`tabLetter Head`](18-adres-iletisim.md#tabletter-head) | name ile eşleşir |
| `tc_name` | [`tabTerms and Conditions`](06-satis.md#tabterms-and-conditions) | name ile eşleşir |
| `job_card` | [`tabJob Card`](12-uretim.md#tabjob-card) | name ile eşleşir |
| `set_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `set_from_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `work_order` | [`tabWork Order`](12-uretim.md#tabwork-order) | name ile eşleşir |
| `buying_price_list` | [`tabPrice List`](05-fiyat-iskonto.md#tabprice-list) | name ile eşleşir |
| `name` | [`tabMaterial Request Item`](#tabmaterial-request-item) | parent ile eşleşir, parentfield = 'items' |

## tabMaterial Request Item

Malzeme talebinin stok satırları

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

> `name` rastgele üretilir, anlam taşımaz.

> Sürüm 15 içinde olmayan alanlar: `reorder_level`, `reorder_qty`, `projected_on_hand`, `picked_qty`, `packed_item`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `parent` | varchar | 140 | Bağlı olduğu kaydın adı |
| `parenttype` | varchar | 140 | Bağlı olduğu belge türü |
| `parentfield` | varchar | 140 | Üst belgedeki satır alanının adı |
| `idx` | int |  | Satır sırası |
| `item_code` | varchar | 140 | Stok kodu |
| `item_name` | varchar | 140 | Stok adı |
| `description` | longtext |  | Açıklama |
| `image` | text |  | Resim |
| `qty` | decimal | 21,9 | Toplam miktar değeri |
| `uom` | varchar | 140 | Birim |
| `conversion_factor` | decimal | 21,9 | Birim çevrim katsayısı |
| `stock_uom` | varchar | 140 | Stok birimi |
| `warehouse` | varchar | 140 | Hedef depo |
| `schedule_date` | date |  | İstenen tarih |
| `rate` | decimal | 21,9 | Birim fiyat |
| `amount` | decimal | 21,9 | Tutar |
| `stock_qty` | decimal | 21,9 | Stok miktarı |
| `item_group` | varchar | 140 | Stok grubu |
| `brand` | varchar | 140 | Marka |
| `lead_time_date` | date |  | Tedarik süresine göre tarih |
| `sales_order` | varchar | 140 | Satış siparişi |
| `sales_order_item` | varchar | 140 | Satış siparişi satırı |
| `project` | varchar | 140 | Proje |
| `production_plan` | varchar | 140 | Üretim planı |
| `material_request_plan_item` | varchar | 140 | Malzeme planı satırı |
| `min_order_qty` | decimal | 21,9 | En az sipariş miktarı |
| `projected_qty` | decimal | 21,9 | Öngörülen miktar |
| `actual_qty` | decimal | 21,9 | Gerçek miktar |
| `ordered_qty` | decimal | 21,9 | Tamamlanan miktar |
| `expense_account` | varchar | 140 | Gider hesabı |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `page_break` | tinyint |  | Sayfa sonu |
| `received_qty` | decimal | 21,9 | Teslim alınan miktar |
| `manufacturer` | varchar | 140 | Üretici |
| `manufacturer_part_no` | varchar | 140 | Üretici parça numarası |
| `from_warehouse` | varchar | 140 | Kaynak depo |
| `bom_no` | varchar | 140 | Ürün ağacı numarası |
| `job_card_item` | varchar | 140 | İş kartı satırı |
| `wip_composite_asset` | varchar | 140 | Yapılmakta olan bileşik varlık |
| `price_list_rate` | decimal | 21,9 | Liste fiyatı |
| `reorder_level` | decimal | 21,9 | Yeniden sipariş noktası |
| `reorder_qty` | decimal | 21,9 | Yeniden sipariş adedi |
| `projected_on_hand` | decimal | 21,9 | Öngörülen eldeki stok |
| `picked_qty` | decimal | 21,9 | Toplanan miktar |
| `packed_item` | varchar | 140 | Paket içi stok |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabMaterial Request`](#tabmaterial-request) | name ile eşleşir, parenttype = 'Material Request' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | name ile eşleşir |
| `brand` | [`tabBrand`](09-stok-tanim.md#tabbrand) | name ile eşleşir |
| `sales_order` | [`tabSales Order`](06-satis.md#tabsales-order) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `production_plan` | [`tabProduction Plan`](12-uretim.md#tabproduction-plan) | name ile eşleşir |
| `expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `manufacturer` | [`tabManufacturer`](09-stok-tanim.md#tabmanufacturer) | name ile eşleşir |
| `from_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `bom_no` | [`tabBOM`](12-uretim.md#tabbom) | name ile eşleşir |
| `wip_composite_asset` | [`tabAsset`](14-duran-varlik.md#tabasset) | name ile eşleşir |

## tabPurchase Receipt

Alış irsaliyesi (mal kabul)

> `name` numara serisinden gelir, örnek seri: `MAT-PRE-.YYYY.-`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `naming_series` | varchar | 140 | Belge serisi |
| `supplier` | varchar | 140 | Tedarikçi |
| `supplier_name` | varchar | 140 | Tedarikçi adı |
| `supplier_delivery_note` | varchar | 140 | Tedarikçinin irsaliye numarası |
| `posting_date` | date |  | Tarih |
| `posting_time` | time | 6 | Kayıt saati |
| `set_posting_time` | tinyint |  | Kayıt tarihini ve saatini elle gir |
| `company` | varchar | 140 | Şirket |
| `is_return` | tinyint |  | İade mi? |
| `return_against` | varchar | 140 | İade edilen alış irsaliyesi |
| `supplier_address` | varchar | 140 | Tedarikçi adresi |
| `contact_person` | varchar | 140 | İlgili kişi (görünen ad) |
| `address_display` | longtext |  | Adres |
| `contact_display` | text |  | İlgili kişi |
| `contact_mobile` | text |  | Cep numarası |
| `contact_email` | text |  | İlgili kişinin e-postası |
| `shipping_address` | varchar | 140 | Teslimat adresi şablonu |
| `shipping_address_display` | longtext |  | Teslimat adresi bilgisi |
| `currency` | varchar | 140 | Para birimi |
| `conversion_rate` | decimal | 21,9 | Döviz kuru |
| `use_transaction_date_exchange_rate` | tinyint |  | İşlem tarihindeki kuru kullan |
| `buying_price_list` | varchar | 140 | Fiyat listesi |
| `price_list_currency` | varchar | 140 | Fiyat listesinin para birimi |
| `plc_conversion_rate` | decimal | 21,9 | Fiyat listesi kuru |
| `ignore_pricing_rule` | tinyint |  | Fiyat kuralını uygulama |
| `set_warehouse` | varchar | 140 | Kabul deposu |
| `rejected_warehouse` | varchar | 140 | Ret deposu |
| `is_subcontracted` | tinyint |  | Fason mu? |
| `supplier_warehouse` | varchar | 140 | Tedarikçi deposu |
| `total_qty` | decimal | 21,9 | Toplam miktar |
| `base_total` | decimal | 21,9 | Toplam (şirket para birimi) |
| `base_net_total` | decimal | 21,9 | Net toplam (şirket para birimi) |
| `total` | decimal | 21,9 | Toplam |
| `net_total` | decimal | 21,9 | Net toplam |
| `total_net_weight` | decimal | 21,9 | Toplam net ağırlık |
| `tax_category` | varchar | 140 | Vergi kategorisi |
| `shipping_rule` | varchar | 140 | Kargo kuralı |
| `taxes_and_charges` | varchar | 140 | Alış vergi ve masraf şablonu |
| `other_charges_calculation` | longtext |  | Vergi ve masraf hesabı |
| `base_taxes_and_charges_added` | decimal | 21,9 | Eklenen vergi ve masraflar (şirket para birimi) |
| `base_taxes_and_charges_deducted` | decimal | 21,9 | Düşülen vergi ve masraflar (şirket para birimi) |
| `base_total_taxes_and_charges` | decimal | 21,9 | Vergi ve masraflar toplamı (şirket para birimi) |
| `taxes_and_charges_added` | decimal | 21,9 | Eklenen vergi ve masraflar |
| `taxes_and_charges_deducted` | decimal | 21,9 | Düşülen vergi ve masraflar |
| `total_taxes_and_charges` | decimal | 21,9 | Vergi ve masraflar toplamı |
| `apply_discount_on` | varchar | 140 | Ek indirimin uygulanacağı tutar (`Grand Total` Genel toplam, `Net Total` Net toplam) |
| `base_discount_amount` | decimal | 21,9 | Ek indirim tutarı (şirket para birimi) |
| `additional_discount_percentage` | decimal | 21,9 | Ek indirim yüzdesi |
| `discount_amount` | decimal | 21,9 | Ek indirim tutarı |
| `base_grand_total` | decimal | 21,9 | Genel toplam |
| `base_rounding_adjustment` | decimal | 21,9 | Yuvarlama düzeltmesi |
| `base_in_words` | varchar | 240 | Yazıyla |
| `base_rounded_total` | decimal | 21,9 | Yuvarlanmış toplam |
| `grand_total` | decimal | 21,9 | Genel toplam |
| `rounding_adjustment` | decimal | 21,9 | Yuvarlama düzeltmesi |
| `rounded_total` | decimal | 21,9 | Yuvarlanmış toplam |
| `in_words` | varchar | 240 | Yazıyla |
| `disable_rounded_total` | tinyint |  | Yuvarlanmış toplamı kapat |
| `tc_name` | varchar | 140 | Koşullar |
| `terms` | longtext |  | Şartlar ve koşullar |
| `status` | varchar | 140 | Durum (`Draft` Taslak, `Partly Billed` Kısmen faturalandı, `To Bill` Faturalanacak, `Completed` Tamamlandı, `Return` İade, `Return Issued` İade kesildi, `Cancelled` İptal edildi, `Closed` Kapatıldı) |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `range` | varchar | 140 | Aralık |
| `project` | varchar | 140 | Proje |
| `per_billed` | decimal | 21,9 | Faturalanan tutar yüzdesi |
| `auto_repeat` | varchar | 140 | Otomatik tekrar kaydı |
| `letter_head` | varchar | 140 | Antet |
| `select_print_heading` | varchar | 140 | Baskı başlığı |
| `language` | varchar | 140 | Baskı dili |
| `group_same_items` | tinyint |  | Aynı stokları grupla |
| `instructions` | text |  | Yönergeler |
| `remarks` | text |  | Açıklamalar |
| `transporter_name` | varchar | 140 | Nakliyeci adı |
| `lr_no` | varchar | 140 | Taşıt plakası |
| `lr_date` | date |  | Taşıt tarihi |
| `is_internal_supplier` | tinyint |  | Grup içi tedarikçi mi? |
| `inter_company_reference` | varchar | 140 | Şirketler arası bağlantı |
| `scan_barcode` | varchar | 140 | Barkod okutma alanı |
| `billing_address` | varchar | 140 | Fatura adresi |
| `billing_address_display` | longtext |  | Fatura adresi |
| `apply_putaway_rule` | tinyint |  | Yerleştirme kuralını uygula |
| `per_returned` | decimal | 21,9 | İade edilen yüzde |
| `set_from_warehouse` | varchar | 140 | Çıkış deposunu toplu ata |
| `represents_company` | varchar | 140 | Temsil ettiği şirket |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `is_old_subcontracting_flow` | tinyint |  | Eski fason yapısı mı? |
| `incoterm` | varchar | 140 | Teslim şekli (Incoterm) |
| `named_place` | varchar | 140 | Teslim yeri |
| `subcontracting_receipt` | varchar | 140 | Fason kabulü |
| `dispatch_address` | varchar | 140 | Sevk adresi şablonu |
| `dispatch_address_display` | longtext |  | Sevk adresi |
| `title` | varchar | 140 | Başlık |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `supplier` | [`tabSupplier`](08-satinalma.md#tabsupplier) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `return_against` | [`tabPurchase Receipt`](#tabpurchase-receipt) | name ile eşleşir |
| `supplier_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | name ile eşleşir |
| `shipping_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `buying_price_list` | [`tabPrice List`](05-fiyat-iskonto.md#tabprice-list) | name ile eşleşir |
| `price_list_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `set_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `rejected_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `supplier_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `tax_category` | [`tabTax Category`](02-fatura-vergi.md#tabtax-category) | name ile eşleşir |
| `shipping_rule` | [`tabShipping Rule`](05-fiyat-iskonto.md#tabshipping-rule) | name ile eşleşir |
| `taxes_and_charges` | [`tabPurchase Taxes and Charges Template`](02-fatura-vergi.md#tabpurchase-taxes-and-charges-template) | name ile eşleşir |
| `tc_name` | [`tabTerms and Conditions`](06-satis.md#tabterms-and-conditions) | name ile eşleşir |
| `amended_from` | [`tabPurchase Receipt`](#tabpurchase-receipt) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `auto_repeat` | [`tabAuto Repeat`](19-sistem.md#tabauto-repeat) | name ile eşleşir |
| `letter_head` | [`tabLetter Head`](18-adres-iletisim.md#tabletter-head) | name ile eşleşir |
| `inter_company_reference` | [`tabDelivery Note`](#tabdelivery-note) | name ile eşleşir |
| `billing_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `set_from_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `represents_company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `incoterm` | [`tabIncoterm`](#tabincoterm) | name ile eşleşir |
| `subcontracting_receipt` | [`tabSubcontracting Receipt`](13-fason.md#tabsubcontracting-receipt) | name ile eşleşir |
| `dispatch_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `name` | [`tabPurchase Receipt Item`](#tabpurchase-receipt-item) | parent ile eşleşir, parentfield = 'items' |
| `name` | [`tabPricing Rule Detail`](05-fiyat-iskonto.md#tabpricing-rule-detail) | parent ile eşleşir, parentfield = 'pricing_rules' |
| `name` | [`tabPurchase Receipt Item Supplied`](08-satinalma.md#tabpurchase-receipt-item-supplied) | parent ile eşleşir, parentfield = 'supplied_items' |
| `name` | [`tabPurchase Taxes and Charges`](02-fatura-vergi.md#tabpurchase-taxes-and-charges) | parent ile eşleşir, parentfield = 'taxes' |
| `name` | [`tabItem Wise Tax Detail`](02-fatura-vergi.md#tabitem-wise-tax-detail) | parent ile eşleşir, parentfield = 'item_wise_tax_details' |

## tabPurchase Receipt Item

Alış irsaliyesinin stok satırları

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
| `item_code` | varchar | 140 | Stok kodu |
| `supplier_part_no` | varchar | 140 | Tedarikçinin parça numarası |
| `item_name` | varchar | 140 | Stok adı |
| `description` | longtext |  | Açıklama |
| `image` | text |  | Resim |
| `received_qty` | decimal | 21,9 | Teslim alınan toplam miktar |
| `qty` | decimal | 21,9 | Kabul edilen miktar toplamı |
| `rejected_qty` | decimal | 21,9 | Reddedilen toplam miktar |
| `uom` | varchar | 140 | Birim |
| `stock_uom` | varchar | 140 | Stok birimi |
| `conversion_factor` | decimal | 21,9 | Çevrim katsayısı |
| `retain_sample` | tinyint |  | Numune sakla |
| `sample_quantity` | int |  | Numune miktarı |
| `price_list_rate` | decimal | 21,9 | Liste fiyatı |
| `discount_percentage` | decimal | 21,9 | Liste fiyatına uygulanan indirim yüzdesi |
| `discount_amount` | decimal | 21,9 | İndirim tutarı |
| `base_price_list_rate` | decimal | 21,9 | Liste fiyatı (şirket para birimi) |
| `rate` | decimal | 21,9 | Birim fiyat |
| `amount` | decimal | 21,9 | Tutar |
| `base_rate` | decimal | 21,9 | Birim fiyat (şirket para birimi) |
| `base_amount` | decimal | 21,9 | Tutar (şirket para birimi) |
| `pricing_rules` | text |  | Fiyat kuralları |
| `is_free_item` | tinyint |  | Bedelsiz mi? |
| `net_rate` | decimal | 21,9 | Net fiyat |
| `net_amount` | decimal | 21,9 | Net tutar |
| `base_net_rate` | decimal | 21,9 | Net fiyat (şirket para birimi) |
| `base_net_amount` | decimal | 21,9 | Net tutar (şirket para birimi) |
| `weight_per_unit` | decimal | 21,9 | Birim başına ağırlık |
| `total_weight` | decimal | 21,9 | Toplam ağırlık |
| `weight_uom` | varchar | 140 | Ağırlık birimi |
| `warehouse` | varchar | 140 | Kabul deposu |
| `rejected_warehouse` | varchar | 140 | Ret deposu |
| `quality_inspection` | varchar | 140 | Kalite muayenesi |
| `is_fixed_asset` | tinyint |  | Sabit kıymet mi? |
| `purchase_order` | varchar | 140 | Satınalma siparişi |
| `schedule_date` | date |  | İstenen tarih |
| `stock_qty` | decimal | 21,9 | Kabul edilen miktar (stok biriminde) |
| `item_tax_template` | varchar | 140 | Stok vergi şablonu |
| `project` | varchar | 140 | Proje |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `purchase_order_item` | varchar | 140 | Satınalma siparişi satırı |
| `allow_zero_valuation_rate` | tinyint |  | Sıfır değerleme fiyatına izin ver |
| `bom` | varchar | 140 | Ürün ağacı (BOM) |
| `include_exploded_items` | tinyint |  | Alt malzemeleri açarak dahil et |
| `billed_amt` | decimal | 21,9 | Fatura edilen tutar |
| `landed_cost_voucher_amount` | decimal | 21,9 | Ek alış maliyeti tutarı |
| `brand` | varchar | 140 | Marka |
| `item_group` | varchar | 140 | Stok grubu |
| `rm_supp_cost` | decimal | 21,9 | Verilen hammaddenin maliyeti |
| `item_tax_amount` | decimal | 21,9 | Değere dahil edilen vergi tutarı |
| `valuation_rate` | decimal | 21,9 | Değerleme fiyatı |
| `item_tax_rate` | longtext |  | Stokun vergi oranı |
| `page_break` | tinyint |  | Sayfa sonu |
| `material_request` | varchar | 140 | Malzeme talebi |
| `material_request_item` | varchar | 140 | Malzeme talebi satırı |
| `expense_account` | varchar | 140 | Gider hesabı |
| `manufacturer` | varchar | 140 | Üretici |
| `manufacturer_part_no` | varchar | 140 | Üretici parça numarası |
| `asset_location` | varchar | 140 | Varlığın yeri |
| `asset_category` | varchar | 140 | Varlık kategorisi |
| `from_warehouse` | varchar | 140 | Çıkış deposu |
| `purchase_receipt_item` | varchar | 140 | Alış irsaliyesi satırı |
| `putaway_rule` | varchar | 140 | Yerleştirme kuralı |
| `returned_qty` | decimal | 21,9 | İade edilen miktar (stok biriminde) |
| `received_stock_qty` | decimal | 21,9 | Teslim alınan miktar (stok biriminde) |
| `stock_uom_rate` | decimal | 21,9 | Stok birimi fiyatı |
| `delivery_note_item` | varchar | 140 | Satış irsaliyesi satırı |
| `delivery_note_packed_item` | varchar | 140 | İrsaliyenin paket satırı |
| `margin_type` | varchar | 140 | Marj türü (`Percentage` Yüzde, `Amount` Tutar) |
| `margin_rate_or_amount` | decimal | 21,9 | Marj oranı veya tutarı |
| `rate_with_margin` | decimal | 21,9 | Marjlı fiyat |
| `base_rate_with_margin` | decimal | 21,9 | Marjlı fiyat (şirket para birimi) |
| `purchase_invoice` | varchar | 140 | Alış faturası |
| `purchase_invoice_item` | varchar | 140 | Alış faturası satırı |
| `product_bundle` | varchar | 140 | Ürün paketi |
| `provisional_expense_account` | varchar | 140 | Karşılık gideri hesabı |
| `has_item_scanned` | tinyint |  | Stok okutuldu mu? |
| `serial_and_batch_bundle` | varchar | 140 | Seri ve parti paketi |
| `serial_no` | text |  | Seri numarası |
| `rejected_serial_no` | text |  | Reddedilen seri numaraları |
| `batch_no` | varchar | 140 | Parti numarası |
| `rejected_serial_and_batch_bundle` | varchar | 140 | Reddedilen seri ve parti paketi |
| `wip_composite_asset` | varchar | 140 | Yapılmakta olan bileşik varlık |
| `sales_order` | varchar | 140 | Satış siparişi |
| `sales_order_item` | varchar | 140 | Satış siparişi satırı |
| `subcontracting_receipt_item` | varchar | 140 | Fason kabulü satırı |
| `use_serial_batch_fields` | tinyint |  | Seri ve parti alanlarını kullan |
| `return_qty_from_rejected_warehouse` | tinyint |  | Ret deposundan iade edilen miktar |
| `sales_incoming_rate` | decimal | 21,9 | Satışın giriş maliyeti |
| `distributed_discount_amount` | decimal | 21,9 | Satıra dağıtılan indirim |
| `mapped_additional_discount_amount` | decimal | 21,9 | Stok birimi başına ek indirim |
| `amount_difference_with_purchase_invoice` | decimal | 21,9 | Alış faturasıyla tutar farkı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabPurchase Receipt`](#tabpurchase-receipt) | name ile eşleşir, parenttype = 'Purchase Receipt' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `weight_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `rejected_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `quality_inspection` | [`tabQuality Inspection`](11-kalite.md#tabquality-inspection) | name ile eşleşir |
| `purchase_order` | [`tabPurchase Order`](08-satinalma.md#tabpurchase-order) | name ile eşleşir |
| `item_tax_template` | [`tabItem Tax Template`](02-fatura-vergi.md#tabitem-tax-template) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `bom` | [`tabBOM`](12-uretim.md#tabbom) | name ile eşleşir |
| `brand` | [`tabBrand`](09-stok-tanim.md#tabbrand) | name ile eşleşir |
| `item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | name ile eşleşir |
| `material_request` | [`tabMaterial Request`](#tabmaterial-request) | name ile eşleşir |
| `expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `manufacturer` | [`tabManufacturer`](09-stok-tanim.md#tabmanufacturer) | name ile eşleşir |
| `asset_location` | [`tabLocation`](14-duran-varlik.md#tablocation) | name ile eşleşir |
| `asset_category` | [`tabAsset Category`](14-duran-varlik.md#tabasset-category) | name ile eşleşir |
| `from_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `putaway_rule` | [`tabPutaway Rule`](#tabputaway-rule) | name ile eşleşir |
| `purchase_invoice` | [`tabPurchase Invoice`](02-fatura-vergi.md#tabpurchase-invoice) | name ile eşleşir |
| `product_bundle` | [`tabProduct Bundle`](06-satis.md#tabproduct-bundle) | name ile eşleşir |
| `provisional_expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `serial_and_batch_bundle` | [`tabSerial and Batch Bundle`](#tabserial-and-batch-bundle) | name ile eşleşir |
| `batch_no` | [`tabBatch`](#tabbatch) | name ile eşleşir |
| `rejected_serial_and_batch_bundle` | [`tabSerial and Batch Bundle`](#tabserial-and-batch-bundle) | name ile eşleşir |
| `wip_composite_asset` | [`tabAsset`](14-duran-varlik.md#tabasset) | name ile eşleşir |
| `sales_order` | [`tabSales Order`](06-satis.md#tabsales-order) | name ile eşleşir |

## tabDelivery Note

Satış irsaliyesi (sevk)

> `name` numara serisinden gelir, örnek seri: `MAT-DN-.YYYY.-`

> Sürüm 15 içinde olmayan alanlar: `delivery_trip`, `utm_medium`, `utm_content`, `utm_source`, `utm_campaign`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `naming_series` | varchar | 140 | Belge serisi |
| `customer` | varchar | 140 | Müşteri |
| `customer_name` | varchar | 140 | Müşteri adı |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `company` | varchar | 140 | Şirket |
| `posting_date` | date |  | Tarih |
| `posting_time` | time | 6 | Kayıt saati |
| `set_posting_time` | tinyint |  | Kayıt tarihini ve saatini elle gir |
| `is_return` | tinyint |  | İade mi? |
| `issue_credit_note` | tinyint |  | Alacak dekontu kes |
| `return_against` | varchar | 140 | İade edilen satış irsaliyesi |
| `po_no` | text |  | Müşterinin satınalma siparişi numarası |
| `po_date` | date |  | Müşterinin satınalma siparişi tarihi |
| `shipping_address_name` | varchar | 140 | Teslimat adresi bilgisi |
| `shipping_address` | longtext |  | Teslimat adresi bilgisi |
| `contact_person` | varchar | 140 | İlgili kişi (görünen ad) |
| `contact_display` | text |  | İlgili kişi |
| `contact_mobile` | text |  | Cep numarası |
| `contact_email` | varchar | 140 | İlgili kişinin e-postası |
| `customer_address` | varchar | 140 | Fatura adresi adı |
| `tax_id` | varchar | 140 | Vergi numarası |
| `address_display` | longtext |  | Fatura adresi |
| `company_address` | varchar | 140 | Şirket adresi adı |
| `company_address_display` | longtext |  | Şirket adresi |
| `currency` | varchar | 140 | Para birimi |
| `conversion_rate` | decimal | 21,9 | Döviz kuru |
| `selling_price_list` | varchar | 140 | Fiyat listesi |
| `price_list_currency` | varchar | 140 | Fiyat listesinin para birimi |
| `plc_conversion_rate` | decimal | 21,9 | Fiyat listesi kuru |
| `ignore_pricing_rule` | tinyint |  | Fiyat kuralını uygulama |
| `set_warehouse` | varchar | 140 | Kaynak depoyu toplu ata |
| `scan_barcode` | varchar | 140 | Barkod okutma alanı |
| `total_qty` | decimal | 21,9 | Toplam miktar |
| `base_total` | decimal | 21,9 | Toplam (şirket para birimi) |
| `base_net_total` | decimal | 21,9 | Net toplam (şirket para birimi) |
| `total` | decimal | 21,9 | Toplam |
| `net_total` | decimal | 21,9 | Net toplam |
| `total_net_weight` | decimal | 21,9 | Toplam net ağırlık |
| `tax_category` | varchar | 140 | Vergi kategorisi |
| `shipping_rule` | varchar | 140 | Kargo kuralı |
| `taxes_and_charges` | varchar | 140 | Satış vergi ve masraf şablonu |
| `other_charges_calculation` | longtext |  | Vergi ve masraf hesabı |
| `base_total_taxes_and_charges` | decimal | 21,9 | Vergi ve masraflar toplamı (şirket para birimi) |
| `total_taxes_and_charges` | decimal | 21,9 | Vergi ve masraflar toplamı |
| `apply_discount_on` | varchar | 140 | Ek indirimin uygulanacağı tutar (`Grand Total` Genel toplam, `Net Total` Net toplam) |
| `base_discount_amount` | decimal | 21,9 | Ek indirim tutarı (şirket para birimi) |
| `additional_discount_percentage` | decimal | 21,9 | Ek indirim yüzdesi |
| `discount_amount` | decimal | 21,9 | Ek indirim tutarı |
| `base_grand_total` | decimal | 21,9 | Genel toplam |
| `base_rounding_adjustment` | decimal | 21,9 | Yuvarlama düzeltmesi |
| `base_rounded_total` | decimal | 21,9 | Yuvarlanmış toplam |
| `base_in_words` | varchar | 240 | Yazıyla |
| `grand_total` | decimal | 21,9 | Genel toplam |
| `rounding_adjustment` | decimal | 21,9 | Yuvarlama düzeltmesi |
| `rounded_total` | decimal | 21,9 | Yuvarlanmış toplam |
| `in_words` | varchar | 240 | Yazıyla |
| `tc_name` | varchar | 140 | Koşullar |
| `terms` | longtext |  | Şartlar ve koşulların ayrıntısı |
| `transporter` | varchar | 140 | Nakliyeci |
| `driver` | varchar | 140 | Sürücü |
| `lr_no` | varchar | 140 | Taşıma belgesinin numarası |
| `vehicle_no` | varchar | 140 | Taşıt numarası |
| `transporter_name` | varchar | 140 | Nakliyeci adı |
| `driver_name` | varchar | 140 | Sürücü adı |
| `lr_date` | date |  | Taşıma belgesinin tarihi |
| `project` | varchar | 140 | Proje |
| `per_billed` | decimal | 21,9 | Faturalanan tutar yüzdesi |
| `customer_group` | varchar | 140 | Müşteri grubu |
| `territory` | varchar | 140 | Bölge |
| `letter_head` | varchar | 140 | Antet |
| `select_print_heading` | varchar | 140 | Baskı başlığı |
| `language` | varchar | 140 | Baskı dili |
| `print_without_amount` | tinyint |  | Tutarsız yazdır |
| `group_same_items` | tinyint |  | Aynı stokları grupla |
| `status` | varchar | 140 | Durum (`Draft` Taslak, `To Bill` Faturalanacak, `Partially Billed` Kısmen faturalandı, `Completed` Tamamlandı, `Return` İade, `Return Issued` İade kesildi, `Cancelled` İptal edildi, `Closed` Kapatıldı) |
| `per_installed` | decimal | 21,9 | Kurulan yüzde |
| `installation_status` | varchar | 140 | Kurulum durumu |
| `excise_page` | varchar | 140 | Özel tüketim defteri sayfa numarası |
| `instructions` | text |  | Yönergeler |
| `auto_repeat` | varchar | 140 | Otomatik tekrar kaydı |
| `sales_partner` | varchar | 140 | Satış ortağı |
| `commission_rate` | decimal | 21,9 | Komisyon yüzdesi |
| `total_commission` | decimal | 21,9 | Toplam komisyon |
| `is_internal_customer` | tinyint |  | Grup içi müşteri mi? |
| `inter_company_reference` | varchar | 140 | Şirketler arası bağlantı |
| `per_returned` | decimal | 21,9 | İade edilen yüzde |
| `set_target_warehouse` | varchar | 140 | Hedef depoyu toplu ata |
| `represents_company` | varchar | 140 | Temsil ettiği şirket |
| `disable_rounded_total` | tinyint |  | Yuvarlanmış toplamı kapat |
| `dispatch_address_name` | varchar | 140 | Sevk adresi adı |
| `dispatch_address` | longtext |  | Sevk adresi |
| `amount_eligible_for_commission` | decimal | 21,9 | Komisyona esas tutar |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `incoterm` | varchar | 140 | Teslim şekli (Incoterm) |
| `named_place` | varchar | 140 | Teslim yeri |
| `delivery_trip` | varchar | 140 | Teslimat seferi |
| `utm_medium` | varchar | 140 | İletişim yolu |
| `utm_content` | varchar | 140 | İçerik |
| `utm_source` | varchar | 140 | Kaynak |
| `utm_campaign` | varchar | 140 | Kampanya |
| `company_contact_person` | varchar | 140 | Şirketteki ilgili kişi |
| `title` | varchar | 140 | Başlık |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | name ile eşleşir |
| `amended_from` | [`tabDelivery Note`](#tabdelivery-note) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `return_against` | [`tabDelivery Note`](#tabdelivery-note) | name ile eşleşir |
| `shipping_address_name` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | name ile eşleşir |
| `customer_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `company_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `selling_price_list` | [`tabPrice List`](05-fiyat-iskonto.md#tabprice-list) | name ile eşleşir |
| `price_list_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `set_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `tax_category` | [`tabTax Category`](02-fatura-vergi.md#tabtax-category) | name ile eşleşir |
| `shipping_rule` | [`tabShipping Rule`](05-fiyat-iskonto.md#tabshipping-rule) | name ile eşleşir |
| `taxes_and_charges` | [`tabSales Taxes and Charges Template`](02-fatura-vergi.md#tabsales-taxes-and-charges-template) | name ile eşleşir |
| `tc_name` | [`tabTerms and Conditions`](06-satis.md#tabterms-and-conditions) | name ile eşleşir |
| `transporter` | [`tabSupplier`](08-satinalma.md#tabsupplier) | name ile eşleşir |
| `driver` | [`tabDriver`](#tabdriver) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `customer_group` | [`tabCustomer Group`](06-satis.md#tabcustomer-group) | name ile eşleşir |
| `territory` | [`tabTerritory`](06-satis.md#tabterritory) | name ile eşleşir |
| `letter_head` | [`tabLetter Head`](18-adres-iletisim.md#tabletter-head) | name ile eşleşir |
| `language` | [`tabLanguage`](18-adres-iletisim.md#tablanguage) | name ile eşleşir |
| `auto_repeat` | [`tabAuto Repeat`](19-sistem.md#tabauto-repeat) | name ile eşleşir |
| `sales_partner` | [`tabSales Partner`](06-satis.md#tabsales-partner) | name ile eşleşir |
| `inter_company_reference` | [`tabPurchase Receipt`](#tabpurchase-receipt) | name ile eşleşir |
| `set_target_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `represents_company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `dispatch_address_name` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `incoterm` | [`tabIncoterm`](#tabincoterm) | name ile eşleşir |
| `delivery_trip` | [`tabDelivery Trip`](#tabdelivery-trip) | name ile eşleşir |
| `company_contact_person` | [`tabContact`](18-adres-iletisim.md#tabcontact) | name ile eşleşir |
| `name` | [`tabDelivery Note Item`](#tabdelivery-note-item) | parent ile eşleşir, parentfield = 'items' |
| `name` | [`tabPricing Rule Detail`](05-fiyat-iskonto.md#tabpricing-rule-detail) | parent ile eşleşir, parentfield = 'pricing_rules' |
| `name` | [`tabPacked Item`](#tabpacked-item) | parent ile eşleşir, parentfield = 'packed_items' |
| `name` | [`tabSales Taxes and Charges`](02-fatura-vergi.md#tabsales-taxes-and-charges) | parent ile eşleşir, parentfield = 'taxes' |
| `name` | [`tabSales Team`](06-satis.md#tabsales-team) | parent ile eşleşir, parentfield = 'sales_team' |
| `name` | [`tabItem Wise Tax Detail`](02-fatura-vergi.md#tabitem-wise-tax-detail) | parent ile eşleşir, parentfield = 'item_wise_tax_details' |

## tabDelivery Note Item

Satış irsaliyesinin stok satırları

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
| `item_code` | varchar | 140 | Stok kodu |
| `item_name` | varchar | 140 | Stok adı |
| `customer_item_code` | varchar | 140 | Müşterinin stok kodu |
| `description` | longtext |  | Açıklama |
| `image` | text |  | Resim |
| `qty` | decimal | 21,9 | Toplam miktar değeri |
| `stock_uom` | varchar | 140 | Stok birimi |
| `uom` | varchar | 140 | Birim |
| `conversion_factor` | decimal | 21,9 | Birim çevrim katsayısı |
| `stock_qty` | decimal | 21,9 | Miktar (stok biriminde) |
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
| `base_rate` | decimal | 21,9 | Birim fiyat (şirket para birimi) |
| `base_amount` | decimal | 21,9 | Tutar (şirket para birimi) |
| `pricing_rules` | text |  | Fiyat kuralları |
| `is_free_item` | tinyint |  | Bedelsiz mi? |
| `net_rate` | decimal | 21,9 | Net fiyat |
| `net_amount` | decimal | 21,9 | Net tutar |
| `base_net_rate` | decimal | 21,9 | Net fiyat (şirket para birimi) |
| `base_net_amount` | decimal | 21,9 | Net tutar (şirket para birimi) |
| `weight_per_unit` | decimal | 21,9 | Birim başına ağırlık |
| `total_weight` | decimal | 21,9 | Toplam ağırlık |
| `weight_uom` | varchar | 140 | Ağırlık birimi |
| `warehouse` | varchar | 140 | Depo |
| `target_warehouse` | varchar | 140 | Hedef depo |
| `quality_inspection` | varchar | 140 | Kalite muayenesi |
| `actual_qty` | decimal | 21,9 | Miktar (depo) |
| `actual_batch_qty` | decimal | 21,9 | Çıkış deposundaki kullanılabilir parti miktarı |
| `item_group` | varchar | 140 | Stok grubu |
| `brand` | varchar | 140 | Marka adı |
| `item_tax_rate` | text |  | Stokun vergi oranı |
| `expense_account` | varchar | 140 | Gider hesabı |
| `item_tax_template` | varchar | 140 | Stok vergi şablonu |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `allow_zero_valuation_rate` | tinyint |  | Sıfır değerleme fiyatına izin ver |
| `against_sales_order` | varchar | 140 | Bağlı satış siparişi |
| `against_sales_invoice` | varchar | 140 | Bağlı satış faturası |
| `so_detail` | varchar | 140 | Bağlı satış siparişi satırı |
| `si_detail` | varchar | 140 | Bağlı satış faturası satırı |
| `installed_qty` | decimal | 21,9 | Kurulan miktar |
| `billed_amt` | decimal | 21,9 | Fatura edilen tutar |
| `page_break` | tinyint |  | Sayfa sonu |
| `project` | varchar | 140 | Proje |
| `dn_detail` | varchar | 140 | Bağlı irsaliye satırı |
| `returned_qty` | decimal | 21,9 | İade edilen miktar (stok biriminde) |
| `incoming_rate` | decimal | 21,9 | Giriş birim maliyeti |
| `stock_uom_rate` | decimal | 21,9 | Stok birimi fiyatı |
| `grant_commission` | tinyint |  | Komisyon ver |
| `pick_list_item` | varchar | 140 | Toplama listesi satırı |
| `purchase_order` | varchar | 140 | Satınalma siparişi |
| `purchase_order_item` | varchar | 140 | Satınalma siparişi satırı |
| `has_item_scanned` | tinyint |  | Stok okutuldu mu? |
| `material_request` | varchar | 140 | Malzeme talebi |
| `material_request_item` | varchar | 140 | Malzeme talebi satırı |
| `received_qty` | decimal | 21,9 | Teslim alınan miktar |
| `packed_qty` | decimal | 21,9 | Paketlenen miktar |
| `serial_and_batch_bundle` | varchar | 140 | Seri ve parti paketi |
| `serial_no` | text |  | Seri numarası |
| `batch_no` | varchar | 140 | Parti numarası |
| `use_serial_batch_fields` | tinyint |  | Seri ve parti alanlarını kullan |
| `distributed_discount_amount` | decimal | 21,9 | Satıra dağıtılan indirim |
| `mapped_additional_discount_amount` | decimal | 21,9 | Stok birimi başına ek indirim |
| `company_total_stock` | decimal | 21,9 | Miktar (şirket) |
| `against_pick_list` | varchar | 140 | Bağlı toplama listesi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabDelivery Note`](#tabdelivery-note) | name ile eşleşir, parenttype = 'Delivery Note' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `weight_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `target_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `quality_inspection` | [`tabQuality Inspection`](11-kalite.md#tabquality-inspection) | name ile eşleşir |
| `item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | name ile eşleşir |
| `brand` | [`tabBrand`](09-stok-tanim.md#tabbrand) | name ile eşleşir |
| `expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `item_tax_template` | [`tabItem Tax Template`](02-fatura-vergi.md#tabitem-tax-template) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `against_sales_order` | [`tabSales Order`](06-satis.md#tabsales-order) | name ile eşleşir |
| `against_sales_invoice` | [`tabSales Invoice`](02-fatura-vergi.md#tabsales-invoice) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `purchase_order` | [`tabPurchase Order`](08-satinalma.md#tabpurchase-order) | name ile eşleşir |
| `material_request` | [`tabMaterial Request`](#tabmaterial-request) | name ile eşleşir |
| `serial_and_batch_bundle` | [`tabSerial and Batch Bundle`](#tabserial-and-batch-bundle) | name ile eşleşir |
| `batch_no` | [`tabBatch`](#tabbatch) | name ile eşleşir |
| `against_pick_list` | [`tabPick List`](#tabpick-list) | name ile eşleşir |

## tabPacked Item

Satış belgelerindeki ürün paketinin bileşenleri

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

> Sürüm 15 içinde olmayan alanlar: `sales_order_packed_item`, `return_against_packed_item`, `requested_qty`, `reserve_stock`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `parent` | varchar | 140 | Bağlı olduğu kaydın adı |
| `parenttype` | varchar | 140 | Bağlı olduğu belge türü |
| `parentfield` | varchar | 140 | Üst belgedeki satır alanının adı |
| `idx` | int |  | Satır sırası |
| `parent_item` | varchar | 140 | Üst stok |
| `item_code` | varchar | 140 | Stok kodu |
| `item_name` | varchar | 140 | Stok adı |
| `description` | longtext |  | Açıklama |
| `warehouse` | varchar | 140 | Çıkış deposu |
| `target_warehouse` | varchar | 140 | Giriş deposu (isteğe bağlı) |
| `qty` | decimal | 21,9 | Miktar |
| `serial_no` | text |  | Seri numarası |
| `batch_no` | varchar | 140 | Parti numarası |
| `actual_qty` | decimal | 21,9 | Gerçek miktar |
| `projected_qty` | decimal | 21,9 | Öngörülen miktar |
| `uom` | varchar | 140 | Birim |
| `page_break` | tinyint |  | Sayfa sonu |
| `prevdoc_doctype` | varchar | 140 | Önceki belge türü |
| `parent_detail_docname` | varchar | 140 | Üst satırın adı |
| `sales_order_packed_item` | varchar | 140 | Satış siparişinin paket satırı |
| `return_against_packed_item` | varchar | 140 | İade edilen paket satırı |
| `actual_batch_qty` | decimal | 21,9 | Partinin gerçek miktarı |
| `incoming_rate` | decimal | 21,9 | Giriş birim maliyeti |
| `conversion_factor` | decimal | 21,9 | Çevrim katsayısı |
| `rate` | decimal | 21,9 | Birim fiyat |
| `ordered_qty` | decimal | 21,9 | Sipariş edilen miktar |
| `picked_qty` | decimal | 21,9 | Toplanan miktar |
| `packed_qty` | decimal | 21,9 | Paketlenen miktar |
| `received_qty` | decimal | 21,9 | Teslim alınan miktar |
| `serial_and_batch_bundle` | varchar | 140 | Seri ve parti paketi |
| `use_serial_batch_fields` | tinyint |  | Seri ve parti alanlarını kullan |
| `delivered_by_supplier` | tinyint |  | Tedarikçi müşteriye teslim ediyor |
| `requested_qty` | decimal | 21,9 | Talep edilen miktar |
| `reserve_stock` | tinyint |  | Stoku rezerve et |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabPOS Invoice`](04-perakende.md#tabpos-invoice) | name ile eşleşir, parenttype = 'POS Invoice' |
| `parent` | [`tabSales Invoice`](02-fatura-vergi.md#tabsales-invoice) | name ile eşleşir, parenttype = 'Sales Invoice' |
| `parent` | [`tabQuotation`](06-satis.md#tabquotation) | name ile eşleşir, parenttype = 'Quotation' |
| `parent` | [`tabSales Order`](06-satis.md#tabsales-order) | name ile eşleşir, parenttype = 'Sales Order' |
| `parent` | [`tabDelivery Note`](#tabdelivery-note) | name ile eşleşir, parenttype = 'Delivery Note' |
| `parent_item` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `target_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `batch_no` | [`tabBatch`](#tabbatch) | name ile eşleşir |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `serial_and_batch_bundle` | [`tabSerial and Batch Bundle`](#tabserial-and-batch-bundle) | name ile eşleşir |

## tabStock Reconciliation

Sayım ve stok düzeltme fişi

> `name` numara serisinden gelir, örnek seri: `MAT-RECO-.YYYY.-`

> Sürüm 15 içinde olmayan alanlar: `is_made_from_valuation_comparison`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `naming_series` | varchar | 140 | Belge serisi |
| `company` | varchar | 140 | Şirket |
| `purpose` | varchar | 140 | İşlemin amacı (`Opening Stock` Açılış stoku, `Stock Reconciliation` Sayım fişi, `Adjustment Entry` Düzeltme kaydı) |
| `is_made_from_valuation_comparison` | tinyint |  | Stok değerleme karşılaştırmasından oluştu |
| `posting_date` | date |  | Kayıt tarihi |
| `posting_time` | time | 6 | Kayıt saati |
| `set_posting_time` | tinyint |  | Kayıt tarihini ve saatini elle gir |
| `expense_account` | varchar | 140 | Fark hesabı |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `difference_amount` | decimal | 21,9 | Fark tutarı |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `scan_barcode` | varchar | 140 | Barkod okutma alanı |
| `scan_mode` | tinyint |  | Okutma kipi |
| `set_warehouse` | varchar | 140 | Varsayılan depo |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `amended_from` | [`tabStock Reconciliation`](#tabstock-reconciliation) | name ile eşleşir |
| `set_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `name` | [`tabStock Reconciliation Item`](#tabstock-reconciliation-item) | parent ile eşleşir, parentfield = 'items' |

## tabStock Reconciliation Item

Sayım fişinin satırları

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
| `barcode` | varchar | 140 | Barkod |
| `item_code` | varchar | 140 | Stok kodu |
| `item_name` | varchar | 140 | Stok adı |
| `warehouse` | varchar | 140 | Depo |
| `qty` | decimal | 21,9 | Toplam miktar değeri |
| `stock_uom` | varchar | 140 | Stok birimi |
| `valuation_rate` | decimal | 21,9 | Değerleme fiyatı |
| `amount` | decimal | 21,9 | Tutar |
| `serial_no` | longtext |  | Seri numarası |
| `current_qty` | decimal | 21,9 | Kayıtlı miktar |
| `current_serial_no` | longtext |  | Kayıtlı seri numaraları |
| `current_valuation_rate` | decimal | 21,9 | Kayıtlı değerleme fiyatı |
| `current_amount` | decimal | 21,9 | Kayıtlı tutar |
| `quantity_difference` | varchar | 140 | Miktar farkı |
| `amount_difference` | decimal | 21,9 | Tutar farkı |
| `batch_no` | varchar | 140 | Parti numarası |
| `allow_zero_valuation_rate` | tinyint |  | Sıfır değerleme fiyatına izin ver |
| `has_item_scanned` | varchar | 140 | Stok okutuldu mu? |
| `serial_and_batch_bundle` | varchar | 140 | Seri veya parti paketi |
| `current_serial_and_batch_bundle` | varchar | 140 | Kayıtlı seri veya parti paketi |
| `item_group` | varchar | 140 | Stok grubu |
| `use_serial_batch_fields` | tinyint |  | Seri ve parti alanlarını kullan |
| `reconcile_all_serial_batch` | tinyint |  | Bütün seri ve partileri say |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabStock Reconciliation`](#tabstock-reconciliation) | name ile eşleşir, parenttype = 'Stock Reconciliation' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `batch_no` | [`tabBatch`](#tabbatch) | name ile eşleşir |
| `serial_and_batch_bundle` | [`tabSerial and Batch Bundle`](#tabserial-and-batch-bundle) | name ile eşleşir |
| `current_serial_and_batch_bundle` | [`tabSerial and Batch Bundle`](#tabserial-and-batch-bundle) | name ile eşleşir |
| `item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | name ile eşleşir |

## tabStock Reservation Entry

Stok rezervasyonları

> `name` numara serisinden gelir, örnek seri: `MAT-SRE-.YYYY.-.#####`

> Sürüm 15 içinde olmayan alanlar: `consumed_qty`, `transferred_qty`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `item_code` | varchar | 140 | Stok kodu |
| `warehouse` | varchar | 140 | Depo |
| `voucher_type` | varchar | 140 | Fiş türü (`Sales Order` Satış siparişi, `Work Order` İş emri, `Subcontracting Inward Order` Fason giriş siparişi, `Production Plan` Üretim planı, `Subcontracting Order` Fason siparişi) |
| `voucher_no` | varchar | 140 | Fiş numarası; belge türü `voucher_type` alanında |
| `voucher_detail_no` | varchar | 140 | Fiş satırının numarası |
| `stock_uom` | varchar | 140 | Stok birimi |
| `project` | varchar | 140 | Proje |
| `company` | varchar | 140 | Şirket |
| `reserved_qty` | decimal | 21,9 | Rezerve miktar |
| `status` | varchar | 140 | Durum (`Draft` Taslak, `Partially Reserved` Kısmen rezerve edildi, `Reserved` Rezerve edildi, `Partially Delivered` Kısmen teslim edildi, `Partially Used` Kısmen kullanıldı, `Delivered` Teslim edildi, `Cancelled` İptal edildi, `Closed` Kapatıldı) |
| `delivered_qty` | decimal | 21,9 | Teslim edilen miktar |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `available_qty` | decimal | 21,9 | Rezerve edilebilecek miktar |
| `voucher_qty` | decimal | 21,9 | Fiş miktarı |
| `has_serial_no` | tinyint |  | Seri numarası takibi var |
| `has_batch_no` | tinyint |  | Parti takibi var |
| `reservation_based_on` | varchar | 140 | Rezervasyonun esası (`Qty` Miktar, `Serial and Batch` Seri ve parti) |
| `from_voucher_type` | varchar | 140 | Kaynak fişin türü (`Pick List` Toplama listesi, `Purchase Receipt` Alış irsaliyesi, `Stock Entry` Stok fişi, `Work Order` İş emri, `Production Plan` Üretim planı, `Subcontracting Inward Order` Fason giriş siparişi) |
| `from_voucher_detail_no` | varchar | 140 | Kaynak fişin satır numarası |
| `from_voucher_no` | varchar | 140 | Kaynak fişin numarası; belge türü `from_voucher_type` alanında |
| `consumed_qty` | decimal | 21,9 | Tüketilen miktar |
| `transferred_qty` | decimal | 21,9 | Aktarılan miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `amended_from` | [`tabStock Reservation Entry`](#tabstock-reservation-entry) | name ile eşleşir |
| `name` | [`tabSerial and Batch Entry`](#tabserial-and-batch-entry) | parent ile eşleşir, parentfield = 'sb_entries' |

## tabBatch

Partiler (lot)

> `name` değeri `batch_id` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `disabled` | tinyint |  | Devre dışı |
| `batch_id` | varchar | 140 | Parti kimliği |
| `item` | varchar | 140 | Stok |
| `image` | text |  | Resim |
| `parent_batch` | varchar | 140 | Üst parti |
| `manufacturing_date` | date |  | Üretim tarihi |
| `expiry_date` | date |  | Son kullanma tarihi |
| `supplier` | varchar | 140 | Tedarikçi |
| `reference_doctype` | varchar | 140 | Kaynak belgenin türü |
| `reference_name` | varchar | 140 | Kaynak belgenin adı; belge türü `reference_doctype` alanında |
| `description` | text |  | Parti açıklaması |
| `item_name` | varchar | 140 | Stok adı |
| `batch_qty` | decimal | 21,9 | Partideki miktar |
| `stock_uom` | varchar | 140 | Parti birimi |
| `qty_to_produce` | decimal | 21,9 | Üretilecek adet |
| `produced_qty` | decimal | 21,9 | Üretilen adet |
| `use_batchwise_valuation` | tinyint |  | Parti bazında değerleme kullan |
| `allow_negative_stock_for_batch` | tinyint |  | Partide eksi stoka izin ver |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `item` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `parent_batch` | [`tabBatch`](#tabbatch) | name ile eşleşir |
| `supplier` | [`tabSupplier`](08-satinalma.md#tabsupplier) | name ile eşleşir |
| `reference_doctype` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |

## tabSerial No

Seri numaraları

> `name` değeri `serial_no` alanından gelir.

> Sürüm 15 içinde olmayan alanlar: `reference_doctype`, `reference_name`, `posting_date`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `serial_no` | varchar | 140 | Seri numarası |
| `item_code` | varchar | 140 | Stok kodu |
| `item_name` | varchar | 140 | Stok adı |
| `description` | text |  | Açıklama |
| `item_group` | varchar | 140 | Stok grubu |
| `brand` | varchar | 140 | Marka |
| `asset` | varchar | 140 | Varlık |
| `asset_status` | varchar | 140 | Varlık durumu (`Issue` Verme, `Receipt` Alma, `Transfer` Aktarım) |
| `location` | varchar | 140 | Yer |
| `employee` | varchar | 140 | Çalışan |
| `maintenance_status` | varchar | 140 | Bakım durumu (`Under Warranty` Garantide, `Out of Warranty` Garantisi bitti, `Under AMC` Bakım sözleşmesinde, `Out of AMC` Bakım sözleşmesi bitti) |
| `warranty_period` | int |  | Garanti süresi (gün) |
| `warranty_expiry_date` | date |  | Garanti bitiş tarihi |
| `amc_expiry_date` | date |  | Bakım sözleşmesinin (AMC) bitiş tarihi |
| `company` | varchar | 140 | Şirket |
| `work_order` | varchar | 140 | İş emri |
| `warehouse` | varchar | 140 | Depo |
| `batch_no` | varchar | 140 | Parti numarası |
| `purchase_rate` | decimal | 21,9 | Giriş birim maliyeti |
| `status` | varchar | 140 | Durum (`Active` Etkin, `Inactive` Pasif, `Consumed` Tüketildi, `Delivered` Teslim edildi, `Expired` Süresi doldu) |
| `customer` | varchar | 140 | Müşteri |
| `reference_doctype` | varchar | 140 | Kaynak belgenin türü |
| `reference_name` | varchar | 140 | Kaynak belgenin adı; belge türü `reference_doctype` alanında |
| `posting_date` | date |  | Kayıt tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | name ile eşleşir |
| `brand` | [`tabBrand`](09-stok-tanim.md#tabbrand) | name ile eşleşir |
| `asset` | [`tabAsset`](14-duran-varlik.md#tabasset) | name ile eşleşir |
| `location` | [`tabLocation`](14-duran-varlik.md#tablocation) | name ile eşleşir |
| `employee` | [`tabEmployee`](17-sirket-personel.md#tabemployee) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `work_order` | [`tabWork Order`](12-uretim.md#tabwork-order) | name ile eşleşir |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `batch_no` | [`tabBatch`](#tabbatch) | name ile eşleşir |
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | name ile eşleşir |
| `reference_doctype` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |

## tabSerial and Batch Bundle

Belge satırının seri ve parti paketi

> `name` rastgele üretilir, anlam taşımaz.

> Sürüm 15 içinde olmayan alanlar: `is_packed`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `company` | varchar | 140 | Şirket |
| `item_group` | varchar | 140 | Stok grubu |
| `has_serial_no` | tinyint |  | Seri numarası takibi var |
| `item_code` | varchar | 140 | Stok kodu |
| `item_name` | varchar | 140 | Stok adı |
| `has_batch_no` | tinyint |  | Parti takibi var |
| `voucher_type` | varchar | 140 | Fiş türü |
| `voucher_no` | varchar | 140 | Fiş numarası; belge türü `voucher_type` alanında |
| `is_cancelled` | tinyint |  | İptal edildi mi? |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `avg_rate` | decimal | 21,9 | Ortalama birim fiyat |
| `total_amount` | decimal | 21,9 | Toplam tutar |
| `total_qty` | decimal | 21,9 | Toplam adet |
| `warehouse` | varchar | 140 | Depo |
| `type_of_transaction` | varchar | 140 | İşlemin yönü (`Inward` Giriş, `Outward` Çıkış, `Maintenance` Bakım, `Asset Repair` Varlık onarımı) |
| `is_rejected` | tinyint |  | Reddedildi mi? |
| `voucher_detail_no` | varchar | 140 | Fiş satırının numarası |
| `returned_against` | varchar | 140 | İadenin bağlı olduğu belge |
| `naming_series` | varchar | 140 | Numara serisi |
| `is_packed` | tinyint |  | Paket satırı mı? |
| `posting_datetime` | datetime | 6 | Kayıt tarihi ve saati |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | name ile eşleşir |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `voucher_type` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |
| `amended_from` | [`tabSerial and Batch Bundle`](#tabserial-and-batch-bundle) | name ile eşleşir |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `name` | [`tabSerial and Batch Entry`](#tabserial-and-batch-entry) | parent ile eşleşir, parentfield = 'entries' |

## tabSerial and Batch Entry

Paketteki seri ve parti satırları

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

> Sürüm 15 içinde olmayan alanlar: `reference_for_reservation`, `fg_serial_no`, `fg_batch_no`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `parent` | varchar | 140 | Bağlı olduğu kaydın adı |
| `parenttype` | varchar | 140 | Bağlı olduğu belge türü |
| `parentfield` | varchar | 140 | Üst belgedeki satır alanının adı |
| `idx` | int |  | Satır sırası |
| `serial_no` | varchar | 140 | Seri numarası |
| `batch_no` | varchar | 140 | Parti numarası |
| `qty` | decimal | 21,9 | Miktar |
| `warehouse` | varchar | 140 | Depo |
| `incoming_rate` | decimal | 21,9 | Değerleme fiyatı |
| `outgoing_rate` | decimal | 21,9 | Çıkış birim maliyeti |
| `stock_value_difference` | decimal | 21,9 | Stok değerindeki değişim |
| `is_outward` | tinyint |  | Çıkış mı? |
| `stock_queue` | text |  | FIFO stok sırası (miktar, fiyat) |
| `delivered_qty` | decimal | 21,9 | Teslim edilen miktar |
| `reference_for_reservation` | varchar | 140 | Rezervasyonun referansı |
| `posting_datetime` | datetime | 6 | Kayıt tarihi ve saati |
| `voucher_type` | varchar | 140 | Fiş türü |
| `voucher_no` | varchar | 140 | Fiş numarası |
| `voucher_detail_no` | varchar | 140 | Fiş satırının numarası |
| `type_of_transaction` | varchar | 140 | İşlemin yönü |
| `is_cancelled` | tinyint |  | İptal edildi mi? |
| `item_code` | varchar | 140 | Stok kodu |
| `fg_serial_no` | varchar | 140 | Mamulün seri numarası |
| `fg_batch_no` | varchar | 140 | Mamulün parti numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabSerial and Batch Bundle`](#tabserial-and-batch-bundle) | name ile eşleşir, parenttype = 'Serial and Batch Bundle' |
| `parent` | [`tabStock Reservation Entry`](#tabstock-reservation-entry) | name ile eşleşir, parenttype = 'Stock Reservation Entry' |
| `serial_no` | [`tabSerial No`](#tabserial-no) | name ile eşleşir |
| `batch_no` | [`tabBatch`](#tabbatch) | name ile eşleşir |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `fg_serial_no` | [`tabSerial No`](#tabserial-no) | name ile eşleşir |
| `fg_batch_no` | [`tabBatch`](#tabbatch) | name ile eşleşir |

## tabPick List

Depo toplama listesi

> `name` numara serisinden gelir, örnek seri: `STO-PICK-.YYYY.-`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `company` | varchar | 140 | Şirket |
| `parent_warehouse` | varchar | 140 | Depo |
| `customer` | varchar | 140 | Müşteri |
| `work_order` | varchar | 140 | İş emri |
| `for_qty` | decimal | 21,9 | Mamul stokunun miktarı |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `purpose` | varchar | 140 | İşlemin amacı (`Material Transfer for Manufacture` Üretim için malzeme aktarımı, `Material Transfer` Malzeme aktarımı, `Delivery` Teslimat) |
| `material_request` | varchar | 140 | Malzeme talebi |
| `naming_series` | varchar | 140 | Belge serisi |
| `group_same_items` | tinyint |  | Aynı stokları grupla |
| `scan_barcode` | varchar | 140 | Barkod okutma alanı |
| `scan_mode` | tinyint |  | Okutma kipi |
| `prompt_qty` | tinyint |  | Miktarı sor |
| `customer_name` | varchar | 140 | Müşteri adı |
| `status` | varchar | 140 | Durum (`Draft` Taslak, `Open` Açık, `Partly Delivered` Kısmen teslim edildi, `Partially Transferred` Kısmen aktarıldı, `Completed` Tamamlandı, `Cancelled` İptal edildi) |
| `consider_rejected_warehouses` | tinyint |  | Ret depolarını dikkate al |
| `pick_manually` | tinyint |  | Elle topla |
| `ignore_pricing_rule` | tinyint |  | Fiyat kuralını uygulama |
| `delivery_status` | varchar | 140 | Teslimat durumu (`Not Delivered` Teslim edilmedi, `Fully Delivered` Tamamen teslim edildi, `Partly Delivered` Kısmen teslim edildi) |
| `per_delivered` | decimal | 21,9 | Teslim edilen yüzde |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `parent_warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | name ile eşleşir |
| `work_order` | [`tabWork Order`](12-uretim.md#tabwork-order) | name ile eşleşir |
| `amended_from` | [`tabPick List`](#tabpick-list) | name ile eşleşir |
| `material_request` | [`tabMaterial Request`](#tabmaterial-request) | name ile eşleşir |
| `name` | [`tabPick List Item`](#tabpick-list-item) | parent ile eşleşir, parentfield = 'locations' |

## tabPick List Item

Toplama listesinin stok ve konum satırları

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
| `qty` | decimal | 21,9 | Miktar |
| `picked_qty` | decimal | 21,9 | Toplanan miktar (stok biriminde) |
| `warehouse` | varchar | 140 | Depo |
| `item_name` | varchar | 140 | Stok adı |
| `description` | text |  | Açıklama |
| `serial_no` | text |  | Seri numarası |
| `batch_no` | varchar | 140 | Parti numarası |
| `stock_uom` | varchar | 140 | Stok birimi |
| `uom` | varchar | 140 | Birim |
| `conversion_factor` | decimal | 21,9 | Birim çevrim katsayısı |
| `stock_qty` | decimal | 21,9 | Stok birimindeki miktar |
| `item_code` | varchar | 140 | Stok |
| `sales_order` | varchar | 140 | Satış siparişi |
| `sales_order_item` | varchar | 140 | Satış siparişi satırı |
| `material_request` | varchar | 140 | Malzeme talebi |
| `material_request_item` | varchar | 140 | Malzeme talebi satırı |
| `item_group` | varchar | 140 | Stok grubu |
| `product_bundle_item` | varchar | 140 | Ürün paketi satırı |
| `serial_and_batch_bundle` | varchar | 140 | Seri ve parti paketi |
| `stock_reserved_qty` | decimal | 21,9 | Rezerve edilen stok miktarı (stok biriminde) |
| `use_serial_batch_fields` | tinyint |  | Seri ve parti alanlarını kullan |
| `delivered_qty` | decimal | 21,9 | Teslim edilen miktar (stok biriminde) |
| `transferred_qty` | decimal | 21,9 | Aktarılan miktar (stok biriminde) |
| `actual_qty` | decimal | 21,9 | Miktar (depo) |
| `company_total_stock` | decimal | 21,9 | Miktar (şirket) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabPick List`](#tabpick-list) | name ile eşleşir, parenttype = 'Pick List' |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `batch_no` | [`tabBatch`](#tabbatch) | name ile eşleşir |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `sales_order` | [`tabSales Order`](06-satis.md#tabsales-order) | name ile eşleşir |
| `material_request` | [`tabMaterial Request`](#tabmaterial-request) | name ile eşleşir |
| `serial_and_batch_bundle` | [`tabSerial and Batch Bundle`](#tabserial-and-batch-bundle) | name ile eşleşir |

## tabPutaway Rule

Depoya yerleştirme kuralları

> `name` numara serisinden gelir, örnek seri: `PUT-.####`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `item_code` | varchar | 140 | Stok |
| `item_name` | varchar | 140 | Stok adı |
| `warehouse` | varchar | 140 | Depo |
| `capacity` | decimal | 21,9 | Kapasite |
| `stock_uom` | varchar | 140 | Stok birimi |
| `priority` | int |  | Öncelik |
| `company` | varchar | 140 | Şirket |
| `disable` | tinyint |  | Devre dışı bırak |
| `uom` | varchar | 140 | Birim |
| `stock_capacity` | decimal | 21,9 | Stok birimiyle kapasite |
| `conversion_factor` | decimal | 21,9 | Çevrim katsayısı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |

## tabPacking Slip

Çeki (ambalaj) listesi

> `name` numara serisinden gelir, örnek seri: `MAT-PAC-.YYYY.-.#####`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `delivery_note` | varchar | 140 | Satış irsaliyesi |
| `naming_series` | varchar | 140 | Belge serisi |
| `from_case_no` | int |  | İlk koli numarası |
| `to_case_no` | int |  | Son koli numarası |
| `net_weight_pkg` | decimal | 21,9 | Net ağırlık |
| `net_weight_uom` | varchar | 140 | Net ağırlık birimi |
| `gross_weight_pkg` | decimal | 21,9 | Brüt ağırlık |
| `gross_weight_uom` | varchar | 140 | Brüt ağırlık birimi |
| `letter_head` | varchar | 140 | Antet |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `delivery_note` | [`tabDelivery Note`](#tabdelivery-note) | name ile eşleşir |
| `net_weight_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `gross_weight_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `letter_head` | [`tabLetter Head`](18-adres-iletisim.md#tabletter-head) | name ile eşleşir |
| `amended_from` | [`tabPacking Slip`](#tabpacking-slip) | name ile eşleşir |
| `name` | [`tabPacking Slip Item`](#tabpacking-slip-item) | parent ile eşleşir, parentfield = 'items' |

## tabPacking Slip Item

Çeki listesinin stok satırları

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
| `item_code` | varchar | 140 | Stok kodu |
| `item_name` | varchar | 140 | Stok adı |
| `batch_no` | varchar | 140 | Parti numarası |
| `description` | longtext |  | Açıklama |
| `qty` | decimal | 21,9 | Toplam miktar değeri |
| `net_weight` | decimal | 21,9 | Net ağırlık |
| `stock_uom` | varchar | 140 | Birim |
| `weight_uom` | varchar | 140 | Ağırlık birimi |
| `page_break` | tinyint |  | Sayfa sonu |
| `dn_detail` | varchar | 140 | Satış irsaliyesi satırı |
| `pi_detail` | varchar | 140 | İrsaliyenin paket satırı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabPacking Slip`](#tabpacking-slip) | name ile eşleşir, parenttype = 'Packing Slip' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `batch_no` | [`tabBatch`](#tabbatch) | name ile eşleşir |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `weight_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |

## tabShipment

Kargo gönderisi

> `name` numara serisinden gelir, örnek seri: `SHIPMENT-.#####`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `pickup_from_type` | varchar | 140 | En erken alım saati (`Company` Şirket, `Customer` Müşteri, `Supplier` Tedarikçi) |
| `pickup_company` | varchar | 140 | Şirket |
| `pickup_customer` | varchar | 140 | Müşteri |
| `pickup_supplier` | varchar | 140 | Tedarikçi |
| `pickup` | varchar | 140 | En erken alım saati |
| `pickup_address_name` | varchar | 140 | Adres |
| `pickup_address` | longtext |  | Alım adresi |
| `pickup_contact_name` | varchar | 140 | İlgili kişi |
| `pickup_contact_email` | varchar | 140 | İlgili kişinin e-postası |
| `pickup_contact` | longtext |  | Alım yerindeki ilgili |
| `delivery_to_type` | varchar | 140 | Teslim edilecek yer (`Company` Şirket, `Customer` Müşteri, `Supplier` Tedarikçi) |
| `delivery_company` | varchar | 140 | Şirket |
| `delivery_customer` | varchar | 140 | Müşteri |
| `delivery_supplier` | varchar | 140 | Tedarikçi |
| `delivery_to` | varchar | 140 | Teslim edilecek yer |
| `delivery_address_name` | varchar | 140 | Adres |
| `delivery_address` | longtext |  | Teslimat adresi |
| `delivery_contact_name` | varchar | 140 | İlgili kişi |
| `delivery_contact_email` | varchar | 140 | İlgili kişinin e-postası |
| `delivery_contact` | longtext |  | Teslimat ilgilisi |
| `parcel_template` | varchar | 140 | Koli şablonu |
| `pallets` | varchar | 140 | Palet sayısı (`No` Hayır, `Yes` Evet) |
| `value_of_goods` | decimal | 21,9 | Malın değeri |
| `pickup_date` | date |  | Alım tarihi |
| `pickup_from` | time | 6 | En erken alım saati |
| `pickup_to` | time | 6 | En geç alım saati |
| `shipment_type` | varchar | 140 | Gönderi türü (`Goods` Eşya, `Documents` Evrak) |
| `pickup_type` | varchar | 140 | Alım türü (`Pickup` Yerinden alım, `Self delivery` Kendisi teslim eder) |
| `description_of_content` | text |  | İçeriğin açıklaması |
| `service_provider` | varchar | 140 | Hizmet sağlayıcı |
| `shipment_id` | varchar | 140 | Gönderi numarası |
| `shipment_amount` | decimal | 21,9 | Gönderi tutarı |
| `status` | varchar | 140 | Durum (`Draft` Taslak, `Submitted` Onaylandı, `Booked` Kargoya kaydedildi, `Cancelled` İptal edildi, `Completed` Tamamlandı) |
| `tracking_url` | text |  | Kargo takip adresi |
| `carrier` | varchar | 140 | Taşıyıcı |
| `carrier_service` | varchar | 140 | Taşıyıcı hizmeti |
| `awb_number` | varchar | 140 | Hava konşimentosu (AWB) numarası |
| `tracking_status` | varchar | 140 | Kargo takip durumu (`In Progress` Sürüyor, `Delivered` Teslim edildi, `Returned` İade edildi, `Lost` Kaybedildi) |
| `tracking_status_info` | varchar | 140 | Kargo takip bilgisi |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `incoterm` | varchar | 140 | Teslim şekli (Incoterm) |
| `pickup_contact_person` | varchar | 140 | Alım yerindeki ilgili kişi |
| `total_weight` | decimal | 21,9 | Toplam ağırlık (kg) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `pickup_company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `pickup_customer` | [`tabCustomer`](06-satis.md#tabcustomer) | name ile eşleşir |
| `pickup_supplier` | [`tabSupplier`](08-satinalma.md#tabsupplier) | name ile eşleşir |
| `pickup_address_name` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `pickup_contact_name` | [`tabContact`](18-adres-iletisim.md#tabcontact) | name ile eşleşir |
| `delivery_company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `delivery_customer` | [`tabCustomer`](06-satis.md#tabcustomer) | name ile eşleşir |
| `delivery_supplier` | [`tabSupplier`](08-satinalma.md#tabsupplier) | name ile eşleşir |
| `delivery_address_name` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `delivery_contact_name` | [`tabContact`](18-adres-iletisim.md#tabcontact) | name ile eşleşir |
| `parcel_template` | [`tabShipment Parcel Template`](#tabshipment-parcel-template) | name ile eşleşir |
| `amended_from` | [`tabShipment`](#tabshipment) | name ile eşleşir |
| `incoterm` | [`tabIncoterm`](#tabincoterm) | name ile eşleşir |
| `pickup_contact_person` | [`tabUser`](19-sistem.md#tabuser) | name ile eşleşir |
| `name` | [`tabShipment Parcel`](#tabshipment-parcel) | parent ile eşleşir, parentfield = 'shipment_parcel' |
| `name` | [`tabShipment Delivery Note`](#tabshipment-delivery-note) | parent ile eşleşir, parentfield = 'shipment_delivery_note' |

## tabShipment Delivery Note

Gönderideki irsaliyeler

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
| `delivery_note` | varchar | 140 | Satış irsaliyesi |
| `grand_total` | decimal | 21,9 | Değer |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabShipment`](#tabshipment) | name ile eşleşir, parenttype = 'Shipment' |
| `delivery_note` | [`tabDelivery Note`](#tabdelivery-note) | name ile eşleşir |

## tabShipment Parcel

Gönderideki koliler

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
| `length` | decimal | 21,9 | Uzunluk (cm) |
| `width` | decimal | 21,9 | Genişlik (cm) |
| `height` | decimal | 21,9 | Yükseklik (cm) |
| `weight` | decimal | 21,9 | Ağırlık (kg) |
| `count` | int |  | Adet |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabShipment`](#tabshipment) | name ile eşleşir, parenttype = 'Shipment' |

## tabShipment Parcel Template

Koli ölçüsü şablonları

> `name` değeri `parcel_template_name` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `length` | decimal | 21,9 | Uzunluk (cm) |
| `width` | decimal | 21,9 | Genişlik (cm) |
| `height` | decimal | 21,9 | Yükseklik (cm) |
| `weight` | decimal | 21,9 | Ağırlık (kg) |
| `parcel_template_name` | varchar | 140 | Koli şablonu adı |

## tabDelivery Trip

Araçla teslimat seferi

> `name` numara serisinden gelir, örnek seri: `MAT-DT-.YYYY.-`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `naming_series` | varchar | 140 | Belge serisi |
| `company` | varchar | 140 | Şirket |
| `email_notification_sent` | tinyint |  | İlk e-posta bildirimi gönderildi |
| `driver` | varchar | 140 | Sürücü |
| `driver_name` | varchar | 140 | Sürücü adı |
| `total_distance` | decimal | 21,9 | Tahmini toplam mesafe |
| `uom` | varchar | 140 | Uzaklık birimi |
| `vehicle` | varchar | 140 | Araç |
| `departure_time` | datetime | 6 | Hareket saati |
| `status` | varchar | 140 | Durum (`Draft` Taslak, `Scheduled` Planlandı, `In Transit` Yolda, `Completed` Tamamlandı, `Cancelled` İptal edildi) |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `driver_address` | varchar | 140 | Sürücü adresi |
| `driver_email` | varchar | 140 | Sürücü e-postası |
| `employee` | varchar | 140 | Çalışan |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `driver` | [`tabDriver`](#tabdriver) | name ile eşleşir |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `vehicle` | [`tabVehicle`](#tabvehicle) | name ile eşleşir |
| `amended_from` | [`tabDelivery Trip`](#tabdelivery-trip) | name ile eşleşir |
| `driver_address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `employee` | [`tabEmployee`](17-sirket-personel.md#tabemployee) | name ile eşleşir |
| `name` | [`tabDelivery Stop`](#tabdelivery-stop) | parent ile eşleşir, parentfield = 'delivery_stops' |

## tabDelivery Stop

Teslimat seferinin durakları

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
| `customer` | varchar | 140 | Müşteri |
| `address` | varchar | 140 | Adres adı |
| `locked` | tinyint |  | Kilitli |
| `customer_address` | text |  | Müşteri adresi |
| `visited` | tinyint |  | Ziyaret edildi |
| `delivery_note` | varchar | 140 | Satış irsaliyesi |
| `grand_total` | decimal | 21,9 | Genel toplam |
| `contact` | varchar | 140 | İlgili kişinin adı |
| `email_sent_to` | varchar | 140 | E-postanın gönderildiği adres |
| `customer_contact` | text |  | Müşterideki ilgili kişi |
| `distance` | decimal | 21,9 | Mesafe |
| `estimated_arrival` | datetime | 6 | Tahmini varış |
| `lat` | decimal | 21,9 | Enlem |
| `uom` | varchar | 140 | Birim |
| `lng` | decimal | 21,9 | Boylam |
| `details` | longtext |  | Ayrıntılar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabDelivery Trip`](#tabdelivery-trip) | name ile eşleşir, parenttype = 'Delivery Trip' |
| `customer` | [`tabCustomer`](06-satis.md#tabcustomer) | name ile eşleşir |
| `address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `delivery_note` | [`tabDelivery Note`](#tabdelivery-note) | name ile eşleşir |
| `contact` | [`tabContact`](18-adres-iletisim.md#tabcontact) | name ile eşleşir |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |

## tabLanded Cost Voucher

Ek alış maliyeti (navlun, gümrük) dağıtım fişi

> `name` numara serisinden gelir, örnek seri: `MAT-LCV-.YYYY.-`

> Sürüm 15 içinde olmayan alanlar: `total_vendor_invoices_cost`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `naming_series` | varchar | 140 | Belge serisi |
| `company` | varchar | 140 | Şirket |
| `total_taxes_and_charges` | decimal | 21,9 | Toplam ek alış maliyeti (şirket para birimi) |
| `distribute_charges_based_on` | varchar | 140 | Masrafların dağıtım esası (`Qty` Miktar, `Amount` Tutar, `Distribute Manually` Elle dağıt) |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `posting_date` | date |  | Kayıt tarihi |
| `total_vendor_invoices_cost` | decimal | 21,9 | Tedarikçi faturalarının toplam maliyeti (şirket para birimi) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `amended_from` | [`tabLanded Cost Voucher`](#tablanded-cost-voucher) | name ile eşleşir |
| `name` | [`tabLanded Cost Purchase Receipt`](#tablanded-cost-purchase-receipt) | parent ile eşleşir, parentfield = 'purchase_receipts' |
| `name` | [`tabLanded Cost Item`](#tablanded-cost-item) | parent ile eşleşir, parentfield = 'items' |
| `name` | [`tabLanded Cost Taxes and Charges`](#tablanded-cost-taxes-and-charges) | parent ile eşleşir, parentfield = 'taxes' |
| `name` | [`tabLanded Cost Vendor Invoice`](#tablanded-cost-vendor-invoice) | parent ile eşleşir, parentfield = 'vendor_invoices' |

## tabLanded Cost Item

Ek maliyetin dağıtıldığı stoklar

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

> Sürüm 15 içinde olmayan alanlar: `stock_entry_item`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `parent` | varchar | 140 | Bağlı olduğu kaydın adı |
| `parenttype` | varchar | 140 | Bağlı olduğu belge türü |
| `parentfield` | varchar | 140 | Üst belgedeki satır alanının adı |
| `idx` | int |  | Satır sırası |
| `item_code` | varchar | 140 | Stok kodu |
| `description` | longtext |  | Açıklama |
| `receipt_document_type` | varchar | 140 | Giriş belgesinin türü (`Purchase Invoice` Alış faturası, `Purchase Receipt` Alış irsaliyesi, `Stock Entry` Stok fişi, `Subcontracting Receipt` Fason kabulü) |
| `receipt_document` | varchar | 140 | Giriş belgesi; belge türü `receipt_document_type` alanında |
| `qty` | decimal | 21,9 | Miktar |
| `rate` | decimal | 21,9 | Birim fiyat |
| `amount` | decimal | 21,9 | Tutar |
| `applicable_charges` | decimal | 21,9 | Dağıtılan masraf |
| `purchase_receipt_item` | varchar | 140 | Alış irsaliyesi satırı |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `is_fixed_asset` | tinyint |  | Sabit kıymet mi? |
| `stock_entry_item` | varchar | 140 | Stok fişi satırının kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabLanded Cost Voucher`](#tablanded-cost-voucher) | name ile eşleşir, parenttype = 'Landed Cost Voucher' |
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |

## tabLanded Cost Purchase Receipt

Ek maliyet verilen alış belgeleri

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
| `receipt_document_type` | varchar | 140 | Giriş belgesinin türü (`Purchase Invoice` Alış faturası, `Purchase Receipt` Alış irsaliyesi, `Stock Entry` Stok fişi, `Subcontracting Receipt` Fason kabulü) |
| `receipt_document` | varchar | 140 | Giriş belgesi; belge türü `receipt_document_type` alanında |
| `supplier` | varchar | 140 | Tedarikçi |
| `posting_date` | date |  | Kayıt tarihi |
| `grand_total` | decimal | 21,9 | Genel toplam |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabLanded Cost Voucher`](#tablanded-cost-voucher) | name ile eşleşir, parenttype = 'Landed Cost Voucher' |
| `supplier` | [`tabSupplier`](08-satinalma.md#tabsupplier) | name ile eşleşir |

## tabLanded Cost Taxes and Charges

Ek maliyet kalemleri

> Satır tablosudur; üst belgeye `parent` alanıyla bağlanır.

> Sürüm 15 içinde olmayan alanlar: `operating_component`, `item_row`, `work_order`, `cost_center`, `project`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `parent` | varchar | 140 | Bağlı olduğu kaydın adı |
| `parenttype` | varchar | 140 | Bağlı olduğu belge türü |
| `parentfield` | varchar | 140 | Üst belgedeki satır alanının adı |
| `idx` | int |  | Satır sırası |
| `description` | text |  | Açıklama |
| `amount` | decimal | 21,9 | Tutar |
| `expense_account` | varchar | 140 | Gider hesabı |
| `account_currency` | varchar | 140 | Hesabın para birimi |
| `exchange_rate` | decimal | 21,9 | Döviz kuru |
| `base_amount` | decimal | 21,9 | Tutar (şirket para birimi) |
| `has_corrective_cost` | tinyint |  | Düzeltici maliyeti var |
| `has_operating_cost` | tinyint |  | Operasyon maliyeti var |
| `operation_id` | varchar | 140 | Operasyon kimliği |
| `qty` | decimal | 21,9 | Miktar |
| `operating_component` | varchar | 140 | Operasyon bileşeni |
| `item_row` | varchar | 140 | Stok satırı |
| `work_order` | varchar | 140 | İş emri |
| `subcontracting_order_cost` | varchar | 140 | Fason siparişi maliyeti |
| `cost_center` | varchar | 140 | Masraf merkezi |
| `project` | varchar | 140 | Proje |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabLanded Cost Voucher`](#tablanded-cost-voucher) | name ile eşleşir, parenttype = 'Landed Cost Voucher' |
| `parent` | [`tabStock Entry`](#tabstock-entry) | name ile eşleşir, parenttype = 'Stock Entry' |
| `parent` | [`tabSubcontracting Order`](13-fason.md#tabsubcontracting-order) | name ile eşleşir, parenttype = 'Subcontracting Order' |
| `parent` | [`tabSubcontracting Receipt`](13-fason.md#tabsubcontracting-receipt) | name ile eşleşir, parenttype = 'Subcontracting Receipt' |
| `expense_account` | [`tabAccount`](01-genel-muhasebe.md#tabaccount) | name ile eşleşir |
| `account_currency` | [`tabCurrency`](03-odeme-banka.md#tabcurrency) | name ile eşleşir |
| `work_order` | [`tabWork Order`](12-uretim.md#tabwork-order) | name ile eşleşir |
| `cost_center` | [`tabCost Center`](01-genel-muhasebe.md#tabcost-center) | name ile eşleşir |
| `project` | [`tabProject`](15-proje.md#tabproject) | name ile eşleşir |

## tabLanded Cost Vendor Invoice

Ek maliyetin tedarikçi faturaları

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
| `vendor_invoice` | varchar | 140 | Tedarikçi faturası |
| `amount` | decimal | 21,9 | Tutar (şirket para birimi) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabLanded Cost Voucher`](#tablanded-cost-voucher) | name ile eşleşir, parenttype = 'Landed Cost Voucher' |
| `vendor_invoice` | [`tabPurchase Invoice`](02-fatura-vergi.md#tabpurchase-invoice) | name ile eşleşir |

## tabRepost Item Valuation

Stok maliyetinin yeniden hesaplanması

> `name` rastgele üretilir, anlam taşımaz.

> Sürüm 15 içinde olmayan alanlar: `reposting_reference`, `repost_only_accounting_ledgers`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `item_code` | varchar | 140 | Stok kodu |
| `warehouse` | varchar | 140 | Depo |
| `posting_date` | date |  | Kayıt tarihi |
| `posting_time` | time | 6 | Kayıt saati |
| `status` | varchar | 140 | Durum (`Queued` Kuyrukta, `In Progress` Sürüyor, `Completed` Tamamlandı, `Skipped` Atlandı, `Failed` Başarısız, `Cancelled` İptal edildi) |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `error_log` | longtext |  | Hata kaydı |
| `company` | varchar | 140 | Şirket |
| `voucher_type` | varchar | 140 | Fiş türü |
| `voucher_no` | varchar | 140 | Fiş numarası; belge türü `voucher_type` alanında |
| `based_on` | varchar | 140 | Esas alınan (`Transaction` İşlem, `Item and Warehouse` Stok ve depo) |
| `allow_negative_stock` | tinyint |  | Eksi stoka izin ver |
| `via_landed_cost_voucher` | tinyint |  | Ek alış maliyeti fişinden |
| `allow_zero_rate` | tinyint |  | Sıfır fiyata izin ver |
| `items_to_be_repost` | longtext |  | Yeniden hesaplanacak kayıtlar |
| `current_index` | int |  | Geçerli sıra |
| `gl_reposting_index` | int |  | Muhasebe işleme sırası |
| `total_reposting_count` | int |  | Yeniden hesaplanacak stok sayısı |
| `recreate_stock_ledgers` | tinyint |  | Stok hareketlerini yeniden oluştur |
| `reposting_reference` | varchar | 140 | Yeniden hesaplama referansı |
| `repost_only_accounting_ledgers` | tinyint |  | Yalnızca muhasebe kayıtlarını yeniden oluştur |
| `total_vouchers` | int |  | Toplam kayıt |
| `vouchers_posted` | int |  | İşlenen kayıt |
| `reposting_data_file` | text |  | Yeniden hesaplama veri dosyası |
| `recalculate_valuation_rate` | tinyint |  | Değerleme fiyatını yeniden hesapla |
| `skip_unchanged_entries` | tinyint |  | Değişmeyen kayıtları atla |
| `created_by_scheduler` | tinyint |  | Zamanlayıcı oluşturdu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `amended_from` | [`tabRepost Item Valuation`](#tabrepost-item-valuation) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `voucher_type` | [`tabDocType`](19-sistem.md#tabdoctype) | name ile eşleşir |

## tabStock Closing Entry

Stok dönem kapanışı

> `name` numara serisinden gelir, örnek seri: `CBAL-.#####`

> Sürüm 15 içinde yok, 16 ile geldi.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `docstatus` | tinyint |  | Onay durumu (0 taslak, 1 onaylı, 2 iptal) |
| `naming_series` | varchar | 140 | Numara serisi |
| `company` | varchar | 140 | Şirket |
| `status` | varchar | 140 | Durum (`Draft` Taslak, `Queued` Kuyrukta, `In Progress` Sürüyor, `Completed` Tamamlandı, `Outdated` Güncel değil, `Failed` Başarısız, `Cancelled` İptal edildi) |
| `from_date` | date |  | Başlangıç tarihi |
| `to_date` | date |  | Bitiş tarihi bilgisi |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `amended_from` | [`tabStock Closing Entry`](#tabstock-closing-entry) | name ile eşleşir |

## tabStock Closing Balance

Kapanıştaki stok bakiyeleri

> Sürüm 15 içinde yok, 16 ile geldi.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `item_code` | varchar | 140 | Stok kodu |
| `warehouse` | varchar | 140 | Depo |
| `posting_date` | date |  | Kayıt tarihi |
| `posting_time` | time | 6 | Kayıt saati |
| `posting_datetime` | datetime | 6 | Kayıt tarihi ve saati |
| `actual_qty` | decimal | 21,9 | Miktar değişimi |
| `valuation_rate` | decimal | 21,9 | Değerleme fiyatı |
| `stock_value` | decimal | 21,9 | Kalan stok değeri |
| `company` | varchar | 140 | Şirket |
| `stock_uom` | varchar | 140 | Stok birimi |
| `stock_value_difference` | decimal | 21,9 | Stok değerindeki değişim |
| `item_name` | varchar | 140 | Stok adı |
| `item_group` | varchar | 140 | Stok grubu |
| `stock_closing_entry` | varchar | 140 | Stok kapanış kaydı |
| `inventory_dimension_key` | text |  | Stok boyutu anahtarı |
| `batch_no` | varchar | 140 | Parti numarası |
| `fifo_queue` | longtext |  | FIFO sırası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `item_code` | [`tabItem`](09-stok-tanim.md#tabitem) | name ile eşleşir |
| `warehouse` | [`tabWarehouse`](09-stok-tanim.md#tabwarehouse) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |
| `stock_uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `item_group` | [`tabItem Group`](09-stok-tanim.md#tabitem-group) | name ile eşleşir |
| `stock_closing_entry` | [`tabStock Closing Entry`](#tabstock-closing-entry) | name ile eşleşir |
| `batch_no` | [`tabBatch`](#tabbatch) | name ile eşleşir |

## tabDriver

Sürücüler

> `name` numara serisinden gelir, örnek seri: `HR-DRI-.YYYY.-`

> Sürüm 15 içinde olmayan alanlar: `user`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `naming_series` | varchar | 140 | Belge serisi |
| `full_name` | varchar | 140 | Adı soyadı |
| `status` | varchar | 140 | Durum (`Active` Etkin, `Suspended` Askıya alındı, `Left` Ayrıldı) |
| `transporter` | varchar | 140 | Nakliyeci |
| `employee` | varchar | 140 | Çalışan |
| `cell_number` | varchar | 140 | Cep telefonu |
| `license_number` | varchar | 140 | Belge (ruhsat) numarası |
| `issuing_date` | date |  | Veriliş tarihi |
| `expiry_date` | date |  | Son kullanma tarihi |
| `address` | varchar | 140 | Adres |
| `user` | varchar | 140 | Kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `transporter` | [`tabSupplier`](08-satinalma.md#tabsupplier) | name ile eşleşir |
| `employee` | [`tabEmployee`](17-sirket-personel.md#tabemployee) | name ile eşleşir |
| `address` | [`tabAddress`](18-adres-iletisim.md#tabaddress) | name ile eşleşir |
| `user` | [`tabUser`](19-sistem.md#tabuser) | name ile eşleşir |
| `name` | [`tabDriving License Category`](#tabdriving-license-category) | parent ile eşleşir, parentfield = 'driving_license_category' |

## tabDriving License Category

Sürücünün ehliyet sınıfları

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
| `class` | varchar | 140 | Ehliyet sınıfı |
| `description` | varchar | 140 | Açıklama |
| `issuing_date` | date |  | Veriliş tarihi |
| `expiry_date` | date |  | Son kullanma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `parent` | [`tabDriver`](#tabdriver) | name ile eşleşir, parenttype = 'Driver' |

## tabVehicle

Araçlar

> `name` değeri `license_plate` alanından gelir.

> Sürüm 15 içinde olmayan alanlar: `company`

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `license_plate` | varchar | 140 | Plaka |
| `make` | varchar | 140 | Araç markası |
| `model` | varchar | 140 | Araç modeli |
| `last_odometer` | int |  | Kilometre sayacı (son) |
| `acquisition_date` | date |  | Edinme tarihi |
| `location` | varchar | 140 | Yer |
| `chassis_no` | varchar | 140 | Şasi numarası |
| `vehicle_value` | decimal | 21,9 | Araç değeri |
| `employee` | varchar | 140 | Çalışan |
| `insurance_company` | varchar | 140 | Sigorta şirketi |
| `policy_no` | varchar | 140 | Poliçe numarası |
| `start_date` | date |  | Başlama tarihi |
| `end_date` | date |  | Bitiş tarihi |
| `fuel_type` | varchar | 140 | Yakıt türü (`Petrol` Benzin, `Diesel` Dizel, `Natural Gas` Doğal gaz, `Electric` Elektrik) |
| `uom` | varchar | 140 | Yakıt birimi |
| `carbon_check_date` | date |  | Son egzoz (karbon) kontrolü |
| `color` | varchar | 140 | Renk |
| `wheels` | int |  | Tekerlek sayısı |
| `doors` | int |  | Kapı sayısı |
| `amended_from` | varchar | 140 | Düzeltilen önceki belge |
| `company` | varchar | 140 | Şirket |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `employee` | [`tabEmployee`](17-sirket-personel.md#tabemployee) | name ile eşleşir |
| `uom` | [`tabUOM`](09-stok-tanim.md#tabuom) | name ile eşleşir |
| `amended_from` | [`tabVehicle`](#tabvehicle) | name ile eşleşir |
| `company` | [`tabCompany`](17-sirket-personel.md#tabcompany) | name ile eşleşir |

## tabIncoterm

Uluslararası teslim şekilleri

> `name` değeri `code` alanından gelir.

**Birincil anahtar:** `name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 140 | Kaydın adı (birincil anahtar) |
| `code` | varchar | 3 | Kod |
| `title` | varchar | 140 | Başlık |
| `description` | longtext |  | Açıklama |
