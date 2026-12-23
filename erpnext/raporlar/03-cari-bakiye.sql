-- Cari bakiyeleri (seçilen tarihe kadar)
-- Bakiye artıysa cari size borçludur, eksiyse siz borçlusunuz.
WITH p AS (
    SELECT 'Şirket Adı' AS sirket, CURDATE() AS tarih
)
SELECT g.party_type AS cari_turu, g.party AS cari,
       COALESCE(c.customer_name, s.supplier_name) AS cari_adi,
       SUM(g.debit) AS borc, SUM(g.credit) AS alacak,
       SUM(g.debit - g.credit) AS bakiye
FROM p
JOIN `tabGL Entry` g ON g.company = p.sirket AND g.posting_date <= p.tarih
LEFT JOIN `tabCustomer` c ON g.party_type = 'Customer' AND c.name = g.party
LEFT JOIN `tabSupplier` s ON g.party_type = 'Supplier' AND s.name = g.party
WHERE g.is_cancelled = 0 AND g.party_type IN ('Customer', 'Supplier')
GROUP BY g.party_type, g.party, c.customer_name, s.supplier_name
HAVING ABS(SUM(g.debit - g.credit)) > 0.005
ORDER BY bakiye DESC, cari;
