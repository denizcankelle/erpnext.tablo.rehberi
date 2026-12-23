-- Masraf merkezi ve hesap bazında gider
WITH p AS (
    SELECT 'Şirket Adı' AS sirket, '2026-01-01' AS ilk, '2026-12-31' AS son
)
SELECT m.cost_center_name AS masraf_merkezi, a.account_number AS hesap_no, a.account_name AS hesap_adi,
       SUM(g.debit - g.credit) AS gider
FROM p
JOIN `tabGL Entry` g ON g.company = p.sirket AND g.posting_date BETWEEN p.ilk AND p.son
JOIN `tabAccount` a ON a.name = g.account AND a.root_type = 'Expense'
LEFT JOIN `tabCost Center` m ON m.name = g.cost_center
WHERE g.is_cancelled = 0 AND g.voucher_type <> 'Period Closing Voucher'
GROUP BY m.name, m.cost_center_name, a.name, a.account_number, a.account_name
HAVING SUM(g.debit - g.credit) <> 0
ORDER BY masraf_merkezi, gider DESC;
