create database milestone;
use milestone;
SELECT * FROM final_sql_import;
select count(ID) FROM final_sql_import;

-- 1] Average salary by Industry and Gender --
select Industry,Gender, 
round(Avg(SALARY_USD),2) as Average_Salary
from final_sql_import
group by Industry,Gender
order by Industry,Gender;

 -- 2] Total Salary Compensation by Job Title --
 select Job_Title ,
	sum(SALARY_USD+Additional_monetary_compensation)
    as Total_salary
    from final_sql_import
    group by Job_Title
    order by Total_salary Desc;

-- 3] Salary Distribution by Education Level --
 select Highest_Level_of_Education_Completed ,
 round(avg(SALARY_USD),2) as Average_Salary ,
 max(annual_salary) as Maximum_salary ,
 min(annual_salary) as Minimum_salary
 from final_sql_import
 group by Highest_Level_of_Education_Completed
 Order by Average_Salary desc;
 
-- 4] Number of Employees by Industry and Years of Experience --
select Industry , Years_of_Professional_Experience_Overall , 
count(*) as Employee_Count
from final_sql_import
group by Industry, Years_of_Professional_Experience_Overall
Order by Industry, Years_of_Professional_Experience_Overall,
employee_count desc;

-- 5. Median Salary by Age Range and Gender
select Age_Range,Gender,(max(SALARY_USD)+min(SALARY_USD))/2 as salary
from final_sql_import
where
    Age_Range is not null
	and Gender is not null
    and Annual_Salary is not null
group by Age_Range,Gender
order by salary desc;

-- 6. Job Titles with the Highest Salary in Each Country 
SELECT Country, Job_title, MAX(SALARY_USD) AS max_salary
FROM final_sql_import
GROUP BY Country, Job_title;

-- 7. Average Salary by City and Industry
SELECT City, Industry, AVG(SALARY_USD) AS avg_salary
FROM final_sql_import
GROUP BY City, Industry;

-- 8. Percentage of Employees with Additional Monetary Compensation by Gender
select Gender,
    ((COUNT(CASE WHEN Additional_Monetary_Compensation IS NOT NULL 
    
                     AND Additional_Monetary_Compensation != 0 
                     THEN 1 END) * 100.0) / COUNT(*)) AS Percentage_With_Compensation
from 
    final_sql_import
group by Gender;

 -- 9. Total Compensation by Job Title and Years of Experience
 select Years_of_Professional_Experience_Overall,Job_Title,sum(Annual_Salary+Additional_Monetary_Compensation) as total_compan
from final_sql_import
where
   Years_of_Professional_Experience_Overall is not null
   and Job_Title is not null
   and SALARY_USD is not null
   and Additional_Monetary_Compensation is not null
group by Years_of_Professional_Experience_Overall,Job_Title
order by total_compan desc;

 -- 10.  Average Salary by Industry, Gender, and Education Level
 SELECT Industry, Gender, Highest_Level_of_Education_Completed, AVG(SALARY_USD) AS avg_salary
FROM final_sql_import
GROUP BY Industry, Gender, Highest_Level_of_Education_Completed;








