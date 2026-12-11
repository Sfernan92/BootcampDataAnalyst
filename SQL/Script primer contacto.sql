-- mi primera select(mentira)
SELECT *
FROM orders o 
WHERE order_id in (101, 102);
--WHERE order_id between 101 and 102;

-- buscamos al cliente 1
SELECT *
FROM customers c 
WHERE c.customer_id = 1;

-- solo las columnas que queremos
SELECT order_id, customer_id, amount AS importe_euros
FROM orders o 

--creamos una columna calculada
SELECT order_id, customer_id, amount, amount * 0.10 AS importe_euros
FROM orders o 

-- probamos where
SELECT order_id, order_status, amount
FROM orders o 
WHERE order_status = 'pending'

-- probamos buscar la columna sin saber el nombre completo con %
SELECT *
FROM orders o 
WHERE order_status like '%end%'

SELECT order_id, order_status, amount
FROM orders o 
WHERE order_status = 'pending'
	or order_status = 'cancelled'
	and amount >= 50;

SELECT order_id, order_status
FROM orders o 
