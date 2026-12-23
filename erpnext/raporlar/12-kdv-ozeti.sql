-- Vergi hesaplarının aylık özeti (KDV gibi)
-- Hesap türü Tax olan hesapların muhasebe kayıtlarını toplar. Dönem kapanış fişleri alınmaz. Beyanname yerine geçmez.
WITH p AS (
    SELECT 'Şirket Adı' AS sirket, '2026-01-01' AS ilk, '2026-12-31' AS son
)
SELECT DATE_FORMAT(g.posting_date, '%Y-%m') AS ay, a.account_number AS hesap_no, a.account_name AS hesap_adi,
       SUM(g.debit) AS borc, SUM(g.credit) AS alacak, SUM(g.credit - g.debit) AS net_alacak
FROM p
JOIN `tabGL Entry` g ON g.company = p.sirket AND g.posting_date BETWEEN p.ilk AND p.son
JOIN `tabAccount` a ON a.name = g.account AND a.account_type = 'Tax'
WHERE g.is_cancelled = 0 AND g.is_opening <> 'Yes' AND g.voucher_type <> 'Period Closing Voucher'
GROUP BY DATE_FORMAT(g.posting_date, '%Y-%m'), a.name, a.account_number, a.account_name
ORDER BY ay, hesap_no, hesap_adi;
