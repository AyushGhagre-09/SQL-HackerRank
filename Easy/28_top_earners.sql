-- Problem  : Top Earners
-- Difficulty: Easy
-- Link     : https://www.hackerrank.com/challenges/earnings-of-employees/problem?isFullScreen=true 

-- Your solution here
SELECT
 MAX(MONTHS*SALARY),
 COUNT(*)
FROM EMPLOYEE
WHERE MONTHS*SALARY= (
    SELECT MAX(MONTHS*SALARY)
    FROM EMPLOYEE
);