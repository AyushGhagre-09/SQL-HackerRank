-- Problem  : Weather Observation Station 5
-- Difficulty: Easy
-- Link     : https://www.hackerrank.com/challenges/weather-observation-station-5/problem?isFullScreen=true

-- Your solution here
SELECT CITY,
       LENGTH(CITY) AS min_length
FROM STATION
ORDER BY min_length,CITY
LIMIT 1;

SELECT CITY,
       LENGTH(CITY) AS max_length
FROM STATION
ORDER BY max_length DESC,CITY 
LIMIT 1;