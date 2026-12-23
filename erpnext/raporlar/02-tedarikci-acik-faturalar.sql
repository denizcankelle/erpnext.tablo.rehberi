-- Ödenmemiş alış faturaları
-- Kalan tutar cari hareketlerden (Payment Ledger Entry) hesaplanır, şirket para birimindedir.
-- Tedarikçi hareketlerinde artı tutar sizin borcunuzdur.
WITH p AS (
    SELECT 'Şirket Adı' AS sirket, CURDATE() AS tarih
), kalan AS (
    SELECT l.against_voucher_no, SUM(l.amount) AS tutar
    FROM p
    JOIN `tabPayment Ledger Entry` l ON l.company = p.sirket AND l.posting_date <= p.tarih
    WHERE l.delinked = 0 AND l.account_type = 'Payable' AND l.against_voucher_type = 'Purchase Invoice'
    GROUP BY l.against_voucher_no
    HAVING SUM(l.amount) > 0.005
)
SELECT f.supplier AS tedarikci, f.supplier_name AS tedarikci_adi, f.name AS fatura,
       f.bill_no AS tedarikci_fatura_no, f.posting_date AS fatura_tarihi, f.due_date AS vade,
       GREATEST(DATEDIFF(p.tarih, f.due_date), 0) AS geciken_gun,
       k.tutar AS kalan
FROM kalan k
CROSS JOIN p
JOIN `tabPurchase Invoice` f ON f.name = k.against_voucher_no
ORDER BY f.due_date, tedarikci, fatura;
