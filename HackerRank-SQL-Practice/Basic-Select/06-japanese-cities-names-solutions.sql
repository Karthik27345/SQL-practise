-- HackerRank SQL Practice
-- Topic: Japanese Cities' Names
-- Difficulty: Easy

-- Problem:
-- Query the names of all Japanese cities in the CITY table.
-- The COUNTRYCODE for Japan is JPN.

-- Solution:

SELECT NAME
FROM CITY
WHERE COUNTRYCODE = 'JPN';