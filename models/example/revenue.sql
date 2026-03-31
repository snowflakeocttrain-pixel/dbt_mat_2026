{{ config (materialized='view', alias='revenue_vw') }}

Select  product_name, sum(quantity*unit_price) as Revenue
From raw_data.products inner Join raw_data.sales 
on  (products.product_id=sales.product_id)
group by 1