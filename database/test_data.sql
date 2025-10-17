-- database/test_data.sql

\c shop;

-- Вставка категорий
INSERT INTO categories (name, parent_id) VALUES
('Бытовая техника', NULL),
('Компьютеры', NULL),
('Стиральные машины', 1),
('Холодильники', 1),
('Телевизоры', 1),
('Ноутбуки', 2),
('Моноблоки', 2),
('однокамерные', 4),
('двухкамерные', 4),
('17"', 6),
('19"', 6);

-- Вставка товаров
INSERT INTO nomenclature (name, quantity, price, category_id) VALUES
('Samsung WW60J32', 15, 29999.99, 3),
('LG F2J3NS0W', 8, 34999.50, 3),
('Bosch KGN39VW', 12, 45999.00, 8),
('Indesit DF 5200 W', 5, 23999.99, 9),
('Sony KD-55X81J', 20, 59999.00, 5),
('Dell Inspiron 15', 25, 45999.00, 10),
('HP Pavilion 17', 18, 52999.00, 11),
('Apple iMac 24"', 10, 129999.00, 7);

-- Вставка клиентов
INSERT INTO clients (name, address) VALUES
('Иван Петров', 'Москва, ул. Ленина, д. 10, кв. 25'),
('Мария Сидорова', 'Санкт-Петербург, Невский пр., д. 45'),
('Алексей Козлов', 'Екатеринбург, ул. Мира, д. 15, кв. 8');

-- Вставка заказов
INSERT INTO orders (client_id, total_amount) VALUES
(1, 75998.99),
(2, 129999.00),
(1, 45999.00);

-- Вставка позиций заказов
INSERT INTO order_items (order_id, nomenclature_id, quantity, price) VALUES
(1, 1, 1, 29999.99),  -- Стиральная машина
(1, 6, 1, 45999.00),  -- Ноутбук
(2, 8, 1, 129999.00), -- iMac
(3, 3, 1, 45999.00);  -- Холодильник