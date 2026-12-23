-- Depo bazında stok durumu
-- Kaynak: tabBin. Miktarlar stok birimindedir; değer şirket para birimindedir.
WITH p AS (
    SELECT 'Şirket Adı' AS sirket
)
SELECT i.item_code AS stok_kodu, i.item_name AS stok_adi, w.warehouse_name AS depo, i.stock_uom AS birim,
       b.actual_qty AS eldeki, b.reserved_qty AS satis_rezerve, b.reserved_qty_for_production AS uretim_rezerve,
       b.ordered_qty AS sipariste, b.projected_qty AS ongorulen, b.stock_value AS stok_degeri
FROM p
JOIN `tabWarehouse` w ON w.company = p.sirket
JOIN `tabBin` b ON b.warehouse = w.name
JOIN `tabItem` i ON i.name = b.item_code
WHERE b.actual_qty <> 0 OR b.reserved_qty <> 0 OR b.ordered_qty <> 0
ORDER BY stok_kodu, depo;
