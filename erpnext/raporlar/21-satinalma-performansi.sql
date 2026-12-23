-- Satınalma performansı: satıcı bazında zamanında teslim ve karşılama oranı
-- Teslim tarihi seçilen aralıkta olan sipariş satırları alınır. Miktarın tamamı tarihinde veya önce geldiyse satır zamanında sayılır.
-- Onaylı siparişler. Teslim, siparişe bağlı mal kabul satırlarında kabul edilen miktardır; iade kabulleri alınmaz.
WITH P AS (
    SELECT 'Şirket Adı' AS SIRKET, CAST('2026-01-01' AS DATE) AS BAS, CURRENT_DATE AS BIT
), SIPARIS AS (
    SELECT s.supplier AS SATICI, l.name AS ID, l.schedule_date AS VADE, l.stock_qty AS MIKTAR
    FROM P
    JOIN `tabPurchase Order` s ON s.company = P.SIRKET AND s.docstatus = 1
    JOIN `tabPurchase Order Item` l ON l.parent = s.name
    WHERE l.schedule_date BETWEEN P.BAS AND P.BIT
), GIRIS AS (
    SELECT l.purchase_order_item AS ID, f.posting_date AS TARIH, l.stock_qty AS MIKTAR
    FROM `tabPurchase Receipt` f
    JOIN `tabPurchase Receipt Item` l ON l.parent = f.name
    WHERE f.docstatus = 1 AND f.is_return = 0
), OZET AS (
    SELECT s.SATICI, s.ID, s.VADE, s.MIKTAR,
           COALESCE(SUM(t.MIKTAR), 0) AS TESLIM,
           COALESCE(SUM(CASE WHEN t.TARIH <= s.VADE THEN t.MIKTAR END), 0) AS ZAMANINDA,
           MAX(t.TARIH) AS SON
    FROM SIPARIS s
    LEFT JOIN GIRIS t ON t.ID = s.ID
    GROUP BY s.SATICI, s.ID, s.VADE, s.MIKTAR
)
SELECT o.SATICI AS SATICI_KODU, c.supplier_name AS SATICI_ADI,
       COUNT(*) AS SIPARIS_SATIRI,
       ROUND(100.0 * SUM(CASE WHEN o.ZAMANINDA >= o.MIKTAR THEN 1 ELSE 0 END) / COUNT(*), 1) AS ZAMANINDA_YUZDE,
       SUM(CASE WHEN o.ZAMANINDA < o.MIKTAR THEN 1 ELSE 0 END) AS GECIKEN_SATIR,
       ROUND(AVG(CASE WHEN o.ZAMANINDA < o.MIKTAR AND o.SON > o.VADE THEN 1.0 * DATEDIFF(o.SON, o.VADE) END), 1) AS ORT_GECIKME_GUN,
       SUM(o.MIKTAR) AS SIPARIS_MIKTARI, SUM(o.TESLIM) AS TESLIM_MIKTARI,
       ROUND(100.0 * SUM(o.TESLIM) / NULLIF(SUM(o.MIKTAR), 0), 1) AS KARSILAMA_YUZDE
FROM OZET o
JOIN `tabSupplier` c ON c.name = o.SATICI
GROUP BY o.SATICI, c.supplier_name
ORDER BY ZAMANINDA_YUZDE, SATICI_KODU;
