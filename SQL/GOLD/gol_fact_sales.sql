CREATE VIEW gold.facts_sales AS 
SELECT
    sl.sls_ord_num,
    gp.product_NO_key,
    gc.customer_NO__key,
    sl.sls_order_dt,
    sl.sls_ship_dt,
    sl.sls_due_dt,
    sl.sls_sales,
    sl.sls_price,
    sl.sls_quantity

FROM silver.crm_sales_details sl

LEFT JOIN gold.dim_products gp
    ON sl.sls_prd_key = gp.Product_key

LEFT JOIN gold.dim_customers gc
    ON sl.sls_cust_id = gc.customer_id;



