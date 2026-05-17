-- ============================================
-- RETENTION ANALYSIS
-- ============================================

-- Step 1: Customer cohorts

with cohortes as (
    select
        c.customer_unique_id,
        date_trunc(
            'month',
            min(o.order_purchase_timestamp::timestamp)
        )::date as cohorte

    from orders o
    join customers c
        on o.customer_id = c.customer_id
    where o.order_status not in ('canceled', 'unavailable')
    group by c.customer_unique_id
)

select *
from cohortes
order by cohorte;

-- Step 2: Customer activity by month

with cohortes as (
    select
        c.customer_unique_id,
        date_trunc(
            'month',
            min(o.order_purchase_timestamp::timestamp)
        )::date as cohorte
    from orders o
    join customers c
        on o.customer_id = c.customer_id
    where o.order_status NOT IN ('canceled', 'unavailable')
    group by c.customer_unique_id
),

activite as (
    select
        co.customer_unique_id,
        co.cohorte,
        date_trunc(
            'month',
            o.order_purchase_timestamp::timestamp
        )::date AS order_month,

        (
            extract(year from o.order_purchase_timestamp::timestamp) * 12 +
            extract(month from o.order_purchase_timestamp::timestamp)
        )
        -
        (
            extract(year from co.cohorte) * 12 +
            extract(month from co.cohorte)
        ) as periode
    from cohortes co
    join customers c
        on co.customer_unique_id = c.customer_unique_id
    join orders o
        on c.customer_id = o.customer_id
    where o.order_status not in ('canceled', 'unavailable')
)

select *
from activite
order by cohorte, periode;

-- Step 3: Retention table

WITH cohortes AS (

    SELECT

        c.customer_unique_id,

        DATE_TRUNC(
            'month',
            MIN(o.order_purchase_timestamp::timestamp)
        )::date AS cohorte

    FROM orders o

    JOIN customers c
        ON o.customer_id = c.customer_id

    WHERE o.order_status NOT IN ('canceled', 'unavailable')

    GROUP BY c.customer_unique_id
),

activite AS (

    SELECT

        co.customer_unique_id,

        co.cohorte,

        (
            EXTRACT(YEAR FROM o.order_purchase_timestamp::timestamp) * 12 +
            EXTRACT(MONTH FROM o.order_purchase_timestamp::timestamp)
        )
        -
        (
            EXTRACT(YEAR FROM co.cohorte) * 12 +
            EXTRACT(MONTH FROM co.cohorte)
        ) AS periode

    FROM cohortes co

    JOIN customers c
        ON co.customer_unique_id = c.customer_unique_id

    JOIN orders o
        ON c.customer_id = o.customer_id

    WHERE o.order_status NOT IN ('canceled', 'unavailable')
),

retention_brute AS (

    SELECT

        cohorte,

        periode,

        COUNT(DISTINCT customer_unique_id) AS nb_clients

    FROM activite

    GROUP BY cohorte, periode
)

SELECT

    TO_CHAR(cohorte, 'YYYY-MM') AS cohorte,

    periode,

    nb_clients,

    FIRST_VALUE(nb_clients) OVER (
        PARTITION BY cohorte
        ORDER BY periode
    ) AS taille_cohorte,

    ROUND(
        100.0 * nb_clients
        /
        FIRST_VALUE(nb_clients) OVER (
            PARTITION BY cohorte
            ORDER BY periode
        ),
        1
    ) AS retention_pct

FROM retention_brute

ORDER BY cohorte, periode;