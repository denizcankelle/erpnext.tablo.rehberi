-- Kasa ve banka hesaplarının bakiyesi
WITH p AS (
    SELECT 'Şirket Adı' AS sirket, CURDATE() AS tarih
)
SELECT a.account_number AS hesap_no, a.account_name AS hesap_adi, a.account_type AS hesap_turu, a.account_currency AS para_birimi,
       SUM(g.debit_in_account_currency - g.credit_in_account_currency) AS hesap_bakiyesi,
       SUM(g.debit - g.credit) AS sirket_bakiyesi,
       MAX(g.posting_date) AS son_hareket
FROM p
JOIN `tabGL Entry` g ON g.company = p.sirket AND g.posting_date <= p.tarih
JOIN `tabAccount` a ON a.name = g.account AND a.account_type IN ('Bank', 'Cash')
WHERE g.is_cancelled = 0
GROUP BY a.name, a.account_number, a.account_name, a.account_type, a.account_currency
ORDER BY hesap_turu, hesap_no, hesap_adi;
