USE india_import_analysis;

-- 1. How has India's total import value changed between FY 2017–18 and FY 2024–25?

-- Required table:
-- fact_country_imports

-- Required columns:
-- financial_year
-- import_value_usd_million

-- SQL concepts:
-- SUM, WHERE, GROUP BY, CTE, CASE WHEN

select * from fact_commodity_imports;


-- SQL query 
with yearly_imports as (
	select 
		financial_year, 
        sum(import_value_usd_million) Total_import_value 
from fact_country_imports
where financial_year in ("2017-18" , "2024-25")
group by financial_year
),

import_comparison as (
select
	sum(
	case 
		when financial_year= "2017-18"
        then Total_import_value
        else 0
	end
) as previous_import,

SUM(
        case
            when financial_year = '2024-25'
            then Total_import_value
            else 0
        end
    ) as current_import
from yearly_imports
)
select 
	previous_import,
    current_import,
	round(
		((current_import - previous_import) / previous_import) * 100,2
	) as percentage_growth
from import_comparison 

	
