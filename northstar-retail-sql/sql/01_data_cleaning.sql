-- ============================================================
-- NorthStar Retail SQL Project
-- Part 1: Data Cleaning
-- Status: In Progress
-- ============================================================
-- Starter template for Orobs. Add your own MySQL 8.0 queries
-- under each header as you complete the step in MySQL Workbench.
-- Run sql/northstar_retail_setup.sql first so orders_raw exists.
-- This file contains comment headers only — no solution queries.
-- ============================================================

-- ------------------------------------------------------------
-- Prep: Staging table
-- ------------------------------------------------------------
-- Goal: Copy orders_raw into a working staging table so the
--       original extract stays intact while you clean the data.
--
-- Write your staging-table query below:



-- ------------------------------------------------------------
-- Step 1: Remove duplicate orders
-- ------------------------------------------------------------
-- Goal: Find and remove duplicate order rows that inflate revenue.
-- Approach: Use ROW_NUMBER() inside a CTE to flag extras, then
--           keep one copy of each order.
--
-- Write your duplicate-removal query below:



-- ------------------------------------------------------------
-- Step 2: Standardize text and dates
-- ------------------------------------------------------------
-- Goal: Clean messy labels so names, cities, provinces,
--       categories, products, and statuses are consistent.
-- Approach: Use TRIM() to remove extra spaces. Use STR_TO_DATE()
--           to convert order_date from text (MM/DD/YYYY) to DATE.
--           Align inconsistent category and province labels
--           (for example Electronic / Electronics, ON / Ontario).
--
-- Write your standardization query below:



-- ------------------------------------------------------------
-- Step 3: Handle NULL and blank values
-- ------------------------------------------------------------
-- Goal: Fill missing or blank fields when another row for the
--       same customer or city already has the correct value.
-- Approach: Use a self-JOIN on the cleaned table to recover
--           NULL or blank province (and similar gaps).
--
-- Write your NULL/blank handling query below:



-- ------------------------------------------------------------
-- Step 4: Remove unusable rows and columns
-- ------------------------------------------------------------
-- Goal: Drop rows that cannot support analysis (for example
--       missing order_date, quantity, or order_amount) and
--       remove helper columns that were only needed for cleaning.
--
-- Write your cleanup query below:


