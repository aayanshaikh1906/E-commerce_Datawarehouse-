
CREATE OR ALTER PROCEDURE bronze.load_bronze AS
BEGIN
	/*0*/
	TRUNCATE  TABLE bronze.crm_cust_info;            
	BULK INSERT bronze.crm_cust_info
	FROM 'D:\Aayan\Data Analyst\sql-data-warehouse-project\datasets\source_crm\cust_info.csv'
	WITH(
	 FIRSTROW = 2,
	 FIELDTERMINATOR =',', 
	 TABLOCK
	 );
	 SELECT COUNT(*) FROM bronze.crm_cust_info;
	/*1*/
	TRUNCATE  TABLE bronze.crm_prd_info;            
	BULK INSERT bronze.crm_prd_info
	FROM 'D:\Aayan\Data Analyst\sql-data-warehouse-project\datasets\source_crm\prd_info.csv'
	WITH(
	 FIRSTROW = 2,
	 FIELDTERMINATOR =',', 
	 TABLOCK
	 );
	 SELECT COUNT(*) FROM bronze.crm_prd_info;
	/*2*/
	TRUNCATE  TABLE bronze.crm_sales_details;            
	BULK INSERT bronze.crm_sales_details
	FROM 'D:\Aayan\Data Analyst\sql-data-warehouse-project\datasets\source_crm\sales_details.csv'
	WITH(
	 FIRSTROW = 2,
	 FIELDTERMINATOR =',', 
	 TABLOCK
	 );
	 SELECT COUNT(*) FROM bronze.crm_sales_details;
	 /*3*/
	TRUNCATE  TABLE bronze.erp_cust_detail;            
	BULK INSERT bronze.erp_cust_detail
	FROM 'D:\Aayan\Data Analyst\sql-data-warehouse-project\datasets\source_erp\CUST_AZ12.csv'
	WITH(
		 FIRSTROW = 2,
		 FIELDTERMINATOR =',', 
		 TABLOCK
	 );
	 SELECT COUNT(*) FROM bronze.erp_cust_detail;
	 /*4*/
	TRUNCATE  TABLE bronze.erp_ltn_detail;            
	BULK INSERT bronze.erp_ltn_detail
	FROM 'D:\Aayan\Data Analyst\sql-data-warehouse-project\datasets\source_erp\LOC_A101.csv'
	WITH(
	 FIRSTROW = 2,
	 FIELDTERMINATOR =',', 
	 TABLOCK
	 );
	 SELECT COUNT(*) FROM bronze.erp_ltn_detail;
	 /*5*/
	TRUNCATE  TABLE bronze.erp_prd_detail;            
	BULK INSERT bronze.erp_prd_detail
	FROM 'D:\Aayan\Data Analyst\sql-data-warehouse-project\datasets\source_erp\PX_CAT_G1V2.csv'
	WITH(
	 FIRSTROW = 2,
	 FIELDTERMINATOR =',', 
	 TABLOCK
	 );
	 SELECT COUNT(*) FROM bronze.erp_prd_detail;
END