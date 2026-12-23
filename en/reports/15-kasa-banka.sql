-- Balances of cash and bank accounts
WITH p AS (
    SELECT 'Company Name' AS company, CURDATE() AS as_of
)
SELECT a.account_number AS account_no, a.account_name AS account_name, a.account_type AS account_type, a.account_currency AS currency,
       SUM(g.debit_in_account_currency - g.credit_in_account_currency) AS account_balance,
       SUM(g.debit - g.credit) AS company_balance,
       MAX(g.posting_date) AS last_movement
FROM p
JOIN `tabGL Entry` g ON g.company = p.company AND g.posting_date <= p.as_of
JOIN `tabAccount` a ON a.name = g.account AND a.account_type IN ('Bank', 'Cash')
WHERE g.is_cancelled = 0
GROUP BY a.name, a.account_number, a.account_name, a.account_type, a.account_currency
ORDER BY account_type, account_no, account_name;
