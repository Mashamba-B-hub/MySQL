-- LIMITS AND ALIASING

-- Limits is going to specify how many rows you want in your output

-- LIMITS

SELECT *
FROM employee_demographics
LIMIT 3;

-- Pairing LIMITS with ORDER BY, but this don't change to output

SELECT * 
FROM employee_demographics
ORDER BY age DESC
LIMIT 3;

-- Additional parameter to LIMIT, that we can ccess using a comma that specifies the starting place

SELECT *
FROM employee_demographics
ORDER BY age DESC
LIMIT 3, 1 ;

-- this now says start at position 3 and take 1 rows after that

-- ALIASING

-- Aliasing is just a way to change the column name and it can also be used in JOINS


-- AS the keyword to actually change the column, specifying we are using
SELECT gender, AVG (age) AS avg_age
FROM employee_demographics
GROUP BY gender
HAVING avg_age > 40 ;

-- although we don't actually need it (AS)
SELECT gender, AVG(age) Avg_age
FROM employee_demographics
GROUP BY gender
;