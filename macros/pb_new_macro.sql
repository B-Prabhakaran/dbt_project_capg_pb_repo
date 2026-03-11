{% macro pb_new_macro() %}

    {% set your_name = "Prabha"  %}
        {{ log ("HELLO " ~your_name, info = true )}}
   
    {% set light_colour = "red" %}



    {% if light_colour == "red" %}
        {{log( "PLEASE STOP" , info = true )}}

    {% elif light_colour == "yellow" %}
        {{log( "PLEASE WAIT" , info = true )}}
    
    {% elif light_colour == "green" %}
        {{log( "PLEASE MOVE" , info = true )}}

    {% else  %}
        {{log("INVALID COLOUR", info = true)}}

    {% endif %}
{% endmacro %}