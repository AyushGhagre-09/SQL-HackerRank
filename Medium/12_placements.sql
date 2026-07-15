-- Problem  : Placements
-- Difficulty: Medium
-- Link     : https://www.hackerrank.com/challenges/placements/problem?isFullScreen=true

-- Your solution here
SELECT 
 s.name 
FROM Students AS s
 INNER JOIN Friends AS f
ON s.ID=f.ID
 INNER JOIN Packages AS p
ON s.ID=p.ID
 INNER JOIN Packages AS p1
ON f.Friend_ID=p1.ID
  INNER JOIN STudents AS s2
ON f.Friend_ID=s2.ID
WHERE p1.salary>p.salary
ORDER BY p1.salary ASC;
