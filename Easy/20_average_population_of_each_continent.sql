-- Problem  : Average Population of Each Continent
-- Difficulty: Easy
-- Link     : https://www.hackerrank.com/challenges/average-population-of-each-continent/problem?isFullScreen=true

-- Your solution here
SELECT
 cy.continent,FLOOR(AVG(c.population)) AS average_popluation 
FROM CITY AS c 
INNER JOIN COUNTRY AS cy
ON c.countrycode=cy.code
GROUP BY cy.continent;
