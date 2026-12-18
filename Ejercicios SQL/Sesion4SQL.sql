--Filtrar grupos
--Regiones con pedidos altos

SELECT region, 
SUM(amount) AS ventas
FROM orders 
WHERE order_status = 'paid'
GROUP BY region HAVING SUM(amount) >= 150
ORDER BY region;

--Clientes recurrentes

SELECT customer_id, COUNT(*) AS pedidos
FROM orders GROUP BY customer_id
HAVING COUNT(*) >= 3 ORDER BY customer_id;


--Clientes que hacen pedidos altos
WHERE amount >= 150 


--Regiones con dos o mas pedidos 
SELECT region,
COUNT(*) AS pedidos -- * = order_id
FROM orders GROUP BY region
HAVING pedidos >= 2 ORDER BY region;




--Regiones con ventas pagadas superiores a 100

SELECT region, 
SUM(amount) AS ventas
FROM orders 
WHERE order_status = 'paid'
GROUP BY region HAVING ventas > 100
ORDER BY region;

--Clientes con 2 o mas pedidos pagados

SELECT customer_id, COUNT(*) AS pedidos,
sum (amount) as ventas
FROM orders 
WHERE order_status = 'paid'
GROUP BY customer_id
HAVING pedidos >= 2 ORDER BY customer_id;

--Relacion fila de items y order id

SELECT COUNT(*) AS filas,
COUNT(DISTINCT order_id) AS ids FROM order_items oi ;

--Cada pedido tiene 2 items

SELECT order_id, COUNT(*) AS lineas
FROM order_items GROUP BY order_id ORDER BY order_id; 

--Agregar nombre de clientes a los pedidos

SELECT orders.order_id, customers.customer_name, orders.amount
FROM orders INNER JOIN customers
ON orders.customer_id = customers.customer_id
ORDER BY orders.order_id;

SELECT o.order_id, i.item_id, i.price
FROM orders o INNER JOIN order_items i
ON o.order_id = i.order_id ORDER BY i.item_id;


SELECT SUM(o.amount) AS suma_duplicada
FROM orders o JOIN order_items i
ON o.order_id = i.order_id;


--Une clientes y pedidos

SELECT orders.order_id, customers.customer_name
FROM orders INNER JOIN customers
ON orders.customer_id = customers.customer_id
ORDER BY orders.order_id;

--Filtra pedidos pagados 

SELECT orders.order_id, customers.customer_name
FROM orders INNER JOIN customers
ON orders.customer_id = customers.customer_id
WHERE order_status = 'paid'
ORDER BY orders.order_id;

--Une pedidos y lineas (order_items)

SELECT orders.order_id, order_items.item_id
FROM orders INNER JOIN order_items
ON orders.order_id = order_items.order_id
ORDER BY orders.order_id;


--Compara número de filas antes y después.
--Clientes y pedidos 15 filas
--Items y pedidos 30 filas 

--Compara SUM(amount) antes y después del JOIN.












