CREATE TABLE
    customers (
        customer_id INT PRIMARY KEY,
        first_name VARCHAR(255),
        last_name VARCHAR(255),
        address TEXT,
        email VARCHAR(255),
        phone_number VARCHAR(50)
    );

CREATE TABLE
    suppliers (
        supplier_id INT PRIMARY KEY,
        supplier_name VARCHAR(255),
        contact_name VARCHAR(255),
        address TEXT,
        phone_number VARCHAR(50),
        email VARCHAR(255)
    );

CREATE TABLE
    products (
        product_id INT PRIMARY KEY,
        product_name VARCHAR(255),
        category VARCHAR(255),
        price NUMERIC(10, 2),
        supplier_id INT,
        FOREIGN KEY (supplier_id) REFERENCES suppliers (supplier_id)
    );

CREATE TABLE
    orders (
        order_id INT PRIMARY KEY,
        order_date DATE,
        customer_id INT,
        total_price NUMERIC(10, 2),
        FOREIGN KEY (customer_id) REFERENCES customers (customer_id)
    );

CREATE TABLE
    order_items (
        order_item_id INT PRIMARY KEY,
        order_id INT,
        product_id INT,
        quantity INT,
        price_at_purchase NUMERIC(10, 2),
        FOREIGN KEY (order_id) REFERENCES orders (order_id) ON DELETE CASCADE,
        FOREIGN KEY (product_id) REFERENCES products (product_id)
    );

CREATE TABLE
    reviews (
        review_id INT PRIMARY KEY,
        product_id INT,
        customer_id INT,
        rating INT,
        review_text TEXT,
        review_date DATE,
        FOREIGN KEY (product_id) REFERENCES products (product_id),
        FOREIGN KEY (customer_id) REFERENCES customers (customer_id)
    );

CREATE TABLE
    shipments (
        shipment_id INT PRIMARY KEY,
        order_id INT,
        shipment_date DATE,
        carrier VARCHAR(255),
        tracking_number VARCHAR(255),
        delivery_date DATE,
        shipment_status VARCHAR(50),
        FOREIGN KEY (order_id) REFERENCES orders (order_id) ON DELETE CASCADE
    );

CREATE TABLE
    payment (
        payment_id INT PRIMARY KEY,
        order_id INT,
        payment_method VARCHAR(255),
        amount NUMERIC(10, 2),
        transaction_status VARCHAR(50),
        FOREIGN KEY (order_id) REFERENCES orders (order_id) ON DELETE CASCADE
    );