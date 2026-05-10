-- Online Shop 🛍️
-- Codédex

-- Best selling items
SELECT products.name, products.price, COUNT(orders.item_id)
FROM orders
JOIN products ON orders.item_id = products.id
GROUP BY products.name
ORDER BY COUNT(orders.item_id) DESC;

-- All orders per customer
SELECT customers.name, orders.item_id, products.name
FROM orders
LEFT JOIN products ON orders.item_id = products.id
LEFT JOIN customers ON orders.customer_id = customers.id;

-- Highest sales days
SELECT date, SUM(price)
FROM orders
JOIN products ON orders.item_id = products.id
GROUP BY date
ORDER BY SUM(price) DESC;
