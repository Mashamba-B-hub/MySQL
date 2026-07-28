-- GROUP BY and ORDER BY

-- GROUP BY clause group together rows that have the same values in the specified column/s
-- GROUP BY is going to allow us to group rows that have the same data and run aggregate functions on them

-- This RETURNS and ERROR CODE, SELCT list is not in GROUP BY clause and contain non_aggregated columns (AVG, MAX, MIN...)
-- IF you are not using aggregated colunms, SELECCT and GROUP BY has to MATCH
SELECT first_name
FROM employee_demographics
GROUP BY gender ;

-- when you use group by you have to have the same columns you're grouping on in the group by statement
SELECT gender
FROM employee_demographics
GROUP BY gender
;

--  now the most useful reason we use group by is so we can perform out aggregate functions on them
SELECT gender, AVG(age), MAX(age), MIN(age), COUNT(age)
FROM employee_demographics
GROUP BY gender
;

-- ORDER BY --

-- ORDER BY is acutally sorting the result set in ASCENDING OR DESCENDING Order 
-- The ORDER BY keyword sorts the records in ascending order (ASC) by default. To sort the records in descending order, use the DESC keyword.
 
SELECT *
FROM employee_demographics
ORDER BY first_name ASC;

SELECT *
FROM employee_demographics
ORDER BY first_name DESC;


SELECT *
FROM employee_demographics
ORDER BY gender, Age DESC;


-- Now we can also do multiple columns like this

SELECT *
FROM employee_demographics
ORDER BY gender, age;

SELECT *
FROM employee_demographics
ORDER BY gender DESC, age DESC;


-- now we don't actually have to spell out the column names. We can actually just use their column position

SELECT *
FROM employee_demographics
ORDER BY 5 DESC, 4 DESC;
-- This is not ideal when using large dataset because you can add or remove columns, there the postion of some columns changes