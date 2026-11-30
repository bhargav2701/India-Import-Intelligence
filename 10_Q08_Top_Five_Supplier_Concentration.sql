USE india_import_analysis;

-- How has India's dependence on its top importing countries changed over time?

select * from fact_country_imports;
select * from dim_country;

-- SQL Query
-- BUSINESS QUESTION 8:
-- How has India's dependence on its top importing countries changed over time?

-- Required tables:
-- fact_country_imports
-- dim_country

-- Required columns:
-- country_id
-- country_name
-- financial_year
-- import_value_usd_million

-- SQL concepts:
-- CTE, SUM(), GROUP BY, RANK() OVER(),
-- PARTITION BY, ORDER BY, WHERE, INNER JOIN,
-- CROSS JOIN, ROUND(), arithmetic calculations

-- OUTPUT 1: Display top five countries with their names

WITH country_yearly_imports AS (
    SELECT
        country_id,
        financial_year,
        SUM(import_value_usd_million) AS total_import
    FROM fact_country_imports
    GROUP BY country_id, financial_year
),

country_ranking AS (
    SELECT
        country_id,
        financial_year,
        total_import,
        RANK() OVER (
            PARTITION BY financial_year
            ORDER BY total_import DESC
        ) AS import_rank
    FROM country_yearly_imports
),

top_five_imports AS (
    SELECT
        financial_year,
        SUM(total_import) AS top_five_import
    FROM country_ranking
    WHERE import_rank <= 5
    GROUP BY financial_year
),

india_yearly_imports AS (
    SELECT
        financial_year,
        SUM(import_value_usd_million) AS india_total_import
    FROM fact_country_imports
    GROUP BY financial_year
)

SELECT
    t.financial_year,
    t.top_five_import,
    i.india_total_import,
    ROUND(
        (t.top_five_import / i.india_total_import) * 100,
        2
    ) AS top_five_contribution_percent
FROM top_five_imports t
INNER JOIN india_yearly_imports i
    ON t.financial_year = i.financial_year
ORDER BY t.financial_year;
