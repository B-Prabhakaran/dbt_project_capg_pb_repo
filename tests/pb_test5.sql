select * from {{ ref('dim_listing_cleansed')}}
where listing_id is  null