create view gold.fact_sales as

select  
sd.sls_ord_num as order_number,
pr.product_key,
dc.customey_key as customer_key,
sd.sls_order_dt as order_date,
sd.sls_ship_dt as ship_date	,
sd.sls_due_dt as due_date,
sd.sls_sales as sales_amount,
sd.sls_quantity as quantity,
sd.sls_price as Price

from silver.crm_sales_details sd
left join gold.dim_products pr
on sd.sls_prd_key = pr.product_number

left join gold.dim_customers dc on
sd.sls_cust_id = dc.customer_id

select * from gold.fact_sales



select * from gold.fact_sales f
left join gold.dim_products p
on p.product_key = f.product_key
where p.product_key is null