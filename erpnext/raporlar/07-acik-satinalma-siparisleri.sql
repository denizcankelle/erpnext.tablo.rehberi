-- Teslim alınmamış satınalma siparişi satırları
WITH p AS (
    SELECT 'Şirket Adı' AS sirket, CURDATE() AS tarih
)
SELECT s.name AS siparis, s.transaction_date AS siparis_tarihi, s.supplier_name AS tedarikci,
       k.item_code AS stok_kodu, k.item_name AS stok_adi, k.uom AS birim,
       k.qty AS siparis_miktari, k.received_qty AS gelen, k.qty - k.received_qty AS kalan,
       ROUND((k.qty - k.received_qty) * k.base_net_rate, 2) AS kalan_tutar,
       k.schedule_date AS istenen_tarih,
       GREATEST(DATEDIFF(p.tarih, k.schedule_date), 0) AS geciken_gun
FROM p
JOIN `tabPurchase Order` s ON s.company = p.sirket
JOIN `tabPurchase Order Item` k ON k.parent = s.name AND k.parenttype = 'Purchase Order'
WHERE s.docstatus = 1
  AND s.status NOT IN ('Closed', 'Completed', 'Cancelled', 'Delivered')
  AND k.qty > k.received_qty
ORDER BY istenen_tarih, siparis, k.idx;
