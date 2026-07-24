-- Problem  : Interviews
-- Difficulty: Hard
-- Link     : https://www.hackerrank.com/challenges/interviews/problem?isFullScreen=true

-- Your solution here
SELECT
    ct.contest_id,
    ct.hacker_id,
    ct.name,
    SUM(s.total_submissions),
    SUM(s.total_accepted_submissions),
    SUM(v.total_views),
    SUM(v.total_unique_views)
FROM Contests AS ct
INNER JOIN Colleges AS cl
    ON cl.contest_id = ct.contest_id
INNER JOIN Challenges AS c
    ON c.college_id = cl.college_id
LEFT JOIN (
    SELECT challenge_id,
           SUM(total_submissions) AS total_submissions,
           SUM(total_accepted_submissions) AS total_accepted_submissions
    FROM Submission_Stats
    GROUP BY challenge_id
) AS s
    ON s.challenge_id = c.challenge_id
LEFT JOIN (
    SELECT challenge_id,
           SUM(total_views) AS total_views,
           SUM(total_unique_views) AS total_unique_views
    FROM View_Stats
    GROUP BY challenge_id
) AS v
    ON v.challenge_id = c.challenge_id
GROUP BY ct.contest_id, ct.hacker_id, ct.name
HAVING
    (SUM(s.total_submissions) +
     SUM(s.total_accepted_submissions) +
     SUM(v.total_views) +
     SUM(v.total_unique_views)) > 0
ORDER BY ct.contest_id ASC;
