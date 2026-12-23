-- Hours worked by project and employee
WITH p AS (
    SELECT 'Company Name' AS company, '2026-01-01' AS date_from, '2026-12-31' AS date_to
)
SELECT j.project_name AS project, t.employee_name AS employee,
       SUM(d.hours) AS hours, SUM(CASE WHEN d.is_billable = 1 THEN d.billing_hours ELSE 0 END) AS billable_hours,
       SUM(d.base_costing_amount) AS cost, SUM(d.base_billing_amount) AS billing_amount
FROM p
JOIN `tabTimesheet` t ON t.company = p.company AND t.docstatus = 1
JOIN `tabTimesheet Detail` d ON d.parent = t.name AND d.parenttype = 'Timesheet'
     AND DATE(d.from_time) BETWEEN p.date_from AND p.date_to
LEFT JOIN `tabProject` j ON j.name = d.project
GROUP BY j.name, j.project_name, t.employee, t.employee_name
ORDER BY project, hours DESC;
