-- Items whose projected quantity has reached the reorder level
WITH p AS (
    SELECT 'Company Name' AS company
)
SELECT i.item_code AS item_code, i.item_name AS item_name, w.warehouse_name AS warehouse,
       COALESCE(b.actual_qty, 0) AS on_hand, COALESCE(b.projected_qty, 0) AS projected,
       r.warehouse_reorder_level AS reorder_level, r.warehouse_reorder_qty AS reorder_qty, r.material_request_type AS request_type
FROM p
JOIN `tabWarehouse` w ON w.company = p.company
JOIN `tabItem Reorder` r ON r.warehouse = w.name AND r.parenttype = 'Item'
JOIN `tabItem` i ON i.name = r.parent AND i.disabled = 0
LEFT JOIN `tabBin` b ON b.item_code = i.name AND b.warehouse = r.warehouse
WHERE r.warehouse_reorder_level > 0
  AND COALESCE(b.projected_qty, 0) <= r.warehouse_reorder_level
ORDER BY item_code, warehouse;
