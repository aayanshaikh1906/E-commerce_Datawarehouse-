
CREATE VIEW gold.dim_products AS
 USE MyDatabase
 SELECT
	ROW_NUMBER()OVER(ORDER BY pm.prd_start_dt,pm.prd_key) AS product_NO_key,
	pm.prd_id AS Product_id,
	pm.prd_key AS Product_key,
	pm.prd_nm AS Product_name,
	pm.cat_id AS Category_id,
	pd.cat AS Category,
	pd.subcat AS Subcategaory,
	pm.prd_line AS Product_line,
	pm.prd_cost AS Product_cost,
	pm.prd_start_dt AS Pd_start_date,
	pd.maintenance AS Maintenance
FROM silver.crm_prd_info pm
LEFT JOIN silver.erp_prd_detail pd
ON pm.cat_id=pd.id
WHERE pm.prd_end_dt IS NULL
