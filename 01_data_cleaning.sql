-- ============================================================
-- WORLD LAYOFFS PROJECT
-- DATA CLEANING
-- MySQL 8.0
-- ============================================================

-- 1. SELECT DATABASE

USE world_layoffs;

-- 2. INSPECT ORIGINAL DATA

SELECT * FROM layoffs;

SELECT COUNT(*) AS original_records FROM layoffs;

-- ============================================================
-- 3. CREATE FIRST STAGING TABLE
-- ============================================================

-- Remove staging table if it already exists

DROP TABLE IF EXISTS layoffs_staging;

-- Create staging table with the same structure as original

CREATE TABLE layoffs_staging LIKE layoffs;

-- Copy original data into staging table

INSERT INTO layoffs_staging SELECT * FROM layoffs;

-- Verify staging table

SELECT * FROM layoffs_staging;

SELECT COUNT(*) AS staging_records FROM layoffs_staging;

-- ============================================================
-- 4. IDENTIFY DUPLICATE RECORDS USING CTE
-- ============================================================

WITH
    duplicate_cte AS (
        SELECT *, ROW_NUMBER() OVER (
                PARTITION BY
                    company, industry, total_laid_off, percentage_laid_off, `date`
            ) AS row_num
        FROM layoffs_staging
    )
SELECT *
FROM duplicate_cte
WHERE
    row_num > 1;

-- ============================================================
-- 5. INVESTIGATE DUPLICATES FOR ODA
-- ============================================================

SELECT * FROM layoffs_staging WHERE company = 'Oda';

-- ============================================================
-- 6. IDENTIFY EXACT DUPLICATE RECORDS
-- ============================================================

WITH
    duplicate_cte AS (
        SELECT *, ROW_NUMBER() OVER (
                PARTITION BY
                    company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions
            ) AS row_num
        FROM layoffs_staging
    )
SELECT *
FROM duplicate_cte
WHERE
    row_num > 1;

-- ============================================================
-- 7. CREATE SECOND STAGING TABLE
-- ============================================================

DROP TABLE IF EXISTS layoffs_staging2;

-- Preserve original column definitions

CREATE TABLE layoffs_staging2 LIKE layoffs_staging;

-- Add row number column

ALTER TABLE layoffs_staging2 ADD COLUMN row_num INT;

-- ============================================================
-- 8. INSERT DATA WITH ROW_NUMBER()
-- ============================================================

INSERT INTO
    layoffs_staging2
SELECT *, ROW_NUMBER() OVER (
        PARTITION BY
            company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions
    ) AS row_num
FROM layoffs_staging;

-- Verify inserted data

SELECT * FROM layoffs_staging2;

SELECT
    COUNT(*) AS records_before_duplicate_removal
FROM layoffs_staging2;

-- ============================================================
-- 9. DELETE DUPLICATE RECORDS
-- ============================================================

DELETE FROM layoffs_staging2 WHERE row_num > 1;

-- Verify duplicate removal

SELECT * FROM layoffs_staging2 WHERE row_num > 1;

SELECT
    COUNT(*) AS records_after_duplicate_removal
FROM layoffs_staging2;

-- ============================================================
-- 10. STANDARDISE THE DATA
-- ============================================================

-- Retrieve distinct company names

SELECT DISTINCT company FROM layoffs_staging2 ORDER BY company;

-- Remove leading and trailing spaces using TRIM()

SELECT DISTINCT
    TRIM(company) AS company
FROM layoffs_staging2
ORDER BY company;

-- Compare original and trimmed company names

SELECT
    company AS original_company,
    TRIM(company) AS trimmed_company
FROM layoffs_staging2;

-- ============================================================
-- 11. UPDATE COMPANY NAMES
-- ============================================================

UPDATE layoffs_staging2 SET company = TRIM(company);

-- Verify standardised company names

SELECT DISTINCT company FROM layoffs_staging2 ORDER BY company;

-- ============================================================
-- 12. FINAL VERIFICATION
-- ============================================================

-- Total records

SELECT COUNT(*) AS total_cleaned_records FROM layoffs_staging2;

-- Check remaining duplicates

WITH
    duplicate_cte AS (
        SELECT *, ROW_NUMBER() OVER (
                PARTITION BY
                    company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions
            ) AS row_num
        FROM layoffs_staging2
    )
SELECT *
FROM duplicate_cte
WHERE
    row_num > 1;

-- Display cleaned staging table

SELECT * FROM layoffs_staging2;

-- ============================================================
-- END OF CURRENT DATA CLEANING STAGE
-- ============================================================