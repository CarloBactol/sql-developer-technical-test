-- 7.	Rank employees by total net salary within their department using a window function.
WITH EmployeeTotals AS (
    SELECT 
        e.employee_id, 
        e.name, 
        e.department, 
        SUM(p.net_salary) AS total_net_salary
    FROM Employees e
    JOIN Payroll p ON e.employee_id = p.employee_id
    GROUP BY e.employee_id, e.name, e.department
)
SELECT 
    name, 
    department, 
    total_net_salary,
    RANK() OVER(PARTITION BY department ORDER BY total_net_salary DESC) as dept_rank
FROM EmployeeTotals;