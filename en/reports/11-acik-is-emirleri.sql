-- Unfinished work orders
WITH p AS (
    SELECT 'Company Name' AS company, CURDATE() AS as_of
)
SELECT e.name AS work_order, e.status AS status, e.production_item AS finished_good, e.item_name AS item_name,
       e.qty AS planned, e.produced_qty AS produced, e.process_loss_qty AS process_loss,
       e.qty - e.produced_qty - e.process_loss_qty AS remaining,
       e.sales_order AS sales_order, DATE(e.planned_start_date) AS planned_start, e.expected_delivery_date AS expected_delivery,
       GREATEST(DATEDIFF(p.as_of, e.expected_delivery_date), 0) AS days_late
FROM p
JOIN `tabWork Order` e ON e.company = p.company
WHERE e.docstatus = 1
  AND e.status NOT IN ('Completed', 'Stopped', 'Closed', 'Cancelled')
ORDER BY e.expected_delivery_date IS NULL, e.expected_delivery_date, work_order;
