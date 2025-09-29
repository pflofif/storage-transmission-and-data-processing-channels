-- 1) Створити таблицю categories(category_id, category_name, parent_id) і пропоную додати такі значення(базуючись на вашій таблиці products):
CREATE TABLE
    categories (
        category_id INT PRIMARY KEY,
        category_name VARCHAR(255) NOT NULL,
        parent_id INT,
        CONSTRAINT fk_parent_category FOREIGN KEY (parent_id) REFERENCES categories (category_id)
    );

INSERT INTO
    categories (category_id, category_name, parent_id)
VALUES
    (1, 'Electronics', NULL),
    (2, 'Home & Kitchen', 3),
    (3, 'Furniture', NULL),
    (4, 'Accessories', 3),
    (5, 'Audio', 1),
    (6, 'Office Electronics', 1),
    (7, 'Computer Peripherals', 1);

-- 2) Додати стовпці category_id та parent_id у табличку products і оновити значення.

ALTER TABLE products
ADD COLUMN category_id INT;

ALTER TABLE products
ADD COLUMN parent_id INT;

UPDATE products
SET
    category_id = CASE
        WHEN category = 'Electronics' THEN 1
        WHEN category = 'Home & Kitchen' THEN 2
        WHEN category = 'Furniture' THEN 3
        WHEN category = 'Accessories' THEN 4
        ELSE NULL
    END;

UPDATE products p
SET
    parent_id = (
        SELECT
            c.parent_id
        FROM
            categories c
        WHERE
            c.category_id = p.category_id
    );

ALTER TABLE products
DROP COLUMN category;