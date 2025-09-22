CREATE SCHEMA IF NOT EXISTS hw3

use hw3;
-- 1 вибрати всі стовпчики (За допомогою wildcard “*”) з таблиці products
SELECT * FROM hw3.products;
-- 1 вибрати тільки стовпчики name, phone з таблиці shippers
SELECT name, phone FROM hw3.shippers;

-- 2 знайти середнє, максимальне та мінімальне значення стовпчика price таблички products
SELECT AVG(price), MIN(price), MAX(price) FROM products;

-- 3 обрати унікальні значення колонок category_id та price таблиці products
-- за спаданням значення price та виберіть тільки 10 рядків
SELECT DISTINCT category_id, price FROM products
ORDER BY price DESC
LIMIT 10;

-- 4 знайти кількість продуктів (рядків), які знаходиться в цінових межах від 20 до 100
SELECT price FROM products
WHERE price BETWEEN 20 AND 100;

SELECT COUNT(*) AS total_products
FROM products
WHERE price BETWEEN 20 AND 100;

-- 5 знайти кількість продуктів (рядків) та середню ціну (price) у кожного постачальника (supplier_id)
SELECT supplier_id, COUNT(*), AVG(price) FROM products
GROUP BY supplier_id;
