{% macro pb_storedproc(args) %}

    {% set sqls %}

  CREATE OR REPLACE PROCEDURE pb_proc()
     RETURNS STRING
     LANGUAGE SQL
     AS
     $$
     DECLARE
       row_count INT;
     BEGIN
       SELECT COUNT(*) INTO row_count FROM {{ ref('dim_listing_cleansed') }};
       RETURN 'Row count in : ' || row_count;
     END;
     $$

{% endset %}

    {{ log("creating stored PROC:: ", info=true) }}
    {{ run_query(sqls) }}

{% endmacro %}