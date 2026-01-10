with
    source as (select * from {{ source('stripe', 'payment') }}),
    renamed as (
        select
            {{ adapter.quote("id") }} as {{ adapter.quote("payment_id") }},
            {{ adapter.quote("order_id") }},
            {{ adapter.quote("payment_method") }},
            {{ adapter.quote("status") }},
            {{ adapter.quote("amount") }} / 100 as {{ adapter.quote("amount") }},  -- convert to dollars
            {{ adapter.quote("created_at") }}

        from source
    )
select *
from renamed
