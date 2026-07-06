-- Problem  : Higher Than 75 Marks
-- Difficulty: Easy
-- Link     : https://www.hackerrank.com/challenges/more-than-75-marks/problem?isFullScreen=true

-- Your solution here
SELECT
 Name
FROM STUDENTS
WHERE Marks>75
ORDER BY RIGHT(Name,3)ASC,ID ASC;

