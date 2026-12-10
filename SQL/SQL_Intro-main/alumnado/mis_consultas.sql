-- SESIÓN 01 · Escribe aquí tus consultas

-- P1.3
-- Predicción: veré dos filas, una por cada pedido que he pedido buscar.
SELECT order_id, customer_id
FROM orders
WHERE order_id IN (101, 102);

-- Predicción: veré una fila con el nombre del cliente 1, para ver que cliente es, nos saldrá el nombre.
SELECT customer_id, customer_name
FROM customers
WHERE customer_id = 1;

-- P2.1 · Identificador y estado
SELECT order_id, order_status
FROM orders;

-- P2.2 · Identificador, región e importe
SELECT order_id, region, amount
FROM orders;

-- P2.3 · Mostrar el importe con un nombre más claro
SELECT amount AS importe_euros
FROM orders;

-- P2.4 · Calcular un recargo hipotético del 5 %
SELECT order_id, amount, amount * 0.05 AS recargo_simulado
FROM orders;

-- P3.1 · Pedidos pagados
SELECT *
FROM orders
WHERE order_status = 'paid';

-- P3.2 · Pedidos de la región Norte
SELECT *
FROM orders
WHERE region = 'Norte';

-- P3.3 · Pedidos por debajo de 60 euros
SELECT *
FROM orders
WHERE amount < 60;

-- P3.4 · Pedidos pagados por encima de 100 euros
SELECT *
FROM orders
WHERE order_status = 'paid' AND amount > 100;

-- P3.5 · Pendientes o cancelados con importe de al menos 50 euros
SELECT *
FROM orders
WHERE (order_status = 'pending' OR order_status = 'cancelled')
  AND amount >= 50;

-- Reto final

-- Predicción: saldrán únicamente pedidos del Sur que sigan pendientes
-- y tengan un importe de 60 euros o más.
SELECT order_id, customer_id, order_status, amount AS importe_euros
FROM orders
WHERE region = 'Sur'
  AND order_status = 'pending'
  AND amount >= 60;

-- Encontré 3 pedidos pendientes en la región Sur con un importe de al menos 60 euros.
-- Atención al Cliente puede usar el listado para identificar a qué clientes contactar y hacer seguimiento de esos pedidos.
