SELECT
  orders.id, orders.date, customers.name, products.name
FROM orders
  JOIN customers ON orders.customer_id = customers.id
  JOIN products ON orders.item_id = products.id
ORDER BY
  orders.date;
