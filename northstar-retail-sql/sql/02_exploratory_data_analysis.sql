-- ============================================================
-- NorthStar Retail SQL Project
-- Part 2: Exploratory Data Analysis
-- Status: In Progress
-- ============================================================
-- Starter template for Orobs. Add your own MySQL 8.0 queries
-- under each header as you complete the task in MySQL Workbench.
-- Run this file after Part 1 cleaning is complete.
-- This file contains comment headers only — no solution queries.
-- ============================================================

-- ------------------------------------------------------------
-- Task 1: Gross vs. net revenue and return rate by category
-- ------------------------------------------------------------
-- Goal: Compare gross revenue, net revenue, and return rate
--       for each product category.
-- Approach: Use CASE to separate completed sales from returns
--           (and to treat canceled orders consistently).
--
-- Write your category revenue query below:



-- ------------------------------------------------------------
-- Task 2: Gross vs. net revenue and return rate by province
-- ------------------------------------------------------------
-- Goal: Compare gross revenue, net revenue, and return rate
--       for each Canadian province.
-- Approach: Use CASE with the same revenue and return-rate
--           definitions as Task 1, grouped by province.
--
-- Write your province revenue query below:



-- ------------------------------------------------------------
-- Task 3: Monthly rolling total
-- ------------------------------------------------------------
-- Goal: Track how net revenue accumulates across months.
-- Approach: Use SUM() OVER to build a monthly rolling total.
--
-- Write your rolling-total query below:



-- ------------------------------------------------------------
-- Task 4: Top 3 categories per year
-- ------------------------------------------------------------
-- Goal: Identify the three categories with the highest net
--       revenue in each year.
-- Approach: Use DENSE_RANK() to rank categories within each year
--           and keep ranks 1 through 3.
--
-- Write your ranking query below:



-- ------------------------------------------------------------
-- Task 5: High-return products and customers
-- ------------------------------------------------------------
-- Goal: Flag products and customers with unusually high returns.
-- Approach: Aggregate return counts or return rates, then use
--           HAVING to keep only the high-return groups.
--
-- Write your high-return query below:


