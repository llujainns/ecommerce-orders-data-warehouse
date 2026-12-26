
CREATE SCHEMA IF NOT EXISTS staging;
CREATE SCHEMA IF NOT EXISTS dw;
DO $$
BEGIN
    IF to_regclass('public.stg_ecommerce_orders') IS NOT NULL
       AND to_regclass('staging.stg_ecommerce_orders') IS NULL THEN
        ALTER TABLE public.stg_ecommerce_orders SET SCHEMA staging;
    END IF;

    IF to_regclass('public.dim_customer') IS NOT NULL
       AND to_regclass('dw.dim_customer') IS NULL THEN
        ALTER TABLE public.dim_customer SET SCHEMA dw;
    END IF;

    IF to_regclass('public.dim_product') IS NOT NULL
       AND to_regclass('dw.dim_product') IS NULL THEN
        ALTER TABLE public.dim_product SET SCHEMA dw;
    END IF;

    IF to_regclass('public.dim_date') IS NOT NULL
       AND to_regclass('dw.dim_date') IS NULL THEN
        ALTER TABLE public.dim_date SET SCHEMA dw;
    END IF;

    IF to_regclass('public.dim_sales_channel') IS NOT NULL
       AND to_regclass('dw.dim_sales_channel') IS NULL THEN
        ALTER TABLE public.dim_sales_channel SET SCHEMA dw;
    END IF;

    IF to_regclass('public.dim_payment_method') IS NOT NULL
       AND to_regclass('dw.dim_payment_method') IS NULL THEN
        ALTER TABLE public.dim_payment_method SET SCHEMA dw;
    END IF;

    IF to_regclass('public.dim_order_status') IS NOT NULL
       AND to_regclass('dw.dim_order_status') IS NULL THEN
        ALTER TABLE public.dim_order_status SET SCHEMA dw;
    END IF;

    IF to_regclass('public.fact_orders') IS NOT NULL
       AND to_regclass('dw.fact_orders') IS NULL THEN
        ALTER TABLE public.fact_orders SET SCHEMA dw;
    END IF;
END $$;

CREATE TABLE IF NOT EXISTS staging.stg_ecommerce_orders (
    order_id          VARCHAR(20),
    order_date        DATE,
    customer_id       VARCHAR(20),
    customer_name     VARCHAR(100),
    customer_segment  VARCHAR(30),
    city              VARCHAR(100),
    country           VARCHAR(100),
    product_id        VARCHAR(20),
    product_name      VARCHAR(150),
    category          VARCHAR(100),
    brand             VARCHAR(100),
    sales_channel     VARCHAR(50),
    payment_method    VARCHAR(50),
    order_status      VARCHAR(30),
    quantity          INTEGER,
    unit_price        NUMERIC(12,2),
    discount_rate     NUMERIC(8,2),
    gross_amount      NUMERIC(12,2),
    discount_amount   NUMERIC(12,2),
    net_sales         NUMERIC(12,2),
    unit_cost         NUMERIC(12,2),
    total_cost        NUMERIC(12,2),
    profit            NUMERIC(12,2)
);

CREATE TABLE IF NOT EXISTS dw.dim_customer (
    customer_key      SERIAL PRIMARY KEY,
    customer_id       VARCHAR(50) UNIQUE NOT NULL,
    customer_name     VARCHAR(150),
    customer_segment  VARCHAR(50),
    city              VARCHAR(100),
    country           VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS dw.dim_product (
    product_key   SERIAL PRIMARY KEY,
    product_id    VARCHAR(50) UNIQUE NOT NULL,
    product_name  VARCHAR(150),
    category      VARCHAR(100),
    brand         VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS dw.dim_date (
    date_key    INT PRIMARY KEY,
    full_date   DATE UNIQUE NOT NULL,
    day         INT,
    month       INT,
    month_name  VARCHAR(20),
    quarter     INT,
    year        INT
);

CREATE TABLE IF NOT EXISTS dw.dim_sales_channel (
    channel_key   SERIAL PRIMARY KEY,
    sales_channel VARCHAR(100) UNIQUE
);

CREATE TABLE IF NOT EXISTS dw.dim_payment_method (
    payment_key    SERIAL PRIMARY KEY,
    payment_method VARCHAR(100) UNIQUE
);

CREATE TABLE IF NOT EXISTS dw.dim_order_status (
    status_key  SERIAL PRIMARY KEY,
    order_status VARCHAR(100) UNIQUE
);

CREATE TABLE IF NOT EXISTS dw.fact_orders (
    order_line_key  SERIAL PRIMARY KEY,
    order_id        VARCHAR(50) NOT NULL,

    date_key        INT REFERENCES dw.dim_date(date_key),
    customer_key    INT REFERENCES dw.dim_customer(customer_key),
    product_key     INT REFERENCES dw.dim_product(product_key),
    channel_key     INT REFERENCES dw.dim_sales_channel(channel_key),
    payment_key     INT REFERENCES dw.dim_payment_method(payment_key),
    status_key      INT REFERENCES dw.dim_order_status(status_key),

    quantity        INT,
    unit_price      DECIMAL(12,2),
    discount_rate   DECIMAL(6,4),
    gross_amount    DECIMAL(12,2),
    discount_amount DECIMAL(12,2),
    net_sales       DECIMAL(12,2),
    unit_cost       DECIMAL(12,2),
    total_cost      DECIMAL(12,2),
    profit          DECIMAL(12,2)
);

SELECT table_schema, table_name
FROM information_schema.tables
WHERE table_schema IN ('staging', 'dw')
  AND table_type = 'BASE TABLE'
ORDER BY table_schema, table_name;

SELECT COUNT(*) AS staging_record_count
FROM staging.stg_ecommerce_orders;
