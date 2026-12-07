{{
    config(
        materialized='view'
    )
}}

SELECT
    PHONE_NUMBER,
    COUNT(*) AS DUP_COUNT

FROM {{ ref('stg_customers') }}

GROUP BY PHONE_NUMBER

HAVING COUNT(*) > 1