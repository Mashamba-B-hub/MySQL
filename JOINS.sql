-- JOINS ---

-- JOINS allow you to combine two tables or more together if they have a common column 
-- The name of the cloumn doesn't have to be exact the same but at least the data within are similar that you can use.     
 
 -- Table 1
SELECT *
FROM employee_demographics;

-- Table 2
SELECT *
FROM employee_salary;

-- INNER JOINS-- 
-- Is probably one of the most common JOINS and one of the most simple joins 

# INNER JOINS is going to return rows that are the same values in both columns from both tables 

SELECT *
FROM employee_demographics
INNER JOIN employee_salary
	ON employee_id = employee_id;
-- This RETURNS an ERROR CODE column 'employee_id' in on clause is ambiguous
-- What does it mean ambiguous -   it doesn't know what table this 'employee ID' is form (employee demographics or employee salary)

-- since we have the same columns we need to specify which table they're coming from
SELECT *
SELECT *
FROM employee_demographics
INNER JOIN employee_salary
	ON employee_demographics.employee_id = employee_salary.employee_id;
    
-- Using ALIASING with JOINS --
  SELECT *
FROM employee_demographics AS dem
INNER JOIN employee_salary AS sal
	ON dem.employee_id = sal.employee_id;
    
SELECT dem.employee_id, age, occupation
FROM employee_demographics AS dem
INNER JOIN employee_salary AS sal
	ON dem.employee_id = sal.employee_id;
-- If there are columns that are similar  in both tables we have to denote that by using this ALIAS (dem.employee_id)
     
-- OUTER JOINS --

-- For OUTER JOINS we have LEFT JOIN (left outer Join) AND RIGHT JOIN (right outer join)
# LEFT JOIN is going to take everything from the left table even if there's no match in the join
	 # and then it will only return the matches from the right table
# The exact opposite is true for a RIGHT join

 SELECT *
FROM employee_demographics AS dem
LEFT JOIN employee_salary AS sal
	ON dem.employee_id = sal.employee_id;
--  The left JOIN basically looks like an inner join
-- the left table (employee_demographics) and the employee_salary where we are JOINING is the right table 
-- The left table didn't have ron swanson, everthing in the right table had a match to the left table  

SELECT *
FROM employee_demographics AS dem
RIGHT JOIN employee_salary AS sal
	ON dem.employee_id = sal.employee_id;
-- is going to take everthing from the employee_salary table but if there is not a match in the employee demographics it will RETURN NULLS

-- SELF JOIN --

-- SELF JOIN is a join where yo tie the table to itself

SELECT *
FROM employee_salary AS emp1
JOIN employee_salary AS emp2
	ON emp1.employee_id + 1 = emp2.employee_id;
    
-- simplifying the above code by selecting columns
SELECT emp1.employee_id AS emp_santa, 
emp1.first_name AS first_name_santa,
emp1.last_name AS last_name_santa,
emp2.employee_id AS emp, 
emp2.first_name AS first_name_emp,
emp2.last_name AS last_name_emp
FROM employee_salary AS emp1
JOIN employee_salary AS emp2
	ON emp1.employee_id + 1 = emp2.employee_id;

-- So leslie is Ron's secret santa

-- JOINING MULTIPLE TABLE --

-- REFERENCE TABLE - is there to reference that we have these Department names
-- REFERENCE TABLE do not have duplicates
SELECT * 
FROM parks_and_recreation.parks_departments;


SELECT *
FROM employee_demographics AS dem
INNER JOIN employee_salary AS sal
	ON dem.employee_id = sal.employee_id
JOIN parks_departments AS dept
	ON dept.department_id = sal.dept_id;

-- now notice when we did that, since it's an inner join it got rid of andy because he wasn't a part of any department

-- if we do a left join we would still include him because we are taking everything from the left table which is the salary table in this instance
SELECT *
FROM employee_demographics dem
INNER JOIN employee_salary sal
	ON dem.employee_id = sal.employee_id
LEFT JOIN parks_departments dept
	ON dept.department_id = sal.dept_id;







