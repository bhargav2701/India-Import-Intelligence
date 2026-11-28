USE india_import_analysis;

-- What percentage of India's total imports comes from its top five importing countries?

-- Required tables:
-- fact_country_imports
-- dim_country

-- Required columns:
-- country_id
-- country_name
-- import_value_usd_million

-- SQL concepts:
-- CTE, INNER JOIN, SUM, GROUP BY, ORDER BY, LIMIT, CROSS JOIN, ROUND

select * from fact_country_imports;

-- Calculate total imports for each country.
select country_id, sum(Import_Value_USD_Million) as total_imports 
from fact_country_imports
group by country_id
order by total_imports desc
limit 5;

with country_totals as(
SELECT
    f.country_id,
    c.country_name,
    sum(f.import_value_usd_million) as total_imports
FROM fact_country_imports f
INNER JOIN dim_country c
    ON f.country_id = c.country_id
    GROUP BY f.country_id, c.country_name
ORDER BY total_imports DESC
LIMIT 5
),
top_five_country as (
select 
	sum(total_imports) as top_five_total
from country_totals
),
india_total as (
select 
	sum(import_value_usd_million) as india_total_import
from fact_country_imports
)
select 
	top_five_total,
    india_total_import,
round(
	(top_five_total/india_total_import) * 100.0 ,
    2
    ) as top_5_country
from top_five_country
CROSS JOIN india_total;
