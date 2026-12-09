/*ERP_cust_az12*/
USE MyDatabase
INSERT INTO silver.erp_cust_detail(cid,bdate,gen)

SELECT DISTINCT
CASE WHEN  cid LIKE  'NAS%' THEN SUBSTRING(cid,4,LEN(cid))
	 ELSE cid
END cid,
CASE WHEN bdate > GETDATE() OR bdate<'1900-01-01' THEN NULL
	 ELSE bdate  
END AS bdate,
CASE  WHEN UPPER (TRIM(gen)) IN ('M','MALE') THEN 'Male'
	  WHEN UPPER (TRIM(gen)) IN ('F','FEMALE') THEN 'Female'
	  ELSE 'NA'
	  END gen

FROM bronze.erp_cust_detail
SELECT *
FROM silver.erp_cust_detail