USE MyDatabase
GO

SELECT* FROM bronze.crm_cust_info;
SELECT* FROM bronze.crm_prd_info;
SELECT* FROM bronze.crm_sales_details;
SELECT* FROM bronze.erp_cust_detail;
SELECT* FROM bronze.erp_ltn_detail;
SELECT* FROM bronze.erp_prd_detail;





SELECT DISTINCT 
sls_sales,
sls_price,
sls_quantity
FROM silver.crm_sales_details
WHERE sls_sales<=0 OR sls_quantity<0 OR sls_price<0 OR  sls_sales!=ABS(sls_price)*sls_quantity 
OR sls_price IS NULL or sls_quantity IS NULL OR sls_sales IS NULL OR sls_price=0
ORDER BY sls_sales,sls_price,sls_quantity

/*CHECK DATE*/
SELECT *
FROM silver.crm_sales_details
WHERE sls_order_dt>sls_ship_dt OR  sls_ship_dt>sls_due_dt


/*CHECK Price and Quality*/
SELECT *
FROM silver.crm_sales_details
WHERE sls_sales != ABS(sls_price)* sls_quantity OR  sls_price!=ABS(sls_sales)/NULLIF(sls_quantity,0)

SELECT *
FROM silver.erp_cust_detail
WHERE bdate> GETDATE() OR bdate<'1900-01-01';

SELECT DISTINCT 
*

FROM silver.erp_ltn_detail
USE MyDatabase

SELECT DISTINCT gen

FROM silver.erp_cust_detail;



/*Country*/
SELECT DISTINCT cntry,
CASE WHEN UPPER(TRIM(cntry)) IN ('US','United States','USA') THEN 'United States'
	 WHEN UPPER(TRIM(cntry)) IN ('DE','Germany') THEN 'Germany'
	 WHEN TRIM(cntry)='' OR cntry IS NULL THEN 'NA'
	ELSE cntry 
END cntry
FROM bronze.erp_ltn_detail



/*erp_prd_info*/


SELECT id  , COUNT(*)
FROM silver.erp_prd_detail
GROUP BY id
HAVING COUNT(*)<1 

USE MyDatabase

SELECT *

FROM silver.erp_prd_detail;