# Tablo İlişki Şeması

[← Ana sayfa](../README.md)

ERPNext veritabanında yabancı anahtar tanımlamaz; bağlantılar uygulamada denetlenir. Bağlantı alanı, karşı tablonun `name` değerini tutar. Şemalarda tablo adlarının başındaki `tab` ve aradaki boşluklar yazılmadı.

## Satış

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

## Satınalma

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

## Muhasebe ve ödeme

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

## Stok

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

## Üretim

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

Adres ve ilgili kişiler [`tabDynamic Link`](../moduller/18-adres-iletisim.md#tabdynamic-link) tablosuyla bağlanır: `parent` adresin kaydı, `link_doctype` ve `link_name` carinin kaydıdır.

```sql
SELECT a.address_line1, a.city, d.link_name AS customer
FROM tabAddress a
JOIN `tabDynamic Link` d ON d.parent = a.name AND d.parenttype = 'Address' AND d.link_doctype = 'Customer';
```
