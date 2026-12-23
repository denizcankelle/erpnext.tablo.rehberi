-- Batches that have expired or are about to expire
-- The batch quantity is the total of all warehouses.
WITH p AS (
    SELECT 60 AS days, CURDATE() AS as_of
)
SELECT b.item AS item_code, b.item_name AS item_name, b.name AS batch, b.batch_qty AS quantity, b.stock_uom AS unit,
       b.expiry_date AS expiry_date, DATEDIFF(b.expiry_date, p.as_of) AS days_left
FROM p
JOIN `tabBatch` b ON b.expiry_date <= DATE_ADD(p.as_of, INTERVAL p.days DAY)
WHERE b.disabled = 0 AND b.batch_qty > 0
ORDER BY b.expiry_date, item_code;
