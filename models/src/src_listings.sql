with cte_1 as
(
select * from 
{{source("RAW_SOURCE_LAYER","LISTINGS")}}
)
select
ID as listing_id,
	LISTING_URL ,
	NAME as listing_name,
	ROOM_TYPE ,
	MINIMUM_NIGHTS ,
	HOST_ID,
	PRICE as price_str,
	CREATED_AT ,
	UPDATED_AT from cte_1