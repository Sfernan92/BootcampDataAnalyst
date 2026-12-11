-- 1. Los tres pedidos pendientes que hay que priorizar
SELECT order_id, customer_id, amount AS importe_euros
FROM orders
WHERE order_status = 'pending'
  AND region IN ('Sur', 'Norte')
  AND amount BETWEEN 60 AND 150
ORDER BY amount DESC, order_id ASC
LIMIT 3;

--2. Clientes sin correo
SELECT customer_id, customer_name
FROM customers
WHERE email IS NULL;

-- El pedido 110 tiene la máxima prioridad por su importe de 150 €. El 102 es el siguiente y pertenece al mismo cliente, así que se pueden revisar ambos pedidos en un mismo contacto.
-- Fátima es la única clienta sin correo registrado. Si Atención al Cliente necesita contactarla, tendrá que buscar otro canal.