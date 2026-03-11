{% macro pb_generic_test_notnull(model,column_name) %}


select * from
 {{ model }}
where {{ column_name }} is  null

{% endmacro %}