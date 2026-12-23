-- Hareketsiz stok: elde olup seçilen gün sayısından uzun süredir çıkışı olmayan stoklar
-- Depolar arası aktarım ve sayım farkı çıkış sayılmaz. Son girişi yeni olan stoklar listelenmez.
WITH p AS (
    SELECT 'Şirket Adı' AS sirket, 180 AS gun, CURDATE() AS tarih
), stok AS (
    SELECT b.item_code, SUM(b.actual_qty) AS eldeki, SUM(b.stock_value) AS deger
    FROM p
    JOIN `tabWarehouse` w ON w.company = p.sirket
    JOIN `tabBin` b ON b.warehouse = w.name
    GROUP BY b.item_code
    HAVING SUM(b.actual_qty) > 0
), hareket AS (
    SELECT l.item_code,
           MAX(CASE WHEN l.actual_qty < 0 THEN l.posting_date END) AS son_cikis,
           MAX(CASE WHEN l.actual_qty > 0 THEN l.posting_date END) AS son_giris
    FROM p
    JOIN `tabStock Ledger Entry` l ON l.company = p.sirket
    LEFT JOIN `tabStock Entry` e ON l.voucher_type = 'Stock Entry' AND e.name = l.voucher_no
    WHERE l.is_cancelled = 0
      AND l.voucher_type <> 'Stock Reconciliation'
      AND COALESCE(e.purpose, '') NOT IN ('Material Transfer', 'Material Transfer for Manufacture', 'Send to Subcontractor')
    GROUP BY l.item_code
)
SELECT s.item_code AS stok_kodu, i.item_name AS stok_adi, s.eldeki, i.stock_uom AS birim, s.deger,
       h.son_giris, h.son_cikis,
       DATEDIFF(p.tarih, COALESCE(h.son_cikis, h.son_giris)) AS hareketsiz_gun
FROM stok s
CROSS JOIN p
JOIN `tabItem` i ON i.name = s.item_code
LEFT JOIN hareket h ON h.item_code = s.item_code
WHERE COALESCE(h.son_cikis, '1900-01-01') < DATE_SUB(p.tarih, INTERVAL p.gun DAY)
  AND COALESCE(h.son_giris, '1900-01-01') < DATE_SUB(p.tarih, INTERVAL p.gun DAY)
ORDER BY s.deger DESC, stok_kodu;
