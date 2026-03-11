{% snapshot scd_listing_4 %}

{{
    config(
        target_schema= "DBT_DEPLOY_SCHEMA",
        unique_key= "id",
        strategy= 'timestamp',
        updated_at= 'updated_at',
        hard_deletes= 'new_record'
    )
}}


select * from {{ source("RAW_SOURCE_LAYER","LISTINGS") }}



{% endsnapshot %}