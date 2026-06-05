-- Databricks notebook source
USE cooporatex.data2;


-- COMMAND ----------

-- Retrieve all columns from the employees table
select *
from employees_table

-- COMMAND ----------

-- find all unique departments
select distinct `department`
from employees_table

-- COMMAND ----------

-- retrieve firdt and last names ordered by salary descending
select `first_name`,
       `last_name`
from employees_table
order by `salary`DESC

-- COMMAND ----------

-- RETRIEVE THE TOP 3 HIGHEST PAID EMPLOYEES
select `id`,
        `first_name`,
        `last_name`,
        `salary`
from employees_table
order by `salary` DESC
LIMIT 3;


-- COMMAND ----------

-- Find employees in IT department
select `id`,
       `first_name`,
       `last_name`,
       `department`
from employees_table
where `department`= 'IT'

-- COMMAND ----------

-- FIND EMPLOYEES IN IT WITH SALARY >60000
select `first_name`,
       `last_name`,
       `department`,
       `salary`
from cooporatex.data2.employees_table
where `department`= 'IT' and `salary`>60000;
