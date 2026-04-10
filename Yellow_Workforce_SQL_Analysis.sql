-- 1. Retrieve a combined dataset of employees by joining the three tables.
select * 
from table1 t1
join table2 t2 on t2.emp_no = t1.emp_no
join table3 t3 on t3.emp_no = t2.emp_no;

-- 2. Identify the top 5 highest-paid employees.
select t1.department, t2.monthly_income, t2.emp_no 
from table1 t1
join table2 t2 on t2.emp_no = t1.emp_no
order by t2.monthly_income desc
limit 5;

-- 3. Find the average monthly income per department.
select t1.department, avg(t2.monthly_income) as avg_monthly_income
from table1 t1
join table2 t2 on t2.emp_no = t1.emp_no
group by department;

-- 4. Determine the correlation between job satisfaction and attrition.
select corr(t2.job_satisfaction, (case when t1.attrition = 'Yes' then 1 else 0 end)) 
from table1 t1
join table2 t2 on t2.emp_no = t1.emp_no;

-- 5. List employees who have worked at multiple companies.
select emp_no, num_companies_worked 
from table3
where num_companies_worked > 1;

-- 6. Find the department with the highest attrition rate.
select department, sum(case when attrition = 'Yes' then 1 else 0 end) * 100 / count(*) as attrition_rate
from table1
group by department;

-- 7. Analyze the impact of training on employee performance.
select t2.training_times_last_year, avg(t3.performance_rating) 
from table2 t2
join table3 t3 on t3.emp_no = t2.emp_no
group by t2.training_times_last_year
order by t2.training_times_last_year;

-- 8. Identify employees who received a salary hike but still left the company.
select t1.attrition, t3.percent_salary_hike 
from table1 t1
join table3 t3 on t3.emp_no = t1.emp_no
where t1.attrition = 'Yes' and t3.percent_salary_hike > 15;

-- 9. Determine the average work-life balance score of employees by job role.
select t1.job_role, avg(t3.work_life_balance) as avg_work_life_balance
from table1 t1
join table3 t3 on t3.emp_no = t1.emp_no
group by t1.job_role;

-- 10.Calculate the percentage of employees who work overtime in each department.
select department, sum(case when over_time = 'Yes' then 1 else 0 end) * 100 / count(*) as percentage_over_time
from table1
group by department;

-- 11. Categorize employees based on their attrition risk.
SELECT t1.emp_no, t1.department, t3.years_at_company, t2.monthly_income,
       CASE WHEN t3.years_at_company < 1 AND t2.monthly_income < 1000 THEN 'High Risk'
	        WHEN t3.years_at_company BETWEEN 1 AND 3 AND t2.monthly_income BETWEEN 1000 AND 3000 THEN 'Medium Risk'
			ELSE 'Low Risk' END AS Attrition_Risk
FROM table1 t1
JOIN table2 t2 ON t2.emp_no = t1.emp_no
JOIN table3 t3 ON t3.emp_no = t2.emp_no;

-- 12. Replace missing last promotion years with default value.
SELECT years_since_last_promotion FROM table3
WHERE years_since_last_promotion IS NULL;

SELECT COALESCE(years_since_last_promotion, 0) FROM table3;

-- 13. Find the most common year when employees leave.
SELECT COUNT(*), DATE_PART('year', t3.date) AS "year" 
FROM table1 t1
JOIN table3 t3 ON t3.emp_no = t1.emp_no
WHERE t1.attrition = 'Yes'
GROUP BY "year";