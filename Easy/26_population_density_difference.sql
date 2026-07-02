-- Problem  : Population Density Difference
-- Difficulty: Easy
-- Link     : https://www.hackerrank.com/challenges/population-density-difference/problem?isFullScreen=true

-- Your solution here
SELECT
 MAX(population)-MIN(population) AS total_difference
FROM CITY;