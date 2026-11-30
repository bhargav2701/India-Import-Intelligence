USE india_import_analysis;

-- Which commodities experienced the highest absolute and percentage
-- growth between FY 2017-18 and FY 2024-25?


-- Required tables:
-- fact_commodity_imports

-- Required columns:
-- hs_code
-- financial_year
-- import_value_usd_million

-- SQL concepts:
-- CTE, SUM, GROUP BY, CASE WHEN, ROUND, ORDER BY, LIMIT

select * from commodity_imports;
 
-- SQL Query
with commodity_yearly_import as (
select
	hs_code,
    Financial_year,
    sum(Import_Value_USD_Million) as total_imports
from fact_commodity_imports
group by hs_code, financial_year
)
select
	hs_code,
sum(
	case
		when financial_year = "2017-18"
		then total_imports
		else 0
	end
) as previous_import,

sum(
case 
	when financial_year = "2024-25"
    then total_imports
    else 0
	end
) as current_import,


round(
	sum(
		case
			when financial_year = '2024-25'
            then total_imports
            else 0 
		end
	)
    -
	sum(
		case
			when financial_year = '2017-18'
            then total_imports
            else 0 
		end
	),
    2
    ) as absolute_growth
,
ROUND(
    (
        SUM(
            CASE
                WHEN financial_year = '2024-25'
                THEN total_imports
                ELSE 0
            END
        )
        -
        SUM(
            CASE
                WHEN financial_year = '2017-18'
                THEN total_imports
                ELSE 0
            END
        )
    )
    /
    SUM(
        CASE
            WHEN financial_year = '2017-18'
            THEN total_imports
            ELSE 0
        END
    ) * 100,
    2
) AS percentage_growth
from commodity_yearly_import
group by hs_code
ORDER BY absolute_growth DESC

LIMIT 5;
