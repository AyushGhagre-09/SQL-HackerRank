-- Problem  : The Report
-- Difficulty: Medium
-- Link     : https://www.hackerrank.com/challenges/the-report/problem?isFullScreen=true

-- Your solution here
SELECT 
  CASE 
   WHEN g.grade>=8 THEN s.name 
   ELSE NULL
   END, 
  g.grade,
  s.marks
FROM students AS s
INNER JOIN grades AS g
ON s.marks BETWEEN g.min_mark AND g.max_mark
ORDER BY g.grade DESC,
     CASE
      WHEN g.grade>=8 THEN s.name 
      END ASC,
     CASE
      WHEN g.grade<8  THEN s.marks
      END ASC;
     