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
- **Database:** MySQL / Microsoft SQL Server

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

- Identify and remove duplicate records.
- Investigate and handle NULL and missing values.
- Standardize inconsistent company names and categorical values.
- Clean and validate industry and country information.
- Convert and validate date formats.
- Review numerical columns for inconsistencies and invalid values.
- Prepare a clean dataset for exploratory analysis.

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

- MySQL 8.0 / MySQL Workbench
- Microsoft SQL Server / SQL Server Management Studio (SSMS)
- SQL
- T-SQL
- Git & GitHub

## Project Workflow

1. Database and table creation.
2. Import and insert the original dataset.
3. Perform data quality assessment.
4. Execute data cleaning operations.
5. Validate the cleaned dataset.
6. Perform exploratory data analysis.
7. Document findings and insights.

## Project Status

**Current Stage:** Project Initialisation & Database Setup

| Task                        | Status    |
| --------------------------- | --------- |
| Repository initialisation   | Completed |
| Dataset identification      | Completed |
| Database and table creation | Pending   |
| Data insertion              | Pending   |
| Data cleaning               | Pending   |
| Exploratory Data Analysis   | Pending   |
| Final documentation         | Pending   |

## Learning Outcomes

This project aims to strengthen practical SQL skills through a real-world dataset, with particular emphasis on data quality, data transformation, analytical querying, and deriving meaningful business insights.

---

**Author:** Francis

**Project:** World Layoffs - Data Cleaning & Exploratory Data Analysis
