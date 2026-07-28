-- SELECT STATEMENT--

-- The SELECT statemnt is used to help filter or select our actual columns

-- * means select everything (colums, rows)
-- ; (Semicolon) tells MySQL that this is the END of this query

#Select everything by saying
SELECT * 
FROM parks_and_recreation.employee_demographics;

#Selecting a specific column
SELECT first_name
FROM employee_demographics ;

-- In a case that you have multiple database, SELECT, FROM you need to specify which database(db)
-- The * SELECT everything but we can SELECT multiple columns, and the columns are seperated with a comma

SELECT frist_name, last_name, birth_date
FROM employee_demographics
#Now the order doesn't normally matter when selecting your columns.

#You'll also often see SQL queries formatted like this.
SELECT first_name,
last_name,
birth_date
age,
age + 10
FROM parks_and_recreation.employee_demographics;

#The query still runs the same, but it is easier to read and pick out the columns

-- PEMDAS --
#Math in SQL does follow PEMDAS which, stands for Parentheses, Exponents, Multiplication, 
# Division, Addition, Subtraction - it's the order of operations for math

-- SELECT DISTINCT STATEMENT --

-- DISTINCT is really useful and is used a lot in MySQL
-- DISTINCT only select the unique values within a colunm

SELECT DISTINCT gender
FROM employee_demographics ;
#This returns only 2 values in the output FEMALE, AND MALE

SELECT DISTINCT first_name, gender
FROM parks_and_recreation.employee_demographics;