-- Ürün kârlılığı: net satış, maliyet, kâr ve kâr yüzdesi
-- Maliyet, fatura satırındaki giriş birim maliyetidir (incoming_rate). İadeler eksi miktarla geldiği için kendiliğinden düşer. Tutarlar şirket para birimindedir.
WITH P AS (
    SELECT 'Şirket Adı' AS SIRKET, CAST('2026-01-01' AS DATE) AS BAS, CAST('2026-12-31' AS DATE) AS BIT
), KARLILIK AS (
    SELECT i.item_code AS STOK, SUM(i.stock_qty) AS MIKTAR, SUM(i.base_net_amount) AS SATIS, SUM(i.stock_qty * i.incoming_rate) AS MALIYET
    FROM P
    JOIN `tabSales Invoice` f ON f.company = P.SIRKET AND f.posting_date BETWEEN P.BAS AND P.BIT
    JOIN `tabSales Invoice Item` i ON i.parent = f.name AND i.parenttype = 'Sales Invoice'
    WHERE f.docstatus = 1 AND f.is_opening <> 'Yes' AND i.item_code IS NOT NULL
    GROUP BY i.item_code
)
SELECT k.STOK AS STOK_KODU, s.item_name AS STOK_ADI,
       k.MIKTAR AS NET_MIKTAR, k.SATIS AS NET_SATIS, k.MALIYET AS MALIYET,
       k.SATIS - k.MALIYET AS KAR,
       ROUND(100.0 * (k.SATIS - k.MALIYET) / NULLIF(k.SATIS, 0), 1) AS KAR_YUZDESI
FROM KARLILIK k
LEFT JOIN `tabItem` s ON s.name = k.STOK
ORDER BY KAR DESC, STOK_KODU;
