-- Problem  : Revising Aggregations - Averages
-- Difficulty: Easy
-- Link     : https://www.hackerrank.com/challenges/revising-aggregations-the-average-function/problem?isFullScreen=true

-- Your solution here
SELECT 
 AVG(POPULATION) AS average_population
FROM CITY 
WHERE DISTRICT='California';