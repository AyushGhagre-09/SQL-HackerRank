-- Problem  : Weather Observation Station 16
-- Difficulty: Easy
-- Link     : https://www.hackerrank.com/challenges/weather-observation-station-16/problem?isFullScreen=true

-- Your solution here
SELECT
 ROUND(MIN(LAT_N),4) AS min_value
FROM STATION 
WHERE LAT_N>38.7780;