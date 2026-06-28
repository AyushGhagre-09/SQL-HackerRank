-- Problem  : Revising the Select Query I
-- Difficulty: Easy 
-- Link     : https://www.hackerrank.com/challenges/revising-the-select-query/problem?isFullScreen=true

-- Your solution here
SELECT *
FROM CITY
WHERE POPULATION>100000 AND COUNTRYCODE='USA';
