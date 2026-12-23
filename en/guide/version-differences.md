# Version Differences: 15 and 16

[← Home](../README.md)

The guide is based on version 16 and was compared with version 15. Fields missing from version 15 are also noted on each table. The ready-made reports use fields that exist in both versions.

## Tables new in version 16

[`tabAccount Category`](../modules/01-genel-muhasebe.md#tabaccount-category), [`tabFinancial Report Template`](../modules/01-genel-muhasebe.md#tabfinancial-report-template), [`tabFinancial Report Row`](../modules/01-genel-muhasebe.md#tabfinancial-report-row), [`tabBudget Distribution`](../modules/01-genel-muhasebe.md#tabbudget-distribution), [`tabItem Wise Tax Detail`](../modules/02-fatura-vergi.md#tabitem-wise-tax-detail), [`tabTax Withholding Group`](../modules/02-fatura-vergi.md#tabtax-withholding-group), [`tabTax Withholding Entry`](../modules/02-fatura-vergi.md#tabtax-withholding-entry), [`tabPayment Reference`](../modules/03-odeme-banka.md#tabpayment-reference), [`tabBank Account Balance`](../modules/03-odeme-banka.md#tabbank-account-balance), [`tabBank Transaction Rule`](../modules/03-odeme-banka.md#tabbank-transaction-rule), [`tabBank Transaction Rule Accounts`](../modules/03-odeme-banka.md#tabbank-transaction-rule-accounts), [`tabBank Transaction Rule Description Conditions`](../modules/03-odeme-banka.md#tabbank-transaction-rule-description-conditions), [`tabBank Statement Import Log`](../modules/03-odeme-banka.md#tabbank-statement-import-log), [`tabBank Statement Import Log Column Map`](../modules/03-odeme-banka.md#tabbank-statement-import-log-column-map), [`tabSales Invoice Reference`](../modules/04-perakende.md#tabsales-invoice-reference), [`tabSupplier Number At Customer`](../modules/06-satis.md#tabsupplier-number-at-customer), [`tabDelivery Schedule Item`](../modules/06-satis.md#tabdelivery-schedule-item), [`tabProforma Invoice`](../modules/06-satis.md#tabproforma-invoice), [`tabProforma Invoice Item`](../modules/06-satis.md#tabproforma-invoice-item), [`tabCustomer Number At Supplier`](../modules/08-satinalma.md#tabcustomer-number-at-supplier), [`tabItem Lead Time`](../modules/09-stok-tanim.md#tabitem-lead-time), [`tabItem Standard Cost`](../modules/09-stok-tanim.md#tabitem-standard-cost), [`tabCompany Restriction`](../modules/09-stok-tanim.md#tabcompany-restriction), [`tabLanded Cost Vendor Invoice`](../modules/10-stok-hareket.md#tablanded-cost-vendor-invoice), [`tabStock Closing Entry`](../modules/10-stok-hareket.md#tabstock-closing-entry), [`tabStock Closing Balance`](../modules/10-stok-hareket.md#tabstock-closing-balance), [`tabBOM Secondary Item`](../modules/12-uretim.md#tabbom-secondary-item), [`tabBOM Creator Material`](../modules/12-uretim.md#tabbom-creator-material), [`tabBOM Creator Operation`](../modules/12-uretim.md#tabbom-creator-operation), [`tabWorkstation Cost`](../modules/12-uretim.md#tabworkstation-cost), [`tabWorkstation Operating Component`](../modules/12-uretim.md#tabworkstation-operating-component), [`tabWorkstation Operating Component Account`](../modules/12-uretim.md#tabworkstation-operating-component-account), [`tabJob Card Secondary Item`](../modules/12-uretim.md#tabjob-card-secondary-item), [`tabSales Forecast`](../modules/12-uretim.md#tabsales-forecast), [`tabSales Forecast Item`](../modules/12-uretim.md#tabsales-forecast-item), [`tabMaster Production Schedule`](../modules/12-uretim.md#tabmaster-production-schedule), [`tabMaster Production Schedule Item`](../modules/12-uretim.md#tabmaster-production-schedule-item), [`tabSubcontracting Inward Order`](../modules/13-fason.md#tabsubcontracting-inward-order), [`tabSubcontracting Inward Order Item`](../modules/13-fason.md#tabsubcontracting-inward-order-item), [`tabSubcontracting Inward Order Received Item`](../modules/13-fason.md#tabsubcontracting-inward-order-received-item), [`tabSubcontracting Inward Order Secondary Item`](../modules/13-fason.md#tabsubcontracting-inward-order-secondary-item), [`tabSubcontracting Inward Order Service Item`](../modules/13-fason.md#tabsubcontracting-inward-order-service-item), [`tabAsset Repair Purchase Invoice`](../modules/14-duran-varlik.md#tabasset-repair-purchase-invoice), [`tabTransaction Deletion Record To Delete`](../modules/17-sirket-personel.md#tabtransaction-deletion-record-to-delete)

## Tables removed in version 16

| Version 15 | Replaced by |
|---|---|
| `tabBOM Scrap Item` | [`tabBOM Secondary Item`](../modules/12-uretim.md#tabbom-secondary-item) |
| `tabJob Card Scrap Item` | [`tabJob Card Secondary Item`](../modules/12-uretim.md#tabjob-card-secondary-item) |
| `tabClosing Stock Balance` | [`tabStock Closing Entry`](../modules/10-stok-hareket.md#tabstock-closing-entry) |
| `tabTax Withheld Vouchers` | [`tabTax Withholding Entry`](../modules/02-fatura-vergi.md#tabtax-withholding-entry) |
| `tabAdvance Tax` | No equivalent |
| `tabLead Source` | No equivalent |

## Fields removed in version 16

| Table | Fields in version 15 |
|---|---|
| [`tabJournal Entry`](../modules/01-genel-muhasebe.md#tabjournal-entry) | `paid_loan` |
| [`tabRepost Allowed Types`](../modules/01-genel-muhasebe.md#tabrepost-allowed-types) | `allowed` |
| [`tabBudget`](../modules/01-genel-muhasebe.md#tabbudget) | `fiscal_year`, `monthly_distribution` |
| [`tabSales Invoice`](../modules/02-fatura-vergi.md#tabsales-invoice) | `campaign`, `source` |
| [`tabPurchase Invoice`](../modules/02-fatura-vergi.md#tabpurchase-invoice) | `tax_withholding_category`, `tax_withholding_net_total`, `base_tax_withholding_net_total` |
| [`tabSales Taxes and Charges`](../modules/02-fatura-vergi.md#tabsales-taxes-and-charges) | `item_wise_tax_detail` |
| [`tabPurchase Taxes and Charges`](../modules/02-fatura-vergi.md#tabpurchase-taxes-and-charges) | `item_wise_tax_detail` |
| [`tabAdvance Taxes and Charges`](../modules/02-fatura-vergi.md#tabadvance-taxes-and-charges) | `allocated_amount` |
| [`tabTax Withholding Category`](../modules/02-fatura-vergi.md#tabtax-withholding-category) | `consider_party_ledger_amount` |
| [`tabPayment Entry`](../modules/03-odeme-banka.md#tabpayment-entry) | `party_balance`, `paid_from_account_balance`, `paid_to_account_balance`, `apply_tax_withholding_amount` |
| [`tabPOS Profile`](../modules/04-perakende.md#tabpos-profile) | `campaign`, `disable_grand_total_to_default_mop` |
| [`tabPOS Invoice`](../modules/04-perakende.md#tabpos-invoice) | `campaign`, `source` |
| [`tabPOS Closing Entry Taxes`](../modules/04-perakende.md#tabpos-closing-entry-taxes) | `rate` |
| [`tabCustomer`](../modules/06-satis.md#tabcustomer) | `salutation` |
| [`tabQuotation`](../modules/06-satis.md#tabquotation) | `campaign`, `source` |
| [`tabSales Order`](../modules/06-satis.md#tabsales-order) | `source`, `campaign` |
| [`tabLead`](../modules/07-crm.md#tablead) | `source`, `campaign_name` |
| [`tabOpportunity`](../modules/07-crm.md#tabopportunity) | `source`, `campaign` |
| [`tabPurchase Order`](../modules/08-satinalma.md#tabpurchase-order) | `apply_tds`, `tax_withholding_category`, `tax_withholding_net_total`, `base_tax_withholding_net_total` |
| [`tabPurchase Order Item`](../modules/08-satinalma.md#tabpurchase-order-item) | `apply_tds`, `subcontracted_quantity` |
| [`tabItem`](../modules/09-stok-tanim.md#tabitem) | `customer` |
| [`tabInventory Dimension`](../modules/09-stok-tanim.md#tabinventory-dimension) | `mandatory_depends_on` |
| [`tabStock Entry Detail`](../modules/10-stok-hareket.md#tabstock-entry-detail) | `is_scrap_item` |
| [`tabPurchase Receipt`](../modules/10-stok-hareket.md#tabpurchase-receipt) | `tax_withholding_net_total`, `base_tax_withholding_net_total` |
| [`tabPurchase Receipt Item`](../modules/10-stok-hareket.md#tabpurchase-receipt-item) | `apply_tds` |
| [`tabDelivery Note`](../modules/10-stok-hareket.md#tabdelivery-note) | `campaign`, `source` |
| [`tabSerial No`](../modules/10-stok-hareket.md#tabserial-no) | `purchase_document_no` |
| [`tabBOM`](../modules/12-uretim.md#tabbom) | `scrap_material_cost`, `base_scrap_material_cost` |
| [`tabBOM Creator Item`](../modules/12-uretim.md#tabbom-creator-item) | `fg_item`, `source_warehouse`, `fg_reference_id`, `parent_row_no`, `allow_alternative_item` |
| [`tabWorkstation`](../modules/12-uretim.md#tabworkstation) | `hour_rate_electricity`, `hour_rate_consumable`, `hour_rate_rent`, `hour_rate_labour` |
| [`tabWorkstation Type`](../modules/12-uretim.md#tabworkstation-type) | `hour_rate_electricity`, `hour_rate_consumable`, `hour_rate_rent`, `hour_rate_labour` |
| [`tabJob Card`](../modules/12-uretim.md#tabjob-card) | `job_started`, `started_time`, `current_time`, `operation_row_number` |
| [`tabSubcontracting Receipt Item`](../modules/13-fason.md#tabsubcontracting-receipt-item) | `is_scrap_item`, `scrap_cost_per_qty` |
| [`tabAsset`](../modules/14-duran-varlik.md#tabasset) | `gross_purchase_amount`, `is_existing_asset`, `is_composite_asset` |
| [`tabAsset Depreciation Schedule`](../modules/14-duran-varlik.md#tabasset-depreciation-schedule) | `gross_purchase_amount` |
| [`tabAsset Capitalization`](../modules/14-duran-varlik.md#tabasset-capitalization) | `target_item_name`, `target_is_fixed_asset`, `target_batch_no`, `target_qty`, `target_has_batch_no`, `target_has_serial_no`, `target_serial_no`, `target_asset_location`, `capitalization_method` |
| [`tabAsset Repair`](../modules/14-duran-varlik.md#tabasset-repair) | `stock_consumption`, `purchase_invoice` |
| [`tabCompany`](../modules/17-sirket-personel.md#tabcompany) | `expenses_included_in_valuation`, `expenses_included_in_asset_valuation` |
| [`tabTransaction Deletion Record`](../modules/17-sirket-personel.md#tabtransaction-deletion-record) | `delete_bin_data`, `delete_leads_and_addresses`, `clear_notifications`, `reset_company_default_values`, `delete_transactions`, `initialize_doctypes_table` |

In upgraded databases the removed columns may still be there; having values does not mean they are in use.
