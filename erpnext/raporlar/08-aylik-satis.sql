-- Aylık satış (vergi hariç, şirket para birimi)
-- İade faturalarında tutar zaten eksidir; ayrıca işaret çevirmeyin. POS faturaları kapanışta satış faturasına aktarılır, ikinci kez eklenmez.
WITH p AS (
    SELECT 'Şirket Adı' AS sirket, '2026-01-01' AS ilk, '2026-12-31' AS son
)
SELECT DATE_FORMAT(f.posting_date, '%Y-%m') AS ay,
       SUM(CASE WHEN f.is_return = 0 THEN f.base_net_total ELSE 0 END) AS satis,
       SUM(CASE WHEN f.is_return = 1 THEN -f.base_net_total ELSE 0 END) AS iade,
       SUM(f.base_net_total) AS net_satis,
       SUM(CASE WHEN f.is_return = 0 THEN 1 ELSE 0 END) AS fatura_sayisi
FROM p
JOIN `tabSales Invoice` f ON f.company = p.sirket AND f.posting_date BETWEEN p.ilk AND p.son
WHERE f.docstatus = 1 AND f.is_opening <> 'Yes'
GROUP BY DATE_FORMAT(f.posting_date, '%Y-%m')
ORDER BY ay;
