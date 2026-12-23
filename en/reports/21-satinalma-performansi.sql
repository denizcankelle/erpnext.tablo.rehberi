-- Purchasing performance: on-time delivery and fill rate by vendor
-- Uses order lines whose due date is in the selected range. A line is on time if the full quantity arrived on or before the due date.
-- Submitted orders. Receipts are the accepted quantities on linked purchase receipts; return receipts are left out.
WITH P AS (
    SELECT 'Şirket Adı' AS COMPANY, CAST('2026-01-01' AS DATE) AS PERIOD_START, CURRENT_DATE AS PERIOD_END
), ORDER_LINE AS (
    SELECT s.supplier AS VENDOR, l.name AS ID, l.schedule_date AS DUE, l.stock_qty AS QTY
    FROM P
    JOIN `tabPurchase Order` s ON s.company = P.COMPANY AND s.docstatus = 1
    JOIN `tabPurchase Order Item` l ON l.parent = s.name
    WHERE l.schedule_date BETWEEN P.PERIOD_START AND P.PERIOD_END
), RECEIPTS AS (
    SELECT l.purchase_order_item AS ID, f.posting_date AS DOC_DATE, l.stock_qty AS QTY
    FROM `tabPurchase Receipt` f
    JOIN `tabPurchase Receipt Item` l ON l.parent = f.name
    WHERE f.docstatus = 1 AND f.is_return = 0
), SUMMARY AS (
    SELECT s.VENDOR, s.ID, s.DUE, s.QTY,
           COALESCE(SUM(t.QTY), 0) AS RECEIVED_QTY,
           COALESCE(SUM(CASE WHEN t.DOC_DATE <= s.DUE THEN t.QTY END), 0) AS ON_TIME,
           MAX(t.DOC_DATE) AS LAST_RECEIPT
    FROM ORDER_LINE s
    LEFT JOIN RECEIPTS t ON t.ID = s.ID
    GROUP BY s.VENDOR, s.ID, s.DUE, s.QTY
)
SELECT o.VENDOR AS VENDOR_CODE, c.supplier_name AS VENDOR_NAME,
       COUNT(*) AS ORDER_LINES,
       ROUND(100.0 * SUM(CASE WHEN o.ON_TIME >= o.QTY THEN 1 ELSE 0 END) / COUNT(*), 1) AS ON_TIME_PCT,
       SUM(CASE WHEN o.ON_TIME < o.QTY THEN 1 ELSE 0 END) AS LATE_LINES,
       ROUND(AVG(CASE WHEN o.ON_TIME < o.QTY AND o.LAST_RECEIPT > o.DUE THEN 1.0 * DATEDIFF(o.LAST_RECEIPT, o.DUE) END), 1) AS AVG_DELAY_DAYS,
       SUM(o.QTY) AS ORDERED, SUM(o.RECEIVED_QTY) AS RECEIVED,
       ROUND(100.0 * SUM(o.RECEIVED_QTY) / NULLIF(SUM(o.QTY), 0), 1) AS FILL_RATE_PCT
FROM SUMMARY o
JOIN `tabSupplier` c ON c.name = o.VENDOR
GROUP BY o.VENDOR, c.supplier_name
ORDER BY ON_TIME_PCT, VENDOR_CODE;
