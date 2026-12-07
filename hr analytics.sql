create database project_hr;

#verifying imported data
use project_hr ;
show tables;

select*from hr;

#data cleaning and pre-processing

alter table hr
change column ï»¿id emp_id varchar(20) null;

describe hr;

set sql_safe_updates=0;

#changed the birthdate and hiredate in proper  date format

update hr
set birthdate = case
when birthdate like '%/%' then date_format(str_to_date(birthdate,'%m/%d/%Y'),'%Y-%m-%d')
when birthdate like '%-%' then date_format(str_to_date(birthdate,'%m-%d-%Y'),'%Y-%m-%d')
else null
end;

update hr
set hire_date=case
when hire_date like '%/%' then date_format(str_to_date(hire_date, '%m/%d/%Y'),'%Y-%m-%d')
when hire_date like '%-%' then date_format(str_to_date(hire_date, '%m-%d-%Y'),'%Y-%m-%d')
else null
end;

#changing the date datatype from text to date datatype of birthdate and hire_date column

alter table hr
modify column birthdate date,
modify column hire_date date;

#changing the date datatype from text to date datatype of term_date column

update hr
set termdate= date(str_to_date(termdate,'%Y-%m-%d %H:%i:%s UTC'))
where termdate is not null and termdate !='';

update  hr
set termdate = null 
where termdate='';

#create age column 

alter table hr 
add column age int;

update hr 
set age = timestampdiff(year, birthdate, curdate())

#to find the minimum and maximum age 

select min(age), max(age)from hr;

#what is the gender breakdown in the company?

select *from hr

select gender , count(*) as count
from hr 
where termdate is null
group by gender;

#02 what is the race breakdown of the employees in the company
select race , count(*) as count
from hr
where termdate is null
 group by race;
 
 #what is the age distribbution on employees in the company
 
select 
case 
when age >=18 and age <=24 then '18-24'
when age >=25 and age <=34 then '25-34'
when age >=35 and age <=44 then '35-44'
when age >=45 and age <=54 then '45-54'
when age >=54 and age <=64 then '54-64'
else '65+'
end as age_group,
count(*) as count 
from hr
where termdate is null
group by age_group
order by age_group;
 
 #04 how many emoloyees work in HQ and remote 
 
 select location ,count(*) as count
 from hr 
 where termdate is null
 group by location;
 
 #05 what is the avg working years of employees who have been terminated
 
 select round(avg(year(termdate)- year(hire_date)),0) as no_of_year_worked
from hr  
where termdate is not null and termdate <=curdate()

#06. how does the gender distribution varies accros dept and job title

select department,jobtitle, gender  ,count(*) as count
from hr
where termdate is null
group by department, jobtitle, gender
order by department, jobtitle, gender

#06. how does the gender distribution varies accros dept 

select department, gender  ,count(*) as count
from hr
where termdate is null
group by department, gender
order by department, gender

#07 which department has highest termination rate

SELECT department,
		COUNT(*) AS total_count,
        COUNT(CASE
				WHEN termdate IS NOT NULL AND termdate <= curdate() THEN 1 
				END) AS terminated_count,
		ROUND((COUNT(CASE
					WHEN termdate IS NOT NULL AND termdate <= curdate() THEN 1 
                    END)/COUNT(*))*100,2) AS termination_rate
		FROM hr
        GROUP BY department
        ORDER BY termination_rate DESC
        
  #09. distribution of employees across loaction_state  
  
  select location_state, count(*)as count
  from hr 
  where termdate is null
  group by location_state
  
  select location_city, count(*)as count
  from hr 
  where termdate is null
  group by location_city
  
  # 10. How has the companys employee count changed over time based on hire and termination date.

SELECT year,
		hires,
        terminations,
        hires-terminations AS net_change,
        (terminations/hires)*100 AS change_percent
	FROM(
			SELECT YEAR(hire_date) AS year,
            COUNT(*) AS hires,
            SUM(CASE 
					WHEN termdate IS NOT NULL AND termdate <= curdate() THEN 1 
				END) AS terminations
			FROM hr
            GROUP BY YEAR(hire_date)) AS subquery
GROUP BY year
ORDER BY year;

-- 11. What is the tenure distribution for each dept.
SELECT department, round(avg(datediff(termdate,hire_date)/365),0) AS avg_tenure
FROM hr
WHERE termdate IS NOT NULL AND termdate<= curdate()
GROUP BY department