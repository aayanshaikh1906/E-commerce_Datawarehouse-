/*THIS IS OVERALL CODE FOR SILVER LAYER*/
CREATE OR ALTER PROCEDURE silver.load_silver AS
BEGIN

/*1-----CRM-Cust_detail*/
PRINT'>>>>>>TRUNCATING THE DATA:>>>CRM-Cust_detail<<<<<<';
TRUNCATE TABLE silver.crm_cust_info;
PRINT'>>>>>>INSERTING THE DATA INTO :>>>silver.crm_cust_info<<<<<<';

INSERT INTO silver.crm_cust_info(
cst_id,
cst_key,
cst_firstname,
cst_lastname,
cst_gndr,
cst_martial_status,
cst_create_date
)

/*HERE we use trim to remove xtra space and row_number to filter duplicate data*/
SELECT 
cst_id,
cst_key,
TRIM(cst_firstname) AS cst_firstname,
TRIM(cst_lastname) AS cst_lastname ,
CASE WHEN UPPER(cst_gndr) ='M' THEN 'Male'
	 WHEN UPPER(cst_gndr) ='F' THEN 'Female'
	 ELSE 'NA' 
END cst_gndr ,
CASE WHEN UPPER(cst_martial_status) ='S' THEN 'Single'
	 WHEN UPPER(cst_martial_status) ='M' THEN 'Married'
	 ELSE 'NA' 
END cst_martial_status ,
cst_create_date
FROM(
SELECT *,
ROW_NUMBER() OVER(PARTITION BY cst_id ORDER BY cst_create_date DESC) Flag_id
FROM bronze.crm_cust_info 
WHERE cst_id IS NOT NULL
) t WHERE Flag_id =1 ;





/*2-------CRM_prd_detail*/

PRINT'>>>>>>TRUNCATING THE DATA:>>>silver.crm_prd_info;<<<<<<';
TRUNCATE TABLE silver.crm_prd_info;
PRINT'>>>>>>INSERTING THE DATA INTO :>>>silver.crm_prd_info;<<<<<<';

INSERT INTO silver.crm_prd_info (
    prd_id,
    cat_id,
    prd_key,
    prd_nm,
    prd_cost,
    prd_line,
    prd_start_dt,
    prd_end_dt
)

SELECT
    prd_id,
    REPLACE(SUBSTRING(prd_key, 1, 5), '-', '_') AS cat_id,
    SUBSTRING(prd_key, 7, LEN(prd_key)) AS prd_key,
    prd_nm,
    ISNULL(prd_cost, 0) AS prd_cost,

    CASE UPPER(TRIM(prd_line))
        WHEN 'R' THEN 'Road'
        WHEN 'S' THEN 'Other Sales'
        WHEN 'T' THEN 'Touring'
        WHEN 'M' THEN 'Mountain'
        ELSE 'NA'
    END AS prd_line,

    prd_start_dt,

    DATEADD(DAY, -1,
        LEAD(prd_start_dt) OVER (
            PARTITION BY prd_key
            ORDER BY prd_start_dt
        )
    ) AS prd_end_dt

FROM (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY prd_id
            ORDER BY prd_start_dt DESC
        ) AS Flag_id
    FROM bronze.crm_prd_info
) t
WHERE Flag_id = 1;




/*3----------crm_sales-info*/
/*BRonzer.crm_sales_details*/
/* CHECKED ALL Three column : sls_order_dt,sls_prd_dt,sls_cust_id and Found no ERRORS*/

PRINT'>>>>>>TRUNCATING THE DATA:>>>silver.crm_sales_details<<<<<<';
TRUNCATE TABLE silver.crm_sales_details;
PRINT'>>>>>>INSERTING THE DATA INTO :>>>silver.crm_sales_details<<<<<<';


INSERT INTO silver.crm_sales_details(
sls_ord_num,
sls_prd_key,
sls_cust_id,
sls_order_dt,
sls_ship_dt,
sls_due_dt,
sls_sales,
sls_quantity,
sls_price
)
SELECT
sls_ord_num,
sls_prd_key,
sls_cust_id,

CASE WHEN sls_order_dt=0 OR LEN(sls_order_dt)!=8 THEN NULL
	ELSE CAST(CAST(sls_order_dt AS VARCHAR) AS DATE)
END AS sls_order_dt,

CASE WHEN sls_ship_dt=0 OR LEN(sls_ship_dt)!=8 THEN NULL
	ELSE CAST(CAST(sls_ship_dt AS VARCHAR) AS DATE)
END AS sls_ship_dt,

CASE WHEN sls_due_dt=0 OR LEN(sls_due_dt)!=8 THEN NULL
	ELSE CAST(CAST(sls_due_dt AS VARCHAR) AS DATE)
END AS sls_due_dt,
CASE WHEN sls_sales<=0 OR sls_sales<0 OR sls_sales IS NULL  OR sls_sales!=sls_quantity*ABS(sls_price) 
	THEN ABS(sls_price)*sls_quantity
	ELSE  sls_sales
END sls_sales,
sls_quantity,
CASE WHEN sls_price<=0 OR  sls_price IS NULL 
	THEN ABS(sls_sales)/NULLIF(sls_quantity,0)
ELSE  sls_price
END sls_price

FROM bronze.crm_sales_details



/*4-------erp_cust_detail*/
/*ERP_cust_az12*/

PRINT'>>>>>>TRUNCATING THE DATA:>>>silver.erp_cust_detail<<<<<<';
TRUNCATE TABLE silver.erp_cust_detail;
PRINT'>>>>>>INSERTING THE DATA INTO :>>>silver.erp_cust_detail<<<<<<';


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




/*5---------erp_ltn_detail*/
/*erp_ltn-Detail*/

PRINT'>>>>>>TRUNCATING THE DATA:>>>silver.erp_ltn_detail<<<<<<';
TRUNCATE TABLE silver.erp_ltn_detail;
PRINT'>>>>>>INSERTING THE DATA INTO :>>>silver.erp_ltn_detail<<<<<<';

INSERT INTO silver.erp_ltn_detail(cid,cntry)
SELECT 
REPLACE(cid , '-','')  AS cid,
CASE WHEN UPPER(TRIM(cntry)) IN ('US','United States','USA') THEN 'United States'
	 WHEN UPPER(TRIM(cntry)) IN ('DE','Germany') THEN 'Germany'
	 WHEN TRIM(cntry)='' OR cntry IS NULL THEN 'NA'
	ELSE TRIM(cntry) 
END cntry
FROM bronze.erp_ltn_detail





/*6----------erp_prd_detail*/


PRINT'>>>>>>TRUNCATING THE DATA:>>>silver.erp_prd_detail<<<<<<';
TRUNCATE TABLE silver.erp_prd_detail;
PRINT'>>>>>>INSERTING THE DATA INTO :>>>silver.erp_prd_detail<<<<<<';

INSERT INTO silver.erp_prd_detail(id,cat,subcat,maintenance)

SELECT 
id,
cat,
subcat,
maintenance 
FROM bronze.erp_prd_detail

END