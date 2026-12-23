-- VAT check: recorded VAT against the VAT calculated from base and rate
-- Lists only rows whose difference is above TOLERANCE. An empty result means no differences.
-- Reads the tax rows of sales invoices calculated on the net total (On Net Total). Invoices with item-level tax templates also appear.
WITH P AS (
    SELECT 'Şirket Adı' AS COMPANY, CAST('2026-01-01' AS DATE) AS PERIOD_START, CAST('2026-12-31' AS DATE) AS PERIOD_END, 0.05 AS TOLERANCE
), TAX_LINES AS (
    SELECT f.name AS DOC_NO, f.posting_date AS DOC_DATE, f.customer AS PARTNER, v.rate AS RATE, f.base_net_total AS TAX_BASE_AMT, v.base_tax_amount_after_discount_amount AS VAT_AMT
    FROM P
    JOIN `tabSales Invoice` f ON f.company = P.COMPANY AND f.posting_date BETWEEN P.PERIOD_START AND P.PERIOD_END
    JOIN `tabSales Taxes and Charges` v ON v.parent = f.name AND v.parenttype = 'Sales Invoice'
    WHERE f.docstatus = 1 AND v.charge_type = 'On Net Total'
)
SELECT v.DOC_NO AS DOCUMENT_NO, v.DOC_DATE AS DOCUMENT_DATE, v.PARTNER AS PARTNER_CODE,
       v.RATE AS VAT_RATE, v.TAX_BASE_AMT AS TAX_BASE, v.VAT_AMT AS RECORDED_VAT,
       ROUND(v.TAX_BASE_AMT * v.RATE / 100, 2) AS CALCULATED_VAT,
       ROUND(v.VAT_AMT - v.TAX_BASE_AMT * v.RATE / 100, 2) AS DIFFERENCE
FROM TAX_LINES v
CROSS JOIN P
WHERE ABS(v.VAT_AMT - v.TAX_BASE_AMT * v.RATE / 100) > P.TOLERANCE
ORDER BY DOCUMENT_DATE, DOCUMENT_NO;
