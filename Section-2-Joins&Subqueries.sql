-- 3. List all employees who have not received any payroll in 2024.
SELECT e.name
FROM Employees e
LEFT JOIN Payroll p ON e.employee_id = p.employee_id 
                   AND p.pay_date >= '2024-01-01' 
                   AND p.pay_date < '2025-01-01'
WHERE p.payroll_id IS NULL;

-- 4. Return each employee’s most recent pay date and net salary.
WITH RankedPayroll AS (
   SELECT 
       employee_id, 
       pay_date, 
       net_salary,
       ROW_NUMBER() OVER(PARTITION BY employee_id ORDER BY pay_date DESC) as rn
   FROM Payroll
)
SELECT 
   e.name, 
   rp.pay_date, 
   rp.net_salary
FROM Employees e
JOIN RankedPayroll rp ON e.employee_id = rp.employee_id
WHERE rp.rn = 1;