with sets as (
    select id, code, name, set_type, card_count from {{ source('set', 'scryfall_sets') }}
    where set_type <> 'token'
    and card_count > 0
)
select * from sets