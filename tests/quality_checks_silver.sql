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

Usage Notes:
  -Run these checks after data loading silver layer
  -Investigate and resolve and discrepancies found during checks
============================================================================================
*/

