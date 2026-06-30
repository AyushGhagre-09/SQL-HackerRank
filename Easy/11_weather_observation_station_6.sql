-- Problem  : Weather Observation Station 6
-- Difficulty: Easy
-- Link     : https://www.hackerrank.com/challenges/weather-observation-station-6/problem?isFullScreen=true

-- Your solution here
SELECT
 DISTINCT city
FROM STATION 
WHERE CITY LIKE 'a%'
       OR CITY LIKE 'e%'
       OR CITY LIKE 'i%'
       OR CITY LIKE 'o%'
       OR CITY LIKE 'u%';