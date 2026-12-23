# Reports

[← Home](../README.md)

| Report | What it shows |
|---|---|
| [Customer aging](01-musteri-yaslandirma.sql) | Open receivables by days overdue: 30/60/90 |
| [Unpaid purchase invoices](02-tedarikci-acik-faturalar.sql) | Invoices payable to suppliers, due date and delay |
| [Party balances](03-cari-bakiye.sql) | Customer and supplier balances as of a date |
| [Trial balance](04-mizan.sql) | Opening balance, debit, credit and closing balance by account |
| [Stock on hand](05-stok-durumu.sql) | Quantity on hand, reserved, on order and value by warehouse |
| [Open sales orders](06-acik-satis-siparisleri.sql) | Undelivered order quantity and amount |
| [Open purchase orders](07-acik-satinalma-siparisleri.sql) | Order quantity not yet received and delay |
| [Monthly sales](08-aylik-satis.sql) | Sales, returns and net sales by month |
| [Best-selling items](09-en-cok-satan-urunler.sql) | Quantity and amount net of returns |
| [Slow-moving stock](10-hareketsiz-stok.sql) | Items with no issue for a long time |
| [Open work orders](11-acik-is-emirleri.sql) | Produced and remaining quantity, delay |
| [Tax account summary](12-kdv-ozeti.sql) | Debit, credit and net amount by month and tax account |
| [Expenses by cost center](13-masraf-merkezi.sql) | Expenses by cost center and account |
| [Items to reorder](14-kritik-stok.sql) | Items whose projected quantity is below the reorder level |
| [Cash and bank balances](15-kasa-banka.sql) | Balance by account in company and account currency |
| [Invoice and payment matching](16-fatura-tahsilat.sql) | Which payment or return settled which invoice |
| [Expiry dates](17-son-kullanma.sql) | Batches that have expired or will expire soon |
| [Project hours](18-zaman-cizelgesi.sql) | Hours, cost and billing amount by project and employee |
| [Item profitability](19-urun-karliligi.sql) | Net sales, cost, profit and margin by item |
| [Inventory turnover](20-stok-devir-hizi.sql) | Issues divided by average stock, and days on hand |
| [Purchasing performance](21-satinalma-performansi.sql) | On-time delivery, delay and fill rate by vendor |
| [VAT check](22-kdv-kontrolu.sql) | Differences between recorded VAT and VAT calculated from the rate |

## Before you run them

- The queries are written for **MariaDB** and use fields that exist in versions 15 and 16.
- Change the company name and dates in the `p` section at the top of each query. Company names: ``SELECT name FROM `tabCompany` ``.
- The queries do not apply ERPNext's permissions; whoever connects sees all records. Use a database user with read-only rights.
- On Frappe Cloud you need to enable database access in the site settings; availability depends on the plan.
- On large databases, try a short date range first.
- The queries were tested on MariaDB 10.11 with made-up data, not on a real ERPNext database.
