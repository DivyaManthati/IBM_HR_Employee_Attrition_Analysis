use Projects

select * from Employee_Attrition

update Employee_Attrition
set Attrition = 
case
when Attrition = 'yes' then 'Left' else 'Stayed'
end

alter table Employee_Attrition
alter column [OverTime] varchar(50)

update Employee_Attrition
set OverTime = 
case
when OverTime = 1 then 'Yes' else 'No'
end

-- Total Employees
select count(*) as Total_Employees from Employee_Attrition 

-- Total Employees Left vs Stayed

select Attrition, count(*) as Total
from Employee_Attrition
group by Attrition

-- Attrition Rate Calculation
select round(count(case when Attrition = 'Left' then 1 end) * 100.0 / count(*),2) 
as Attrition_Rate
from Employee_Attrition

-- Department wise Attrition

select Department, count(*) as total_employees
from Employee_Attrition
where Attrition = 'Left'
group by Department

-- Job role with Heightest Attrition

select JobRole, count(*) as Total
from Employee_Attrition
where Attrition = 'Left'
group by JobRole
order by Total desc

-- OverTime impact on Attrition

with attrition as(
select OverTime, Attrition,count(*) as Total_Employees
from Employee_Attrition
group by OverTime, Attrition
)
select * from attrition
order by 
case when OverTime = 'Yes' then 1
     when OverTime = 'No' then 2
end 

-- Salary Impact

select Attrition,Avg(MonthlyIncome) as avg_salary
from Employee_Attrition
group by Attrition;

-- Job Satisfaction impact on Attrition using CTE

WITH satisfaction AS
(
    SELECT 
        JobSatisfaction,
        Attrition,
        COUNT(*) AS Total_Employees
    FROM Employee_Attrition
    GROUP BY JobSatisfaction, Attrition
)

SELECT *
FROM satisfaction
ORDER BY
CASE
    WHEN JobSatisfaction = 'Low' THEN 1
    WHEN JobSatisfaction = 'Medium' THEN 2
    WHEN JobSatisfaction = 'High' THEN 3
    WHEN JobSatisfaction = 'Very High' THEN 4
END,
CASE

    WHEN Attrition = 'Left' then 1
    WHEN Attrition  = 'Stayed' then 2
END;

-- Work Life Balance analysis

select WorkLifeBalance, Attrition, count(*) as total_emp
from Employee_Attrition
group by WorkLifeBalance, Attrition
order by 
    CHARINDEX(WorkLifeBalance,'Good Best Better Bad'),
    Charindex(Attrition, 'Left Stayed');

-- Department wise Attrition Percentage using CTE

with dept_attrition as
(
select Department, 
        count(*) as Total, 
        sum(case when Attrition ='Left' then 1 else 0 end) as Left_count
from Employee_Attrition
group by Department
)
select *, ROUND(Left_count*100.0/ Total,2) as Attrition_perc
from dept_attrition;

-- Hightest PAid Employees

SELECT * FROM
(
SELECT JobRole, MonthlyIncome, RANK() OVER(ORDER BY MonthlyIncome DESC) AS Salary_Rank
FROM Employee_Attrition
) x
WHERE Salary_Rank <= 10;

-- Salary Category

select
case
when MonthlyIncome < 5000 then 'Low Salary'
when MonthlyIncome between 5000 and 10000 then 'Medium Salary'
else 'High Salary'
end as Salary_CAtegory,
count(*) as Total_Emp
from Employee_Attrition
group by
case
when MonthlyIncome < 5000 then 'Low Salary'
when MonthlyIncome between 5000 and 10000 then 'Medium Salary'
else 'High Salary'
end

-- Attrition by Age Group
select
case
when Age < 30 then 'Below 30'
when Age between 30 and 45 then '30 - 45'
else 'Above 45'
end as Age_Group,
Attrition,
count(*) as Total
from Employee_Attrition
group by 
case
when Age < 30 then 'Below 30'
when Age between 30 and 45 then '30 - 45'
else 'Above 45'
end, Attrition

-- Gender Attrition Analysis

select Gender, Attrition, count(*) as total_emp
from Employee_Attrition
Group by Gender, Attrition
order by CHARINDEX(Gender,'Male Female'),
         CHARINDEX(Attrition,'Left Stayed')



