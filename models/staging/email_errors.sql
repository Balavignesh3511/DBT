{{
    config(
        materialized='view'
    )
}}

SELECT *
FROM {{ ref('stg_customers_validated') }}

WHERE EMAIL_STATUS = 'INVALID'