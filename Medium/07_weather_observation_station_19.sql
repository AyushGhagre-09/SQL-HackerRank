-- Problem  : Weather Observation Station 19
-- Difficulty: Medium
-- Link     : https://www.hackerrank.com/challenges/weather-observation-station-19/problem?isFullScreen=true

-- Your solution here

WITH latn_bounds AS(
SELECT
 MIN(LAT_N) AS min_lat_n,
 MAX(LAT_N) AS max_lat_n
FROM 
 STATION 
),
longw_bounds AS(
SELECT
 MIN(LONG_W) AS min_long_w,
 MAX(LONG_W) AS max_long_w
FROM 
 STATION 

)

SELECT
 ROUND(SQRT(POWER(p1.max_lat_n-p1.min_lat_n,2)+POWER(p2.max_long_w-p2.min_long_w,2)),4) 
FROM latn_bounds AS p1
CROSS JOIN longw_bounds AS p2;
