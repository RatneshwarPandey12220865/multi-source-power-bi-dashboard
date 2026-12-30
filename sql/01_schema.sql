-- Creates the three Olist tables. Keys are not enforced on purpose:
-- the dashboard's quality checks report duplicates and orphans instead.
\set ON_ERROR_STOP on
CREATE SCHEMA IF NOT EXISTS olist;
CREATE TABLE IF NOT EXISTS olist.orders (
  order_id text, customer_id text, order_status text,
  order_purchase_timestamp timestamp, order_approved_at timestamp,
  order_delivered_carrier_date timestamp, order_delivered_customer_date timestamp,
  order_estimated_delivery_date timestamp);
CREATE TABLE IF NOT EXISTS olist.order_items (
  order_id text, order_item_id int, product_id text, seller_id text,
  shipping_limit_date timestamp, price numeric(12,2), freight_value numeric(12,2));
CREATE TABLE IF NOT EXISTS olist.customers (
  customer_id text, customer_unique_id text, customer_zip_code_prefix text,
  customer_city text, customer_state text);
