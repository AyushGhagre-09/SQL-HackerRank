-- Problem  : Population Census
-- Difficulty: Easy
-- Link     : https://www.hackerrank.com/challenges/asian-population/problem?isFullScreen=true

-- Your solution here
SELECT
SUM(c.population) AS total_population
FROM CITY AS c
INNER JOIN COUNTRY AS cy
ON c.countrycode=cy.code
GROUP BY cy.continent
HAVING cy.continent='Asia';
