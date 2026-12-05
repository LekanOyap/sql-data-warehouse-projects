/*
=============================================================================================
Quality Checks
=============================================================================================
Script Purpose:
  This script performs various quality checks for data consistency, accuracy, and
  standardization across the 'silver' schemas. It includes checks for:
  -Null or Duplicate primary key
  -Unwanted spaces in string fields
  -Data standardization and consistency
  -Invalid date ranges and orders
  -Data consistency between related fields

Usage Notes:cst_lastname
  -Run these checks after data loading silver layer
  -Investigate and resolve and discrepancies found during checks
============================================================================================
*/

==========================================================================
Checking 'silver.crm_cust_info'
=========================================================================
--------Check for NULL or Duplicates in primary key
SELECT 
  cst_id,
  COUNT(*),
FROM silver.crm_cust_info
GROUP BY cst_id
HAVING COUNT(*) > 1 OR cst_id IS NULL;

-----Check for unwanted spaces
SELECT cst_lastname
FROM silver.crm_cust_info
WHERE cst_lastname != TRIM(cst_lastname)

-----Data standardization and consistency
SELECT DISTINCT cst_gndr
FROM silver.crm_cust_info

=========================================================================
Checking 'silver.crm_prd_info'
=========================================================================
-----Check for unwanted spaces
  SELECT 
  prd_id,
  COUNT(*),
FROM silver.crm_prd_info
GROUP BY prd_id
HAVING COUNT(*) > 1 OR prd_id IS NULL;

-----Check for unwanted spaces
SELECT prd_num
FROM silver.crm_prd_info
WHERE prd_num != TRIM(prd_num)

-----Check for NULL or Negative numbers
SELECT prd_cost
FROM silver.crm_prd_info
WHERE prd_cost > 0 OR prd_cost IS NULL

-----Data standardization and consistency
SELECT DISTINCT prd_line
FROM silver.crm_prd_info

-----Check for Invalid date Orders
SELECT *
FROM silver.crm_prd_info
WHERE prd_end_dt < prd_start_dt

=====================================================================================
Checking 'silver.crm_sales_details'
=====================================================================================
-----Check for Invlid dates
SELECT 
NULLIF(sls_order_dt,0) sls_order_dt
FROM silver.crm_sales_details
WHERE sls_order_dt <= 0 
OR LEN(sls_order_dt) != 8
OR sls_order_dt > 20500101
OR sls_order_dt < 19000101

------Check Data Consistency: Betw een Sales, Quantity and Price
---->>Sales= Quantity *Price
---->>Values must not be NULL,Zero or Negative
SELECT DISTINCT
  sls_sale,
  sls_quantity,
  sls_price
FROM silver.crm_sales_details
WHERE sls_sale != sls_quantity * sls_price
OR sls_sale IS NULL OR sls_quantity IS NULL OR sls_price IS NULL
OR sls_sale <=0 OR sls_quantity <=0 OR sls_price <=0
ORDER BY sls_sale,  sls_quantity,  sls_price

=====================================================================================
Checking 'silver.erp_cust_az12'
=====================================================================================
-----Identify Out-of-Range Dates
SELECT DISTINCT
bdate
FROM silver.erp_cust_az12
WHERE bdate < 19240101 OR bdate > GETDATE()

------Data standardization 
SELECT DISTINCT gen
FROM silver.erp_cust_az12

=====================================================================================
Checking 'silver.erp_loc_a101'
=====================================================================================
------Data standardization and Consistency
SELECT DISTINCT cntry
FROM silver.erp_loc_a101
ORDER BY cntry

=====================================================================================
Checking 'silver.erp_px_cat_g1v2'
=====================================================================================
-----Check for unwanted spaces
SELECT cat
FROM silver.erp_px_cat_g1v2
WHERE cat != TRIM(cat) OR subcat != TRIM(subcat) OR maintenance != TRIM(maintenance)

-----Data standardization and Consistency
SELECT DISTINCT cat
FROM silver.erp_px_cat_g1v2


