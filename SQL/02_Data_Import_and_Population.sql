-- Data Import and insertion 

-- Inserting data into dim_year table
INSERT INTO dim_year (financial_year)
SELECT DISTINCT financial_year
FROM commodity_imports;

SELECT COUNT(*) FROM dim_year;

-- Inserting data into dim_commodity
INSERT INTO dim_commodity (hs_code, commodity_name)
SELECT DISTINCT HS_CODE, Commodity
FROM commodity_imports;

SELECT COUNT(*)FROM dim_commodity;

-- Inserting data into fact_commodity_imports
INSERT INTO fact_commodity_imports (hs_code, financial_year,import_value_usd_million, import_share_percent)
SELECT HS_Code,Financial_year,Import_Value_USD_Million,Import_Share_Percent
FROM commodity_imports;

SELECT * FROM fact_commodity_imports;

-- Inserting data into dim_country
INSERT INTO dim_country (country_name)
SELECT DISTINCT Country
FROM country_imports;

SELECT COUNT(*) FROM dim_country;

-- Inserting data into fact_country_imports
INSERT INTO fact_country_imports
(country_id, financial_year, import_value_usd_million, import_share_percent)

SELECT
    c.country_id,
    ci.Financial_Year,
    ci.Import_Value_USD_Million,
    ci.Import_Share_Percent
FROM country_imports AS ci
JOIN dim_country AS c
    ON ci.Country = c.country_name;
    
SELECT COUNT(*) FROM fact_country_imports
WHERE import_share_percent IS NULL;
