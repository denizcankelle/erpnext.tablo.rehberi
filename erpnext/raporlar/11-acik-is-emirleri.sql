-- Bitmemiş üretim iş emirleri
WITH p AS (
    SELECT 'Şirket Adı' AS sirket, CURDATE() AS tarih
)
SELECT e.name AS is_emri, e.status AS durum, e.production_item AS mamul, e.item_name AS mamul_adi,
       e.qty AS planlanan, e.produced_qty AS uretilen, e.process_loss_qty AS fire,
       e.qty - e.produced_qty - e.process_loss_qty AS kalan,
       e.sales_order AS satis_siparisi, DATE(e.planned_start_date) AS planlanan_baslangic, e.expected_delivery_date AS beklenen_teslim,
       GREATEST(DATEDIFF(p.tarih, e.expected_delivery_date), 0) AS geciken_gun
FROM p
JOIN `tabWork Order` e ON e.company = p.sirket
WHERE e.docstatus = 1
  AND e.status NOT IN ('Completed', 'Stopped', 'Closed', 'Cancelled')
ORDER BY e.expected_delivery_date IS NULL, e.expected_delivery_date, is_emri;
