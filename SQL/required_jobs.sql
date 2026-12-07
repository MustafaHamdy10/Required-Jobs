
------------------------------------------------------------------------------------Data Exploration--------------------------------------------------------------------------------------
-- How many rows ?
select
		COUNT(*) as [Rows [Count]
from [Required Jobs].[dbo].[required_jobs]
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- How many ccolumns ?
select
		COUNT(*) as [Columns Count]
from INFORMATION_SCHEMA.COLUMNS
where TABLE_NAME = 'required_jobs'
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- What's the datatype of each column ?
select
			COLUMN_NAME as [Column Name],DATA_TYPE as [Column Datatype],CHARACTER_MAXIMUM_LENGTH as [Character Maximun Length]
from INFORMATION_SCHEMA.COLUMNS
where TABLE_NAME = 'required_jobs'
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- How many duplicated values ?
select
		SUM(duplicated_values - 1) as [Total Duplicated Values]
from (
		select COUNT(*) as duplicated_values
		from [Required Jobs].[dbo].[required_jobs]
		group by job_id,job_title
		having COUNT(*) > 1 
) as duplicated_query
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- How many jobs we have ?
select
			COUNT(distinct job_title) as [Jobs Count]
from [Required Jobs].[dbo].[required_jobs]
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- Is there a duplicated Job ID?
select
		job_id as [Job ID],COUNT(*) as [Rows Count]
from [Required Jobs].[dbo].[required_jobs]
group by job_id
having COUNT(*) > 1
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- Is there any null values in any column ?
select
    COUNT(*) - COUNT(job_id)             as [Job ID Nulls],
    COUNT(*) - COUNT(job_title)          as [Job Title Nulls],
    COUNT(*) - COUNT(experience_level)   as [Experience Level Nulls],
    COUNT(*) - COUNT(employment_type)    as [Employment Type Nulls],
    COUNT(*) - COUNT(required_skills)    as [Required Skills Nulls],
    COUNT(*) - COUNT(education_required) as [Education Required Nulls],
    COUNT(*) - COUNT(years_experience)   as [Years Experience Nulls],
	COUNT(*) - COUNT(posting_date) as [Posting Date Nulls],
	COUNT(*) - COUNT(application_deadline) as [Application Deadline Nulls],
	COUNT(*) - COUNT(company_name) as [Company Name Nulls],
	COUNT(*) - COUNT(company_size) as [Company Size Nulls],
	COUNT(*) - COUNT(company_location) as [Company Location Nulls],
	COUNT(*) - COUNT(industry) as [Industry Nulls],
	COUNT(*) - COUNT(employee_residence) as [Employee Residence Nulls],
	COUNT(*) - COUNT(benefits_score) as [Benefits Score Nulls],
	COUNT(*) - COUNT(salary) as [Salary Nulls]
from [Required Jobs].[dbo].[required_jobs];
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- What's the max & min & average of salary ?
select
			MAX(salary) as [Max Salary],
			MIN(salary) as [Min Salary],
			AVG(salary) as [Average Salary]
from [Required Jobs].[dbo].[required_jobs];
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- What's the max & min of years of experience ?
select
			MAX(years_experience) as [Max Years Of Experience],
			MIN(years_experience) as [Min Years Of Experience]
from [Required Jobs].[dbo].[required_jobs];
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- What's the max & min of Benefits Score ?
select
		MAX(benefits_score) as [Max Benefits Score],
		MIN(benefits_score) as [Min Benefits Score]
from [Required Jobs].[dbo].[required_jobs];
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- Is there an application deadline before the job posting date?
select
			job_title as [Job Title],posting_date as [Posting Date],application_deadline as [Application Deadline],
			DATEDIFF(DAY,posting_date,application_deadline) as [Available Days For Submission]
from [Required Jobs].[dbo].[required_jobs]
where DATEDIFF(DAY,posting_date,application_deadline) < 0 ;

-- or if we need the count
select 
		COUNT(*) as [Invalid Application Deadline Rows]
from [Required Jobs].[dbo].[required_jobs]
where application_deadline < posting_date
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- What is the average number of days available for submission?
select
		AVG(DATEDIFF(DAY,posting_date,application_deadline)) as [Average Available Days For Submission]
from [Required Jobs].[dbo].[required_jobs]
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- How many different values in each column ?
select
		COUNT(distinct job_id)             as [Unique Job ID Count],
     COUNT(distinct job_title)          as [Unique Job Title Count],
     COUNT(distinct experience_level)   as [Unique Experience Level Count],
     COUNT(distinct employment_type)    as [Unique Employment Type Count],
     COUNT(distinct required_skills)    as [Unique Required Skills Count],
     COUNT(distinct education_required) as [Unique Education Required Count],
     COUNT(distinct years_experience)   as [Years Of Experience Count],
	 COUNT(distinct posting_date) as [Unique Date Count],
	 COUNT(distinct application_deadline) as [Unique Application Deadline Count],
	 COUNT(distinct company_name) as [Unique Company Name Count],
	 COUNT(distinct company_size) as [Unique Company Size Count],
	 COUNT(distinct company_location) as [Unique Company Location Count],
	 COUNT(distinct industry) as [Unique Industry Count],
	 COUNT(distinct employee_residence) as [Unique Employee Residence Count],
	 COUNT(distinct benefits_score) as [Unique Benefits Score Count],
	 COUNT(distinct salary) as [Unique Salary Count]
from [Required Jobs].[dbo].[required_jobs]
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
---------------------------------------------------------------------------------Job Market Analysis-------------------------------------------------------------------------------------
-- What are the most in-demand jobs in the job market?
select
		job_title as [Job Title],COUNT(*) as [Job Title Count]
from [Required Jobs].[dbo].[required_jobs]
group by job_title
order by COUNT(*) desc
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- What is the distribution of positions by level of experience?
select
		years_experience as [Years Of Experience],COUNT(*) as [Job Offers Count]
from [Required Jobs].[dbo].[required_jobs]
group by years_experience
order by Count(*) desc;
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- What is the distribution of job positions by level of experience?
select
		employment_type as [Employment Type],COUNT(*) as [Job Offers Count]
from [Required Jobs].[dbo].[required_jobs]
group by employment_type
order by Count(*) desc;
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- Which industries offer the most jobs?
select
			industry as [Industry],COUNT(*) as [Job Offers Count]
from [Required Jobs].[dbo].[required_jobs]
group by industry
order by COUNT(*) desc;
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- Which countries post the most job openings?
select
			company_location as [Company Location],COUNT(*) as [Job Offers Count]
from [Required Jobs].[dbo].[required_jobs]
group by company_location
order by COUNT(*) desc;
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- What is the distribution of job positions by company size?
select
		company_size as [Company Size],COUNT(*) as [Job Offers Count]
from [Required Jobs].[dbo].[required_jobs]
group by company_size
order by Count(*) desc;
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- What are the most in-demand job titles within each industry?
with job_counts as (
    select
        industry,
        job_title,
        count(*) as job_count
    from [Required Jobs].[dbo].[required_jobs]
    group by industry, job_title
),
ranked as (
    select
        industry,
        job_title,
        job_count,
        rank() over (partition by industry order by job_count desc) as rnk
    from job_counts
)
select
    industry     as [industry],
    job_title    as [job title],
    job_count    as [job titles count]
from ranked
where rnk = 1
order by job_count desc;
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- What percentage of total jobs does each type of employment account for?
select
		employment_type as [Employment Type],COUNT(*) as [Employment Type Count],
		CAST(100.0 * COUNT(*) / SUM(COUNT(*)) over () as decimal(10,2)) as [Employment Type %]
from [Required Jobs].[dbo].[required_jobs]
group by employment_type
order by COUNT(*) desc;
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- How has the number of job postings per month changed?
select
		DATENAME(MONTH,posting_date) as [Posting Month],COUNT(*) as [Monthly Job Offers]
from [Required Jobs].[dbo].[required_jobs]
group by DATENAME(MONTH,posting_date),MONTH(posting_date)
order by  MONTH(posting_date) asc;
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- Which months see the most job postings?
select
		DATENAME(MONTH,posting_date) as [Posting Month],COUNT(*) as [Monthly Job Offers]
from [Required Jobs].[dbo].[required_jobs]
group by DATENAME(MONTH,posting_date)
order by  COUNT(*) desc;
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
----------------------------------------------------------------------------------------Salary Analysis------------------------------------------------------------------------------------
-- What is the average salary for each job title?
select
			job_title as [Job Title],AVG(salary) as [Average Salary]
from [Required Jobs].[dbo].[required_jobs]
group by job_title
order by [Average Salary] desc;
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- What are the top 10 jobs in terms of average salary?
with TopAvgSalary as (
	select
				top 10 job_title as [Job Title],AVG(salary) as [Average Salary]
	from [Required Jobs].[dbo].[required_jobs]
	group by job_title
	order by AVG(salary) desc
)
select * from TopAvgSalary
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- What are the 10 jobs with the lowest average salaries?
with BottomAvgSalary as (
	select
				top 10 job_title as [Job Title],AVG(salary) as [Average Salary]
	from [Required Jobs].[dbo].[required_jobs]
	group by job_title
	order by AVG(salary) asc
)
select * from BottomAvgSalary
order by [Average Salary] desc;
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- What is the average salary according to experience level?
select
			experience_level as [Experience Level],AVG(salary) as [Average Salary]
from [Required Jobs].[dbo].[required_jobs]
group by experience_level
order by AVG(salary) desc;
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- What is the relationship between years of experience and salary?
select
			years_experience as [Years Of Experience],AVG(salary) as [Average Salary]
from [Required Jobs].[dbo].[required_jobs]
group by years_experience
order by AVG(salary) desc;
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- Do salaries vary depending on the type of employment?
select
		employment_type as [Employment Type],AVG(salary) as [Total Salary]
from [Required Jobs].[dbo].[required_jobs]
group by employment_type
order by AVG(salary) desc;
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- Do large companies pay higher salaries than small companies? answer is yes
select
		company_size as [Company Size],AVG(salary) as [Average Salary]
from [Required Jobs].[dbo].[required_jobs]
group by company_size
order by [Average Salary] desc;
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- What are the average salaries in each country?
select
		company_location as [Company Location],AVG(salary) as [Average Salary]
from [Required Jobs].[dbo].[required_jobs]
group by company_location
order by [Average Salary] desc;
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- Which industries offer the highest salaries?
select
		industry as [Industry],SUM(salary) as [Total Salary]
from [Required Jobs].[dbo].[required_jobs]
group by industry
order by [Total Salary] desc;
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- What is the difference in average salaries based on educational attainment?
select
		education_required as [Required Education],AVG(salary) as [Average Salary]
from [Required Jobs].[dbo].[required_jobs]
group by education_required
order by [Average Salary] desc;
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- What are the highest and lowest salaries for each job?
select
		job_title as [Job Title],MAX(salary) as [Max Salary],MIN(salary) as [Min Salary]
from [Required Jobs].[dbo].[required_jobs]
group by job_title
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- Which companies offer the highest average salaries?
select
		company_name as [Company Name],AVG(salary) as [Average Salary]
from [Required Jobs].[dbo].[required_jobs]
group by company_name
order by [Average Salary] desc;
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- What percentage of jobs have salaries higher than the overall average?
select
		COUNT(*) as [Jobs Count],
		SUM(case when salary > [Average Salary] then 1 else 0 end ) as  [Jobs Above Overall Average Salary],
		CAST(100.0 * SUM(case when salary > [Average Salary] then 1 else 0 end ) / COUNT(*) as decimal(5,2)) as [Jobs Above Overall Average Salary %]
from (
	select	
		salary,AVG(CAST(salary as decimal(10,2))) over () as [Average Salary]
	from [Required Jobs].[dbo].[required_jobs]
) as t;
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- How are salaries categorized (Low / Medium / High)?
select
		job_id as [Jobb Title],job_title as [Job Title],employment_type as [Employment Type],salary as [Salary],
		case NTILE(3) over (order by salary asc)
		when 1 then 'High Salary'
		when 2 then 'Medium Salary'
		when 3 then 'Low Salary'
		end as [Salary Categories]
from [Required Jobs].[dbo].[required_jobs]
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------Skills Analysis---------------------------------------------------------------------------------------
-- What are the top 10 most in-demand skills in the job market?
with TopRequiredSkills as (
		select
				top 10 required_skills as [Required Skills],COUNT(*) as [Count]
		from [Required Jobs].[dbo].[required_jobs]
		group by required_skills
		order by [Count] desc
)
select * from TopRequiredSkills
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- Which skills are in the lowest demand?
select
		required_skills as [Required Skills],COUNT(*) as [Count]
from [Required Jobs].[dbo].[required_jobs]
group by required_skills
order by [Count]  asc;
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- How many jobs require Python?
select
		COUNT(*) as [Python Jobs]
from [Required Jobs].[dbo].[required_jobs]
where required_skills like '%Python%'
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- How many jobs require SQL?
select
		COUNT(*) as [Python Jobs]
from [Required Jobs].[dbo].[required_jobs]
where required_skills like '%SQL%'
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- What is the average salary for jobs that require Python?
select
			job_title as [Jobs Require Python],AVG(salary) as [Average Salary]
from [Required Jobs].[dbo].[required_jobs]
where required_skills like '%Python%'
group by job_title
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- Do jobs that require machine learning pay higher salaries?
select
		required_skills as [Required Skills],SUM(salary) as [Total Salary]
from [Required Jobs].[dbo].[required_jobs]
where required_skills like '%Learning%'
group by required_skills
order by [Total Salary] desc;
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------Experience & Education Analysis-----------------------------------------------------------------------
-- What is the average number of years of experience required for each job title?
select
		job_title as [Job Title],AVG(years_experience) as [Average Years Of Experience]
from [Required Jobs].[dbo].[required_jobs]
group by job_title
order by [Average Years Of Experience] desc;
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- What jobs require 0 years of experience?
select
		job_title as [Job Title With No Experience]
from [Required Jobs].[dbo].[required_jobs]
where years_experience like 0
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- What jobs require more than 10 years of experience?
select
			job_title as [Job Title With More Than 10 Years Of Experience]
from [Required Jobs].[dbo].[required_jobs]
where years_experience > 10
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- What are the most common educational requirements?
select
		education_required as [Required Education],COUNT(*) as [Count]
from [Required Jobs].[dbo].[required_jobs]
group by education_required
order by COUNT(*) desc;
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- What is the average salary based on educational qualifications?
select
		education_required as [Required Education],AVG(salary) as [Average Salary]
from [Required Jobs].[dbo].[required_jobs]
group by education_required
order by [Average Salary] desc;
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- Do jobs that require a PhD offer higher salaries? answer is no
select
		education_required as [Required Education],SUM(salary) as [Total Salary]
from [Required Jobs].[dbo].[required_jobs]
group by education_required
order by [Total Salary] desc;
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- What is the distribution of educational qualifications by level of experience?
select
		experience_level as [Experience Level],
		SUM(case when education_required = 'Bachelor' then 1 else 0 end) as [Bachelor],
		SUM(case when education_required = 'Master' then 1 else 0 end) as [Master],
		SUM(case when education_required = 'Associate' then 1 else 0 end) as [Associate],
		SUM(case when education_required = 'Bachelor' then 1 else 0 end) as [PhD],
		COUNT(*) as [Total]
from [Required Jobs].[dbo].[required_jobs]
group by experience_level
order by [Total] desc;
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- What is the average number of years of experience by job level?
select
		experience_level as [Experience Level],AVG(years_experience) as [Average Years Of Experience]
from [Required Jobs].[dbo].[required_jobs]
group by experience_level
order by [Average Years Of Experience] desc;
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- Is there a correlation between the number of years of experience required and salary ?
select
		years_experience as [Years Of Experience],AVG(salary) as [Average Salary]
from [Required Jobs].[dbo].[required_jobs]
group by years_experience
order by [Average Salary] desc;
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
----------------------------------------------------------------------------------------------Company Analysis--------------------------------------------------------------------------
-- Which companies post the most job openings?
select
			company_name as [Company Name],COUNT(*) as [Job Offers Count]
from [Required Jobs].[dbo].[required_jobs]
group by company_name
order by [Job Offers Count] desc;
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- What is the average salary at each company?
select
		company_name as [Company Name],AVG(salary) as [Average Salary]
from [Required Jobs].[dbo].[required_jobs]
group by company_name
order by [Average Salary] desc;
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- Which company offers the highest average salary?
select
		top 1 company_name as [Company Name],AVG(salary) as [Average Salary]
from [Required Jobs].[dbo].[required_jobs]
group by company_name
order by [Average Salary] desc;
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- Which companies offer the most jobs?
select
		company_name as [Company Name],COUNT(*) as [Job Offers]
from [Required Jobs].[dbo].[required_jobs]
group by company_name
order by COUNT(*) desc;
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- How are jobs distributed based on company size?
select
		company_size as [Company Size],COUNT(*) as [Job Offers]
from [Required Jobs].[dbo].[required_jobs]
group by company_size
order by COUNT(*) desc;
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- Do large companies require more years of experience?
select
			company_size as [Company Size],years_experience as [Years Of Expierence]
from [Required Jobs].[dbo].[required_jobs]
group by company_size,years_experience
order by years_experience,COUNT(*) desc;
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- What are the required skills most companies look for?
select
		TRIM(value) as [Skill],COUNT(distinct company_name) as [Companies Count]
from [Required Jobs].[dbo].[required_jobs]
cross apply string_split(required_skills,',')
where TRIM(value) <> ' '
group by TRIM(value)
order by [Companies Count] desc;
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- Which companies combine high salaries with good benefits?
select
			company_name as [Company Name],ROUND(AVG(salary),2) as [Average Salary],ROUND(AVG(benefits_score),2) as [Average Benefit Score]
from [Required Jobs].[dbo].[required_jobs]
group by company_name
having AVG(salary) > (select AVG(salary) from [Required Jobs].[dbo].[required_jobs]) 
			and AVG(benefits_score) > (select AVG(benefits_score) from [Required Jobs].[dbo].[required_jobs])
order by AVG(salary) desc;
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
----------------------------------------------------------------------------------Geographical Analysis----------------------------------------------------------------------------------
-- Which countries offer the most jobs?
select
		company_location as [Company Location],COUNT(*) as [Job Offers Count]
from [Required Jobs].[dbo].[required_jobs]
group by company_location
order by [Job Offers Count] desc;
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- Which countries offer the highest average salaries?
select
		company_location as [Company Location],AVG(salary) as [Average Salary]
from [Required Jobs].[dbo].[required_jobs]
group by company_location
order by [Average Salary] desc;
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- What is the difference between the company's country and the employee's country of residence?
select
		company_location as [Company Country],employee_residence as [Employee Country],COUNT(*) as [Job Offers Count]
from [Required Jobs].[dbo].[required_jobs]
where company_location <> employee_residence
group by company_location,employee_residence
order by COUNT(*) desc;
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- What percentage of jobs involve employees working in the same country as the company?
select
		employee_residence as [Employee Country],company_location as [Company Country],COUNT(*) as [Employees Count],
		CAST(100.0 * COUNT(*) / SUM(COUNT(*)) over () as decimal(5,2)) as [%]
from [Required Jobs].[dbo].[required_jobs]
group by employee_residence,company_location
order by COUNT(*) desc;
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- Which countries offer job opportunities to workers from other countries?
select
		company_location as [Company Country],employee_residence as [Employee Country],COUNT(*) as [Job Offers Count]
from [Required Jobs].[dbo].[required_jobs]
where company_location <> employee_residence
group by company_location,employee_residence
order by COUNT(*) desc;
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- Which sectors are the most widespread in each country?
select
		company_location as [Company Country],industry as [Industry],COUNT(industry) as [Industry Count]
from [Required Jobs].[dbo].[required_jobs]
group by company_location,industry
order by [Industry Count] desc;
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- What are the average salaries by the employee's country of residence?
select
		employee_residence as [Employee Country],AVG(salary) as [Average Salary]
from [Required Jobs].[dbo].[required_jobs]
group by employee_residence
order by [Average Salary] desc;
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------Business Insights------------------------------------------------------------------------------------
-- How are jobs ranked based on average salary and the number of available opportunities?
select
		job_title as [Job Title],AVG(salary) as [Average Salary],COUNT(*) as [Job Offers Count]
from [Required Jobs].[dbo].[required_jobs]
group by job_title
order by [Average Salary] desc;
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- What jobs offer high salaries without requiring many years of experience?
select
		job_title as [Job Title],years_experience as [Years Of Experience],AVG(salary) as [Average Salary]
from [Required Jobs].[dbo].[required_jobs]
where years_experience <=5
group by job_title,years_experience
order by [Average Salary] desc;
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- Which skills are associated with the highest average salaries?
select
		TRIM(value) as [Skill],AVG(salary) as [Average Salary]
from [Required Jobs].[dbo].[required_jobs]
cross apply string_split(required_skills,',')
where TRIM(value) <> ' '
group by TRIM(value)
order by [Average Salary] desc;
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------