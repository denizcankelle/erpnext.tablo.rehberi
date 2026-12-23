-- Müşteri açık faturaları ve yaşlandırma (vadeye göre)
-- Kaynak: cari hareketler (Payment Ledger Entry). Tutarlar şirket para birimindedir.
-- Faturaya bağlanmamış tahsilatlar eksi tutarla, kendi tarihlerine göre dağılıma girer.
WITH p AS (
    SELECT 'Şirket Adı' AS sirket, CURDATE() AS tarih
), belge AS (
    SELECT l.party, l.against_voucher_type, l.against_voucher_no,
           SUM(l.amount) AS kalan,
           COALESCE(MAX(CASE WHEN l.voucher_no = l.against_voucher_no THEN l.due_date END),
                    MIN(l.posting_date)) AS vade
    FROM p
    JOIN `tabPayment Ledger Entry` l ON l.company = p.sirket AND l.posting_date <= p.tarih
    WHERE l.delinked = 0 AND l.account_type = 'Receivable' AND l.party_type = 'Customer'
    GROUP BY l.party, l.against_voucher_type, l.against_voucher_no
    HAVING ABS(SUM(l.amount)) > 0.005
)
SELECT b.party AS musteri, c.customer_name AS musteri_adi,
       SUM(b.kalan) AS acik_toplam,
       SUM(CASE WHEN DATEDIFF(p.tarih, b.vade) <= 0 THEN b.kalan ELSE 0 END) AS vadesi_gelmeyen,
       SUM(CASE WHEN DATEDIFF(p.tarih, b.vade) BETWEEN 1 AND 30 THEN b.kalan ELSE 0 END) AS gun_1_30,
       SUM(CASE WHEN DATEDIFF(p.tarih, b.vade) BETWEEN 31 AND 60 THEN b.kalan ELSE 0 END) AS gun_31_60,
       SUM(CASE WHEN DATEDIFF(p.tarih, b.vade) BETWEEN 61 AND 90 THEN b.kalan ELSE 0 END) AS gun_61_90,
       SUM(CASE WHEN DATEDIFF(p.tarih, b.vade) > 90 THEN b.kalan ELSE 0 END) AS gun_90_ustu
FROM belge b
CROSS JOIN p
LEFT JOIN `tabCustomer` c ON c.name = b.party
GROUP BY b.party, c.customer_name
ORDER BY acik_toplam DESC, musteri;
