/*GOLDEN LAYER*/
/*Here we are selecting data from silver layer so we will load all data from silver layer*/
USE  MyDatabase
CREATE VIEW gold.dim_customers AS
	SELECT 
	ROW_NUMBER() OVER(ORDER BY cst_id) AS customer_NO__key, 
	ci.cst_id AS customer_id,
	ci.cst_key	AS customer_key,
	ci.cst_firstname	AS first_name,
	ci.cst_lastname	AS last_name,
	ln.cntry AS country,
	ci.cst_martial_status	AS martial_status,
	CASE WHEN ci.cst_gndr!='NA' THEN ci.cst_gndr-----CRM is the MASTER  for Gender INFO
			 ELSE  COALESCE(ca.gen,'NA')
		END  AS gen,

	ca.bdate AS birth_date,
	ci.cst_create_date	AS create_date


	FROM silver.crm_cust_info ci
	LEFT JOIN silver.erp_cust_detail ca 
	ON		 ci.cst_key=ca.cid
	LEFT JOIN silver.erp_ltn_detail ln
	ON		 ci.cst_key=ln.cid
