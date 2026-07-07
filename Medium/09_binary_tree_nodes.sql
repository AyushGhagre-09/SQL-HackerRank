-- Problem  : Binary Tree Nodes
-- Difficulty: Medium
-- Link     : https://www.hackerrank.com/challenges/binary-search-tree-1/problem?isFullScreen=true

-- Your solution here
SELECT 
 N,
 CASE
  WHEN P IS NULL THEN 'Root'
  WHEN EXISTS(
    SELECT 1
    FROM  BST AS b1
    WHERE b.N=b1.P
    ) THEN 'Inner'
  ELSE 'Leaf'
  END AS 'Node Type'
FROM BST AS b
ORDER BY b.N;