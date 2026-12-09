/*CREATE SCHEMA bronze*/




/*Select only latest date or to remove duplicate or unwanted data*/
SELECT *
FROM(
SELECT *,
ROW_NUMBER() OVER(PARTITION BY prd_id ORDER BY prd_start_dt DESC) Flag_id
FROM bronze.crm_prd_info ) t WHERE Flag_id =1 

/*CHECK COUNT OR TO CHECK WHETHER THE TABLE IS WORKING OR NOT*/
SELECT cst_id , COUNT(*)
FROM silver.crm_cust_info
GROUP BY cst_id
HAVING COUNT(*)>1 
OR cst_id IS  NULL;

/*Check Unwanted String Values*/
/*firstname*/
SELECT cst_firstname
FROM silver.crm_cust_info
WHERE cst_firstname!= TRIM(cst_firstname);
/*lastname*/
SELECT cst_lastname
FROM bronze.crm_cust_info
WHERE cst_lastname!= TRIM(cst_lastname);
/*gender and martial status*/
SELECT cst_martial_status, cst_gndr
FROM bronze.crm_cust_info
WHERE cst_martial_status!= TRIM(cst_martial_status)
AND cst_gndr != TRIM(cst_gndr);

/*Now we clean those two columns i.e lastname and first name*/
/*
we gonna use TRIM() funtion for this 
*/
select  *
from bronze.crm_prd_info;
/*Convert this bronze LAyer into Silver Layer*/





/*CRM-Cust_detail*/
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




/*Crm_Product Detail*/


/*CHECK  Primary KEY for COUNT OR TO CHECK WHETHER THE TABLE IS WORKING OR NOT*/
SELECT prd_id , COUNT(*)
FROM bronze.crm_prd_info
GROUP BY prd_id
HAVING COUNT(*)>1 
OR prd_id IS  NULL;
SELECT *
FROM bronze.crm_prd_info;
/* Check for Blank Space*/
SELECT prd_nm
FROM bronze.crm_prd_info
WHERE prd_nm!= TRIM(prd_nm);

/*Check Negative Numbers or Not Required Numbers */
SELECT *
FROM bronze.crm_prd_info
WHERE  prd_cost IS  NULL


 /*Check All Values in Specific Col*/

 SELECT DISTINCT prd_line
 FROM bronze.crm_prd_info



/*CHECK COUNT OR TO CHECK WHETHER THE TABLE IS WORKING OR NOT*/
SELECT prd_id , COUNT(*)
FROM silver.crm_prd_info
GROUP BY prd_id
HAVING COUNT(*)>1 
OR prd_id IS  NULL;
SELECT DISTINCT prd_line
FROM silver.crm_prd_info

/* CHECK for order of dates*/

SELECT prd_start_dt 
FROM silver.crm_prd_info
WHERE prd_start_dt<prd_end_dt


SELECT DISTINCT prd_line
FROM silver.crm_prd_info;




/*CORRECT QUERY AS PER CHATGPY*/


USE MyDatabase;
GO

TRUNCATE TABLE silver.crm_prd_info;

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
