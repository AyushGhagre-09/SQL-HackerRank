-- Problem  : The PADS
-- Difficulty: Medium
-- Link     : https://www.hackerrank.com/challenges/the-pads/problem?isFullScreen=true

-- Your solution here
SELECT
 CONCAT(Name,'(',LEFT(Occupation,1),')') AS formatted_name
FROM OCCUPATIONS
ORDER BY formatted_name ASC;


SELECT
 CONCAT('There are a total of ' ,COUNT(*) ,' ',LOWER(Occupation),'s.') 
FROM OCCUPATIONS
GROUP BY Occupation
ORDER BY COUNT(*) ASC;

