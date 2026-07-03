-- Problem  : Contest Leaderboard
-- Difficulty: Medium
-- Link     : https://www.hackerrank.com/challenges/contest-leaderboard/problem?isFullScreen=true

-- Your solution here
WITH max_score_per_challenge AS(
    SELECT
     h.hacker_id,
     h.name,
     s.challenge_id,
     MAX(s.score) AS max_score
    FROM Submissions AS s 
    INNER JOIN Hackers AS h
    ON s.hacker_id=h.hacker_id
    GROUP BY 
     h.hacker_id,
     h.name,s.
     challenge_id
)


SELECT
 m.hacker_id,
 m.name,
 SUM(max_score) AS max_score
FROM max_score_per_challenge AS m
GROUP BY m.hacker_id,m.name  
HAVING SUM(max_score) > 0
ORDER BY max_score DESC, m.hacker_id ASC;

