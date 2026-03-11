{{
    config(materialized='view',alias='pb_vw_sample',schema='new_schema')

}}


with cte_1 as
(
select * from 
{{ref("src_listings")}}
)
select
listing_id,
LISTING_URL,
listing_name,
ROOM_TYPE ,
CASE WHEN MINIMUM_NIGHTS = 0 THEN 1 ELSE MINIMUM_NIGHTS END as MINIMUM_NIGHTS,
HOST_ID,
replace(price_str,'$','') as price_str,
created_at,
updated_at
from
cte_1