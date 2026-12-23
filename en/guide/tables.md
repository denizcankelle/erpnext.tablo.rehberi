# Most Used Tables and Codes

[← Home](../README.md)

## Where to start

| Looking for | Table |
|---|---|
| Customer, supplier | [`tabCustomer`](../modules/06-satis.md#tabcustomer), [`tabSupplier`](../modules/08-satinalma.md#tabsupplier) |
| Item master, price | [`tabItem`](../modules/09-stok-tanim.md#tabitem), [`tabItem Price`](../modules/05-fiyat-iskonto.md#tabitem-price) |
| Current stock by warehouse | [`tabBin`](../modules/10-stok-hareket.md#tabbin) |
| Stock movements and cost | [`tabStock Ledger Entry`](../modules/10-stok-hareket.md#tabstock-ledger-entry) |
| Sales order and lines | [`tabSales Order`](../modules/06-satis.md#tabsales-order), [`tabSales Order Item`](../modules/06-satis.md#tabsales-order-item) |
| Delivery note | [`tabDelivery Note`](../modules/10-stok-hareket.md#tabdelivery-note), [`tabDelivery Note Item`](../modules/10-stok-hareket.md#tabdelivery-note-item) |
| Sales invoice | [`tabSales Invoice`](../modules/02-fatura-vergi.md#tabsales-invoice), [`tabSales Invoice Item`](../modules/02-fatura-vergi.md#tabsales-invoice-item), taxes [`tabSales Taxes and Charges`](../modules/02-fatura-vergi.md#tabsales-taxes-and-charges) |
| Purchase order | [`tabPurchase Order`](../modules/08-satinalma.md#tabpurchase-order), [`tabPurchase Order Item`](../modules/08-satinalma.md#tabpurchase-order-item) |
| Purchase receipt, purchase invoice | [`tabPurchase Receipt`](../modules/10-stok-hareket.md#tabpurchase-receipt), [`tabPurchase Invoice`](../modules/02-fatura-vergi.md#tabpurchase-invoice) |
| Receipts and payments | [`tabPayment Entry`](../modules/03-odeme-banka.md#tabpayment-entry), documents settled [`tabPayment Entry Reference`](../modules/03-odeme-banka.md#tabpayment-entry-reference) |
| Open receivables and payables | [`tabPayment Ledger Entry`](../modules/01-genel-muhasebe.md#tabpayment-ledger-entry) |
| Ledger entries, chart of accounts | [`tabGL Entry`](../modules/01-genel-muhasebe.md#tabgl-entry), [`tabAccount`](../modules/01-genel-muhasebe.md#tabaccount) |
| Journal entry | [`tabJournal Entry`](../modules/01-genel-muhasebe.md#tabjournal-entry), [`tabJournal Entry Account`](../modules/01-genel-muhasebe.md#tabjournal-entry-account) |
| BOM, work order, job card | [`tabBOM`](../modules/12-uretim.md#tabbom), [`tabWork Order`](../modules/12-uretim.md#tabwork-order), [`tabJob Card`](../modules/12-uretim.md#tabjob-card) |
| Batches and serial numbers | [`tabBatch`](../modules/10-stok-hareket.md#tabbatch), [`tabSerial No`](../modules/10-stok-hareket.md#tabserial-no), [`tabSerial and Batch Entry`](../modules/10-stok-hareket.md#tabserial-and-batch-entry) |
| Fixed assets | [`tabAsset`](../modules/14-duran-varlik.md#tabasset), [`tabAsset Depreciation Schedule`](../modules/14-duran-varlik.md#tabasset-depreciation-schedule) |
| Projects, tasks, timesheets | [`tabProject`](../modules/15-proje.md#tabproject), [`tabTask`](../modules/15-proje.md#tabtask), [`tabTimesheet`](../modules/15-proje.md#tabtimesheet) |
| Addresses and contacts | [`tabAddress`](../modules/18-adres-iletisim.md#tabaddress), [`tabContact`](../modules/18-adres-iletisim.md#tabcontact), linked by [`tabDynamic Link`](../modules/18-adres-iletisim.md#tabdynamic-link) |
| Company, warehouse, cost center | [`tabCompany`](../modules/17-sirket-personel.md#tabcompany), [`tabWarehouse`](../modules/09-stok-tanim.md#tabwarehouse), [`tabCost Center`](../modules/01-genel-muhasebe.md#tabcost-center) |
| Who changed what? | [`tabVersion`](../modules/19-sistem.md#tabversion) |
| Attachments | [`tabFile`](../modules/19-sistem.md#tabfile) |

## Basic concepts

### DocType and table name

Every DocType in ERPNext has a table named with the prefix `tab`: the "Sales Invoice" document is the table `tabSales Invoice`. Because the name contains spaces, write it in backticks in MariaDB:

```sql
SELECT name, customer, base_grand_total FROM `tabSales Invoice` WHERE docstatus = 1;
```

On PostgreSQL installations use double quotes: `"tabSales Invoice"`.

### Columns found in every table

| Column | Meaning |
|---|---|
| `name` | Primary key. It can be a document number, a code or a random value |
| `docstatus` | 0 draft, 1 submitted, 2 cancelled |
| `creation`, `modified` | Creation time and time of the last change |
| `owner`, `modified_by` | User who created and who last changed the record |
| `idx` | Line number |

The module pages list `docstatus` only for documents that can be submitted and `idx` only for child tables. `creation`, `modified`, `owner` and `modified_by` are not repeated.

### Child tables

Document lines are in separate tables linked to the parent by three columns: `parent` (the `name` of the parent), `parenttype` (its document type) and `parentfield` (the field on the parent). One child table can serve several documents. [`tabSales Taxes and Charges`](../modules/02-fatura-vergi.md#tabsales-taxes-and-charges), for example, holds the taxes of both orders and invoices, so always filter on `parenttype`.

```sql
SELECT s.name, k.item_code, k.qty
FROM `tabSales Order` s
JOIN `tabSales Order Item` k ON k.parent = s.name AND k.parenttype = 'Sales Order';
```

### Links to more than one table

Fields such as `party`, `voucher_no` and `reference_name` can point to different tables. The field next to them names the table: `party_type`, `voucher_type`, `reference_doctype`.

### Currency: fields starting with `base_`

Documents store every amount twice. `grand_total` is in the currency of the document, `base_grand_total` in the currency of the company. Use the `base_` fields when adding up.

### Single settings documents

Documents with a single record, such as "Accounts Settings" or "Stock Settings", have no table of their own; their values are rows in `tabSingles`:

```sql
SELECT field, value FROM tabSingles WHERE doctype = 'Stock Settings';
```

### Custom fields

Fields added later are real columns in the same table and usually start with `custom_`. They are listed in `tabCustom Field`.

## Code lists

Status and type fields store English text, not numbers; write the English value in queries even if the screen is translated.

### `tabAccount.account_type`: account type

`Accumulated Depreciation`, `Asset Received But Not Billed`, `Bank`, `Cash`, `Chargeable`, `Capital Work in Progress`, `Cost of Goods Sold`, `Current Asset`, `Current Liability`, `Depreciation`, `Direct Expense`, `Direct Income`, `Equity`, `Expense Account`, `Expenses Included In Asset Valuation`, `Expenses Included In Valuation`, `Fixed Asset`, `Income Account`, `Indirect Expense`, `Indirect Income`, `Liability`, `Payable`, `Receivable`, `Round Off`, `Round Off for Opening`, `Stock`, `Stock Adjustment`, `Stock Received But Not Billed`, `Service Received But Not Billed`, `Tax`, `Temporary`

### `tabAccount.root_type`: root type

`Asset`, `Liability`, `Income`, `Expense`, `Equity`

### `tabSales Order.status`: sales order status

`Draft`, `On Hold`, `To Pay`, `To Deliver and Bill`, `To Bill`, `To Deliver`, `Completed`, `Cancelled`, `Closed`

### `tabSales Invoice.status`: sales invoice status

`Draft`, `Return`, `Credit Note Issued`, `Submitted`, `Paid`, `Partly Paid`, `Unpaid`, `Unpaid and Discounted`, `Partly Paid and Discounted`, `Overdue and Discounted`, `Overdue`, `Cancelled`, `Internal Transfer`

### `tabPurchase Invoice.status`: purchase invoice status

`Draft`, `Return`, `Debit Note Issued`, `Submitted`, `Paid`, `Partly Paid`, `Unpaid`, `Overdue`, `Cancelled`, `Internal Transfer`

### `tabPurchase Order.status`: purchase order status

`Draft`, `On Hold`, `To Pay`, `To Receive and Bill`, `To Bill`, `To Receive`, `Completed`, `Cancelled`, `Closed`, `Delivered`

### `tabDelivery Note.status`: delivery note status

`Draft`, `To Bill`, `Partially Billed`, `Completed`, `Return`, `Return Issued`, `Cancelled`, `Closed`

### `tabStock Entry.purpose`: stock entry purpose

`Material Issue`, `Material Receipt`, `Material Transfer`, `Material Transfer for Manufacture`, `Material Consumption for Manufacture`, `Manufacture`, `Repack`, `Send to Subcontractor`, `Disassemble`, `Receive from Customer`, `Return Raw Material to Customer`, `Subcontracting Delivery`, `Subcontracting Return`

### `tabWork Order.status`: work order status

`Draft`, `Submitted`, `Not Started`, `In Process`, `Stock Reserved`, `Stock Partially Reserved`, `Completed`, `Stopped`, `Closed`, `Cancelled`

### `tabPayment Entry.payment_type`: payment type

`Receive`, `Pay`, `Internal Transfer`

### `tabMaterial Request.material_request_type`: material request type

`Purchase`, `Material Transfer`, `Material Issue`, `Manufacture`, `Subcontracting`, `Customer Provided`
