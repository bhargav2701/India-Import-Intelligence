## Data Source

The import data used in this project was downloaded from the official TradeStat portal maintained by the Department of Commerce, Ministry of Commerce and Industry, Government of India.

**Source:** [TradeStat – Export Import Data Bank](https://tradestat.commerce.gov.in/eidb/default.asp)

The project uses:
- Country-wise import data
- Commodity-wise import data

**Coverage:** FY 2017–18 to FY 2024–25.

The downloaded datasets were prepared for analysis and imported into MySQL.



# India Import Intelligence

## Import Dependency, Country Concentration and Commodity Trends (FY 2017–18 to FY 2024–25)

## 1. Project Overview

This project analyses India's import patterns over eight financial years, from FY 2017–18 to FY 2024–25, using MySQL.

The analysis focuses on changes in total import values, major commodity categories, leading supplying countries, and the concentration of imports among India's largest suppliers.

The project uses two datasets:
- Country-wise imports
- Commodity-wise imports

The objective is to use SQL queries to answer business questions and identify meaningful patterns in India's imports.

## 2. Project Objectives

- Analyse changes in India's total import value over the eight financial years.
- Identify the highest-value imported commodity in each financial year.
- Identify the largest supplying countries.
- Calculate the contribution of the top five importing countries.
- Identify commodities with the highest absolute and percentage growth.
- Identify commodities whose import values declined.
- Analyse changes in countries' contributions to India's imports.
- Track the yearly contribution of the top five supplying countries.
- Calculate the contribution of each commodity category to total imports.
- Analyse year-over-year changes in commodity imports.

## 3. Dataset Overview

The project uses two Excel datasets covering FY 2017–18 to FY 2024–25.

| Dataset | Number of Rows | Columns |
|---|---:|---:|
| Country-wise Imports | 1,855 | 4 |
| Commodity-wise Imports | 784 | 5 |

### Country-wise dataset columns
- Country
- Financial Year
- Import Value (USD Million)
- Import Share (%)

### Commodity-wise dataset columns
- HS Code
- Commodity
- Financial Year
- Import Value (USD Million)
- Import Share (%)

## 4. Database Design

The MySQL database contains five tables.

| Table Name | Description |
|---|---|
| `dim_year` | Stores financial years |
| `dim_country` | Stores country identifiers and country names |
| `dim_commodity` | Stores HS codes and commodity names |
| `fact_country_imports` | Stores country-wise import values and shares |
| `fact_commodity_imports` | Stores commodity-wise import values and shares |

The database uses primary keys and foreign keys to maintain relationships between dimension and fact tables.

## 5. Business Questions

The project answers the following ten business questions:

1. How has India's total import value changed between FY 2017–18 and FY 2024–25?
2. Which commodity had the highest import value in each financial year?
3. Which country contributes the largest share of India's imports?
4. Which commodities experienced the highest absolute and percentage growth between FY 2017–18 and FY 2024–25?
5. What percentage of India's total imports comes from its top five importing countries?
6. Which commodities experienced a decline in import value between FY 2017–18 and FY 2024–25?
7. Which countries increased or decreased their contribution to India's imports over the eight financial years?
8. How has India's dependence on its top importing countries changed over time?
9. What percentage of India's total imports does each commodity category contribute?
10. How much did commodity imports increase or decrease year over year?

## 6. Key Findings

The following findings were obtained from the completed SQL analysis:

- India's total import value increased by **54.90%** between FY 2017–18 and FY 2024–25.
- The absolute increase in total import value was approximately **USD 255,619.23 million**.
- HS Code 27 was the highest-value imported commodity category in all eight financial years.
- China P RP was the largest supplying country by cumulative import value, contributing approximately **14.99%** of cumulative imports.
- The top five supplying countries contributed approximately **38.27%** of cumulative imports over the eight-year period.
- HS Code 27 contributed approximately **31.64%** of cumulative commodity imports.
- The top five commodity categories together contributed approximately **67.57%** of cumulative commodity imports.
- The contribution of the top five supplying countries increased from **35.60%** in FY 2017–18 to **43.87%** in FY 2024–25.
- The largest year-over-year increase in total commodity imports occurred in FY 2021–22, at **55.43%**.
- The largest year-over-year decline occurred in FY 2020–21, at **-16.91%**.

## 7. SQL Concepts Used

The project uses the following SQL concepts:

- `SELECT`, `FROM`, `WHERE`
- `GROUP BY` and `HAVING`
- `ORDER BY` and `LIMIT`
- Aggregate functions: `SUM()`, `COUNT()`, `AVG()`, `MIN()`, `MAX()`
- `INNER JOIN` and `CROSS JOIN`
- `CASE WHEN`
- Common Table Expressions (CTEs)
- Window functions: `RANK()` and `LAG()`
- `OVER()` and window ordering
- Arithmetic calculations
- `ROUND()`
- 
## 8. Tools Used

- MySQL
- MySQL Workbench
- Microsoft Excel

## 9. Project Purpose

This project was developed as a SQL portfolio project to practise relational database design, data analysis, joins, aggregations, CTEs, conditional calculations, and window functions.

It demonstrates how SQL can be used to answer business questions and communicate findings from structured datasets.

## Author

**Bhargav**

Aspiring Data Analyst | SQL | MySQL | Excel
