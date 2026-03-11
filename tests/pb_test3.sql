select * from
{{ ref('dim_listing_cleansed') }} l
inner join {{ ref('fct') }} r
using (listing_id)
where l.created_at >= r.date