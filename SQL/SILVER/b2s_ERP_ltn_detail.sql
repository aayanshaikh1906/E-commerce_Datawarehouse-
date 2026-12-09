/*erp_ltn-Detail*/
USE MyDatabase
INSERT INTO silver.erp_ltn_detail(cid,cntry)
SELECT 
REPLACE(cid , '-','')  AS cid,
CASE WHEN UPPER(TRIM(cntry)) IN ('US','United States','USA') THEN 'United States'
	 WHEN UPPER(TRIM(cntry)) IN ('DE','Germany') THEN 'Germany'
	 WHEN TRIM(cntry)='' OR cntry IS NULL THEN 'NA'
	ELSE TRIM(cntry) 
END cntry
FROM bronze.erp_ltn_detail
