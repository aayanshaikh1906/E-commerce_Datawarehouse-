SELECT TOP (1000) [cst_id]
      ,[cst_key]
      ,[cst_firstname]
      ,[cst_lastname]
      ,[cst_martial_status]
      ,[cst_gndr]
      ,[cst_create_date]
  FROM [MyDatabase].[bronze].[crm_cust_info]
  ;
  SELECT cst_id,
  COUNT(*)
  FROM bronze.crm_cust_info
  GROUP BY cst_id
  HAVING COUNT(*) > 1 OR cst_id IS NULL