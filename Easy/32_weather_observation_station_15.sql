-- Problem  : Weather Observation Station 15
-- Difficulty: Easy
-- Link     : https://www.hackerrank.com/challenges/weather-observation-station-15/problem?isFullScreen=true

-- Your solution here
SELECT 
 ROUND(LONG_W,4)
FROM STATION 
WHERE LAT_N IN(
    SELECT
     MAX(LAT_N) AS max_value
    FROM STATION 
    WHERE LAT_N<137.2345
    );