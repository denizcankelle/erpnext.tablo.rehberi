# Common Mistakes

[← Home](../README.md)

## 1. Adding up drafts and cancelled documents

Drafts, submitted and cancelled documents share one table. Write `docstatus = 1` in document reports. The old copy of an amended document stays as cancelled; the new one points to it with `amended_from`.

## 2. Not filtering cancelled movements

Cancelled entries are not deleted from [`tabGL Entry`](../modules/01-genel-muhasebe.md#tabgl-entry) and [`tabStock Ledger Entry`](../modules/10-stok-hareket.md#tabstock-ledger-entry): write `is_cancelled = 0`. In [`tabPayment Ledger Entry`](../modules/01-genel-muhasebe.md#tabpayment-ledger-entry) the same job is done by `delinked = 0`.

## 3. Not filtering by company

All companies share the same tables. Filter documents and movements by `company`. Customers, suppliers and items are shared.

## 4. Adding up document currency

`grand_total`, `net_total` and `amount` are in the document currency. If documents use different currencies, use `base_grand_total`, `base_net_total` and `base_net_amount`.

## 5. Changing the sign of returns

Quantities and amounts on returns (`is_return = 1`) are already negative. Just add them up; subtracting them again counts the return twice.

## 6. Counting POS sales twice

[`tabPOS Invoice`](../modules/04-perakende.md#tabpos-invoice) records are consolidated into a [`tabSales Invoice`](../modules/02-fatura-vergi.md#tabsales-invoice) when the POS is closed. Adding up both tables counts the same sale twice.

## 7. Joining lines without `parenttype`

Child tables such as [`tabSales Taxes and Charges`](../modules/02-fatura-vergi.md#tabsales-taxes-and-charges), [`tabPayment Schedule`](../modules/03-odeme-banka.md#tabpayment-schedule), [`tabSales Team`](../modules/06-satis.md#tabsales-team) and [`tabPacked Item`](../modules/10-stok-hareket.md#tabpacked-item) hold lines of many document types. `parent` alone is not enough; filter on `parenttype` too.

## 8. Calculating open amounts from payment entries

An invoice can be settled by a payment, a return, a journal entry or a reconciliation. Today's open amount is in `outstanding_amount` on the invoice. For a past date, add up [`tabPayment Ledger Entry`](../modules/01-genel-muhasebe.md#tabpayment-ledger-entry) by `against_voucher_no`.

## 9. Mixing units

`qty` is in the unit of the line (`uom`), `stock_qty` in the stock unit of the item (`stock_uom`). Use `stock_qty` when adding up lines.

## 10. Reading current stock from the ledger

Current quantities are in [`tabBin`](../modules/10-stok-hareket.md#tabbin). For stock on a past date, add up `actual_qty` in [`tabStock Ledger Entry`](../modules/10-stok-hareket.md#tabstock-ledger-entry). Do not add up `qty_after_transaction`; it is the balance after that movement.

## 11. Looking for serial and batch numbers in the old fields

Since version 15, serial and batch details of a line are linked through `serial_and_batch_bundle` to [`tabSerial and Batch Bundle`](../modules/10-stok-hareket.md#tabserial-and-batch-bundle) and [`tabSerial and Batch Entry`](../modules/10-stok-hareket.md#tabserial-and-batch-entry). `serial_no` and `batch_no` are filled in old records but may be empty in new ones.

## 12. Including the closing voucher in income reports

At year end [`tabPeriod Closing Voucher`](../modules/01-genel-muhasebe.md#tabperiod-closing-voucher) zeroes the income and expense accounts. For the income statement of a closed year write `voucher_type <> 'Period Closing Voucher'`.

## 13. Looking for group accounts and warehouses in movements

Movements are posted only to accounts, cost centers and warehouses with `is_group = 0`. Use the `lft` and `rgt` range to find everything under a group:

```sql
SELECT a.name
FROM tabAccount u
JOIN tabAccount a ON a.company = u.company AND a.lft >= u.lft AND a.rgt <= u.rgt
WHERE u.account_number = '120' AND a.is_group = 0;
```

## 14. Writing directly to the tables

If you change a record with SQL, the accounting, stock and payment ledgers are not updated. Make changes on the screen or through the API.
