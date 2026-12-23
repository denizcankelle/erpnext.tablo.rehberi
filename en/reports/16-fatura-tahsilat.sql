-- Payments, returns and journal entries that settled sales invoices
WITH p AS (
    SELECT 'Company Name' AS company, '2026-01-01' AS date_from, '2026-12-31' AS date_to
)
SELECT f.customer_name AS customer, f.name AS invoice, f.posting_date AS invoice_date, f.due_date AS due,
       l.voucher_type AS settled_by_type, l.voucher_no AS settled_by, l.posting_date AS settlement_date,
       -SUM(l.amount) AS settled_amount,
       DATEDIFF(l.posting_date, f.due_date) AS days_from_due
FROM p
JOIN `tabPayment Ledger Entry` l ON l.company = p.company AND l.posting_date BETWEEN p.date_from AND p.date_to
JOIN `tabSales Invoice` f ON f.name = l.against_voucher_no
WHERE l.delinked = 0
  AND l.against_voucher_type = 'Sales Invoice'
  AND l.voucher_no <> l.against_voucher_no
GROUP BY f.customer_name, f.name, f.posting_date, f.due_date, l.voucher_type, l.voucher_no, l.posting_date
ORDER BY settlement_date, invoice;
