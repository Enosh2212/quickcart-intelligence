-- QuickCart Intelligence database schema
-- Table: quick_commerce_orders

CREATE TABLE quick_commerce_orders (
    order_id VARCHAR(50) PRIMARY KEY,
    customer_id VARCHAR(50) NOT NULL,
    company VARCHAR(100) NOT NULL,
    city VARCHAR(100) NOT NULL,
    order_date DATE NOT NULL,
    order_time TIME,
    category VARCHAR(100),
    product_name VARCHAR(255),
    quantity INT NOT NULL,
    order_value DECIMAL(12, 2) NOT NULL,
    discount_amount DECIMAL(12, 2) DEFAULT 0,
    delivery_time_min INT,
    promised_delivery_time_min INT,
    distance_km DECIMAL(8, 2),
    customer_rating DECIMAL(3, 2),
    payment_method VARCHAR(50),
    order_status VARCHAR(50) NOT NULL
);

-- Optional indexes for faster analysis on common filter and grouping columns.
CREATE INDEX idx_quick_orders_company ON quick_commerce_orders (company);
CREATE INDEX idx_quick_orders_city ON quick_commerce_orders (city);
CREATE INDEX idx_quick_orders_date ON quick_commerce_orders (order_date);
CREATE INDEX idx_quick_orders_status ON quick_commerce_orders (order_status);
