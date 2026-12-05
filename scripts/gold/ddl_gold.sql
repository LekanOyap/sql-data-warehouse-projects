/*
=================================================================================================================
DDL Scripts: Create Gold Views
=================================================================================================================
Script Purpose: 
  This script creates views for the gold layer in the data warehouse.
  The gold layer represents the final dimension and facts table(star schemas)

  Each view performs transformation and combines data from the silver layer to
  produce a clean, enriched and business ready dataset.

Usage:
  These views can be queried directly for analytics and reporting 
================================================================================================================
*/

================================================================================================================
Create Dimensions: gold.dim_customers
================================================================================================================
