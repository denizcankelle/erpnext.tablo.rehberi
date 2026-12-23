-- Party balances (up to the selected date)
-- A positive balance is owed to you, a negative one is owed by you.
WITH p AS (
    SELECT 'Company Name' AS company, CURDATE() AS as_of
)
SELECT g.party_type AS party_type, g.party AS party,
       COALESCE(c.customer_name, s.supplier_name) AS party_name,
       SUM(g.debit) AS debit, SUM(g.credit) AS credit,
       SUM(g.debit - g.credit) AS balance
FROM p
JOIN `tabGL Entry` g ON g.company = p.company AND g.posting_date <= p.as_of
LEFT JOIN `tabCustomer` c ON g.party_type = 'Customer' AND c.name = g.party
LEFT JOIN `tabSupplier` s ON g.party_type = 'Supplier' AND s.name = g.party
WHERE g.is_cancelled = 0 AND g.party_type IN ('Customer', 'Supplier')
GROUP BY g.party_type, g.party, c.customer_name, s.supplier_name
HAVING ABS(SUM(g.debit - g.credit)) > 0.005
ORDER BY balance DESC, party;
