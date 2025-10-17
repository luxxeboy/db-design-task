-- database/queries.sql

\c shop;

-- 2.1. Сумма товаров по клиентам
SELECT 
    c.name AS client_name,
    COALESCE(SUM(oi.quantity * oi.price), 0) AS total_amount
FROM clients c
LEFT JOIN orders o ON o.client_id = c.id
LEFT JOIN order_items oi ON oi.order_id = o.id
GROUP BY c.id, c.name
ORDER BY total_amount DESC;

-- 2.2. Количество дочерних элементов первого уровня
SELECT 
    parent.name AS category_name,
    COUNT(child.id) AS direct_children_count
FROM categories parent
LEFT JOIN categories child ON child.parent_id = parent.id
GROUP BY parent.id, parent.name
ORDER BY parent.name;

-- Дополнительные полезные запросы (покажут понимание)

-- Полное дерево категорий с уровнями
WITH RECURSIVE category_tree AS (
    SELECT 
        id,
        name,
        parent_id,
        1 as level,
        name as path
    FROM categories 
    WHERE parent_id IS NULL
    
    UNION ALL
    
    SELECT 
        c.id,
        c.name,
        c.parent_id,
        ct.level + 1,
        ct.path || ' → ' || c.name
    FROM categories c
    JOIN category_tree ct ON c.parent_id = ct.id
)
SELECT * FROM category_tree ORDER BY path;

-- Товары с категориями (для проверки)
SELECT 
    n.name as product_name,
    n.price,
    n.quantity,
    c.name as category_name
FROM nomenclature n
JOIN categories c ON n.category_id = c.id
ORDER BY c.name, n.name;