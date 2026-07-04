-- Problem  : Weather Observation Station 17
-- Difficulty: Easy
-- Link     : https://www.hackerrank.com/challenges/weather-observation-station-17/problem?isFullScreen=true

-- Your solution here
SELECT
 ROUND(LONG_W,4)
FROM STATION
WHERE LAT_N=(
    SELECT
     MIN(LAT_N) AS min_value 
    FROM STATION 
    WHERE LAT_N>38.7780);