-- Problem  : Draw The Triangle 2
-- Difficulty: Easy
-- Link     : https://www.hackerrank.com/challenges/draw-the-triangle-2/problem?isFullScreen=true

-- Your solution here
WITH RECURSIVE triangle AS(
    SELECT 1 AS n
    
    UNION ALL
    
    SELECT n+1
    FROM triangle
    WHERE n<20
)

SELECT REPEAT('* ',n) FROM triangle;
