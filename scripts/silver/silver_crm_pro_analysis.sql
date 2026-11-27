select distinct prd_line from silver.crm_prd_info


select count(*) from bronze.crm_prd_info where prd_end_dt< prd_start_dt


select prd_id,
prd_key,
prd_nm,
prd_start_dt,
prd_end_dt,
lead(prd_start_dt) over(partition by prd_key order by prd_start_dt)-1 as prd_end_date
from bronze.crm_prd_info

where prd_key in ('AC-HE-HL-U509-R','AC-HE-HL-U509')


SELECT 
    column_name, 
    data_type 
FROM INFORMATION_SCHEMA.COLUMNS 
WHERE TABLE_SCHEMA = 'silver' 
  AND TABLE_NAME = 'crm_prd_info';


  if OBJECT_ID('silver.crm_prd_info','U') is not null
drop table silver.crm_prd_info;
create table silver.crm_prd_info(
prd_id  INT,
cat_id nvarchar(50),
prd_key Nvarchar(50),
prd_nm nvarchar(50),
prd_cost int,
prd_line nvarchar(59),
prd_start_dt date,
prd_end_dt date,
dwh_create_date datetime2 default getdate()

);


select * from silver.crm_prd_info