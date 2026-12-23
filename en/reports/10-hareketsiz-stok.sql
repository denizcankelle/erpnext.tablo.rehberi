-- Slow-moving stock: items on hand with no issue for more than the given number of days
-- Transfers between warehouses and stock count differences are not issues. Items received recently are not listed.
WITH p AS (
    SELECT 'Company Name' AS company, 180 AS days, CURDATE() AS as_of
), stock AS (
    SELECT b.item_code, SUM(b.actual_qty) AS on_hand, SUM(b.stock_value) AS stock_value
    FROM p
    JOIN `tabWarehouse` w ON w.company = p.company
    JOIN `tabBin` b ON b.warehouse = w.name
    GROUP BY b.item_code
    HAVING SUM(b.actual_qty) > 0
), movement AS (
    SELECT l.item_code,
           MAX(CASE WHEN l.actual_qty < 0 THEN l.posting_date END) AS last_issue,
           MAX(CASE WHEN l.actual_qty > 0 THEN l.posting_date END) AS last_receipt
    FROM p
    JOIN `tabStock Ledger Entry` l ON l.company = p.company
    LEFT JOIN `tabStock Entry` e ON l.voucher_type = 'Stock Entry' AND e.name = l.voucher_no
    WHERE l.is_cancelled = 0
      AND l.voucher_type <> 'Stock Reconciliation'
      AND COALESCE(e.purpose, '') NOT IN ('Material Transfer', 'Material Transfer for Manufacture', 'Send to Subcontractor')
    GROUP BY l.item_code
)
SELECT s.item_code AS item_code, i.item_name AS item_name, s.on_hand, i.stock_uom AS unit, s.stock_value,
       h.last_receipt, h.last_issue,
       DATEDIFF(p.as_of, COALESCE(h.last_issue, h.last_receipt)) AS idle_days
FROM stock s
CROSS JOIN p
JOIN `tabItem` i ON i.name = s.item_code
LEFT JOIN movement h ON h.item_code = s.item_code
WHERE COALESCE(h.last_issue, '1900-01-01') < DATE_SUB(p.as_of, INTERVAL p.days DAY)
  AND COALESCE(h.last_receipt, '1900-01-01') < DATE_SUB(p.as_of, INTERVAL p.days DAY)
ORDER BY s.stock_value DESC, item_code;
