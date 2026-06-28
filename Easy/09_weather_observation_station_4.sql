-- Problem  : Weather Observation Station 4
-- Difficulty: Easy
-- Link     : https://www.hackerrank.com/challenges/weather-observation-station-4/problem?isFullScreen=true

-- Your solution here
SELECT COUNT(CITY)-COUNT(DISTINCT CITY)
FROM STATION;