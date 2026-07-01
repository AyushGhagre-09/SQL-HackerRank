-- Problem  : Japan Population
-- Difficulty: Easy
-- Link     : https://www.hackerrank.com/challenges/japan-population/problem?isFullScreen=true

-- Your solution here
SELECT
 SUM(POPULATION) AS total_popluation
FROM CITY
WHERE COUNTRYCODE='JPN';