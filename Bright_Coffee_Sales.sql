-- Databricks notebook source
--Checking the full table
SELECT *
FROM bright_coffee_shop.sales.bright_coffee_shop_analysis;

--Checking how many rows does my dataset have
SELECT COUNT(*) AS Num_of_rows,
        COUNT(DISTINCT transaction_id) AS User_id
FROM bright_coffee_shop.sales.bright_coffee_shop_analysis;

--Checking for NULLs in the dataset
SELECT COUNT(*) AS NULL_Rows
FROM bright_coffee_shop.sales.bright_coffee_shop_analysis
WHERE transaction_id IS NULL 
OR transaction_date IS NULL
OR transaction_time IS NULL
OR transaction_qty IS NULL
OR product_id IS NULL
OR store_id IS NULL;

-- Checking what is the starting date and the ending date of the dataset
SELECT MIN(transaction_date) AS Earliest_date,
        MAX(transaction_date) AS Latest_date
FROM bright_coffee_shop.sales.bright_coffee_shop_analysis;

--Calculating revenue
SELECT SUM(transaction_qty*unit_price) AS Total_Revenue
FROM bright_coffee_shop.sales.bright_coffee_shop_analysis;




