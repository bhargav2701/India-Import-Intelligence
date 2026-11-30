USE india_import_analysis;

-- Which countries increased or decreased their contribution to India's imports over the eight financial years?

-- Required Tables:
-- fact_country_imports
-- dim_country

-- Required Columns:
-- country_id
-- country_name
-- financial_year
-- import_share_percent

-- SQL Concepts:
-- CTE (Common Table Expression)
-- INNER JOIN
-- WHERE
-- IN
-- CASE WHEN
-- SUM()
-- GROUP BY
-- Arithmetic Operations
-- ROUND()
-- ORDER BY

select * from fact_country_imports;

-- SQL Query
with import_share as(
select 
	f.country_id,
    c.country_name,
    f.financial_year,
    f.import_share_percent
    
from fact_country_imports f
inner join dim_country c
on f.country_id = c.country_id
where f.financial_year in ('2017-18','2024-25')
    
),
country_share_comparison as (
select 
	country_id,
    country_name,
sum(
	case when financial_year = '2017-18'
    then import_share_percent
end
) as previous_share,
sum(
	case when financial_year = '2024-25'
    then import_share_percent
end
) as current_share
from import_share
group by country_id, country_name
)
select 
	country_id,
    country_name,
    previous_share,
    current_share,
    round(current_share-previous_share, 4) as share_change
from country_share_comparison
order by share_change desc;



