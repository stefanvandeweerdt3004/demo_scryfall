{{
    config(
        materialized='incremental',
        unique_key='id'
    )
}}


with cards as (
    select id, name, set_name, loaded_at, current_timestamp() as updated_at from {{ source('card', 'scryfall_cards') }}
    {% if is_incremental() %}
        where loaded_at > (select max(loaded_at) from {{ this }})
    {% endif %}
)
select * from cards