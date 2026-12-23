-- Satış faturalarını kapatan tahsilat, iade ve fişler
WITH p AS (
    SELECT 'Şirket Adı' AS sirket, '2026-01-01' AS ilk, '2026-12-31' AS son
)
SELECT f.customer_name AS musteri, f.name AS fatura, f.posting_date AS fatura_tarihi, f.due_date AS vade,
       l.voucher_type AS kapatan_tur, l.voucher_no AS kapatan_belge, l.posting_date AS kapatma_tarihi,
       -SUM(l.amount) AS kapatilan,
       DATEDIFF(l.posting_date, f.due_date) AS vadeye_gore_gun
FROM p
JOIN `tabPayment Ledger Entry` l ON l.company = p.sirket AND l.posting_date BETWEEN p.ilk AND p.son
JOIN `tabSales Invoice` f ON f.name = l.against_voucher_no
WHERE l.delinked = 0
  AND l.against_voucher_type = 'Sales Invoice'
  AND l.voucher_no <> l.against_voucher_no
GROUP BY f.customer_name, f.name, f.posting_date, f.due_date, l.voucher_type, l.voucher_no, l.posting_date
ORDER BY kapatma_tarihi, fatura;
