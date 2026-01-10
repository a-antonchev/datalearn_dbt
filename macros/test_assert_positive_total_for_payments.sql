{% test assert_positive_total_for_payments(model, column_name) %}

select
order_id,
sum(amount) as total_amount
{# from {{ ref('stg_stripe__payment') }} #}
from {{ model }}
group by order_id
having sum(amount) < 0

{% endtest %}