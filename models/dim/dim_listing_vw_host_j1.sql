with
cte_1 as
(
select *  from {{ref('dim_host_cleansed')}}
),
cte_2 as
(
select * from {{ref('dim_listing_cleansed')}}
)
select 
list.listing_id,
list.listing_name,
list.ROOM_TYPE,
list.MINIMUM_NIGHTS,
list.price_str,
list.host_id,
host.host_name,
host.is_superhost as host_is_superhost,
list.CREATED_AT,
greatest(list.UPDATED_AT, host.UPDATED_AT) as UPDATED_AT
FROM 
cte_2 list
left join cte_1 host
on list.host_id=host.host_id 