-- Monthly sales (before tax, company currency)
-- Return invoices already carry negative amounts; do not change the sign again. POS invoices are consolidated into sales invoices at closing and are not added twice.
WITH p AS (
    SELECT 'Company Name' AS company, '2026-01-01' AS date_from, '2026-12-31' AS date_to
)
SELECT DATE_FORMAT(f.posting_date, '%Y-%m') AS month,
       SUM(CASE WHEN f.is_return = 0 THEN f.base_net_total ELSE 0 END) AS sales,
       SUM(CASE WHEN f.is_return = 1 THEN -f.base_net_total ELSE 0 END) AS returns,
       SUM(f.base_net_total) AS net_sales,
       SUM(CASE WHEN f.is_return = 0 THEN 1 ELSE 0 END) AS invoice_count
FROM p
JOIN `tabSales Invoice` f ON f.company = p.company AND f.posting_date BETWEEN p.date_from AND p.date_to
WHERE f.docstatus = 1 AND f.is_opening <> 'Yes'
GROUP BY DATE_FORMAT(f.posting_date, '%Y-%m')
ORDER BY month;
