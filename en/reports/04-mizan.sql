-- Trial balance
-- Opening: movements before the start date plus opening entries. Entries of a separate finance book are left out.
WITH p AS (
    SELECT 'Company Name' AS company, '2026-01-01' AS date_from, '2026-12-31' AS date_to
)
SELECT a.account_number AS account_no, a.account_name AS account_name, a.root_type AS root_type,
       SUM(CASE WHEN g.posting_date < p.date_from OR g.is_opening = 'Yes' THEN g.debit - g.credit ELSE 0 END) AS opening,
       SUM(CASE WHEN g.posting_date >= p.date_from AND g.is_opening <> 'Yes' THEN g.debit ELSE 0 END) AS debit,
       SUM(CASE WHEN g.posting_date >= p.date_from AND g.is_opening <> 'Yes' THEN g.credit ELSE 0 END) AS credit,
       SUM(g.debit - g.credit) AS balance
FROM p
JOIN `tabGL Entry` g ON g.company = p.company AND g.posting_date <= p.date_to
JOIN `tabAccount` a ON a.name = g.account
JOIN `tabCompany` s ON s.name = g.company
WHERE g.is_cancelled = 0
  AND COALESCE(g.finance_book, '') IN ('', COALESCE(s.default_finance_book, ''))
GROUP BY a.name, a.account_number, a.account_name, a.root_type
ORDER BY a.account_number, a.account_name;
