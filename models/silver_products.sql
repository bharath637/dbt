SELECT
id,
date_format(created_at,'yyyy-MM-dd') as created_date,
title as product_name,
category,
ean,
vendor,
price
FROM 
{{ ref ('bronze_products') }}