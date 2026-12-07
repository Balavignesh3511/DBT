select *
from {{ source('raw', 'CUSTOMERS_RAW') }}
limit 10