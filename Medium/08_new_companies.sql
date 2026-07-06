-- Problem  : New Companies
-- Difficulty: Medium
-- Link     : https://www.hackerrank.com/challenges/the-company/problem?isFullScreen=true

-- Your solution here
ELECT
 e.company_code,
 c.founder,
 COUNT(DISTINCT e.lead_manager_code) AS total_lead_manager_count,
 COUNT(DISTINCT e.senior_manager_code) AS total_senior_manager_count,
 COUNT(DISTINCT e.manager_code) AS total_manager_count,
 COUNT(DISTINCT e.employee_code) AS total_employee_count
FROM Employee AS e
INNER JOIN Company AS c
ON e.company_code=c.company_code
GROUP BY e.company_code,c.founder;
