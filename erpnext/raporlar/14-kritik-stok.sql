-- Öngörülen miktarı yeniden sipariş düzeyine inen stoklar
WITH p AS (
    SELECT 'Şirket Adı' AS sirket
)
SELECT i.item_code AS stok_kodu, i.item_name AS stok_adi, w.warehouse_name AS depo,
       COALESCE(b.actual_qty, 0) AS eldeki, COALESCE(b.projected_qty, 0) AS ongorulen,
       r.warehouse_reorder_level AS siparis_duzeyi, r.warehouse_reorder_qty AS siparis_miktari, r.material_request_type AS talep_turu
FROM p
JOIN `tabWarehouse` w ON w.company = p.sirket
JOIN `tabItem Reorder` r ON r.warehouse = w.name AND r.parenttype = 'Item'
JOIN `tabItem` i ON i.name = r.parent AND i.disabled = 0
LEFT JOIN `tabBin` b ON b.item_code = i.name AND b.warehouse = r.warehouse
WHERE r.warehouse_reorder_level > 0
  AND COALESCE(b.projected_qty, 0) <= r.warehouse_reorder_level
ORDER BY stok_kodu, depo;
