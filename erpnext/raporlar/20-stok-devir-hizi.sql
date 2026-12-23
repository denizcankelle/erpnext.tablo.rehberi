-- Stok devir hızı: dönem çıkışının ortalama stoka oranı ve stokta kalma günü
-- Ortalama stok = (dönem başı + dönem sonu) / 2. Miktar bazındadır. GUN, seçilen dönemin gün sayısıdır.
-- Çıkış: irsaliye ve stok güncelleyen satış faturaları, iadeler düşülmüş. Üretime çıkış (Stock Entry) sayılmaz.
WITH P AS (
    SELECT 'Şirket Adı' AS SIRKET, CAST('2026-01-01' AS DATE) AS BAS, CAST('2026-12-31' AS DATE) AS BIT, 365 AS GUN
), STOK_OZET AS (
    SELECT h.item_code AS STOK,
           SUM(CASE WHEN h.posting_date < P.BAS THEN h.actual_qty ELSE 0 END) AS DONEM_BASI,
           SUM(h.actual_qty) AS DONEM_SONU,
           SUM(CASE WHEN h.posting_date >= P.BAS AND h.voucher_type IN ('Delivery Note', 'Sales Invoice') THEN -h.actual_qty ELSE 0 END) AS CIKIS
    FROM P
    JOIN `tabStock Ledger Entry` h ON h.company = P.SIRKET AND h.posting_date <= P.BIT
    WHERE h.is_cancelled = 0
    GROUP BY h.item_code
)
SELECT k.STOK AS STOK_KODU, s.item_name AS STOK_ADI,
       k.DONEM_BASI AS DONEM_BASI, k.DONEM_SONU AS DONEM_SONU, k.CIKIS AS CIKIS,
       ROUND(k.CIKIS / NULLIF((k.DONEM_BASI + k.DONEM_SONU) / 2.0, 0), 2) AS DEVIR_HIZI,
       ROUND(P.GUN * (k.DONEM_BASI + k.DONEM_SONU) / 2.0 / NULLIF(k.CIKIS, 0), 0) AS STOKTA_KALMA_GUNU
FROM STOK_OZET k
CROSS JOIN P
LEFT JOIN `tabItem` s ON s.name = k.STOK
WHERE k.CIKIS <> 0 OR k.DONEM_BASI <> 0 OR k.DONEM_SONU <> 0
ORDER BY DEVIR_HIZI DESC, STOK_KODU;
