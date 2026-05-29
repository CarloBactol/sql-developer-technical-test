-- 1.	List the top 3 employees by total net salary paid in 2024 (include name, department, total_net_salary).
SELECT Top 3
   e.name, 
   e.department, 
   SUM(p.net_salary) AS total_net_salary
FROM Employees e
JOIN Payroll p ON e.employee_id = p.employee_id
WHERE p.pay_date >= '2024-01-01' AND p.pay_date < '2025-01-01'
GROUP BY 
   e.employee_id, 
   e.name, 
   e.department
ORDER BY total_net_salary DESC

-- 2. Show each department with total gross salary, total tax deducted, and average net salary.
SELECT 
   e.department,
   SUM(p.gross_salary) AS total_gross_salary,
   SUM(p.tax_amount) AS total_tax_deducted,
   AVG(p.net_salary) AS average_net_salary
FROM Employees e
JOIN Payroll p ON e.employee_id = p.employee_id
GROUP BY e.department