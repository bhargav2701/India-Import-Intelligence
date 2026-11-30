USE india_import_analysis;

-- How much did commodity imports increase or decrease year over year?

-- Required table:
-- fact_commodity_imports

-- Required columns:
-- financial_year
-- import_value_usd_million

-- SQL concepts:
-- CTE, SUM(), GROUP BY, LAG(), OVER(),
-- ORDER BY, arithmetic calculations, ROUND()

select * from fact_commodity_imports;

-- SQL Query
with yearly_imports as (
	select
		financial_year,
        sum(import_value_usd_million) as total_imports
	from
		fact_commodity_imports
	group by 
		financial_year
)
	select 
		financial_year,
        total_imports,
        lag(total_imports,1) over (
			order by financial_year
		) as previous_imports,
        
total_imports - LAG(total_imports, 1) OVER (
    ORDER BY financial_year
) AS absolute_change,
ROUND(
        (
            total_imports - LAG(total_imports, 1) OVER (
                ORDER BY financial_year
            )
        )
        /
        LAG(total_imports, 1) OVER (
            ORDER BY financial_year
        ) * 100,
        2
    ) AS percentage_change

FROM yearly_imports
ORDER BY financial_year;
