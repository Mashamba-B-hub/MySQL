-- WHERE CLAUSE --

-- WHERE clause is used to help filter our recorder or ROW of dataset
-- It's going to extract only those records that fulfil a specified condition.

# So basically if we say "WHERE name is = 'Leslie' - only ROWS were the name = 'Leslie' will return
# So this is only affecting the ROWS, not the COLUMNS

SELECT *
FROM employee_salary
WHERE first_name = 'Leslie';


SELECT *
FROM employee_salary
WHERE salary > 50000
;

SELECT *
FROM employee_demographics
WHERE gender = 'female'
;

-- Not Equals to --- !=
SELECT *
FROM employee_demographics
WHERE gender != 'female'
;


-- Logical operators - AND OR NOT

-- WHERE clause with dates
-- Default date format in MYSQL YEAR-MONTH-DAY (YMD)


# Logical Operation AND, What it returns have to be TRUE for birth_date and gender
SELECT *
FROM employee_demographics
WHERE birth_date > '1985-01-01'
AND gender = 'male'
;

#Logical Operation OR, ONE have to be TRUE birth_date or Gender
SELECT *
FROM employee_demographics
WHERE birth_date > '1985-01-01'
OR gender = 'male'
;

# Logical operation OR NOT, 
-- This say birth_date could be greater than (>) 1985-01-01 or it could not be equal to male
SELECT *
FROM employee_demographics
WHERE birth_date > '1985-01-01'
OR NOT gender = 'male'
;

-- LIKE STATEMENT ---
-- Special Characters within the LIKE Statement -- % (means anything) and _ (means specific value)


-- % means anything
SELECT *
FROM employee_demographics
WHERE first_name LIKE 'Jer%'
;

-- _ mean special character 
SELECT *
FROM employee_demographics
WHERE first_name Like 'A__'
;

SELECT *
FROM employee_demographics
WHERE first_name Like 'A__%'