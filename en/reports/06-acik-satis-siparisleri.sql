-- Sales order lines not yet delivered
-- The amount is after discount, before tax, in the company currency.
WITH p AS (
    SELECT 'Company Name' AS company, CURDATE() AS as_of
)
SELECT s.name AS order_no, s.transaction_date AS order_date, s.customer_name AS customer,
       k.item_code AS item_code, k.item_name AS item_name, k.uom AS unit,
       k.qty AS ordered, k.delivered_qty AS delivered, k.qty - k.delivered_qty AS remaining,
       ROUND((k.qty - k.delivered_qty) * k.base_net_rate, 2) AS remaining_amount,
       COALESCE(k.delivery_date, s.delivery_date) AS delivery_date,
       GREATEST(DATEDIFF(p.as_of, COALESCE(k.delivery_date, s.delivery_date)), 0) AS days_late
FROM p
JOIN `tabSales Order` s ON s.company = p.company
JOIN `tabSales Order Item` k ON k.parent = s.name AND k.parenttype = 'Sales Order'
WHERE s.docstatus = 1
  AND s.status NOT IN ('Closed', 'Completed', 'Cancelled')
  AND k.qty > k.delivered_qty
ORDER BY delivery_date, order_no, k.idx;
