# Sürüm Farkları: 15 ve 16

[← Ana sayfa](../README.md)

Rehber sürüm 16'ya göre hazırlandı ve sürüm 15 ile karşılaştırıldı. Sürüm 15'te bulunmayan alanlar her tablonun notunda da yazar. Hazır raporlar iki sürümde de çalışan alanları kullanır.

## Sürüm 16 ile gelen tablolar

[`tabAccount Category`](../moduller/01-genel-muhasebe.md#tabaccount-category), [`tabFinancial Report Template`](../moduller/01-genel-muhasebe.md#tabfinancial-report-template), [`tabFinancial Report Row`](../moduller/01-genel-muhasebe.md#tabfinancial-report-row), [`tabBudget Distribution`](../moduller/01-genel-muhasebe.md#tabbudget-distribution), [`tabItem Wise Tax Detail`](../moduller/02-fatura-vergi.md#tabitem-wise-tax-detail), [`tabTax Withholding Group`](../moduller/02-fatura-vergi.md#tabtax-withholding-group), [`tabTax Withholding Entry`](../moduller/02-fatura-vergi.md#tabtax-withholding-entry), [`tabPayment Reference`](../moduller/03-odeme-banka.md#tabpayment-reference), [`tabBank Account Balance`](../moduller/03-odeme-banka.md#tabbank-account-balance), [`tabBank Transaction Rule`](../moduller/03-odeme-banka.md#tabbank-transaction-rule), [`tabBank Transaction Rule Accounts`](../moduller/03-odeme-banka.md#tabbank-transaction-rule-accounts), [`tabBank Transaction Rule Description Conditions`](../moduller/03-odeme-banka.md#tabbank-transaction-rule-description-conditions), [`tabBank Statement Import Log`](../moduller/03-odeme-banka.md#tabbank-statement-import-log), [`tabBank Statement Import Log Column Map`](../moduller/03-odeme-banka.md#tabbank-statement-import-log-column-map), [`tabSales Invoice Reference`](../moduller/04-perakende.md#tabsales-invoice-reference), [`tabSupplier Number At Customer`](../moduller/06-satis.md#tabsupplier-number-at-customer), [`tabDelivery Schedule Item`](../moduller/06-satis.md#tabdelivery-schedule-item), [`tabProforma Invoice`](../moduller/06-satis.md#tabproforma-invoice), [`tabProforma Invoice Item`](../moduller/06-satis.md#tabproforma-invoice-item), [`tabCustomer Number At Supplier`](../moduller/08-satinalma.md#tabcustomer-number-at-supplier), [`tabItem Lead Time`](../moduller/09-stok-tanim.md#tabitem-lead-time), [`tabItem Standard Cost`](../moduller/09-stok-tanim.md#tabitem-standard-cost), [`tabCompany Restriction`](../moduller/09-stok-tanim.md#tabcompany-restriction), [`tabLanded Cost Vendor Invoice`](../moduller/10-stok-hareket.md#tablanded-cost-vendor-invoice), [`tabStock Closing Entry`](../moduller/10-stok-hareket.md#tabstock-closing-entry), [`tabStock Closing Balance`](../moduller/10-stok-hareket.md#tabstock-closing-balance), [`tabBOM Secondary Item`](../moduller/12-uretim.md#tabbom-secondary-item), [`tabBOM Creator Material`](../moduller/12-uretim.md#tabbom-creator-material), [`tabBOM Creator Operation`](../moduller/12-uretim.md#tabbom-creator-operation), [`tabWorkstation Cost`](../moduller/12-uretim.md#tabworkstation-cost), [`tabWorkstation Operating Component`](../moduller/12-uretim.md#tabworkstation-operating-component), [`tabWorkstation Operating Component Account`](../moduller/12-uretim.md#tabworkstation-operating-component-account), [`tabJob Card Secondary Item`](../moduller/12-uretim.md#tabjob-card-secondary-item), [`tabSales Forecast`](../moduller/12-uretim.md#tabsales-forecast), [`tabSales Forecast Item`](../moduller/12-uretim.md#tabsales-forecast-item), [`tabMaster Production Schedule`](../moduller/12-uretim.md#tabmaster-production-schedule), [`tabMaster Production Schedule Item`](../moduller/12-uretim.md#tabmaster-production-schedule-item), [`tabSubcontracting Inward Order`](../moduller/13-fason.md#tabsubcontracting-inward-order), [`tabSubcontracting Inward Order Item`](../moduller/13-fason.md#tabsubcontracting-inward-order-item), [`tabSubcontracting Inward Order Received Item`](../moduller/13-fason.md#tabsubcontracting-inward-order-received-item), [`tabSubcontracting Inward Order Secondary Item`](../moduller/13-fason.md#tabsubcontracting-inward-order-secondary-item), [`tabSubcontracting Inward Order Service Item`](../moduller/13-fason.md#tabsubcontracting-inward-order-service-item), [`tabAsset Repair Purchase Invoice`](../moduller/14-duran-varlik.md#tabasset-repair-purchase-invoice), [`tabTransaction Deletion Record To Delete`](../moduller/17-sirket-personel.md#tabtransaction-deletion-record-to-delete)

## Sürüm 16'da kaldırılan tablolar

| Sürüm 15 | Yerine |
|---|---|
| `tabBOM Scrap Item` | [`tabBOM Secondary Item`](../moduller/12-uretim.md#tabbom-secondary-item) |
| `tabJob Card Scrap Item` | [`tabJob Card Secondary Item`](../moduller/12-uretim.md#tabjob-card-secondary-item) |
| `tabClosing Stock Balance` | [`tabStock Closing Entry`](../moduller/10-stok-hareket.md#tabstock-closing-entry) |
| `tabTax Withheld Vouchers` | [`tabTax Withholding Entry`](../moduller/02-fatura-vergi.md#tabtax-withholding-entry) |
| `tabAdvance Tax` | Karşılığı yok |
| `tabLead Source` | Karşılığı yok |

## Sürüm 16'da kaldırılan alanlar

| Tablo | Sürüm 15'teki alanlar |
|---|---|
| [`tabJournal Entry`](../moduller/01-genel-muhasebe.md#tabjournal-entry) | `paid_loan` |
| [`tabRepost Allowed Types`](../moduller/01-genel-muhasebe.md#tabrepost-allowed-types) | `allowed` |
| [`tabBudget`](../moduller/01-genel-muhasebe.md#tabbudget) | `fiscal_year`, `monthly_distribution` |
| [`tabSales Invoice`](../moduller/02-fatura-vergi.md#tabsales-invoice) | `campaign`, `source` |
| [`tabPurchase Invoice`](../moduller/02-fatura-vergi.md#tabpurchase-invoice) | `tax_withholding_category`, `tax_withholding_net_total`, `base_tax_withholding_net_total` |
| [`tabSales Taxes and Charges`](../moduller/02-fatura-vergi.md#tabsales-taxes-and-charges) | `item_wise_tax_detail` |
| [`tabPurchase Taxes and Charges`](../moduller/02-fatura-vergi.md#tabpurchase-taxes-and-charges) | `item_wise_tax_detail` |
| [`tabAdvance Taxes and Charges`](../moduller/02-fatura-vergi.md#tabadvance-taxes-and-charges) | `allocated_amount` |
| [`tabTax Withholding Category`](../moduller/02-fatura-vergi.md#tabtax-withholding-category) | `consider_party_ledger_amount` |
| [`tabPayment Entry`](../moduller/03-odeme-banka.md#tabpayment-entry) | `party_balance`, `paid_from_account_balance`, `paid_to_account_balance`, `apply_tax_withholding_amount` |
| [`tabPOS Profile`](../moduller/04-perakende.md#tabpos-profile) | `campaign`, `disable_grand_total_to_default_mop` |
| [`tabPOS Invoice`](../moduller/04-perakende.md#tabpos-invoice) | `campaign`, `source` |
| [`tabPOS Closing Entry Taxes`](../moduller/04-perakende.md#tabpos-closing-entry-taxes) | `rate` |
| [`tabCustomer`](../moduller/06-satis.md#tabcustomer) | `salutation` |
| [`tabQuotation`](../moduller/06-satis.md#tabquotation) | `campaign`, `source` |
| [`tabSales Order`](../moduller/06-satis.md#tabsales-order) | `source`, `campaign` |
| [`tabLead`](../moduller/07-crm.md#tablead) | `source`, `campaign_name` |
| [`tabOpportunity`](../moduller/07-crm.md#tabopportunity) | `source`, `campaign` |
| [`tabPurchase Order`](../moduller/08-satinalma.md#tabpurchase-order) | `apply_tds`, `tax_withholding_category`, `tax_withholding_net_total`, `base_tax_withholding_net_total` |
| [`tabPurchase Order Item`](../moduller/08-satinalma.md#tabpurchase-order-item) | `apply_tds`, `subcontracted_quantity` |
| [`tabItem`](../moduller/09-stok-tanim.md#tabitem) | `customer` |
| [`tabInventory Dimension`](../moduller/09-stok-tanim.md#tabinventory-dimension) | `mandatory_depends_on` |
| [`tabStock Entry Detail`](../moduller/10-stok-hareket.md#tabstock-entry-detail) | `is_scrap_item` |
| [`tabPurchase Receipt`](../moduller/10-stok-hareket.md#tabpurchase-receipt) | `tax_withholding_net_total`, `base_tax_withholding_net_total` |
| [`tabPurchase Receipt Item`](../moduller/10-stok-hareket.md#tabpurchase-receipt-item) | `apply_tds` |
| [`tabDelivery Note`](../moduller/10-stok-hareket.md#tabdelivery-note) | `campaign`, `source` |
| [`tabSerial No`](../moduller/10-stok-hareket.md#tabserial-no) | `purchase_document_no` |
| [`tabBOM`](../moduller/12-uretim.md#tabbom) | `scrap_material_cost`, `base_scrap_material_cost` |
| [`tabBOM Creator Item`](../moduller/12-uretim.md#tabbom-creator-item) | `fg_item`, `source_warehouse`, `fg_reference_id`, `parent_row_no`, `allow_alternative_item` |
| [`tabWorkstation`](../moduller/12-uretim.md#tabworkstation) | `hour_rate_electricity`, `hour_rate_consumable`, `hour_rate_rent`, `hour_rate_labour` |
| [`tabWorkstation Type`](../moduller/12-uretim.md#tabworkstation-type) | `hour_rate_electricity`, `hour_rate_consumable`, `hour_rate_rent`, `hour_rate_labour` |
| [`tabJob Card`](../moduller/12-uretim.md#tabjob-card) | `job_started`, `started_time`, `current_time`, `operation_row_number` |
| [`tabSubcontracting Receipt Item`](../moduller/13-fason.md#tabsubcontracting-receipt-item) | `is_scrap_item`, `scrap_cost_per_qty` |
| [`tabAsset`](../moduller/14-duran-varlik.md#tabasset) | `gross_purchase_amount`, `is_existing_asset`, `is_composite_asset` |
| [`tabAsset Depreciation Schedule`](../moduller/14-duran-varlik.md#tabasset-depreciation-schedule) | `gross_purchase_amount` |
| [`tabAsset Capitalization`](../moduller/14-duran-varlik.md#tabasset-capitalization) | `target_item_name`, `target_is_fixed_asset`, `target_batch_no`, `target_qty`, `target_has_batch_no`, `target_has_serial_no`, `target_serial_no`, `target_asset_location`, `capitalization_method` |
| [`tabAsset Repair`](../moduller/14-duran-varlik.md#tabasset-repair) | `stock_consumption`, `purchase_invoice` |
| [`tabCompany`](../moduller/17-sirket-personel.md#tabcompany) | `expenses_included_in_valuation`, `expenses_included_in_asset_valuation` |
| [`tabTransaction Deletion Record`](../moduller/17-sirket-personel.md#tabtransaction-deletion-record) | `delete_bin_data`, `delete_leads_and_addresses`, `clear_notifications`, `reset_company_default_values`, `delete_transactions`, `initialize_doctypes_table` |

Yükseltilen veritabanlarında kaldırılan sütunlar silinmeden kalabilir; dolu görünmeleri kullanıldıkları anlamına gelmez.
