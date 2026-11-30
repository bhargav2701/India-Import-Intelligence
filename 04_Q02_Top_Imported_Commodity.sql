USE india_import_analysis;

/*
PROJECT:
India Import Intelligence: Import Dependency, Country Concentration
and Commodity Trends (FY 2017-18 to FY 2024-25)

BUSINESS QUESTION 02:
Which commodity had the highest import value in each financial year?

OBJECTIVE:
Identify the commodity with the highest import value for every
financial year from FY 2017-18 to FY 2024-25.

TABLES USED:
1. fact_commodity_imports
   - Contains commodity-wise import values for each financial year.

2. dim_commodity
   - Contains HS codes and their corresponding commodity names.

COLUMNS USED:
- hs_code
- commodity_name
- financial_year
- import_value_usd_million

SQL CONCEPTS USED:
- SUM() – Calculate total import value.
- GROUP BY – Aggregate imports by commodity and financial year.
- CTE (WITH clause) – Create temporary named result sets.
- RANK() – Rank commodities based on import value.
- PARTITION BY – Restart ranking for each financial year.
- ORDER BY DESC – Rank the highest import value first.
- JOIN – Combine commodity names with import data.
- WHERE – Filter commodities ranked number 1.

EXPECTED OUTPUT:
The highest-imported commodity in each financial year,
along with its HS code, commodity name and total import value.

*/

select * from fact_commodity_imports;

-- SQL Query
with commodity_yearly_imports as (
	select 
		hs_code, 
		financial_year, 
		sum(import_value_usd_million) as total_import
	from  fact_commodity_imports
	group by 
		hs_code, 
		financial_year
),
commodity_ranking AS (
    SELECT
        hs_code,
        financial_year,
        total_import,
        RANK() OVER (
            PARTITION BY financial_year
            ORDER BY total_import DESC
        ) AS commodity_rank
    FROM commodity_yearly_imports
)   
SELECT
    commodity_ranking.hs_code,
    dc.commodity_name,
    commodity_ranking.financial_year,
    commodity_ranking.total_import
FROM commodity_ranking
JOIN dim_commodity dc
    ON commodity_ranking.hs_code = dc.hs_code
WHERE commodity_ranking.commodity_rank = 1
ORDER BY commodity_ranking.financial_year;
