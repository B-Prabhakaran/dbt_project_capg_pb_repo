{% macro pb_stage_creation(args) %}
    {% set var  %}
create or replace stage pb_stage 
url = 's3://capgmarch/'
storage_integration = capg_int
file_format = EXCITING 

    {% endset %}
    {{ log("CREATE STAGE IN SF:",info=true)}}
    {% do run_query(var) %}
{% endmacro %}
