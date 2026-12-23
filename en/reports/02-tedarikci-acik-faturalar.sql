-- Unpaid purchase invoices
-- The open amount is calculated from Payment Ledger Entry, in the company currency.
-- For suppliers a positive amount is what you owe.
WITH p AS (
    SELECT 'Company Name' AS company, CURDATE() AS as_of
), open_items AS (
    SELECT l.against_voucher_no, SUM(l.amount) AS amount
    FROM p
    JOIN `tabPayment Ledger Entry` l ON l.company = p.company AND l.posting_date <= p.as_of
    WHERE l.delinked = 0 AND l.account_type = 'Payable' AND l.against_voucher_type = 'Purchase Invoice'
    GROUP BY l.against_voucher_no
    HAVING SUM(l.amount) > 0.005
)
SELECT f.supplier AS supplier, f.supplier_name AS supplier_name, f.name AS invoice,
       f.bill_no AS supplier_invoice_no, f.posting_date AS invoice_date, f.due_date AS due,
       GREATEST(DATEDIFF(p.as_of, f.due_date), 0) AS days_late,
       k.amount AS open_amount
FROM open_items k
CROSS JOIN p
JOIN `tabPurchase Invoice` f ON f.name = k.against_voucher_no
ORDER BY f.due_date, supplier, invoice;
