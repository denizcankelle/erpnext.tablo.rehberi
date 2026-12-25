[Türkçe](../README.md)

# ERPNext Table Guide

A reference for the database (MariaDB) of the open source ERPNext, organized by module. 531 tables and 8,727 fields with their types, descriptions, codes and relations. Based on version 16, with the differences from version 15 marked.

> **Note:** The descriptions were prepared with the help of AI. This project is not official ERPNext documentation and may contain errors. Tables vary by version and installed apps; check your own system before relying on them.

**[Search tables, fields or ready-made queries](https://denizcankelle.github.io/erpnext.tablo.rehberi/en/)** (works on phones too). Type your company name and the queries will use it.

## Modules

| Module | Tables |
|---|---|
| [General Ledger](modules/01-genel-muhasebe.md) | 50 |
| [Invoicing and Taxes](modules/02-fatura-vergi.md) | 41 |
| [Payments and Banking](modules/03-odeme-banka.md) | 44 |
| [Point of Sale](modules/04-perakende.md) | 23 |
| [Pricing and Discounts](modules/05-fiyat-iskonto.md) | 22 |
| [Selling](modules/06-satis.md) | 30 |
| [CRM](modules/07-crm.md) | 26 |
| [Buying](modules/08-satinalma.md) | 20 |
| [Item Master](modules/09-stok-tanim.md) | 30 |
| [Stock Transactions and Warehouse](modules/10-stok-hareket.md) | 42 |
| [Quality](modules/11-kalite.md) | 21 |
| [Manufacturing](modules/12-uretim.md) | 45 |
| [Subcontracting](modules/13-fason.md) | 13 |
| [Fixed Assets](modules/14-duran-varlik.md) | 26 |
| [Projects and Timesheets](modules/15-proje.md) | 14 |
| [Support and Maintenance](modules/16-servis.md) | 18 |
| [Company and Employees](modules/17-sirket-personel.md) | 19 |
| [Addresses, Contacts and Communication](modules/18-adres-iletisim.md) | 20 |
| [System, Permissions and Workflow](modules/19-sistem.md) | 27 |

## Other pages

- [List of all tables](https://denizcankelle.github.io/erpnext.tablo.rehberi/en/tablolar.html): a separate page for each table
- [Quick start: most used tables, basic concepts and code lists](guide/tables.md)
- [Reports](reports/README.md): aging, party balances, trial balance, stock, open orders, monthly sales, slow-moving stock, work orders, taxes, cost centers, profitability, inventory turnover, purchasing performance, VAT check and more
- How to: [ERPNext: customer and supplier balance query](https://denizcankelle.github.io/erp.tablo.rehberi/en/nasil/erpnext-cari-bakiye.html), [ERPNext: sales invoice and items query](https://denizcankelle.github.io/erp.tablo.rehberi/en/nasil/erpnext-satis-faturalari.html), [ERPNext: which table holds the stock quantity?](https://denizcankelle.github.io/erp.tablo.rehberi/en/nasil/erpnext-stok-miktari.html)
- [Version differences: 15 and 16](guide/version-differences.md)
- [Table relations](guide/relations.md) ([view on the site](https://denizcankelle.github.io/erp.tablo.rehberi/en/sema/erpnext.html))
- [Common mistakes](guide/common-mistakes.md)
- [Checking against your own system](../dogrulama/README.md) (Turkish)
- [Version and changes](CHANGELOG.md)

Search across all programs and table equivalents: [ERP Table Guide](https://denizcankelle.github.io/erp.tablo.rehberi/en/)

AI tools such as Claude can read table and field names straight from this guide: [AI connection (MCP)](https://github.com/denizcankelle/erp.tablo.rehberi/blob/main/mcp/README.md#english)

## Reading notes

- **Table name:** the document type with the prefix `tab`, written in backticks: `` `tabSales Invoice` ``.
- **Approval status:** `docstatus` is 0 for draft, 1 for submitted, 2 for cancelled.
- **Columns not repeated:** `creation`, `modified`, `owner` and `modified_by` are in every table. Some tables also have the system columns `_user_tags`, `_comments`, `_assign` and `_liked_by`.
- **Codes:** the values stored in the database are listed in parentheses.
- **Company currency:** amounts starting with `base_` are in the company currency, the others in the document currency.
- **Not included:** single settings documents (stored in `tabSingles`), virtual documents, country-specific tables, EDI, telephony and portal tables. From the Frappe framework under ERPNext, only the tables useful for reporting are included, and `tabDocType` has only its main fields.
- **HR and payroll** have been a separate app (Frappe HR) since version 14; their tables are not here.
- The sample queries are for MariaDB and only read data.

## How it was prepared

Tables, fields, types, codes and relations were read by a script from the DocType definitions (JSON) of ERPNext and Frappe; the types follow Frappe's MariaDB type map. The reports were run on MariaDB 10.11 with made-up data, on tables built from these definitions, and the results were compared with values worked out by hand. No comparison was made with an installed ERPNext database; you can use the [checking tool](../dogrulama/README.md) for that.

## Sources

- [frappe/erpnext](https://github.com/frappe/erpnext), branches `version-16` (16.64.0) and `version-15` (15.129.3), GNU GPL v3
- [frappe/frappe](https://github.com/frappe/frappe), branches `version-16` (16.68.0) and `version-15` (15.132.1), MIT

Only facts such as names, labels, types, codes and relations were taken. The table descriptions and queries were written for this guide; no code or help text was copied from the source.

## Contributing

If you see a missing or wrong description, fill in the [correction form](https://github.com/denizcankelle/erpnext.tablo.rehberi/issues/new?template=fix-description.yml) or open a pull request. Do not share real company data, passwords or connection details. The English texts are in `ceviri/en.json`; after a change, run `python arac/veri_uret.py`, `python arac/en_uret.py`, `python arac/sayfa_uret.py` and `python arac/denetle.py` in this order. GitHub runs the same check automatically.

## License

[Apache 2.0](../LICENSE). Notices are in the [NOTICE](../NOTICE) file.

ERPNext and Frappe are trademarks of Frappe Technologies Pvt. Ltd. This project is not affiliated with Frappe Technologies.
