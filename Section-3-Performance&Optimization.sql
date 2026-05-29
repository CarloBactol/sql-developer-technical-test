-- 5.	Which columns would you index in Payroll to optimize queries filtering by pay_date and aggregating by employee_id? Why?
--     Ans: I recommend create a composite index on (pay_date, employee_id).
--         Why? A composite index on (pay_date, employee_id) is recommended 
--         because placing pay_date first allows the database to quickly 
--         narrow down the date range via an index seek. 
--         Including employee_id as the second column optimizes the subsequent aggregation 
--         and allows the index to cover the query, eliminating the need to read the actual table rows.

-- 6.	Explain why this query might be inefficient and provide an optimized alternative:

--     Ans: 
--         Explanation: Using a function like YEAR() on a column in the WHERE clause makes the query "non-sargable" (Search Argument Able). 
--         When functions are applied to a column, the database engine can no longer use standard indexes on that column. 
--         Instead, it is forced to scan the entire table row-by-row, apply the YEAR() function to every row, and then evaluate the condition.  

--         Optimized Alternative: You should filter using a bounded range. This allows the query optimizer to utilize indexes effectively.

        SQL Query: 
            SELECT * FROM Payroll 
            WHERE pay_date >= '2024-01-01' AND pay_date < '2025-01-01';


