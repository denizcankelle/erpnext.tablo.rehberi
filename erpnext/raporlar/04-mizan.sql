-- Mizan
-- Devir: başlangıç tarihinden önceki hareketler ile açılış fişleri. Varsayılan mali deftere ait olmayan kayıtlar alınmaz.
WITH p AS (
    SELECT 'Şirket Adı' AS sirket, '2026-01-01' AS ilk, '2026-12-31' AS son
)
SELECT a.account_number AS hesap_no, a.account_name AS hesap_adi, a.root_type AS kok_tur,
       SUM(CASE WHEN g.posting_date < p.ilk OR g.is_opening = 'Yes' THEN g.debit - g.credit ELSE 0 END) AS devir,
       SUM(CASE WHEN g.posting_date >= p.ilk AND g.is_opening <> 'Yes' THEN g.debit ELSE 0 END) AS borc,
       SUM(CASE WHEN g.posting_date >= p.ilk AND g.is_opening <> 'Yes' THEN g.credit ELSE 0 END) AS alacak,
       SUM(g.debit - g.credit) AS bakiye
FROM p
JOIN `tabGL Entry` g ON g.company = p.sirket AND g.posting_date <= p.son
JOIN `tabAccount` a ON a.name = g.account
JOIN `tabCompany` s ON s.name = g.company
WHERE g.is_cancelled = 0
  AND COALESCE(g.finance_book, '') IN ('', COALESCE(s.default_finance_book, ''))
GROUP BY a.name, a.account_number, a.account_name, a.root_type
ORDER BY a.account_number, a.account_name;
