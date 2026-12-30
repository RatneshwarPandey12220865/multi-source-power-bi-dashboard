-- The same checks as the dashboard, for the PostgreSQL tables only.
SELECT 'Duplicate order keys' AS check_name, count(*) - count(DISTINCT order_id) AS issues FROM olist.orders
UNION ALL SELECT 'Duplicate order item keys', count(*) - count(DISTINCT (order_id, order_item_id)) FROM olist.order_items
UNION ALL SELECT 'Duplicate customer keys', count(*) - count(DISTINCT customer_id) FROM olist.customers
UNION ALL SELECT 'Delivered orders with no delivery date', count(*) FROM olist.orders WHERE order_status = 'delivered' AND order_delivered_customer_date IS NULL
UNION ALL SELECT 'Orders with no items', count(*) FROM olist.orders o WHERE NOT EXISTS (SELECT 1 FROM olist.order_items i WHERE i.order_id = o.order_id)
UNION ALL SELECT 'Items with no order', count(*) FROM olist.order_items i WHERE NOT EXISTS (SELECT 1 FROM olist.orders o WHERE o.order_id = i.order_id)
UNION ALL SELECT 'Orders with no customer', count(*) FROM olist.orders o WHERE NOT EXISTS (SELECT 1 FROM olist.customers c WHERE c.customer_id = o.customer_id);
