# World Layoffs - Data Cleaning & Exploratory Data Analysis

## Project Overview

This project focuses on performing **Data Cleaning and Exploratory Data Analysis (EDA)** using SQL on a real-world World Layoffs dataset.

The objective is to transform raw layoffs data into a structured and reliable dataset, identify data quality issues, and explore workforce reduction trends across companies, industries, countries, funding stages, and time periods.

The project will demonstrate practical SQL skills, including data manipulation, handling missing values, duplicate identification, aggregation, subqueries, Common Table Expressions (CTEs), and window functions.

## Dataset Information

- **Dataset:** World Layoffs
- **Source file:** `layoffs.csv`
- **Total Records:** 2,361
- **Total Columns:** 9
- **Database:** MySQL 8.0

### Dataset Columns

| Column                | Description                                   |
| --------------------- | --------------------------------------------- |
| company               | Name of the company                           |
| location              | City or location of the company               |
| industry              | Industry in which the company operates        |
| total_laid_off        | Number of employees laid off                  |
| percentage_laid_off   | Percentage of workforce laid off              |
| date                  | Date of the layoff announcement               |
| stage                 | Company funding or development stage          |
| country               | Country where the layoffs occurred            |
| funds_raised_millions | Total funds raised by the company in millions |

## Project Objectives

### 1. Database & Table Creation

- Create the World Layoffs database.
- Define the table structure and appropriate SQL data types.
- Insert the original dataset containing 2,361 records.
- Establish a structured environment for SQL analysis.

### 2. Data Cleaning

- Create staging tables to preserve the original dataset during cleaning.
- Identify duplicate records using `ROW_NUMBER()` and `PARTITION BY`.
- Investigate suspected duplicates, including records for the company Oda.
- Remove exact duplicate records from the second staging table.
- Identify and trim leading and trailing spaces in company names using `TRIM()`.
- Verify duplicate removal and the cleaned record count.
- **Remaining work:** investigate and handle NULL and missing values, standardize other categorical values, validate industry and country information, convert and validate date formats, and review numerical columns for inconsistencies.

### 3. Exploratory Data Analysis (EDA)

- Explore overall layoffs statistics.
- Identify companies with the highest number of layoffs.
- Analyse layoffs by industry and country.
- Examine layoffs across different funding stages.
- Investigate layoffs trends over time.
- Identify companies with the highest percentage of workforce laid off.
- Analyse yearly and monthly layoffs patterns.
- Explore relationships between company funding and layoffs.

# Proposed Project Structure

```
world_layoffs_data_cleaning_eda/
│
├── 00_schema_creation__data_insertion.sql
├── 01_data_cleaning.sql
├── 02_exploratory_data_analysis.sql
└── README.md
```

## Technologies & Tools

- MySQL 8.0
- MySQL Workbench
- SQL
- Git & GitHub

## Project Workflow

1. Database and table creation. **(Completed)**
2. Import and insert the original dataset. **(Completed)**
3. Perform data quality assessment. **(In Progress)**
4. Execute data cleaning operations. **(In Progress)**
5. Validate the cleaned dataset. **(In Progress)**
6. Perform exploratory data analysis. **(Pending)**
7. Document findings and insights. **(Pending)**

## Project Status

**Current Stage:** Database Setup Completed & Data Cleaning In Progress

| Task                        | Status      |
| --------------------------- | ----------- |
| Repository initialisation   | Completed   |
| Dataset identification      | Completed   |
| Database and table creation | Completed   |
| Data insertion              | Completed   |
| Duplicate identification    | Completed   |
| Duplicate removal           | Completed   |
| Company name trimming       | Completed   |
| Remaining data cleaning     | In Progress |
| Exploratory Data Analysis   | Pending     |
| Final documentation         | In Progress |

## Learning Outcomes

This project aims to strengthen practical SQL skills through a real-world dataset, with particular emphasis on data quality, data transformation, analytical querying, and deriving meaningful business insights.

---

**Author:** Francis Parwez

**Project:** World Layoffs - Data Cleaning & Exploratory Data Analysis
