-- Stock by warehouse
-- Source: tabBin. Quantities are in the stock unit; the value is in the company currency.
WITH p AS (
    SELECT 'Company Name' AS company
)
SELECT i.item_code AS item_code, i.item_name AS item_name, w.warehouse_name AS warehouse, i.stock_uom AS unit,
       b.actual_qty AS on_hand, b.reserved_qty AS reserved_for_sales, b.reserved_qty_for_production AS reserved_for_production,
       b.ordered_qty AS on_order, b.projected_qty AS projected, b.stock_value AS stock_value
FROM p
JOIN `tabWarehouse` w ON w.company = p.company
JOIN `tabBin` b ON b.warehouse = w.name
JOIN `tabItem` i ON i.name = b.item_code
WHERE b.actual_qty <> 0 OR b.reserved_qty <> 0 OR b.ordered_qty <> 0
ORDER BY item_code, warehouse;
