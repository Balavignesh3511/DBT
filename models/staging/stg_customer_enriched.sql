{{
    config(
        materialized='view'
    )
}}

SELECT

    c.CUST_ID,
    c.CUSTNAME,
    c.CITY,
    c.STATE,
    c.COUNTRY_CODE,
    co.COUNTRY_NAME,
    c.POSTAL_CODE,
    c.EMAIL_ADDRESS,
    c.PHONE_NUMBER,
    c.YTD_SALES,
    c.SALESREP_ID,
    c.NATIONALITY,
    c.NATIONAL_ID,
    c.LOAD_TIMESTAMP,

    REPLACE(c.CREDITCARD_NUMBER,'0','7')
        AS CREDITCARD_NUMBER,

    c.CREDITCARD_TYPE,

    TRY_TO_DATE(
        c.CREDITCARD_EXP,
        'YY-MON'
    ) AS CREDITCARD_EXPIRY_DATE,

    c.CREDITCARD_CVV

FROM {{ ref('stg_customers_validated') }} c

LEFT JOIN {{ ref('countries') }} co
    ON c.COUNTRY_CODE = co.COUNTRY_CODE

WHERE c.NAME_STATUS = 'VALID'
  AND c.EMAIL_STATUS = 'VALID'