-- Expenses by cost center and account
WITH p AS (
    SELECT 'Company Name' AS company, '2026-01-01' AS date_from, '2026-12-31' AS date_to
)
SELECT m.cost_center_name AS cost_center, a.account_number AS account_no, a.account_name AS account_name,
       SUM(g.debit - g.credit) AS expense
FROM p
JOIN `tabGL Entry` g ON g.company = p.company AND g.posting_date BETWEEN p.date_from AND p.date_to
JOIN `tabAccount` a ON a.name = g.account AND a.root_type = 'Expense'
LEFT JOIN `tabCost Center` m ON m.name = g.cost_center
WHERE g.is_cancelled = 0 AND g.voucher_type <> 'Period Closing Voucher'
GROUP BY m.name, m.cost_center_name, a.name, a.account_number, a.account_name
HAVING SUM(g.debit - g.credit) <> 0
ORDER BY cost_center, expense DESC;
