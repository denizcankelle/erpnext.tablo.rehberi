-- Inventory turnover: issues divided by average stock, and days on hand
-- Average stock = (opening + closing) / 2, in quantity. DAYS is the number of days in the period.
-- Issues: delivery notes and sales invoices that update stock, net of returns. Issues to production (Stock Entry) are not counted.
WITH P AS (
    SELECT 'Şirket Adı' AS COMPANY, CAST('2026-01-01' AS DATE) AS PERIOD_START, CAST('2026-12-31' AS DATE) AS PERIOD_END, 365 AS DAYS
), STOCK_SUMMARY AS (
    SELECT h.item_code AS ITEM,
           SUM(CASE WHEN h.posting_date < P.PERIOD_START THEN h.actual_qty ELSE 0 END) AS OPENING_QTY,
           SUM(h.actual_qty) AS CLOSING_QTY,
           SUM(CASE WHEN h.posting_date >= P.PERIOD_START AND h.voucher_type IN ('Delivery Note', 'Sales Invoice') THEN -h.actual_qty ELSE 0 END) AS ISSUED_QTY
    FROM P
    JOIN `tabStock Ledger Entry` h ON h.company = P.COMPANY AND h.posting_date <= P.PERIOD_END
    WHERE h.is_cancelled = 0
    GROUP BY h.item_code
)
SELECT k.ITEM AS ITEM_CODE, s.item_name AS ITEM_NAME,
       k.OPENING_QTY AS OPENING, k.CLOSING_QTY AS CLOSING, k.ISSUED_QTY AS ISSUED,
       ROUND(k.ISSUED_QTY / NULLIF((k.OPENING_QTY + k.CLOSING_QTY) / 2.0, 0), 2) AS TURNOVER,
       ROUND(P.DAYS * (k.OPENING_QTY + k.CLOSING_QTY) / 2.0 / NULLIF(k.ISSUED_QTY, 0), 0) AS DAYS_ON_HAND
FROM STOCK_SUMMARY k
CROSS JOIN P
LEFT JOIN `tabItem` s ON s.name = k.ITEM
WHERE k.ISSUED_QTY <> 0 OR k.OPENING_QTY <> 0 OR k.CLOSING_QTY <> 0
ORDER BY TURNOVER DESC, ITEM_CODE;
