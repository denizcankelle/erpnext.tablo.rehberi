-- Son kullanma tarihi geçmiş veya yaklaşan partiler
-- Parti miktarı bütün depoların toplamıdır.
WITH p AS (
    SELECT 60 AS gun, CURDATE() AS tarih
)
SELECT b.item AS stok_kodu, b.item_name AS stok_adi, b.name AS parti, b.batch_qty AS miktar, b.stock_uom AS birim,
       b.expiry_date AS son_kullanma, DATEDIFF(b.expiry_date, p.tarih) AS kalan_gun
FROM p
JOIN `tabBatch` b ON b.expiry_date <= DATE_ADD(p.tarih, INTERVAL p.gun DAY)
WHERE b.disabled = 0 AND b.batch_qty > 0
ORDER BY b.expiry_date, stok_kodu;
