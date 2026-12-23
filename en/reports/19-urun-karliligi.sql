-- Item profitability: net sales, cost, profit and margin
-- Cost is the incoming rate on the invoice line. Returns come with a negative quantity and are netted. Amounts are in the company currency.
WITH P AS (
    SELECT 'Şirket Adı' AS COMPANY, CAST('2026-01-01' AS DATE) AS PERIOD_START, CAST('2026-12-31' AS DATE) AS PERIOD_END
), PROFITABILITY AS (
    SELECT i.item_code AS ITEM, SUM(i.stock_qty) AS QTY, SUM(i.base_net_amount) AS SALES, SUM(i.stock_qty * i.incoming_rate) AS COST
    FROM P
    JOIN `tabSales Invoice` f ON f.company = P.COMPANY AND f.posting_date BETWEEN P.PERIOD_START AND P.PERIOD_END
    JOIN `tabSales Invoice Item` i ON i.parent = f.name AND i.parenttype = 'Sales Invoice'
    WHERE f.docstatus = 1 AND f.is_opening <> 'Yes' AND i.item_code IS NOT NULL
    GROUP BY i.item_code
)
SELECT k.ITEM AS ITEM_CODE, s.item_name AS ITEM_NAME,
       k.QTY AS NET_QUANTITY, k.SALES AS NET_SALES, k.COST AS COST,
       k.SALES - k.COST AS PROFIT,
       ROUND(100.0 * (k.SALES - k.COST) / NULLIF(k.SALES, 0), 1) AS MARGIN_PCT
FROM PROFITABILITY k
LEFT JOIN `tabItem` s ON s.name = k.ITEM
ORDER BY PROFIT DESC, ITEM_CODE;
