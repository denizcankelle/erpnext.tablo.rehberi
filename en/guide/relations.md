# Table Relations

[← Home](../README.md)

ERPNext does not define foreign keys in the database; links are checked by the application. A link field holds the `name` of the other table. The `tab` prefix and the spaces in table names are left out of the diagrams.

## Selling

```mermaid
erDiagram
    Customer ||--o{ SalesOrder : "customer"
    SalesOrder ||--o{ SalesOrderItem : "parent"
    Item ||--o{ SalesOrderItem : "item_code"
    SalesOrder ||--o{ DeliveryNoteItem : "against_sales_order"
    SalesOrderItem ||--o{ DeliveryNoteItem : "so_detail"
    DeliveryNote ||--o{ DeliveryNoteItem : "parent"
    SalesOrder ||--o{ SalesInvoiceItem : "sales_order"
    DeliveryNote ||--o{ SalesInvoiceItem : "delivery_note"
    SalesInvoice ||--o{ SalesInvoiceItem : "parent"
    SalesInvoice ||--o{ SalesTaxesAndCharges : "parent"
```

## Buying

```mermaid
erDiagram
    MaterialRequest ||--o{ PurchaseOrderItem : "material_request"
    Supplier ||--o{ PurchaseOrder : "supplier"
    PurchaseOrder ||--o{ PurchaseOrderItem : "parent"
    PurchaseOrder ||--o{ PurchaseReceiptItem : "purchase_order"
    PurchaseReceipt ||--o{ PurchaseReceiptItem : "parent"
    PurchaseOrder ||--o{ PurchaseInvoiceItem : "purchase_order"
    PurchaseReceipt ||--o{ PurchaseInvoiceItem : "purchase_receipt"
    PurchaseInvoice ||--o{ PurchaseInvoiceItem : "parent"
```

## Accounting and payments

```mermaid
erDiagram
    Account ||--o{ GLEntry : "account"
    CostCenter ||--o{ GLEntry : "cost_center"
    SalesInvoice ||--o{ GLEntry : "voucher_no"
    SalesInvoice ||--o{ PaymentLedgerEntry : "against_voucher_no"
    PaymentEntry ||--o{ PaymentEntryReference : "parent"
    SalesInvoice ||--o{ PaymentEntryReference : "reference_name"
    PaymentEntry ||--o{ PaymentLedgerEntry : "voucher_no"
    JournalEntry ||--o{ JournalEntryAccount : "parent"
```

## Stock

```mermaid
erDiagram
    ItemGroup ||--o{ Item : "item_group"
    Item ||--o{ Bin : "item_code"
    Warehouse ||--o{ Bin : "warehouse"
    Item ||--o{ StockLedgerEntry : "item_code"
    Warehouse ||--o{ StockLedgerEntry : "warehouse"
    StockEntry ||--o{ StockEntryDetail : "parent"
    StockEntry ||--o{ StockLedgerEntry : "voucher_no"
    SerialAndBatchBundle ||--o{ SerialAndBatchEntry : "parent"
    SerialAndBatchBundle ||--o{ StockLedgerEntry : "serial_and_batch_bundle"
    Batch ||--o{ SerialAndBatchEntry : "batch_no"
```

## Manufacturing

```mermaid
erDiagram
    Item ||--o{ BOM : "item"
    BOM ||--o{ BOMItem : "parent"
    BOM ||--o{ BOMOperation : "parent"
    BOM ||--o{ WorkOrder : "bom_no"
    SalesOrder ||--o{ WorkOrder : "sales_order"
    ProductionPlan ||--o{ WorkOrder : "production_plan"
    WorkOrder ||--o{ WorkOrderItem : "parent"
    WorkOrder ||--o{ JobCard : "work_order"
    WorkOrder ||--o{ StockEntry : "work_order"
```

Addresses and contacts are linked through [`tabDynamic Link`](../modules/18-adres-iletisim.md#tabdynamic-link): `parent` is the address record, `link_doctype` and `link_name` are the party.

```sql
SELECT a.address_line1, a.city, d.link_name AS customer
FROM tabAddress a
JOIN `tabDynamic Link` d ON d.parent = a.name AND d.parenttype = 'Address' AND d.link_doctype = 'Customer';
```
