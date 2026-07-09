-- Problem  : Weather Observation Station 18
-- Difficulty: Medium
-- Link     : https://www.hackerrank.com/challenges/weather-observation-station-18/problem?isFullScreen=true

-- Your solution here

WITH latn_bounds AS (
  SELECT 
   MIN(LAT_N) AS min_lat_n,
   MAX(LAT_N) AS max_lat_n
  FROM STATION    
    
),
longw_bounds AS (
    SELECT 
   MIN(LONG_W) AS min_long_w,
   MAX(LONG_W) AS max_long_w
  FROM STATION  
)
SELECT
 ROUND((p1.max_lat_n-p1.min_lat_n)+(p2.max_long_w-p2.min_long_w),4) AS manhattan_distance
FROM latn_bounds AS p1
CROSS JOIN longw_bounds AS p2
