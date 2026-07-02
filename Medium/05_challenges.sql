-- Problem  : Challenges
-- Difficulty: Medium
-- Link     : https://www.hackerrank.com/challenges/challenges/problem?isFullScreen=true

-- Your solution here
WITH base_no_of_challenges AS(
    SELECT
    h.hacker_id AS hacker_id,
    h.name AS name,
    COUNT(c.challenge_id) AS no_of_challenges
    FROM Challenges AS c
    INNER JOIN Hackers As h
    ON c.hacker_id=h.hacker_id
    GROUP BY h.hacker_id,h.name
    
),
max_no_of_challenges AS(
    SELECT 
     MAX(no_of_challenges) AS max_value
    FROM base_no_of_challenges
    
),
no_of_challenges_count AS(
    SELECT no_of_challenges,COUNT(hacker_id) AS frequency
    FROM base_no_of_challenges
    GROUP BY no_of_challenges
    
)
SELECT 
 nc.hacker_id,
 nc.name,
 nc.no_of_challenges
FROM base_no_of_challenges AS nc
CROSS JOIN max_no_of_challenges AS mc
INNER JOIN no_of_challenges_count AS ncc
ON nc.no_of_challenges=ncc.no_of_challenges
WHERE  NOT (nc.no_of_challenges<mc.max_value  AND ncc.frequency>1)
ORDER BY no_of_challenges DESC,nc.hacker_id ASC;