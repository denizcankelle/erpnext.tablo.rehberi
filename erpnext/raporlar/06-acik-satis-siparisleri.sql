-- Teslim edilmemiş satış siparişi satırları
-- Tutar iskonto sonrası, vergi hariç ve şirket para birimindedir.
WITH p AS (
    SELECT 'Şirket Adı' AS sirket, CURDATE() AS tarih
)
SELECT s.name AS siparis, s.transaction_date AS siparis_tarihi, s.customer_name AS musteri,
       k.item_code AS stok_kodu, k.item_name AS stok_adi, k.uom AS birim,
       k.qty AS siparis_miktari, k.delivered_qty AS teslim_edilen, k.qty - k.delivered_qty AS kalan,
       ROUND((k.qty - k.delivered_qty) * k.base_net_rate, 2) AS kalan_tutar,
       COALESCE(k.delivery_date, s.delivery_date) AS teslim_tarihi,
       GREATEST(DATEDIFF(p.tarih, COALESCE(k.delivery_date, s.delivery_date)), 0) AS geciken_gun
FROM p
JOIN `tabSales Order` s ON s.company = p.sirket
JOIN `tabSales Order Item` k ON k.parent = s.name AND k.parenttype = 'Sales Order'
WHERE s.docstatus = 1
  AND s.status NOT IN ('Closed', 'Completed', 'Cancelled')
  AND k.qty > k.delivered_qty
ORDER BY teslim_tarihi, siparis, k.idx;
