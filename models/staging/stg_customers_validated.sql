{{
    config(
        materialized='view'
    )
}}

SELECT

    *,

    CASE
        WHEN REGEXP_LIKE(
            CUSTNAME,
            '^[A-Za-z ]+$'
        )
        THEN 'VALID'
        ELSE 'INVALID'
    END AS NAME_STATUS,

    CASE
        WHEN REGEXP_LIKE(
            EMAIL_ADDRESS,
            '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$'
        )
        THEN 'VALID'
        ELSE 'INVALID'
    END AS EMAIL_STATUS

FROM {{ ref('stg_customers') }}