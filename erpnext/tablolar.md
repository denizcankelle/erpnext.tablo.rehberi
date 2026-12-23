# En Çok Kullanılan Tablolar ve Kodlar

[← Ana sayfa](../README.md)

## Nereden başlamalı?

| Aradığınız | Tablo |
|---|---|
| Müşteri, tedarikçi | [`tabCustomer`](../moduller/06-satis.md#tabcustomer), [`tabSupplier`](../moduller/08-satinalma.md#tabsupplier) |
| Stok kartı, fiyat | [`tabItem`](../moduller/09-stok-tanim.md#tabitem), [`tabItem Price`](../moduller/05-fiyat-iskonto.md#tabitem-price) |
| Depodaki güncel miktar | [`tabBin`](../moduller/10-stok-hareket.md#tabbin) |
| Stok hareketi ve maliyeti | [`tabStock Ledger Entry`](../moduller/10-stok-hareket.md#tabstock-ledger-entry) |
| Satış siparişi ve satırları | [`tabSales Order`](../moduller/06-satis.md#tabsales-order), [`tabSales Order Item`](../moduller/06-satis.md#tabsales-order-item) |
| Satış irsaliyesi | [`tabDelivery Note`](../moduller/10-stok-hareket.md#tabdelivery-note), [`tabDelivery Note Item`](../moduller/10-stok-hareket.md#tabdelivery-note-item) |
| Satış faturası | [`tabSales Invoice`](../moduller/02-fatura-vergi.md#tabsales-invoice), [`tabSales Invoice Item`](../moduller/02-fatura-vergi.md#tabsales-invoice-item), vergi [`tabSales Taxes and Charges`](../moduller/02-fatura-vergi.md#tabsales-taxes-and-charges) |
| Satınalma siparişi | [`tabPurchase Order`](../moduller/08-satinalma.md#tabpurchase-order), [`tabPurchase Order Item`](../moduller/08-satinalma.md#tabpurchase-order-item) |
| Alış irsaliyesi, alış faturası | [`tabPurchase Receipt`](../moduller/10-stok-hareket.md#tabpurchase-receipt), [`tabPurchase Invoice`](../moduller/02-fatura-vergi.md#tabpurchase-invoice) |
| Tahsilat ve ödeme | [`tabPayment Entry`](../moduller/03-odeme-banka.md#tabpayment-entry), kapattığı belgeler [`tabPayment Entry Reference`](../moduller/03-odeme-banka.md#tabpayment-entry-reference) |
| Açık alacak ve borç | [`tabPayment Ledger Entry`](../moduller/01-genel-muhasebe.md#tabpayment-ledger-entry) |
| Muhasebe kaydı, hesap planı | [`tabGL Entry`](../moduller/01-genel-muhasebe.md#tabgl-entry), [`tabAccount`](../moduller/01-genel-muhasebe.md#tabaccount) |
| Yevmiye fişi | [`tabJournal Entry`](../moduller/01-genel-muhasebe.md#tabjournal-entry), [`tabJournal Entry Account`](../moduller/01-genel-muhasebe.md#tabjournal-entry-account) |
| Ürün ağacı, iş emri, iş kartı | [`tabBOM`](../moduller/12-uretim.md#tabbom), [`tabWork Order`](../moduller/12-uretim.md#tabwork-order), [`tabJob Card`](../moduller/12-uretim.md#tabjob-card) |
| Parti ve seri numarası | [`tabBatch`](../moduller/10-stok-hareket.md#tabbatch), [`tabSerial No`](../moduller/10-stok-hareket.md#tabserial-no), [`tabSerial and Batch Entry`](../moduller/10-stok-hareket.md#tabserial-and-batch-entry) |
| Duran varlık | [`tabAsset`](../moduller/14-duran-varlik.md#tabasset), [`tabAsset Depreciation Schedule`](../moduller/14-duran-varlik.md#tabasset-depreciation-schedule) |
| Proje, görev, zaman çizelgesi | [`tabProject`](../moduller/15-proje.md#tabproject), [`tabTask`](../moduller/15-proje.md#tabtask), [`tabTimesheet`](../moduller/15-proje.md#tabtimesheet) |
| Adres ve ilgili kişi | [`tabAddress`](../moduller/18-adres-iletisim.md#tabaddress), [`tabContact`](../moduller/18-adres-iletisim.md#tabcontact), bağı [`tabDynamic Link`](../moduller/18-adres-iletisim.md#tabdynamic-link) |
| Şirket, depo, masraf merkezi | [`tabCompany`](../moduller/17-sirket-personel.md#tabcompany), [`tabWarehouse`](../moduller/09-stok-tanim.md#tabwarehouse), [`tabCost Center`](../moduller/01-genel-muhasebe.md#tabcost-center) |
| Kim neyi değiştirdi? | [`tabVersion`](../moduller/19-sistem.md#tabversion) |
| Dosya ekleri | [`tabFile`](../moduller/19-sistem.md#tabfile) |

## Temel kavramlar

### Belge türü ve tablo adı

ERPNext'te her belge türünün (DocType) tablosu, adının başına `tab` eklenerek oluşur: "Sales Invoice" belgesi `tabSales Invoice` tablosudur. Adda boşluk olduğu için MariaDB'de ters tırnak içinde yazılır:

```sql
SELECT name, customer, base_grand_total FROM `tabSales Invoice` WHERE docstatus = 1;
```

PostgreSQL kullanan kurulumlarda çift tırnak yazılır: `"tabSales Invoice"`.

### Her tabloda bulunan sütunlar

| Sütun | Anlamı |
|---|---|
| `name` | Birincil anahtar. Belge numarası, kod veya rastgele değer olabilir |
| `docstatus` | 0 taslak, 1 onaylı, 2 iptal |
| `creation`, `modified` | Oluşturulma ve son değişiklik zamanı |
| `owner`, `modified_by` | Oluşturan ve son değiştiren kullanıcı |
| `idx` | Satır sırası |

Modül sayfalarında `docstatus` yalnızca onaylanan belgelerde, `idx` yalnızca satır tablolarında yazılıdır. `creation`, `modified`, `owner` ve `modified_by` tekrar yazılmadı.

### Satır tabloları

Belgenin satırları ayrı tablodadır ve üst belgeye üç sütunla bağlanır: `parent` (üst kaydın `name` değeri), `parenttype` (üst belgenin türü) ve `parentfield` (üst belgedeki alan). Aynı satır tablosu birden çok belgede kullanılabilir. Örneğin [`tabSales Taxes and Charges`](../moduller/02-fatura-vergi.md#tabsales-taxes-and-charges) hem siparişin hem faturanın vergilerini tutar; bu yüzden `parenttype` koşulunu yazın.

```sql
SELECT s.name, k.item_code, k.qty
FROM `tabSales Order` s
JOIN `tabSales Order Item` k ON k.parent = s.name AND k.parenttype = 'Sales Order';
```

### Türü değişen bağlantılar

`party`, `voucher_no`, `reference_name` gibi alanlar farklı tablolara bağlanabilir. Hangi tablo olduğu yanındaki alanda yazar: `party_type`, `voucher_type`, `reference_doctype`.

### Para birimi: `base_` ile başlayan alanlar

Belgelerde her tutar iki kez tutulur. `grand_total` belgenin para birimindedir, `base_grand_total` şirketin para birimindedir. Toplam alırken `base_` ile başlayanı kullanın.

### Tek kayıtlı ayarlar

"Accounts Settings", "Stock Settings" gibi tek kaydı olan belgelerin kendi tablosu yoktur; değerleri `tabSingles` tablosunda satır satır durur:

```sql
SELECT field, value FROM tabSingles WHERE doctype = 'Stock Settings';
```

### Özel alanlar

Sonradan eklenen alanlar aynı tabloda gerçek sütundur ve çoğunlukla `custom_` ile başlar. Listesi `tabCustom Field` tablosundadır.

## Kod listeleri

Durum ve tür alanları sayı değil İngilizce metin tutar; ekranda Türkçe görünse de sorguda İngilizcesini yazın.

### `tabAccount.account_type`: hesap türü

`Accumulated Depreciation` Birikmiş amortisman, `Asset Received But Not Billed` Teslim alınan, faturalanmayan varlık, `Bank` Banka, `Cash` Nakit, `Chargeable` Yansıtılan masraf, `Capital Work in Progress` Yapılmakta olan yatırım, `Cost of Goods Sold` Satılan malın maliyeti, `Current Asset` Dönen varlık, `Current Liability` Kısa vadeli borç, `Depreciation` Amortisman, `Direct Expense` Doğrudan gider, `Direct Income` Doğrudan gelir, `Equity` Özkaynak, `Expense Account` Gider hesabı, `Expenses Included In Asset Valuation` Varlık değerine eklenen giderler, `Expenses Included In Valuation` Stok değerine eklenen giderler, `Fixed Asset` Sabit kıymet, `Income Account` Gelir hesabı, `Indirect Expense` Dolaylı gider, `Indirect Income` Dolaylı gelir, `Liability` Borç (yükümlülük), `Payable` Borç (satıcılar), `Receivable` Alacak (alıcılar), `Round Off` Yuvarlama, `Round Off for Opening` Açılış yuvarlaması, `Stock` Stok, `Stock Adjustment` Stok düzeltmesi, `Stock Received But Not Billed` Teslim alınan, faturalanmayan stok, `Service Received But Not Billed` Alınan, faturalanmayan hizmet, `Tax` Vergi, `Temporary` Geçici

### `tabAccount.root_type`: kök tür

`Asset` Varlık, `Liability` Borç (yükümlülük), `Income` Gelir, `Expense` Gider, `Equity` Özkaynak

### `tabSales Order.status`: satış siparişi durumu

`Draft` Taslak, `On Hold` Beklemede, `To Pay` Ödenecek, `To Deliver and Bill` Teslim edilecek ve faturalanacak, `To Bill` Faturalanacak, `To Deliver` Teslim edilecek, `Completed` Tamamlandı, `Cancelled` İptal edildi, `Closed` Kapatıldı

### `tabSales Invoice.status`: satış faturası durumu

`Draft` Taslak, `Return` İade, `Credit Note Issued` Alacak dekontu kesildi, `Submitted` Onaylandı, `Paid` Ödendi, `Partly Paid` Kısmen ödendi, `Unpaid` Ödenmedi, `Unpaid and Discounted` Ödenmedi ve iskonto edildi, `Partly Paid and Discounted` Kısmen ödendi ve iskonto edildi, `Overdue and Discounted` Gecikti ve iskonto edildi, `Overdue` Gecikti, `Cancelled` İptal edildi, `Internal Transfer` Hesaplar arası aktarım

### `tabPurchase Invoice.status`: alış faturası durumu

`Draft` Taslak, `Return` İade, `Debit Note Issued` Borç dekontu kesildi, `Submitted` Onaylandı, `Paid` Ödendi, `Partly Paid` Kısmen ödendi, `Unpaid` Ödenmedi, `Overdue` Gecikti, `Cancelled` İptal edildi, `Internal Transfer` Hesaplar arası aktarım

### `tabPurchase Order.status`: satınalma siparişi durumu

`Draft` Taslak, `On Hold` Beklemede, `To Pay` Ödenecek, `To Receive and Bill` Teslim alınacak ve faturalanacak, `To Bill` Faturalanacak, `To Receive` Teslim alınacak, `Completed` Tamamlandı, `Cancelled` İptal edildi, `Closed` Kapatıldı, `Delivered` Teslim edildi

### `tabDelivery Note.status`: irsaliye durumu

`Draft` Taslak, `To Bill` Faturalanacak, `Partially Billed` Kısmen faturalandı, `Completed` Tamamlandı, `Return` İade, `Return Issued` İade kesildi, `Cancelled` İptal edildi, `Closed` Kapatıldı

### `tabStock Entry.purpose`: stok fişinin amacı

`Material Issue` Malzeme çıkışı, `Material Receipt` Malzeme girişi, `Material Transfer` Malzeme aktarımı, `Material Transfer for Manufacture` Üretim için malzeme aktarımı, `Material Consumption for Manufacture` Üretimde malzeme tüketimi, `Manufacture` Üretim, `Repack` Yeniden paketleme, `Send to Subcontractor` Fasoncuya gönderim, `Disassemble` Söküm, `Receive from Customer` Müşteriden alım, `Return Raw Material to Customer` Hammaddeyi müşteriye iade, `Subcontracting Delivery` Fason teslimat, `Subcontracting Return` Fason iade

### `tabWork Order.status`: iş emri durumu

`Draft` Taslak, `Submitted` Onaylandı, `Not Started` Başlamadı, `In Process` İnceleniyor, `Stock Reserved` Stok rezerve edildi, `Stock Partially Reserved` Stok kısmen rezerve edildi, `Completed` Tamamlandı, `Stopped` Durduruldu, `Closed` Kapatıldı, `Cancelled` İptal edildi

### `tabPayment Entry.payment_type`: ödeme türü

`Receive` Tahsilat, `Pay` Ödeme, `Internal Transfer` Hesaplar arası aktarım

### `tabMaterial Request.material_request_type`: malzeme talebi türü

`Purchase` Alış, `Material Transfer` Malzeme aktarımı, `Material Issue` Malzeme çıkışı, `Manufacture` Üretim, `Subcontracting` Fason, `Customer Provided` Müşteri verdi
