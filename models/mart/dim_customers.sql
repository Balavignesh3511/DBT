{{
    config(
        materialized='incremental',
        incremental_strategy = 'merge',
        unique_key='cust_id'
    )
}}
 
SELECT

    MD5(CUST_ID) AS CUSTOMER_SK,

    CUST_ID,
    CUSTNAME,
    CITY,
    STATE,
    COUNTRY_CODE,
    COUNTRY_NAME,
    POSTAL_CODE,
    EMAIL_ADDRESS,
    PHONE_NUMBER,
    YTD_SALES,
    SALESREP_ID,
    NATIONALITY,
    NATIONAL_ID,
    CREDITCARD_NUMBER,
    CREDITCARD_TYPE,
    CREDITCARD_EXPIRY_DATE,
    CREDITCARD_CVV,
    LOAD_TIMESTAMP

FROM {{ ref('stg_customer_enriched') }}
{% if is_incremental() %}

WHERE LOAD_TIMESTAMP >
(
    SELECT MAX(LOAD_TIMESTAMP)
    FROM {{ this }}
)

{% endif %}


