-- En çok satan ürünler (iadeler düşülmüş)
-- Miktar stok birimindedir, tutar vergi hariç şirket para birimindedir.
WITH p AS (
    SELECT 'Şirket Adı' AS sirket, '2026-01-01' AS ilk, '2026-12-31' AS son
)
SELECT k.item_code AS stok_kodu, MAX(k.item_name) AS stok_adi, MAX(k.item_group) AS stok_grubu,
       SUM(k.stock_qty) AS miktar, MAX(k.stock_uom) AS birim,
       SUM(k.base_net_amount) AS tutar
FROM p
JOIN `tabSales Invoice` f ON f.company = p.sirket AND f.posting_date BETWEEN p.ilk AND p.son
JOIN `tabSales Invoice Item` k ON k.parent = f.name AND k.parenttype = 'Sales Invoice'
WHERE f.docstatus = 1 AND f.is_opening <> 'Yes' AND k.item_code IS NOT NULL
GROUP BY k.item_code
ORDER BY tutar DESC, stok_kodu
LIMIT 50;
