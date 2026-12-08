{{
    config(
        materialized='incremental',
        unique_key='cust_id',
        incremental_strategy='merge'
    )
}}
WITH source_data AS (

    SELECT *
    FROM {{ source('raw', 'CUSTOMERS_RAW') }}
    {% if is_incremental() %}

WHERE LOAD_TIMESTAMP >
(
    SELECT MAX(LOAD_TIMESTAMP)
    FROM {{ this }}
)

{% endif %}

),

dedup AS (

    SELECT *

    FROM source_data

    QUALIFY ROW_NUMBER() OVER (
        PARTITION BY CUST_ID
        ORDER BY LOAD_TIMESTAMP DESC
    ) = 1

)

SELECT

    CUST_ID,
    TRIM(CUSTNAME) AS CUSTNAME,
    CITY,
    STATE,
    COUNTRY_CODE,
    POSTAL_CODE,
    EMAIL_ADDRESS,
    PHONE_NUMBER,
    YTD_SALES,
    SALESREP_ID,
    NATIONALITY,
    NATIONAL_ID,
    CREDITCARD_NUMBER,
    CREDITCARD_TYPE,
    CREDITCARD_EXP,
    CREDITCARD_CVV,
    LOAD_TIMESTAMP 

FROM dedup

/*cust_id remove dup,trim space COUNTRY_NAME*/