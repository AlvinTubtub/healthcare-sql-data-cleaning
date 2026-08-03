# Healthcare SQL Data Cleaning Project

A hands-on SQL data cleaning project using MySQL Workbench that demonstrates how to clean messy healthcare data using SQL. This project simulates common real-world data quality issues such as duplicate records, inconsistent formatting, missing values, invalid data, and whitespace.

The goal is to showcase practical SQL skills that are commonly required in Data Analyst roles.

---

# Project Objectives

- Import raw CSV data into MySQL Workbench
- Create a staging table for data cleaning
- Remove duplicate records
- Standardize text formatting
- Handle missing values
- Clean invalid numeric values
- Standardize date formats
- Validate cleaned data
- Perform basic exploratory analysis

---

# Project Structure

```
healthcare-sql-data-cleaning/
│
├── Portfolio Project - Data Cleaning.sql
├── synthetic_healthcare_dataset_1000_messy.csv
├── LICENSE
└── README.md
```

---

# Tools Used

- MySQL Workbench 8+
- SQL (MySQL)
- Git
- GitHub

---

# Dataset

This project uses a **synthetic healthcare dataset** that was intentionally modified to simulate real-world data quality issues.

The dataset contains fields such as:

- Patient ID
- Gender
- Age
- Blood Type
- Medical Condition
- Admission Date
- Doctor
- Hospital
- Insurance Provider
- Billing Amount
- Room Number
- Admission Type
- Discharge Date
- Medication
- Test Results

---

# Simulated Data Quality Issues

The dataset intentionally contains:

- Duplicate records
- Missing values
- Leading/trailing whitespace
- Mixed capitalization
- Negative numeric values
- Outliers
- Inconsistent formatting

---

# SQL Data Cleaning Process

The SQL script performs the following steps:

## 1. Create Database

Creates a dedicated database for the project.

## 2. Import Raw Data

Imports the CSV into a raw table.

## 3. Create a Staging Table

Keeps the original data unchanged while cleaning a working copy.

## 4. Remove Duplicate Records

Uses the `ROW_NUMBER()` window function to identify and remove duplicate rows.

## 5. Remove Extra Whitespace

Uses the `TRIM()` function to clean text fields.

## 6. Standardize Text

Converts categorical values into consistent formatting.

## 7. Handle Missing Values

Replaces placeholder values such as:

- NULL
- N/A
- UNKNOWN
- Blank values

with SQL NULL values.

## 8. Clean Invalid Values

- Removes negative ages
- Removes negative billing amounts
- Flags unrealistic ages

## 9. Standardize Dates

Converts dates into a consistent format.

## 10. Validate Results

Performs final validation before analysis.

---

# 📈 Sample Analysis

The project includes SQL queries for:

- Average patient age
- Patients by gender
- Most common medical conditions
- Billing totals by hospital
- Insurance provider distribution

---

# SQL Skills Demonstrated

- CREATE DATABASE
- CREATE TABLE
- INSERT
- UPDATE
- DELETE
- SELECT
- GROUP BY
- ORDER BY
- Aggregate Functions
- Window Functions
- ROW_NUMBER()
- TRIM()
- NULL Handling
- Data Validation

---

# Learning Outcomes

After completing this project, you will understand how to:

- Import CSV files into MySQL
- Clean messy datasets
- Build reusable SQL cleaning scripts
- Apply SQL best practices
- Prepare datasets for business analysis

---

# Future Improvements

- Exploratory Data Analysis (EDA)
- SQL Views
- Stored Procedures
- Index Optimization
- Tableau Dashboard
- Power BI Dashboard

---

# Author

**Alvin Tubtub**

GitHub: https://github.com/AlvinTubtub

LinkedIn: www.linkedin.com/in/alvin-tubtub
