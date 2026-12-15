-- HackerRank SQL Practice
-- Topic: Revising the Select Query I
-- Difficulty: Easy

-- Problem:
-- Retrieve all columns for all American cities in the CITY table
-- with populations larger than 100000.

-- Solution:

SELECT *
FROM CITY
WHERE COUNTRYCODE = 'USA'
AND POPULATION > 100000;