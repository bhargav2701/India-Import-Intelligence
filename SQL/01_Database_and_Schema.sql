-- Databse and schema Design

USE india_import_analysis;
SELECT DATABASE();

-- creating year table 
CREATE TABLE  dim_year (
	financial_year VARCHAR(9) PRIMARY KEY
);

-- creating country table  
CREATE TABLE dim_country (
	country_id INT AUTO_INCREMENT PRIMARY KEY,
    country_name VARCHAR(150) UNIQUE
);

-- creating commodity table  
CREATE TABLE dim_commodity (
	 hs_code CHAR(2) PRIMARY KEY,
     commodity_name VARCHAR(255) NOT NULL
);

--  creating Country import fact table 
CREATE TABLE fact_country_imports (
	country_id INT NOT NULL,
    financial_year VARCHAR(9) NOT NULL,
    import_value_USD_million DECIMAL(18,2) NOT NULL,
    import_share_percent DECIMAL(10,4) NULL,
    
    PRIMARY KEY(country_id, financial_year),
    
    CONSTRAINT fk_country_imports_country
		FOREIGN KEY(country_id)
        REFERENCES dim_country(country_id),
        
	CONSTRAINT fk_country_imports_year
		FOREIGN KEY(financial_year)
        REFERENCES dim_year(financial_year)
);

--  Creating Commodity impact fact table 
CREATE TABLE fact_commodity_imports(
	hs_code CHAR(2) NOT NULL,
    financial_year VARCHAR(9) NOT NULL,
    import_value_usd_million DECIMAL(18,2) NOT NULL,
    import_share_percent DECIMAL(10,4) NULL,
    
    PRIMARY KEY(hs_code, financial_year),
    
    CONSTRAINT fk_commodity_imports_commodity
		FOREIGN KEY(hs_code)
        REFERENCES dim_commodity(hs_code),
        
	CONSTRAINT fk_commodity_imports_year
		FOREIGN KEY(financial_year)
        REFERENCES dim_year(financial_year)
        
);

-- changing column name HS code 
ALTER TABLE commodity_imports 
RENAME COLUMN HS_CODES TO HS_Code;


DESCRIBE dim_year;
DESCRIBE dim_country;
DESCRIBE dim_commodity;
DESCRIBE fact_country_imports;
DESCRIBE fact_commodity_imports;
    
SELECT COUNT(*)
FROM commodity_imports;

SELECT * FROM commodity_imports
LIMIT 5;

DESCRIBE commodity_imports;

SELECT * FROM commodity_imports
LIMIT 10;

SHOW TABLES;


-- Country_imports table by using local infile
CREATE TABLE country_imports(
	Country VARCHAR(150),
    Financial_Year VARCHAR(9),
    Import_Value_USD_Million DOUBLE,
    Import_Share_Percent DOUBLE
);

-- Importing country_imports through local infile 
LOAD DATA LOCAL INFILE 'C:/Users/bhargav/Desktop/country_imports_corrected.csv'
INTO TABLE country_imports
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(Country, Financial_Year, Import_Value_USD_Million, @import_share)
SET Import_Share_Percent = NULLIF(@import_share, '');


SELECT COUNT(*) FROM country_imports
WHERE Import_Share_Percent IS NULL;

SHOW VARIABLES LIKE 'local_infile';
SET GLOBAL local_infile = 0;

DESCRIBE country_imports;

-- Chnanging column name 
ALTER TABLE country_imports
RENAME COLUMN ï»¿Country TO Country;
