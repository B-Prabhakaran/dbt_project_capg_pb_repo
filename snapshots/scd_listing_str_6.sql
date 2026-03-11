{% snapshot scd_listing_str_6 %}

{{
    config(
        target_schema= "DBT_DEPLOY_SCHEMA",
        unique_key= "id",
        strategy= 'check',
        check_cols= 'all',
        dbt_valid_to_current="to_date('9999-12-31')",
        hard_deletes= 'invalidate'
    )
}}


select * from {{ source("RAW_SOURCE_LAYER","LISTINGS") }}



{% endsnapshot %}