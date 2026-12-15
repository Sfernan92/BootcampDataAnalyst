# 📘 SQL · Sesión 3 | Clasificar y resumir datos

**Apuntes de las diapositivas 1–18** · SQLite en DBeaver · Base de datos `tienda.db`

> **Para orientarte antes de escribir SQL**, pregúntate qué representa una fila al empezar y qué quieres que represente al terminar. Esa diferencia te ayuda a decidir si necesitas filtrar, clasificar o resumir.

<a id="indice"></a>

## 🧭 Índice de consulta

| Quiero… | Ir a |
|---|---|
| Recordar qué instrucción usar | [01 · Chuleta rápida](#chuleta) |
| Elegir la tabla y entender las claves | [02 · Tablas y granularidad](#tablas) |
| Entender el orden de ejecución | [03 · Anatomía de una consulta](#orden) |
| Clasificar importes y detectar errores en los límites | [04 · CASE WHEN](#case) |
| Distinguir un nulo de un texto vacío | [05 · NULL](#nulos) |
| Repasar los tres ejercicios de categorías | [06 · Práctica P1](#p1) |
| Calcular ventas, media y extremos | [07 · Funciones de agregación](#metricas) |
| Saber qué cuenta cada COUNT | [08 · Conteos y ausencias](#conteos) |
| Consultar las soluciones y las conclusiones | [09 · Práctica P2](#p2) |
| Revisar una consulta antes de entregarla | [10 · Validación](#validacion) |

<a id="chuleta"></a>

## 01 · ⚡ Chuleta rápida

| Si el enunciado dice… | Usa | Ejemplo |
|---|---|---|
| «Muestra estas columnas» | `SELECT` | `SELECT order_id, amount` |
| «De la tabla de pedidos» | `FROM` | `FROM orders` |
| «Solo los pagados» | `WHERE` | `WHERE order_status = 'paid'` |
| «Clasifica» o «asigna una etiqueta» | `CASE` | `CASE WHEN amount >= 100 THEN 'Alto' ELSE 'Resto' END` |
| «Llama a la columna…» | `AS` | `SUM(amount) AS ventas` |
| «De mayor a menor» | `ORDER BY … DESC` | `ORDER BY amount DESC` |
| «De menor a mayor» | `ORDER BY … ASC` | `ORDER BY order_id ASC` |
| «Sin correo registrado» | `IS NULL` | `email IS NULL` |
| «Con correo no nulo» | `IS NOT NULL` | `email IS NOT NULL` |
| «Cuántos pedidos» | `COUNT(*)` | Una fila por pedido en `orders` |
| «Cuántos clientes diferentes han comprado» | `COUNT(DISTINCT customer_id)` | Cuenta cada identificador no nulo una vez |
| «Total, media, mínimo y máximo» | `SUM`, `AVG`, `MIN`, `MAX` | `AVG(amount) AS ticket_medio` |

### ✍️ Cómo leer los símbolos

| Símbolo | Significado |
|---|---|
| `,` | Separa elementos del `SELECT`. La última expresión va sin coma. |
| `;` | Cierra una sentencia. Permite separar varias consultas en un archivo. |
| `( )` | Contienen el argumento de una función, como `amount` en `SUM(amount)`. |
| `*` | En `SELECT *` pide todas las columnas. En `COUNT(*)` cuenta filas. Entre números multiplica. |
| `' '` | Las comillas simples delimitan texto, como `'paid'`. Los nombres de columnas y los números de estos ejemplos van sin ellas. |
| `=`, `<>` | Igual y distinto. En SQL usamos `=` para comparar. |
| `>`, `<`, `>=`, `<=` | Mayor, menor, mayor o igual, menor o igual. El signo `=` incluye el límite. |
| `+`, `-`, `*`, `/` | Suma, resta, multiplicación y división. |
| `--` | Comentario hasta el final de la línea, como `//` en Java. |
| `_` | Separa palabras en nombres como `ticket_medio`. Esta convención se llama *snake_case*. |

Escribir `SELECT` y `FROM` en mayúsculas facilita la lectura. Las etiquetas conservan la escritura que elijas, así que `'Alto'` y `'alto'` producen textos distintos.

<a id="tablas"></a>

## 02 · 🗂️ Tablas, claves y granularidad

**Diapositivas 1–5.** SQL es el lenguaje con el que escribes las consultas. DBeaver es el programa desde el que las ejecutas. SQLite es el motor que procesa las instrucciones sobre el archivo `tienda.db`.

El reto de la sesión es averiguar qué pedidos y regiones aportan más valor. Hasta la diapositiva 18 trabajamos con pedidos individuales y con el resumen global de ventas pagadas. El desglose por región queda para el siguiente bloque.

| Tabla | ¿Qué representa una fila? | Columnas que usamos |
|---|---|---|
| `orders` | Un pedido | `order_id` (pedido), `customer_id` (cliente), `amount` (importe), `order_status` (estado), `region` (región) |
| `customers` | Un cliente | `customer_id` (cliente), `email` (correo) |

- Una **fila** es un registro. Una **columna** describe una característica de cada registro.
- Una **clave primaria** (PK) identifica de forma única una fila. En pedidos, `order_id` identifica el pedido.
- Una **clave foránea** (FK) relaciona una fila con otra tabla. En el modelo de la sesión, `orders.customer_id` identifica al cliente que hizo el pedido. Puede repetirse porque un cliente puede realizar varios pedidos. Es una relación **uno a muchos**.
- La **granularidad** es lo que representa cada fila. Si un cliente realiza cinco pedidos, hay cinco filas de pedidos y un único cliente distinto.

> 💡 Para elegir la tabla, piensa en la pregunta. Para clasificar importes necesitas `orders.amount`. Para detectar clientes sin correo necesitas `customers.email`. El punto se lee como «columna de esta tabla».

<a id="orden"></a>

## 03 · 🔎 Anatomía de una consulta

```sql
SELECT order_id, amount       -- Qué columnas quiero ver
FROM orders                   -- De dónde salen
WHERE order_status = 'paid'   -- Qué filas se incluyen
ORDER BY amount DESC;         -- En qué orden se muestran
```

**Orden de escritura** → `SELECT` → `FROM` → `WHERE` → `ORDER BY`.

**Orden lógico para entender esta consulta**

1. `FROM orders` parte de 15 pedidos.
2. `WHERE` conserva los 6 pedidos pagados.
3. `SELECT` muestra el identificador y el importe de cada uno.
4. `ORDER BY amount DESC` coloca primero el importe más alto. Si omites la dirección se aplica `ASC`.

Resultado esperado según los datos de la sesión → **6 filas y 2 columnas**. Cambiar el orden de las filas no cambia cuántas hay.

### Tres maneras de trabajar con las mismas filas

| Operación | Pregunta | Efecto |
|---|---|---|
| Filtrar con `WHERE` | ¿Qué filas entran? | Excluye las que no cumplen la condición. |
| Clasificar con `CASE` en el `SELECT` | ¿Qué etiqueta recibe cada fila? | Calcula un valor por fila. |
| Agregar con `COUNT`, `SUM` o `AVG` | ¿Cómo resumo todas las filas que entran? | Sin agrupaciones, devuelve una fila global. |

<a id="case"></a>

## 04 · 🏷️ CASE WHEN y el orden de las condiciones

**Diapositivas 6–10.** Si vienes de Java, piensa en una cadena `if / else if / else`. En SQL, `CASE` es una expresión que devuelve un valor. En este ejemplo devuelve texto para cada pedido.

```sql
SELECT order_id, amount,
       CASE
           WHEN amount >= 100 THEN 'Alto'
           WHEN amount >= 60  THEN 'Medio'
           ELSE 'Bajo'
       END AS ticket
FROM orders
ORDER BY order_id;
```

| Palabra | Qué hace |
|---|---|
| `CASE` | Abre la expresión. |
| `WHEN` | Plantea una condición. Puedes escribir varias. |
| `THEN` | Devuelve el valor de la primera condición verdadera. |
| `ELSE` | Recoge lo restante. Si lo omites y ninguna condición se cumple, el resultado es `NULL`. |
| `END` | Cierra la expresión. |
| `AS ticket` | Da nombre a la columna calculada del resultado. La tabla original se conserva. |

### Cómo seguir el recorrido de cada pedido

La diapositiva 8 muestra estas cuatro filas de las quince que devuelve la consulta.

| Pedido | Importe | ¿≥ 100? | ¿≥ 60? | ticket |
|---:|---:|---|---|---|
| 101 | 120.00 | Sí | Ya se decidió | Alto |
| 102 | 75.00 | No | Sí | Medio |
| 103 | 49.99 | No | No | Bajo |
| 104 | 85.00 | No | Sí | Medio |

**¿Por qué 75 es Medio?** Al llegar al segundo `WHEN` ya sabemos que el importe está por debajo de 100. Solo falta comprobar si alcanza 60.

### ⚠️ Un error de lógica que SQL no detecta

```sql
-- Ejemplo deliberadamente incorrecto para estos tramos
SELECT order_id, amount,
       CASE
           WHEN amount >= 60  THEN 'Medio'
           WHEN amount >= 100 THEN 'Alto'
           ELSE 'Bajo'
       END AS ticket
FROM orders;
```

La consulta se ejecuta, pero 120 ya cumple `>= 60`. Se queda en Medio y ningún importe llega a Alto. Es un **error de lógica**. Olvidar `END` sería un **error de sintaxis**.

**Regla para límites sucesivos de una misma columna** · Con `>=` o `>` comprueba primero los límites altos. Con `<` o `<=` empieza por los bajos. Si varias condiciones pueden cumplirse, piensa cuál debe ganar.

<a id="nulos"></a>

## 05 · 📭 NULL y los correos ausentes

`NULL` indica ausencia de valor. Para comprobarla usa `IS NULL` o `IS NOT NULL`. La comparación `email = NULL` produce un resultado desconocido y no activa el `THEN`.

| Ejemplo didáctico | ¿Qué contiene? | `IS NULL` | ¿Lo cuenta `COUNT(email)`? |
|---|---|---|---|
| `NULL` | Ausencia de valor | Sí | No |
| `''` | Cadena vacía | No | Sí |
| `' '` | Un espacio | No | Sí |
| `'NULL'` | Cuatro letras | No | Sí |
| `'ana@gmail.com'` | Una dirección escrita | No | Sí |

La lógica de `email IS NULL` se parece a `email == null` en Java. Para invertirla, cambia la condición **y** las etiquetas.

```sql
SELECT customer_id, email,
       CASE
           WHEN email IS NOT NULL THEN 'Con correo'
           ELSE 'Sin correo'
       END AS contacto
FROM customers
ORDER BY customer_id;
```

> **Límite de esta comprobación** · «Con correo» significa que hay un valor no nulo. Una cadena vacía también recibe esa etiqueta. La consulta no verifica que sea posible enviar un mensaje.

<a id="p1"></a>

## 06 · 📝 P1 resuelta | Crear categorías

**Diapositiva 11.** Predice cuántas filas saldrán, ejecuta cada sentencia por separado y explica qué significa el resultado.

### 1 · Alto y resto

```sql
SELECT order_id, amount,
       CASE
           WHEN amount >= 100 THEN 'Alto'
           ELSE 'Resto'
       END AS ticket
FROM orders
ORDER BY order_id;
```

**15 filas y 3 columnas.** Cada pedido conserva su propia fila. Un pedido de exactamente 100 pertenece a Alto porque usamos `>=`.

### 2 · Tres tramos

La [versión con límites descendentes](#case) usa `>=`. Esta variante usa `<` y recorre los límites en sentido inverso.

```sql
SELECT order_id, amount,
       CASE
           WHEN amount < 60  THEN 'Bajo'
           WHEN amount < 100 THEN 'Medio'
           ELSE 'Alto'
       END AS ticket
FROM orders
ORDER BY order_id;
```

**15 filas y 3 columnas.** Comprueba los importes justo a cada lado de los límites.

| Importe de prueba | 59.99 | 60 | 99.99 | 100 |
|---|---|---|---|---|
| Etiqueta esperada | Bajo | Medio | Medio | Alto |

Ambas versiones coinciden para importes numéricos. Si hubiera importes nulos, caerían en el `ELSE` de cada versión. Para distinguirlos, añade `WHEN amount IS NULL THEN 'Sin importe'` antes de comparar cantidades.

### 3 · Clientes con y sin correo

```sql
SELECT customer_id,
       CASE
           WHEN email IS NULL THEN 'Sin correo'
           ELSE 'Con correo'
       END AS contacto
FROM customers
ORDER BY customer_id;
```

**7 filas y 2 columnas**, como en la diapositiva 9. Para comprobar visualmente las etiquetas, añade `email,` justo después de `customer_id,`. Tendrás 3 columnas y seguirán siendo 7 filas.

**Conclusión de negocio.** La clasificación permite localizar pedidos de al menos 100 para analizarlos por separado. El recuento de la diapositiva 16 confirma que hay un cliente sin correo registrado.

<a id="metricas"></a>

## 07 · 📊 Métricas globales y funciones de agregación

**Diapositivas 12–15.** Un KPI es un indicador clave de rendimiento. En esta sesión medimos cuántos pedidos se han pagado, cuánto suman y cuánto vale de media cada pedido pagado.

| Función | Qué devuelve | Resultado para los pedidos pagados del PDF |
|---|---|---:|
| `COUNT(*)` | Número de filas tras filtrar | 6 |
| `SUM(amount)` | Suma de importes | 709.99 |
| `AVG(amount)` | Media de importes | 118.33 aprox. |
| `MIN(amount)` | Importe más bajo | 49.99 |
| `MAX(amount)` | Importe más alto | 200.00 |

### Consulta de la diapositiva 14

```sql
SELECT COUNT(*) AS pedidos,
       SUM(amount) AS ventas,
       AVG(amount) AS ticket_medio
FROM orders
WHERE order_status = 'paid';
```

**Recorrido lógico** · 15 pedidos → 6 pagados → 3 cálculos sobre esas filas → **1 fila con 3 columnas**.

`amount` es la columna de origen. `ventas` es el nombre que damos al resultado de sumar los importes. La coma separa cálculos, de modo que cada expresión genera una columna.

### ¿Entre cuánto divide AVG?

**Media = suma de los importes no nulos ÷ número de importes no nulos.**

En el PDF, 709.99 ÷ 6 = 118.33166… La diapositiva muestra 118.33. DBeaver puede mostrar más decimales porque la consulta no redondea explícitamente.

Si en un supuesto de práctica uno de los seis importes fuera `NULL`, `COUNT(*)` seguiría siendo 6, `COUNT(amount)` sería 5 y `AVG(amount)` usaría la suma de los cinco importes disponibles dividida entre 5. Un importe de **0** sí participa en la media.

### Extremos de la diapositiva 15

```sql
SELECT MIN(amount) AS minimo,
       MAX(amount) AS maximo
FROM orders
WHERE order_status = 'paid';
```

Devuelve una fila con dos importes. Saber que el máximo es 200.00 todavía no identifica qué pedido alcanzó ese valor.

<a id="conteos"></a>

## 08 · 🧮 Qué cuenta cada COUNT

**Diapositivas 16–17.** `COUNT(*)` cuenta las filas que llegan a la función, aunque estén repetidas. Para contar valores diferentes de una columna se añade `DISTINCT`.

| Expresión | Pregunta que responde |
|---|---|
| `COUNT(*)` | ¿Cuántas filas hay después del filtro? |
| `COUNT(email)` | ¿Cuántas tienen un correo no nulo, aunque se repita? |
| `COUNT(DISTINCT email)` | ¿Cuántos correos distintos y no nulos hay? |
| `COUNT(*) - COUNT(email)` | ¿Cuántas filas tienen el correo a `NULL`? |

**Ejemplo de práctica.** Con cinco valores `'ana@gmail.com'`, `NULL`, `''`, `'NULL'` y `'ana@gmail.com'`, los resultados son 5 filas, 4 valores no nulos y 3 valores distintos no nulos. El correo de Ana aparece dos veces.

### El filtro afecta a todos los cálculos

```sql
SELECT COUNT(*) AS clientes,
       COUNT(email) AS correos
FROM customers
WHERE email IS NOT NULL;
```

Con los datos de la diapositiva 16 devuelve **6 y 6**. Al eliminar primero al cliente sin correo, ambos contadores reciben seis filas con un correo no nulo. Para medir cuántos correos faltan en toda la tabla, conserva todas las filas.

<a id="p2"></a>

## 09 · 📝 P2 resuelta | Métricas globales

**Diapositiva 18.** Los resultados de referencia proceden del PDF y de cálculos sobre sus cifras. Cada consulta de esta práctica devuelve **una fila**.

### 1 · Comparar pedidos totales y pagados

```sql
SELECT COUNT(*) AS total_pedidos
FROM orders;

SELECT COUNT(*) AS pedidos_pagados
FROM orders
WHERE order_status = 'paid';
```

La primera consulta cuenta **15** filas y la segunda **6**. Cada una muestra una única columna. Para comprobar la proporción, 6 ÷ 15 × 100 = **40 %**.

### 2 · Resumir los pedidos pagados

```sql
SELECT COUNT(*) AS pedidos,
       SUM(amount) AS ventas_totales,
       AVG(amount) AS ticket_medio,
       MIN(amount) AS importe_minimo,
       MAX(amount) AS importe_maximo
FROM orders
WHERE order_status = 'paid';
```

| pedidos | ventas_totales | ticket_medio | importe_minimo | importe_maximo |
|---:|---:|---:|---:|---:|
| 6 | 709.99 | 118.33 aprox. | 49.99 | 200.00 |

### 3 · Contar clientes y correos ausentes

```sql
SELECT COUNT(*) AS total_clientes,
       COUNT(email) AS con_correo,
       COUNT(*) - COUNT(email) AS sin_correo
FROM customers;
```

| Caso | total_clientes | con_correo | sin_correo |
|---|---:|---:|---:|
| **Datos del PDF, diapositiva 16** | **7** | **6** | **1** |
| Ejemplo hipotético de clase con dos nulos | 7 | 5 | 2 |

Comprueba que **con correo + sin correo = total de clientes**. En SQLite, para calcular la diferencia en ese mismo `SELECT`, repite las funciones. Los alias recién definidos no están disponibles en las demás expresiones de esa lista.

### 4 · Explicar el denominador de AVG

El `WHERE` determina qué pedidos entran en el cálculo. Después, `AVG(amount)` usa como denominador `COUNT(amount)` dentro de ese conjunto. Los seis pedidos pagados del PDF tienen importe, por eso dividimos entre seis.

**Conclusión de negocio para la entrega.** De los 15 pedidos registrados, 6 figuran como pagados (40 %). Suman 709,99, con un importe medio de 118,33 por pedido pagado. Los otros nueve quedan fuera del cálculo de ventas pagadas. Estas cifras por sí solas no indican qué ocurrió con cada uno de ellos.

<a id="validacion"></a>

## 10 · ✅ Antes de entregar una consulta

- [ ] Puedo explicar qué representa cada fila de la tabla y del resultado.
- [ ] He elegido la tabla que contiene las columnas que necesito.
- [ ] He comprobado si el enunciado pide todos los registros o solo algunos.
- [ ] He revisado las comas, las comillas, los alias y el cierre de cada `CASE`.
- [ ] He probado los valores frontera, como 60 y 100, y he pensado qué pasa si hay `NULL`.
- [ ] He comparado el número de filas y columnas con mi predicción.
- [ ] He ejecutado la consulta y puedo explicar el resultado con una frase de negocio.

### Prueba rápida de repaso

| Consulta | Filas que entran al cálculo o selección | Filas que ves | Columnas |
|---|---:|---:|---:|
| `SELECT COUNT(*) FROM orders;` | 15 | 1 | 1 |
| `SELECT COUNT(*) FROM orders WHERE order_status = 'paid';` | 6 | 1 | 1 |
| `SELECT order_id, amount FROM orders WHERE order_status = 'paid';` | 6 | 6 | 2 |

**Para recordar** · `WHERE` decide qué filas participan. `CASE` decide qué valor recibe cada una. Una agregación global resume el conjunto en una fila.

[↑ Volver al índice](#indice)
