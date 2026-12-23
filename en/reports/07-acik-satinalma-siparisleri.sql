-- Purchase order lines not yet received
WITH p AS (
    SELECT 'Company Name' AS company, CURDATE() AS as_of
)
SELECT s.name AS order_no, s.transaction_date AS order_date, s.supplier_name AS supplier,
       k.item_code AS item_code, k.item_name AS item_name, k.uom AS unit,
       k.qty AS ordered, k.received_qty AS received, k.qty - k.received_qty AS remaining,
       ROUND((k.qty - k.received_qty) * k.base_net_rate, 2) AS remaining_amount,
       k.schedule_date AS required_by,
       GREATEST(DATEDIFF(p.as_of, k.schedule_date), 0) AS days_late
FROM p
JOIN `tabPurchase Order` s ON s.company = p.company
JOIN `tabPurchase Order Item` k ON k.parent = s.name AND k.parenttype = 'Purchase Order'
WHERE s.docstatus = 1
  AND s.status NOT IN ('Closed', 'Completed', 'Cancelled', 'Delivered')
  AND k.qty > k.received_qty
ORDER BY required_by, order_no, k.idx;
