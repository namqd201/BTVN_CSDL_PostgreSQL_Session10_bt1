-- Tạo bảng products
CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price NUMERIC(10, 2) NOT NULL,
    last_modified TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Tạo Hàm (Function) xử lý logic Trigger
-- cho cột last_modified của bản ghi đang được cập nhật.
CREATE OR REPLACE FUNCTION update_last_modified()
RETURNS TRIGGER AS $$
BEGIN
    NEW.last_modified = NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Tạo Trigger gắn Hàm vào bảng products

CREATE TRIGGER trg_update_last_modified
BEFORE UPDATE ON products
FOR EACH ROW
EXECUTE FUNCTION update_last_modified();

-- Chèn dữ liệu mẫu
INSERT INTO products (name, price) VALUES
('Smartphone X', 750.00),
('Smartwatch Y', 250.00);

SELECT * FROM products;

SELECT pg_sleep(1); 

-- UPDATE giá sản phẩm
UPDATE products
SET price = 800.00
WHERE name = 'Smartphone X';

SELECT * FROM products;