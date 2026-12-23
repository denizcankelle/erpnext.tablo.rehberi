-- KDV kontrolü: matrah ve orandan hesaplanan KDV ile kayıtlı KDV'nin farkı
-- Yalnızca farkı TOLERANS değerini aşan satırlar gelir. Sonuç boşsa fark yoktur.
-- Satış faturalarının net toplam üzerinden hesaplanan vergi satırları (On Net Total) okunur. Ürün bazında farklı vergi şablonu kullanan faturalar da listeye düşer.
WITH P AS (
    SELECT 'Şirket Adı' AS SIRKET, CAST('2026-01-01' AS DATE) AS BAS, CAST('2026-12-31' AS DATE) AS BIT, 0.05 AS TOLERANS
), VERGI AS (
    SELECT f.name AS BELGE, f.posting_date AS TARIH, f.customer AS CARI, v.rate AS ORAN, f.base_net_total AS MATRAH, v.base_tax_amount_after_discount_amount AS KDV
    FROM P
    JOIN `tabSales Invoice` f ON f.company = P.SIRKET AND f.posting_date BETWEEN P.BAS AND P.BIT
    JOIN `tabSales Taxes and Charges` v ON v.parent = f.name AND v.parenttype = 'Sales Invoice'
    WHERE f.docstatus = 1 AND v.charge_type = 'On Net Total'
)
SELECT v.BELGE AS BELGE_NO, v.TARIH AS BELGE_TARIHI, v.CARI AS CARI_KODU,
       v.ORAN AS KDV_ORANI, v.MATRAH AS MATRAH, v.KDV AS KAYITLI_KDV,
       ROUND(v.MATRAH * v.ORAN / 100, 2) AS HESAPLANAN_KDV,
       ROUND(v.KDV - v.MATRAH * v.ORAN / 100, 2) AS FARK
FROM VERGI v
CROSS JOIN P
WHERE ABS(v.KDV - v.MATRAH * v.ORAN / 100) > P.TOLERANS
ORDER BY BELGE_TARIHI, BELGE_NO;
