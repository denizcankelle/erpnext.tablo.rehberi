-- Monthly summary of tax accounts (such as VAT)
-- Adds up the ledger entries of accounts whose type is Tax. Period closing vouchers are left out. It does not replace a tax return.
WITH p AS (
    SELECT 'Company Name' AS company, '2026-01-01' AS date_from, '2026-12-31' AS date_to
)
SELECT DATE_FORMAT(g.posting_date, '%Y-%m') AS month, a.account_number AS account_no, a.account_name AS account_name,
       SUM(g.debit) AS debit, SUM(g.credit) AS credit, SUM(g.credit - g.debit) AS net_credit
FROM p
JOIN `tabGL Entry` g ON g.company = p.company AND g.posting_date BETWEEN p.date_from AND p.date_to
JOIN `tabAccount` a ON a.name = g.account AND a.account_type = 'Tax'
WHERE g.is_cancelled = 0 AND g.is_opening <> 'Yes' AND g.voucher_type <> 'Period Closing Voucher'
GROUP BY DATE_FORMAT(g.posting_date, '%Y-%m'), a.name, a.account_number, a.account_name
ORDER BY month, account_no, account_name;
