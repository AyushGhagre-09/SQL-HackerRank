-- Problem  : Weather Observation Station 14
-- Difficulty: Easy
-- Link     : https://www.hackerrank.com/challenges/weather-observation-station-14/problem?isFullScreen=true

-- Your solution here
SELECT
ROUND(MAX(LAT_N),4) AS max_value
FROM STATION 
WHERE LAT_N<137.2345;