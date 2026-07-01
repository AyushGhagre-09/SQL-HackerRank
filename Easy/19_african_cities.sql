-- Problem  : African Cities
-- Difficulty: Easy
-- Link     : https://www.hackerrank.com/challenges/african-cities/problem?isFullScreen=true

-- Your solution here
SELECT
 c.name
FROM CITY AS c
INNER JOIN COUNTRY AS cy
ON c.countrycode=cy.code
WHERE cy.continent='Africa';
 
