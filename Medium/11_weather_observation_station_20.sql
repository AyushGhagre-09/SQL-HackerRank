-- Problem  : Weather Observation Station 20
-- Difficulty: Medium
-- Link     : https://www.hackerrank.com/challenges/weather-observation-station-20/problem?isFullScreen=true

-- Your solution here
SELECT ROUND(AVG(t.LAT_N), 4) AS median
FROM (
    SELECT 
        LAT_N,
        ROW_NUMBER() OVER (ORDER BY LAT_N) AS rn,
        COUNT(*) OVER () AS cnt
    FROM STATION
) t
WHERE t.rn IN (FLOOR((t.cnt + 1) / 2), FLOOR((t.cnt + 2) / 2));
