# Cuaderno de prácticas — sesión 01

**Regla de trabajo:** escribe una predicción breve antes de ejecutar cada consulta. No uses `JOIN`, `GROUP BY`, `ORDER BY` ni `LIMIT`: se estudiarán después. Guarda tus respuestas en `mis_consultas.sql`.

## P1 · Explorar la base (parejas, 20 min)
1. Abre `orders`. Indica qué representa **una fila**.

Cada fila representa un pedido. 

2. Identifica los campos `order_id`, `customer_id`, `region`, `amount`, `order_status`. ¿Cuáles son números, textos o identificadores?

order_id y customer_id son números enteros que funcionan como identificadores. region y order_status son textos. amount es un número que representa el importe en euros.

3. Busca las filas con `order_id` 101 y 102. ¿Pertenecen al mismo cliente? ¿Es un error que se repita `customer_id`?

Los dos pedidos tienen customer_id = 1, pertenecen al mismo cliente, en este caso es Ana. Es normal que se repita porque un cliente puede realizar varios pedidos.

4. Abre `customers`. Dibuja en papel una relación entre una fila de `customers` y varias de `orders`.

<p align="center">
  <img src="image.png" alt="Descripción de la imagen">
</p>

5. Explica por qué `amount` no indica cuántos productos tiene un pedido.

`amount` mide dinero. Dos pedidos con el mismo importe pueden contener distintas cantidades de productos, dependiendo del precio de cada uno.

## P2 · Seleccionar columnas (30 min)
**Ejemplo acompañado**
```sql
SELECT order_id, amount
FROM orders;
```
**Ahora te toca (HECHO: consultar archivo "mis_consultas")**
1. Muestra `order_id` y `order_status`.
2. Muestra `order_id`, `region` y `amount`.
3. Renombra `amount` como `importe_euros`.
4. Calcula un 5% hipotético del importe y llámalo `recargo_simulado`. Incluye también `order_id` y `amount`.
5. En una frase, explica la diferencia entre seleccionar una columna y calcular una columna:
- Seleccionar una columna muestra un valor que ya existe. Calcular una columna genera un valor para cada fila mediante una expresión. AS le da un nombre a la columna en el resultado. Para comprobar el cálculo, el pedido 101 tiene un importe de 120, así que su recargo simulado debe ser 6.



## P3 · Filtrar pedidos (35 min)
**Ejemplo acompañado**
```sql
SELECT order_id, amount
FROM orders
WHERE amount >= 100;
```
**Ahora te toca (HECHO: consultar archivo "mis_consultas")**
1. Muestra los pedidos cuyo estado sea `paid`.
2. Muestra los pedidos de región `Norte`.
3. Muestra los pedidos con importe inferior a 60 €.
4. Muestra los pedidos `paid` de importe superior a 100 €.
5. Muestra los pedidos pendientes o cancelados que tengan importe de al menos 50 €. Usa paréntesis.
6. Explica cuál de las consultas anteriores necesita `OR` y por qué:
- La consulta P3.5 necesita OR porque acepta dos estados posibles. Los paréntesis agrupan esos estados y hacen que el mínimo de 50 € se aplique a ambos. Usa comillas simples con textos como 'paid' y 'Norte'. Los importes son números y se escriben directamente.

## Reto final individual (25 min)
La persona responsable de Atención al Cliente necesita **identificador, cliente, estado e importe** de pedidos de la región `Sur`, con estado `pending` e importe >= 60. Da un alias claro al importe.

**Entrega:** consulta, número de resultados y dos frases de interpretación y posible utilidad.

**(HECHO: consultar archivo "mis_consultas")**:

- Encontré 3 pedidos pendientes en la región Sur con un importe de al menos 60 euros.
- Atención al Cliente puede usar el listado para identificar a qué clientes contactar y hacer seguimiento de esos pedidos.

## Autocomprobación
- [x] Puedo decir qué representa cada fila.
- [x] Todas mis consultas se ejecutan sin error.
- [x] Sé cuándo usar comillas simples.
- [x] Distingo `AND` de `OR`.
- [x] Puedo justificar mi selección de columnas y filtros.
