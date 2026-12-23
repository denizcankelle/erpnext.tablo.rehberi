# Sık Yapılan Hatalar

[← Ana sayfa](../README.md)

## 1. Taslak ve iptal belgeleri toplamak

Taslak, onaylı ve iptal belgeler aynı tablodadır. Belge raporlarında `docstatus = 1` yazın. Düzeltilen belgenin eski hâli de iptal olarak durur; yenisi `amended_from` alanıyla eskisini gösterir.

## 2. İptal edilen hareketleri süzmemek

[`tabGL Entry`](../moduller/01-genel-muhasebe.md#tabgl-entry) ve [`tabStock Ledger Entry`](../moduller/10-stok-hareket.md#tabstock-ledger-entry) tablolarında iptal edilen kayıtlar silinmez: `is_cancelled = 0` yazın. [`tabPayment Ledger Entry`](../moduller/01-genel-muhasebe.md#tabpayment-ledger-entry) tablosunda aynı işi `delinked = 0` görür.

## 3. Şirketi süzmemek

Bütün şirketler aynı tablolardadır. Belge ve hareketlerde `company` koşulu yazın. Müşteri, tedarikçi ve stok kartları ortaktır.

## 4. Belge para birimini toplamak

`grand_total`, `net_total` ve `amount` belgenin para birimindedir. Farklı para birimlerinde belge varsa `base_grand_total`, `base_net_total`, `base_net_amount` kullanın.

## 5. İadenin işaretini çevirmek

İade belgelerinde (`is_return = 1`) miktar ve tutar zaten eksi yazılır. Doğrudan toplayın; ayrıca çıkarırsanız iade iki kez düşülür.

## 6. POS satışını iki kez saymak

[`tabPOS Invoice`](../moduller/04-perakende.md#tabpos-invoice) kayıtları kasa kapanışında [`tabSales Invoice`](../moduller/02-fatura-vergi.md#tabsales-invoice) içinde birleştirilir. İki tabloyu toplarsanız aynı satış iki kez sayılır.

## 7. Satırları `parenttype` olmadan bağlamak

[`tabSales Taxes and Charges`](../moduller/02-fatura-vergi.md#tabsales-taxes-and-charges), [`tabPayment Schedule`](../moduller/03-odeme-banka.md#tabpayment-schedule), [`tabSales Team`](../moduller/06-satis.md#tabsales-team) ve [`tabPacked Item`](../moduller/10-stok-hareket.md#tabpacked-item) gibi satır tabloları birçok belgenin satırını tutar. `parent` tek başına yetmez, `parenttype` koşulunu da yazın.

## 8. Açık tutarı ödeme fişinden hesaplamak

Fatura; ödeme, iade, yevmiye fişi veya mahsupla kapanabilir. Bugünkü açık tutar faturadaki `outstanding_amount` alanındadır. Geçmiş bir tarih için [`tabPayment Ledger Entry`](../moduller/01-genel-muhasebe.md#tabpayment-ledger-entry) tablosunda `against_voucher_no` bazında toplayın.

## 9. Birimleri karıştırmak

`qty` satırdaki birimdedir (`uom`), `stock_qty` stokun ana birimindedir (`stock_uom`). Farklı satırları toplarken `stock_qty` kullanın.

## 10. Stoku hareketlerden okumaya çalışmak

Güncel miktar [`tabBin`](../moduller/10-stok-hareket.md#tabbin) tablosundadır. Geçmiş bir tarihteki stok için [`tabStock Ledger Entry`](../moduller/10-stok-hareket.md#tabstock-ledger-entry) tablosunda `actual_qty` toplamını alın. `qty_after_transaction` alanını toplamayın; o hareketten sonraki bakiyedir.

## 11. Seri ve partiyi eski alanda aramak

Sürüm 15'ten beri satırdaki seri ve parti bilgisi `serial_and_batch_bundle` alanıyla [`tabSerial and Batch Bundle`](../moduller/10-stok-hareket.md#tabserial-and-batch-bundle) ve [`tabSerial and Batch Entry`](../moduller/10-stok-hareket.md#tabserial-and-batch-entry) tablolarına bağlanır. `serial_no` ve `batch_no` alanları eski kayıtlarda doludur; yenilerde boş olabilir.

## 12. Dönem kapanış fişini gelir raporuna katmak

Yıl sonunda [`tabPeriod Closing Voucher`](../moduller/01-genel-muhasebe.md#tabperiod-closing-voucher) gelir ve gider hesaplarını sıfırlar. Kapanan yılın gelir tablosunda `voucher_type <> 'Period Closing Voucher'` yazın.

## 13. Üst hesap ve üst depoyu hareketlerde aramak

Hareketler yalnızca `is_group = 0` olan hesap, masraf merkezi ve depolara yazılır. Bir grubun altındakileri `lft` ve `rgt` aralığıyla bulun:

```sql
SELECT a.name
FROM tabAccount u
JOIN tabAccount a ON a.company = u.company AND a.lft >= u.lft AND a.rgt <= u.rgt
WHERE u.account_number = '120' AND a.is_group = 0;
```

## 14. Tabloya doğrudan yazmak

SQL ile değiştirilen kayıtta muhasebe, stok ve cari hareketler güncellenmez. Değişikliği ekrandan veya API ile yapın.
