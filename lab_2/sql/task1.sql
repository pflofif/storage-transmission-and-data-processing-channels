-- 1. Вивести Топ-25 товарів за весь час продажу (по сумарній вартості)
SELECT
    p.product_name,
    SUM(oi.quantity * oi.price_at_purchase) AS total_revenue
FROM
    order_items oi
    JOIN products p ON oi.product_id = p.product_id
GROUP BY
    p.product_name
ORDER BY
    total_revenue DESC
LIMIT
    25;

-- 2. Вивести середній чек по місяцях (за допомогою віконної функції)
SELECT DISTINCT
    TO_CHAR (order_date, 'YYYY-MM') AS month,
    AVG(total_price) OVER (
        PARTITION BY
            TO_CHAR (order_date, 'YYYY-MM')
    ) AS average_order_value
FROM
    orders
ORDER BY
    month;