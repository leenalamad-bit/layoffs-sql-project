# Layoffs Data Cleaning Project (SQL)

## Overview
This project involves cleaning and standardizing a real-world layoffs dataset using MySQL. The goal was to prepare the raw data for accurate analysis by fixing formatting issues, removing duplicates, and handling missing values.

## What I Did
- Removed duplicate records using window functions (ROW_NUMBER)
- Standardized date formats using STR_TO_DATE and ALTER TABLE
- Handled missing values by filling gaps using self-joins (matching records for the same company)
- Trimmed extra whitespace from text fields using TRIM
- Applied window functions (ROW_NUMBER, RANK, DENSE_RANK, rolling sums) for further analysis
- Removed unnecessary columns and empty records

## Tools Used
- MySQL Workbench

## Files
- `layoffs.sql` — full data cleaning script

## Key SQL Concepts Applied
- Self Joins
- Common Table Expressions (CTEs)
- Window Functions (ROW_NUMBER, RANK, DENSE_RANK)
- Aggregate Functions
- Data Type Conversion (STR_TO_DATE, ALTER TABLE)
- NULL handling
