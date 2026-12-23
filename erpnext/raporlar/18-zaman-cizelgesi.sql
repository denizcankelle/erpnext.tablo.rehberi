-- Proje ve çalışan bazında çalışma saatleri
WITH p AS (
    SELECT 'Şirket Adı' AS sirket, '2026-01-01' AS ilk, '2026-12-31' AS son
)
SELECT j.project_name AS proje, t.employee_name AS calisan,
       SUM(d.hours) AS saat, SUM(CASE WHEN d.is_billable = 1 THEN d.billing_hours ELSE 0 END) AS faturalanabilir_saat,
       SUM(d.base_costing_amount) AS maliyet, SUM(d.base_billing_amount) AS fatura_tutari
FROM p
JOIN `tabTimesheet` t ON t.company = p.sirket AND t.docstatus = 1
JOIN `tabTimesheet Detail` d ON d.parent = t.name AND d.parenttype = 'Timesheet'
     AND DATE(d.from_time) BETWEEN p.ilk AND p.son
LEFT JOIN `tabProject` j ON j.name = d.project
GROUP BY j.name, j.project_name, t.employee, t.employee_name
ORDER BY proje, saat DESC;
