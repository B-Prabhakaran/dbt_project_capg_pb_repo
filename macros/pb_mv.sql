{% macro pb_mv(args) %}

    {% set var  %}

create or replace materialized view pb_mv
as 
(
select * from {{ref('dim_host_cleansed') }}
)

    {% endset %}
    {% do run_query(var) %}


{% endmacro %}
