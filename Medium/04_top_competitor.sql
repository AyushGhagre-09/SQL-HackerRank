-- Problem  : Top Competitors
-- Difficulty: Medium
-- Link     : https://www.hackerrank.com/challenges/full-score/problem?isFullScreen=false

-- Your solution here
SELECT
 h.hacker_id,h.name
FROM submissions AS s
INNER JOIN challenges AS c
ON s.challenge_id=c.challenge_id
INNER JOIN difficulty AS d
ON c.difficulty_level=d.difficulty_level
INNER JOIN hackers AS h
ON s.hacker_id=h.hacker_id
WHERE s.score=d.score
GROUP BY h.hacker_id,h.name 
HAVING COUNT(s.challenge_id)>1
ORDER BY COUNT(s.challenge_id) DESC,h.hacker_id ASC;