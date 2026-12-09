USE MyDatabase

INSERT INTO silver.erp_prd_detail(id,cat,subcat,maintenance)

SELECT 
id,
cat,
subcat,
maintenance 
FROM bronze.erp_prd_detail