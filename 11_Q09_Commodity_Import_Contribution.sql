USE india_import_analysis;

-- What percentage of India's total imports does each commodity category contribute?
-- Required tables:
-- fact_commodity_imports
-- dim_commodity

-- Required columns:
-- hs_code
-- commodity_name
-- import_value_usd_million

-- SQL concepts:
-- CTE, SUM(), GROUP BY, CROSS JOIN,
-- INNER JOIN, ROUND(), ORDER BY,
-- table aliases, arithmetic calculations

select * from fact_commodity_imports;


-- SQL Query
with commodity_totals as (
	select 
		hs_code,
        sum(import_value_usd_million) as commodity_imports
	from
		fact_commodity_imports
	group by 
		hs_code
),

india_totals as (
	select
        sum(import_value_usd_million) as india_imports_total 
	from
		fact_commodity_imports
)

select 
	ct.hs_code,
    dc.commodity_name,
	ct.commodity_imports,
    it.india_imports_total,
round(
	(ct.commodity_imports/it.india_imports_total) * 100,
    2 
) as contribution_percentage
from commodity_totals ct
cross join india_totals it 
inner join dim_commodity dc
on ct.hs_code = dc.hs_code
order by contribution_percentage desc;

    




