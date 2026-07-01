-- Problem  : Average Population
-- Difficulty: Easy
-- Link     : https://www.hackerrank.com/challenges/average-population/problem?isFullScreen=true

-- Your solution here
SELECT 
 FLOOR(AVG(POPULATION)) AS average_population
FROM CITY;