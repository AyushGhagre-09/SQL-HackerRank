-- Problem  : Revising Aggregations - The Count Function
-- Difficulty: Easy
-- Link     : https://www.hackerrank.com/challenges/revising-aggregations-the-count-function/problem?isFullScreen=true

-- Your solution here
SELECT
 COUNT(*) 
FROM CITY 
WHERE POPULATION>100000;
