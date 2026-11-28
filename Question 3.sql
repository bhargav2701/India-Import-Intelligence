USE india_import_analysis;

-- Which country contributes the largest share of India's imports?

-- Required tables:
-- fact_country_imports
-- dim_country

-- Required columns:
-- country_id
-- country_name
-- import_value_usd_million

-- SQL concepts:
-- CTE, JOIN, SUM, GROUP BY, CROSS JOIN, ROUND, ORDER BY, LIMIT

select * from fact_country_imports;
select * from dim_country;

-- SQL query 
with country_totals as (
select 
	c.country_name,
    sum(f.import_value_usd_million) as total_import
from fact_country_imports f
join dim_country c
	on f.country_id = c.country_id
group by country_name
order by total_import desc
limit 1
)
, india_totals as (
select 
	sum(import_value_usd_million) as total_imports
from fact_country_imports
)

select 
	ct.country_name,
    ct.total_import,
    it.total_imports,
round(
	(ct.total_import / it.total_imports)* 100,2
	) as import_percentage
from country_totals ct
cross join india_totals it
order by import_percentage desc;

    
