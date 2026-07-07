-- Problem  : Draw The Triangle 1
-- Difficulty: Easy
-- Link     : https://www.hackerrank.com/challenges/draw-the-triangle-1/problem?isFullScreen=true

-- Your solution here
WITH RECURSIVE triangle AS(
    SELECT 20 AS n
    
    UNION ALL
    SELECT n-1 AS n
    FROM triangle
    WHERE n>1 
)

SELECT REPEAT('* ',n) FROM triangle;

