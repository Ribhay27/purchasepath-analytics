-- PurchasePath: clean event model

-- Add readable timestamps so events can be ordered within each user session

SELECT
    PARSE_DATE('%Y%m%d', event_date) AS event_date,
    TIMESTAMP_MICROS(event_timestamp) AS event_timestamp,
    event_name,
    user_pseudo_id AS user_id,
    device.category AS device,
    geo.country AS country,

    (
        SELECT value.int_value
        FROM UNNEST(event_params)
        WHERE key = 'ga_session_id'
    ) AS session_id

FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

WHERE
    event_name IN (
        'view_item',
        'add_to_cart',
        'begin_checkout',
        'purchase'
    )

ORDER BY
    user_id,
    session_id,
    event_timestamp

LIMIT 100;
