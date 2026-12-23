-- Best-selling items (net of returns)
-- Quantity is in the stock unit; the amount is before tax in the company currency.
WITH p AS (
    SELECT 'Company Name' AS company, '2026-01-01' AS date_from, '2026-12-31' AS date_to
)
SELECT k.item_code AS item_code, MAX(k.item_name) AS item_name, MAX(k.item_group) AS item_group,
       SUM(k.stock_qty) AS quantity, MAX(k.stock_uom) AS unit,
       SUM(k.base_net_amount) AS amount
FROM p
JOIN `tabSales Invoice` f ON f.company = p.company AND f.posting_date BETWEEN p.date_from AND p.date_to
JOIN `tabSales Invoice Item` k ON k.parent = f.name AND k.parenttype = 'Sales Invoice'
WHERE f.docstatus = 1 AND f.is_opening <> 'Yes' AND k.item_code IS NOT NULL
GROUP BY k.item_code
ORDER BY amount DESC, item_code
LIMIT 50;
