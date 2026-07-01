-- Problem  : Revising Aggregations - The Sum Function
-- Difficulty: Easy
-- Link     : https://www.hackerrank.com/challenges/revising-aggregations-sum/problem?isFullScreen=true

-- Your solution here
SELECT 
 SUM(POPULATION) AS total_population
FROM CITY 
WHERE DISTRICT='California';