
{{ config (materialized='incremental', unique_key='SALES_ID')}}

select S.*,extract(year from order_date) as order_year,extract(month from order_date) as order_month from DEV.RAW_DATA.SALES S
{% if is_incremental() %}
-- this filter will only be applied on an incremental run
where order_date > (select max(order_date) from {{this}})
{% endif %}
