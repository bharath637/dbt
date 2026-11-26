select date_format(r.created_at,'yyyy-MM-dd') as review_date ,r.product_id ,product_name, avg(rating) as avg_rating
from {{ ref("bronze_reviews") }} as r
left join {{ ref("silver_products") }} as p on r.product_id = p.id
group by all
