USE india_import_analysis;

-- Which commodities experienced a decline in import value between FY 2017–18 and FY 2024–25?

-- Required tables:
-- fact_commodity_imports

-- Required columns:
-- hs_code
-- financial_year
-- import_value_usd_million

-- SQL concepts:
-- WHERE, IN, SUM, CASE WHEN, GROUP BY, HAVING, ORDER BY

select * from fact_commodity_imports;

-- SQL Query

select 
	hs_code,
    sum(
		case
			when financial_year = '2017-18'
			then import_value_usd_million
            else 0
		end
	) as previous_import,
    
sum(
	case
		when financial_year = '2024-25'
        then import_value_usd_million
        else 0
	end
) as current_import
from fact_commodity_imports
where financial_year in ('2017-18','2024-25')
group by hs_code

having
	sum(
		case when financial_year = '2024-25'
        then import_value_usd_million
        else 0 
	end
) 
<
sum(
	case when financial_year = '2017-18'
    then import_value_usd_million
    else 0 
end
)
order by hs_code;






