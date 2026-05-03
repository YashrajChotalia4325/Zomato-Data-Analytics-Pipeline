WITH staging AS (
    SELECT * FROM {{ ref('stg_zomato') }}
),

final AS (
    SELECT
        name,
        location,
        rest_type,
        cuisines,
        online_order,
        book_table,
        votes,
        approx_cost,
        listed_in_type,
        listed_in_city,
        rating,
        CASE
            WHEN rating >= 4.0 THEN 'Excellent'
            WHEN rating >= 3.5 THEN 'Good'
            WHEN rating >= 3.0 THEN 'Average'
            ELSE 'Poor'
        END AS rating_category,
        CASE
            WHEN online_order = 'Yes' THEN TRUE
            ELSE FALSE
        END AS accepts_online_order,
        CASE
            WHEN book_table = 'Yes' THEN TRUE
            ELSE FALSE
        END AS accepts_booking
    FROM staging
    WHERE rating IS NOT NULL
)

SELECT * FROM final