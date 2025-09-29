-- Запустити рекурсивний CTE і додати category_path, щоб побачити ієрархію продуктів.
WITH RECURSIVE
    category_path_cte AS (
        SELECT
            category_id,
            category_name,
            CAST(category_name AS VARCHAR(255)) AS category_path
        FROM
            categories
        WHERE
            parent_id IS NULL
        UNION ALL
        SELECT
            c.category_id,
            c.category_name,
            CAST(
                c.category_name || '/' || cp.category_path AS VARCHAR(255)
            )
        FROM
            categories c
            JOIN category_path_cte cp ON c.parent_id = cp.category_id
    )
    -- Показати таблицю продуктів з category_path. 
SELECT
    p.product_id,
    p.product_name,
    p.price,
    cp.category_path
FROM
    products p
    JOIN category_path_cte cp ON p.category_id = cp.category_id
ORDER BY
    p.product_id;