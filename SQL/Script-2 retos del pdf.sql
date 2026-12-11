SELECT order_id, amount
FROM orders o 
WHERE amount BETWEEN 60 AND 100;

-- para que me de los campos de la region norte y este y ignore mayus
SELECT order_id, region
FROM orders o 
WHERE lower(region) IN ('norte')
	OR region like 'Es%';

--P.1 1. Pedidos entre 75 y 110 euros
SELECT order_id, amount
FROM orders
WHERE amount BETWEEN 75 AND 110;

--P.1 2. Pedidos de Sur u Oeste
SELECT order_id, region
FROM orders
WHERE region IN ('Sur', 'Oeste');

--P.1 3. Clientes cuyo nombre empieza por B
SELECT customer_id, customer_name
FROM customers
WHERE customer_name LIKE 'B%';

--P.1 4. Pedidos del 4 al 6 de diciembre de 2026
SELECT order_id, order_date
FROM orders
WHERE order_date BETWEEN '2026-12-04' AND '2026-12-06'
ORDER BY order_date DESC;

--P.2 1. Ordenar los pedidos de menor a mayor importe
SELECT order_id, amount
FROM orders
ORDER BY amount ASC, order_id ASC;

--P.2 2. Obtener los cinco pedidos pagados de mayor importe
SELECT order_id, order_status, amount
FROM orders
WHERE order_status = 'paid'
ORDER BY amount DESC, order_id ASC
LIMIT 5;

--P.2 3. Mostrar los estados distintos en orden alfabético
SELECT DISTINCT order_status
FROM orders
ORDER BY order_status ASC;

--P.2 4.Obtener las combinaciones distintas de región y estado
SELECT DISTINCT region, order_status
FROM orders
ORDER BY region ASC, order_status ASC;

--P.3 1. Clientes sin correo
SELECT customer_id, customer_name, email
FROM customers
WHERE email IS NULL;

--P.3 2. Clientes con correo registrado
SELECT customer_id, customer_name, email
FROM customers
WHERE email IS NOT NULL;

--P.3 3. Correos que terminan en example.com
SELECT customer_id, customer_name, email
FROM customers
WHERE email LIKE '%@example.com';

--P.3 4. Mostrar a todos los clientes con COALESCE
SELECT customer_id, customer_name,
       COALESCE(email, 'Sin correo') AS contacto
FROM customers;

--P.3 5. Comprobar si hay pedidos sin importe
SELECT order_id, amount
FROM orders
WHERE amount IS NULL;