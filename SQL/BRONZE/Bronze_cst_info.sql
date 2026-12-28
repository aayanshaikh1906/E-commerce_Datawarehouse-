
IF OBJECT_ID('bronze.crm_cust_info', 'U') IS NOT NULL
DROP TABLE bronze.crm_cust_info;
CREATE TABLE bronze.crm_cust_info (
cst_id INT,
cst_key NVARCHAR(50),
cst_firstname NVARCHAR(50),
cst_lastname NVARCHAR(50),
cst_martial_status NVARCHAR(10),
cst_gndr NVARCHAR(5),
cst_create_date DATE

);
IF OBJECT_ID('bronze.crm_prd_info', 'U') IS NOT NULL
DROP TABLE bronze.crm_prd_info;
CREATE TABLE bronze.crm_prd_info(
prd_id INT,
prd_key NVARCHAR(50),
prd_nm NVARCHAR(50),
prd_cost INT,
prd_line NVARCHAR(2),
prd_start_dt DATETIME,
prd_end_dt DATE
);

IF OBJECT_ID('bronze.crm_sales_details', 'U') IS NOT NULL
DROP TABLE bronze.crm_sales_details;
CREATE TABLE bronze.crm_sales_details(
sls_ord_num NVARCHAR(50),
sls_prd_key NVARCHAR(50),
sls_cust_id NVARCHAR(50),
sls_order_dt INT,/*HERE WE ARE CONSIDERING THE DATE AS THAT OF DATA I.E IS INT AS IT IT NOT IN DATE FORMAT*/
sls_ship_dt INT,
sls_due_dt INT,
sls_sales INT,
sls_quantity INT,
sls_price INT
);
IF OBJECT_ID('bronze.erp_cust_detail', 'U') IS NOT NULL
DROP TABLE bronze.erp_cust_detail;
CREATE TABLE bronze.erp_cust_detail(
CID NVARCHAR(50),
BDATE DATE,
GEN VARCHAR(50)
);
IF OBJECT_ID('bronze.erp_ltn_detail', 'U') IS NOT NULL
DROP TABLE bronze.erp_ltn_detail
CREATE TABLE bronze.erp_ltn_detail(
CID NVARCHAR(50),
CNTRY NVARCHAR(50)
);
IF OBJECT_ID('bronze.erp_prd_detail', 'U') IS NOT NULL
DROP TABLE bronze.erp_prd_detail;
CREATE TABLE bronze.erp_prd_detail(
ID NVARCHAR(50),
CAT NVARCHAR(50),
SUBCAT NVARCHAR(50),
MAINTENANCE NVARCHAR(50)
);
