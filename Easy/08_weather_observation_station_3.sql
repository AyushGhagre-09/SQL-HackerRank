-- Problem  : Weather Observation Station 3
-- Difficulty: Easy
-- Link     : https://www.hackerrank.com/challenges/weather-observation-station-3/problem?isFullScreen=true

-- Your solution here
SELECT
 DISTINCT CITY
FROM STATION
WHERE ID%2=0;