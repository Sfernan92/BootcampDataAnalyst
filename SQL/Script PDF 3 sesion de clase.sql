SELECT order_id, amount,
    CASE
        WHEN amount >= 100 THEN 'Alto'
        WHEN amount >= 60 THEN 'Medio'
        ELSE 'Bajo'
    END AS ticket
FROM orders
ORDER BY order_id;


-- P1. 1. Clasifica pedidos en alto (>=100) y resto.

SELECT order_id, amount,
    CASE
        WHEN amount >= 100 THEN 'Alto'
        ELSE 'resto'
    END AS ticket
FROM orders
ORDER BY order_id;

-- 2.Crea tres tramos: <60, 60–99.99, >=100.

SELECT order_id, amount,
    CASE
        WHEN amount >= 100 THEN 'Tramo 1'
        WHEN amount >= 60 THEN 'Tramo 2'
        ELSE 'Tramo 3'
    END AS ticket
FROM orders
ORDER BY order_id;

-- 3. Etiqueta clientes con y sin correo (detectar ausencia)

SELECT customer_id, email,
    CASE
        WHEN email IS NULL THEN 'Sin correo'
        ELSE 'Con correo'
    END AS contacto
FROM customers
ORDER BY customer_id;

-- KPIs de pedidos pagados
SELECT COUNT(*) AS pedidos, SUM(amount) AS ventas,
AVG(amount) AS ticket_medio
FROM orders 
WHERE order_status = 'paid';

-- Extremos
SELECT MIN(amount) AS minimo, MAX(amount) AS maximo
FROM orders 
WHERE order_status = 'paid';

-- Contar ausencias
SELECT COUNT(*) AS clientes, COUNT(email) AS correos
FROM customers;

-- Para calcular clientes sin correo
SELECT COUNT(*) AS clientes,
       COUNT(email) AS correos,
       COUNT(*) - COUNT(email) AS sin_correo -- restamos las dos consultas anteriores para ver los que no tienen correo
FROM customers;

-- P2. 1. Cuenta todos los pedidos y solo los pagados.
SELECT COUNT(*) AS pedidos
FROM orders
WHERE order_status = 'paid';

--  Calcula suma, media, mínimo y máximo de los pagados.
SELECT COUNT(*) AS pedidos,
       SUM(amount),
       AVG(amount),
       MIN(amount),
       MAX(amount)
FROM orders
WHERE order_status = 'paid';

-- Compara COUNT(*) y COUNT(email) en customers.
SELECT COUNT(*) AS total_clientes,
       COUNT(email) AS con_correo,
       COUNT(*) - COUNT(email) AS sin_correo
FROM customers;

-- Explica el denominador de AVG.
SELECT COUNT(*) AS pedidos,
       SUM(amount) AS ventas,
       AVG(amount) AS ticket_medio
FROM orders
WHERE order_status = 'paid';
    --1. ¿Cuál es el numerador de esta operación? Numerador es SUM
	--2. ¿Cuál es el denominador? es COUNT
	--3. ¿Por qué dividimos entre 6 y no entre los 15 pedidos originales? Porque son los pedidos pagados que devuelve where
	--4. Si uno de los seis pedidos pagados tuviera NULL en la columna amount, ¿entre cuánto dividiría AVG(amount)? no coge el nulo al tener especificado la columna en el count
	--5. En ese último supuesto, ¿qué devolverían COUNT(*) y COUNT(amount)? count* si coge el nulo, count amount no

-- Ventas por región
SELECT region, COUNT(*) AS pedidos, SUM(amount) AS ventas
FROM orders 
WHERE order_status = 'paid'
GROUP BY region 
ORDER BY ventas DESC, region;

--Clientes por región
SELECT region, COUNT(*) AS pedidos,
COUNT(DISTINCT customer_id) AS clientes
FROM orders 
GROUP BY region 
ORDER BY region;


