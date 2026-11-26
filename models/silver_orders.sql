SELECT
id,
date(date_format(created_at,'yyyy-MM-dd')) as created_date,
user_id,
product_id,
quantity,
unit_price,
(quantity*unit_price) as amount
FROM 
{{  ref('bronze_orders') }}