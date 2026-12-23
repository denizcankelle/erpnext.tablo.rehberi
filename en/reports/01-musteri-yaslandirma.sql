-- Open customer invoices and aging (by due date)
-- Source: Payment Ledger Entry. Amounts are in the company currency.
-- Payments not allocated to an invoice enter the aging as negative amounts, based on their own dates.
WITH p AS (
    SELECT 'Company Name' AS company, CURDATE() AS as_of
), doc AS (
    SELECT l.party, l.against_voucher_type, l.against_voucher_no,
           SUM(l.amount) AS open_amount,
           COALESCE(MAX(CASE WHEN l.voucher_no = l.against_voucher_no THEN l.due_date END),
                    MIN(l.posting_date)) AS due
    FROM p
    JOIN `tabPayment Ledger Entry` l ON l.company = p.company AND l.posting_date <= p.as_of
    WHERE l.delinked = 0 AND l.account_type = 'Receivable' AND l.party_type = 'Customer'
    GROUP BY l.party, l.against_voucher_type, l.against_voucher_no
    HAVING ABS(SUM(l.amount)) > 0.005
)
SELECT b.party AS customer, c.customer_name AS customer_name,
       SUM(b.open_amount) AS total_open,
       SUM(CASE WHEN DATEDIFF(p.as_of, b.due) <= 0 THEN b.open_amount ELSE 0 END) AS not_due,
       SUM(CASE WHEN DATEDIFF(p.as_of, b.due) BETWEEN 1 AND 30 THEN b.open_amount ELSE 0 END) AS days_1_30,
       SUM(CASE WHEN DATEDIFF(p.as_of, b.due) BETWEEN 31 AND 60 THEN b.open_amount ELSE 0 END) AS days_31_60,
       SUM(CASE WHEN DATEDIFF(p.as_of, b.due) BETWEEN 61 AND 90 THEN b.open_amount ELSE 0 END) AS days_61_90,
       SUM(CASE WHEN DATEDIFF(p.as_of, b.due) > 90 THEN b.open_amount ELSE 0 END) AS over_90_days
FROM doc b
CROSS JOIN p
LEFT JOIN `tabCustomer` c ON c.name = b.party
GROUP BY b.party, c.customer_name
ORDER BY total_open DESC, customer;
