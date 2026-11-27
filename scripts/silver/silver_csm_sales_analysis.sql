select nullif(sls_order_dt,0)as sls_order_dt from bronze.crm_sales_details
where sls_order_dt<=0 or len(sls_order_dt)!= 8

select cast(cast(sls_ship_dt as varchar)as date) as sls_ship_dt from bronze.crm_sales_details  

select sls_due_dt from bronze.crm_sales_details where sls_due_dt <= 0 or len(sls_due_dt) != 8

select * from bronze.crm_sales_details where sls_order_dt > sls_ship_dt or sls_order_dt > sls_due_dt


select * from bronze.crm_sales_details


if object_id ('silver.crm_sales_details','U') is not null
drop table silver.crm_sales_details
create table silver.crm_sales_details(
sls_ord_num nvarchar(50),
sls_prd_key nvarchar(50),
sls_cust_id int,
sls_order_dt date,
sls_ship_dt date,
sls_due_dt date,
sls_sales int,
sls_quantity int,
sls_price int,
dh_create_date datetime2 default getdate());


select * from silver.crm_sales_details