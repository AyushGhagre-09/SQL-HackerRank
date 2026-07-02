-- Problem  : The Blunder
-- Difficulty: Easy
-- Link     : https://www.hackerrank.com/challenges/the-blunder/problem?isFullScreen=true

-- Your solution here
SELECT
 CEIL(AVG(SALARY)-AVG(CAST(REPLACE(CAST(SALARY AS CHAR),'0','') AS UNSIGNED))) AS diff
FROM EMPLOYEES;