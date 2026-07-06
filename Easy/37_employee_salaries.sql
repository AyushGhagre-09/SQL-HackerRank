-- Problem  : Employee Salaries
-- Difficulty: Easy
-- Link     : https://www.hackerrank.com/challenges/salary-of-employees/problem?isFullScreen=true

-- Your solution here
SELECT
 name
FROM Employee
WHERE salary>2000 AND months<10;