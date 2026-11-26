SELECT
id,
date_format(created_at,'yyyy-MM-dd') as created_date,
name,
email,
city,
state,
zip
FROM 
{{ ref ('bronze_users') }}