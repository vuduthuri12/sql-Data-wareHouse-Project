select substring(cid,4,len(cid)) as cid,bdate,gen from bronze.erp_cust_az12

select bdate from bronze.erp_cust_az12

where bdate < '1924-01-01' or bdate >getdate()
select * from silver.crm_cust_info

select distinct case when gen in ('F','Female') then 'Female'
    when gen in ('M','Male') then 'Male'
else 'n/a'
end as gen from bronze.erp_cust_az12

select distinct gen from silver.erp_cust_az12
select * from silver.erp_cust_az12