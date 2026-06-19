CREATE SCHEMA IF NOT EXISTS bronze;
CREATE SCHEMA IF NOT EXISTS silver;
CREATE SCHEMA IF NOT EXISTS gold;
CREATE SCHEMA IF NOT EXISTS monitoring;


CREATE TABLE bronze.orders_raw (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    data TEXT NOT NULL,
    ingestion_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);











CREATE TABLE bronze.orders_raw (

    order_id VARCHAR PRIMARY KEY,

    customer_id INTEGER,

    product_id INTEGER,

    amount NUMERIC(10,2),

    payment_method VARCHAR(30),

    status VARCHAR(20),

    currency VARCHAR(10),

    order_timestamp TIMESTAMP,

    ingestion_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE public.orders_raw (

    order_id VARCHAR PRIMARY KEY,

    customer_id INTEGER,

    product_id INTEGER,

    amount NUMERIC(10,2),

    payment_method VARCHAR(30),

    status VARCHAR(20),

    currency VARCHAR(10),

    order_timestamp TIMESTAMP,

    ingestion_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);