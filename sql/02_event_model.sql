-- PurchasePath: clean event model

-- Flatten the GA4 fields needed for session-level funnel analysis

WITH base_events AS (
    SELECT
        PARSE_DATE('%Y%m%d', event_date) AS event_date,
        TIMESTAMP_MICROS(event_timestamp) AS event_timestamp,
        event_name,
        user_pseudo_id AS user_id,

        (
            SELECT value.int_value
            FROM UNNEST(event_params)
            WHERE key = 'ga_session_id'
        ) AS session_id,

        device.category AS device,
        geo.country AS country,
        traffic_source.source AS source,
        traffic_source.medium AS medium,
        ecommerce.transaction_id AS transaction_id,
        ecommerce.purchase_revenue AS purchase_revenue

    FROM
        `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

    WHERE
        event_name IN (
            'session_start',
            'view_item',
            'add_to_cart',
            'begin_checkout',
            'add_shipping_info',
            'add_payment_info',
            'purchase'
        )
),

clean_events AS (
    SELECT
        *,
        CONCAT(
            user_id,
            '_',
            CAST(session_id AS STRING)
        ) AS session_key
    FROM
        base_events
)

SELECT *
FROM clean_events
ORDER BY
    user_id,
    session_key,
    event_timestamp
LIMIT 100;
