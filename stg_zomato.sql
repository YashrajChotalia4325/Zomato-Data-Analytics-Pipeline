WITH source AS (
    SELECT * FROM {{ source('raw', 'zomato_restaurants') }}
),

cleaned AS (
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
        TRY_TO_DOUBLE(TRIM(SPLIT_PART(TRIM(rate), '/5', 1))) AS rating
    FROM source
    WHERE name IS NOT NULL
    AND location IS NOT NULL
)

SELECT * FROM cleaned