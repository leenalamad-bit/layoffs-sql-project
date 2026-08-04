select *
from layoffs;

create table layoffs_staging like layoffs;

insert layoffs_staging 
select * from layoffslayoffs_staging;


select *
from layoffs_staging;

select *,
row_number()  over (partition by company, location, industry, total_laid_off, percentage_laid_off,
 'date', stage, country, funds_raised_millions) as row_num
from layoffs_staging;

with duplicates as (
select *,
row_number()  over (partition by company, location, industry, total_laid_off, percentage_laid_off,
 'date', stage, country, funds_raised_millions) as row_num
from layoffs_staging)
select * 
from duplicates
where row_num > 1;

select * 
from layoffs_staging
where company = 'casper';

CREATE TABLE `layoffs_staging2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `row_num` int
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

select *
from layoffs_staging2;

insert into layoffs_staging2
select  *,
row_number()  over (partition by company, location, industry, total_laid_off, percentage_laid_off,
 'date', stage, country, funds_raised_millions) as row_num
from layoffs_staging;
 
 set sql_safe_updates = 0;
Delete
from layoffs_staging2
where row_num >1;

select *
from layoffs_staging2;

select company, trim(company)
from layoffs_staging2;

update layoffs_staging2
set company = trim(company); 

select  industry 
from layoffs_staging2
where industry like ('crypto%');

update layoffs_staging2
set industry = 'crypto'
where industry like 'crypto%';

update layoffs_staging2
set country = 'United States'
where country = 'United States%';

select  `date`, 
str_to_date(`date`,'%m/%d/%Y')
from layoffs_staging2;

update layoffs_staging2
set `date`= str_to_date(`date`,'%m/%d/%Y');

alter table layoffs_staging2
modify column `date` date ;


select *
from layoffs_staging2
where industry is null
or industry = '';

select *
from layoffs_staging2
where company= 'airbnb';

update layoffs_staging2
set industry= null
where industry ='';

select t1.company, t1.location, t1.industry, t2.company, t2.location, t2.industry
from layoffs_staging2 t1
join layoffs_staging2 t2
	on t1.company = t2.company
    where (t1.industry is null or t1.industry ='') and t2.industry is not null;
    
    
    update layoffs_staging2 t1
    join layoffs_staging2 t2
		on t1.company = t2.company
        set t1.industry= t2.industry
        where t1.industry is null and t2.industry is not null;
        
        
        
        select t1.company, t1.location, t1.industry, t2.company, t2.location, t2.industry
from layoffs_staging2 t1
join layoffs_staging2 t2
	on t1.company = t2.company;
    
select *
from layoffs_staging2
where company like 'bally%';


select *
from layoffs_staging2
where total_laid_off is null and percentage_laid_off is null;

alter table layoffs_staging2
drop column row_num;

select max(total_laid_off), max(percentage_laid_off)
from layoffs_staging2;

select *
from layoffs_staging2
where percentage_laid_off = 1
order by total_laid_off desc;

select company, sum(total_laid_off)
from layoffs_staging2
group by company
order by 2 desc;

select max(`date`), min(`date`)
from layoffs_staging2;

select industry, sum(total_laid_off)
from layoffs_staging2
group by industry;

select country, sum(total_laid_off)
from layoffs_staging2
group by country
order by 2 desc;

select year(`date`), sum(total_laid_off)
from layoffs_staging2
group by year(`date`)
order by 1 desc;

select substring(`date`,1,7) as `month`, sum(total_laid_off)
from layoffs_staging2
where substring(`date`,1,7) is not null
group by `month`
order by 1 asc;

with Rolling_total as (select substring(`date`,1,7) as `month`, sum(total_laid_off) as total_off
from layoffs_staging2
where substring(`date`,1,7) is not null
group by `month`
order by 1 asc)

select `month`, total_off,
sum(total_off) over(order by `month`) as Rolling_Total
from Rolling_total;

select company ,year(`date`) as `year`, sum(total_laid_off)
from layoffs_staging2
where total_laid_off is not null
group by company, year(`date`) 
order by 3 desc; 

with Rolling_laid_off as
(select company ,year(`date`) as `year`, sum(total_laid_off) as Total_off
from layoffs_staging2
where total_laid_off is not null
group by company, year(`date`) 
order by 3 desc)

select *, sum(total_off) over(order by total_off) as Rolling_laid_off
from Rolling_laid_off;

with company_year as (select company ,year(`date`) as `year`, sum(total_laid_off) as Total_off
from layoffs_staging2
where total_laid_off is not null
group by company, year(`date`) 
order by 3 desc),
comapny_Year_Rank as (
select *,
 dense_rank() over(partition by `year` order by Total_off desc) as Ranking
from company_year)
select *
from comapny_Year_Rank
where Ranking<= 2
order by Ranking asc










