-- E-commerce Sales Analytics
-- Revenue includes paid, shipped, and completed orders; cancelled and pending
-- orders are excluded. All revenue uses the price captured on each order line.

-- 1. Monthly revenue and order count.
WITH monthly AS (
    SELECT date_trunc('month', o.ordered_at)::date AS month,
           count(DISTINCT o.order_id) AS orders,
           sum(oi.quantity * oi.unit_price) AS revenue
    FROM orders AS o
    JOIN order_items AS oi USING (order_id)
    WHERE o.status IN ('paid', 'shipped', 'completed')
    GROUP BY 1
)
SELECT month,
       orders,
       revenue,
       round(revenue / NULLIF(orders, 0), 2) AS average_order_value,
       round(100 * (revenue - lag(revenue) OVER (ORDER BY month))
             / NULLIF(lag(revenue) OVER (ORDER BY month), 0), 2) AS revenue_change_pct
FROM monthly
ORDER BY month;

-- 2. Best-selling products, ranked by units sold among recognized sales.
WITH product_sales AS (
    SELECT p.product_id,
           p.product_name,
           p.category,
           sum(oi.quantity) AS units_sold,
           sum(oi.quantity * oi.unit_price) AS revenue
    FROM products AS p
    JOIN order_items AS oi USING (product_id)
    JOIN orders AS o USING (order_id)
    WHERE o.status IN ('paid', 'shipped', 'completed')
    GROUP BY p.product_id, p.product_name, p.category
)
SELECT dense_rank() OVER (ORDER BY units_sold DESC) AS sales_rank,
       product_name,
       category,
       units_sold,
       revenue
FROM product_sales
ORDER BY sales_rank, product_name;

-- 3. Customer activity and lifetime revenue.
SELECT c.customer_id,
       c.full_name,
       count(DISTINCT o.order_id) FILTER (
           WHERE o.status IN ('paid', 'shipped', 'completed')
       ) AS completed_orders,
       coalesce(sum(oi.quantity * oi.unit_price) FILTER (
           WHERE o.status IN ('paid', 'shipped', 'completed')
       ), 0) AS lifetime_revenue
FROM customers AS c
LEFT JOIN orders AS o USING (customer_id)
LEFT JOIN order_items AS oi USING (order_id)
GROUP BY c.customer_id, c.full_name
ORDER BY lifetime_revenue DESC, c.full_name;

-- 4. Revenue share by product category.
WITH category_sales AS (
    SELECT p.category,
           sum(oi.quantity * oi.unit_price) AS revenue
    FROM products AS p
    JOIN order_items AS oi USING (product_id)
    JOIN orders AS o USING (order_id)
    WHERE o.status IN ('paid', 'shipped', 'completed')
    GROUP BY p.category
)
SELECT category,
       revenue,
       round(100 * revenue / NULLIF(sum(revenue) OVER (), 0), 2) AS revenue_share_pct
FROM category_sales
ORDER BY revenue DESC;

-- 5. Sales channels: orders, revenue, and average order value.
WITH order_totals AS (
    SELECT o.order_id,
           o.sales_channel,
           sum(oi.quantity * oi.unit_price) AS order_total
    FROM orders AS o
    JOIN order_items AS oi USING (order_id)
    WHERE o.status IN ('paid', 'shipped', 'completed')
    GROUP BY o.order_id, o.sales_channel
)
SELECT sales_channel,
       count(*) AS orders,
       sum(order_total) AS revenue,
       round(avg(order_total), 2) AS average_order_value
FROM order_totals
GROUP BY sales_channel
ORDER BY revenue DESC;

