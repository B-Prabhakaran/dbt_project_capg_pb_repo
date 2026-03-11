{% macro pb_snowpipe(args) %}

{% set pb_snowpipe %}

create or replace pipe capg_snow_pipe 
  auto_ingest = true
  as
copy into AWS_SF 
from @PB_STAGE
file_format = EXCITING

{% endset %}
{{ log("SNOWPIPE:", info=true)}}
{{  run_query(pb_snowpipe) }}

{% endmacro %}