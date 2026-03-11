{{
  config(
    materialized = 'incremental',
    incremental_strategy = 'insert_overwrite',
    partition_by = {'field':'updated_at','date_type':'date'}
    )
}}


WITH src_hosts
AS
(
  SELECT * FROM {{ ref('src_host') }}
)

SELECT 
*
FROM src_hosts
WHERE host_id is not null


{% if is_incremental() %}
  AND updated_at > (select max(updated_at) from {{ this }})
{% endif %}