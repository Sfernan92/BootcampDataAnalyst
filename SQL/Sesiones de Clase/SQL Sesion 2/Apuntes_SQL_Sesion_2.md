# 📘 SQL · Sesión 2 | Buscar, ordenar y detectar datos ausentes

**Diapositivas 1–33** · DBeaver y SQLite · `tienda.db`

Atención al Cliente necesita saber qué pedidos atender primero y qué clientes carecen de correo. Para resolverlo, separa tres decisiones **¿qué filas me interesan?, ¿en qué orden las necesito?, ¿qué información falta?**

<a id="indice"></a>

## 🧭 Índice de consulta

| Quiero… | Ir a | Diapositivas |
|---|---|---|
| Recordar la sintaxis y elegir tabla | [01 · Chuleta rápida](#inicio) | 1–5, 31–33 |
| Buscar por importe, región, nombre o fecha | [02 · BETWEEN, IN y LIKE](#filtros) | 6–11 |
| Practicar los cuatro filtros | [03 · P1 resuelta](#p1) | 12 |
| Ordenar, desempatar y limitar filas | [04 · ORDER BY y LIMIT](#orden) | 13–16 |
| Obtener valores o parejas sin repetir | [05 · DISTINCT](#distintos) | 17–18 |
| Crear listas de prioridad | [06 · P2 resuelta](#p2) | 19–20 |
| Entender datos ausentes | [07 · NULL y COALESCE](#null) | 21–26 |
| Comprobar qué datos faltan | [08 · P3 resuelta](#p3) | 27 |
| Resolver la petición de Atención al Cliente | [09 · Reto individual](#reto) | 28 |
| Repasar y corregir errores | [10 · Autoevaluación](#repaso) | 29–33 |

> **Cómo usar estos apuntes.** Lee primero el enunciado de cada práctica. Predice las columnas y las filas, escribe tu consulta y después compara con la solución propuesta. Los resultados indicados proceden del PDF o se deducen de sus ejemplos. Una tabla que muestra cinco filas puede representar un resultado mayor.

<a id="inicio"></a>

## 01 · ⚡ Chuleta rápida

| Cuando te pidan… | Escribe… | Qué hace |
|---|---|---|
| Mostrar dos columnas | `SELECT order_id, amount` | Elige qué ves. |
| Consultar pedidos | `FROM orders` | Indica de dónde salen los datos. |
| Solo los pendientes | `WHERE order_status = 'pending'` | Conserva las filas que cumplen la condición. |
| Cumplir dos requisitos | `AND` | Ambos deben ser verdaderos. |
| Admitir alternativas | `OR` | Basta con que una sea verdadera. |
| Entre dos importes | `amount BETWEEN 60 AND 100` | Incluye los dos extremos. |
| Una de varias regiones | `region IN ('Norte', 'Este')` | Comprueba si el valor pertenece a la lista. |
| Un nombre que empieza por A | `customer_name LIKE 'A%'` | Busca un patrón de texto. |
| Los importes más altos primero | `ORDER BY amount DESC` | Ordena de mayor a menor. |
| Como máximo tres filas | `LIMIT 3` | Recorta el resultado. |
| Regiones sin repetir | `SELECT DISTINCT region` | Conserva una fila por región. |
| Solo ausencias | `email IS NULL` | Detecta un valor ausente. |
| Solo valores registrados | `email IS NOT NULL` | Excluye los nulos. |
| Mostrar un aviso si falta el correo | `COALESCE(email, 'Sin correo') AS contacto` | Devuelve el primer valor no nulo y da nombre a la columna. |

### 🗂️ Elige la tabla según la pregunta

| Tabla | Granularidad original | Campos que aparecen en los ejemplos |
|---|---|---|
| `orders` | Un pedido por fila | `order_id` (identificador), `amount` (importe), `order_date` (fecha), `region` (región), `order_status` (estado) |
| `customers` | Un cliente por fila | `customer_id` (identificador), `customer_name` (nombre), `email` (correo) |

**Granularidad** significa qué representa una fila. En los datos de clase hay 15 pedidos. En un listado de regiones únicas, cada fila representa una región y solo aparecen 4.

### 🔎 Lee una consulta de principio a fin

```sql
SELECT order_id, amount AS importe  -- Columnas que quiero ver
FROM orders                         -- Tabla de origen
WHERE order_status = 'pending'      -- Primer requisito
  AND amount >= 60                  -- Segundo requisito
ORDER BY amount DESC, order_id ASC  -- Importe y desempate
LIMIT 3;                            -- Como máximo tres filas
```

Para razonar, empieza por `FROM`. Busca los pedidos, filtra los pendientes de al menos 60, identifica las columnas de salida, ordena y conserva los tres primeros. `AS importe` cambia el encabezado mostrado. El nombre original sigue siendo `amount`.

- **Añadir una columna** al `SELECT` normal aporta más información por fila. Con `DISTINCT` puede cambiar también el número de filas.
- **Añadir una condición con `AND`** mantiene o reduce el número de filas. Si todas cumplían ya la condición, el recuento no cambia.

### ✍️ Símbolos y equivalencias con Java

| SQL | Cómo leerlo |
|---|---|
| `=`, `<>` | Igual y distinto. Para comparar valores en SQL usamos `=`. |
| `>`, `<`, `>=`, `<=` | Mayor, menor, mayor o igual, menor o igual. |
| `AND` / `OR` | Equivalentes conceptuales de «y» / «o» en Java. SQL también admite resultados desconocidos cuando falta un valor. |
| `'Norte'`, `'2026-12-03'` | Texto y fechas de este conjunto entre comillas simples. Los importes numéricos se escriben como `60` o `75.50`. |
| `,` | Separa columnas, valores de una lista o criterios de orden. Evita la coma justo antes de `FROM`. |
| `( )` | Agrupan condiciones, listas y argumentos de funciones. |
| `;` y `--` | Fin de sentencia y comentario de una línea. `--` se parece a `//` en Java. |
| `_` | En `order_id` separa palabras. Dentro de un patrón `LIKE` representa un carácter. |

<a id="filtros"></a>

## 02 · 🔍 ML04 | Tres formas de buscar

### A · BETWEEN para un intervalo

```sql
SELECT order_id, amount
FROM orders
WHERE amount BETWEEN 60 AND 100;
```

La condición equivale a `amount >= 60 AND amount <= 100`. El `AND` de `BETWEEN` separa los dos límites y forma parte del intervalo.

| Importe de prueba | 59.99 | 60 | 75 | 100 | 100.01 |
|---|---|---|---|---|---|
| ¿Entra? | No | Sí | Sí | Sí | No |

**Diapositivas 7–8.** Salen 6 pedidos. El 106 vale 60 y el 111 vale 100. Ambos aparecen. Sin `ORDER BY` el orden de las filas puede variar.

### B · IN para una lista de opciones

```sql
SELECT order_id, region
FROM orders
WHERE region IN ('Norte', 'Este');
```

El pedido entra si su región coincide con cualquiera de los dos valores. Equivale a `region = 'Norte' OR region = 'Este'`. La diapositiva 9 indica 6 filas.

**Diferencia clave.** `IN (60, 100)` acepta únicamente esos dos importes. `BETWEEN 60 AND 100` acepta también 75, 85 y todos los valores intermedios.

Al combinar alternativas y requisitos, encierra las alternativas entre paréntesis o utiliza `IN`. Por ejemplo, `order_status = 'pending' AND region IN ('Sur', 'Norte')` exige el estado pendiente en ambas regiones.

### C · LIKE para un patrón de texto

```sql
SELECT customer_id, customer_name
FROM customers
WHERE customer_name LIKE 'A%';
```

La diapositiva 10 devuelve una fila, Ana (cliente 1). El porcentaje puede representar **cero o más caracteres**. El guion bajo representa **exactamente uno**.

| Patrón | Pregunta | Ejemplo que encaja |
|---|---|---|
| `'A%'` | ¿Empieza por A? | Ana |
| `'%a'` | ¿Termina en a? | Carla |
| `'%ru%'` | ¿Contiene ru? | Bruno |
| `'A_a'` | ¿Tiene tres caracteres, empieza por A y acaba en a? | Ana |
| `'%@example.com'` | ¿Acaba exactamente en ese dominio? | ana@example.com |

**Error frecuente.** `email = '%@example.com'` buscaría el texto literal con el signo de porcentaje. Utiliza `LIKE` para que funcione el comodín.

### D · Fechas con BETWEEN

```sql
SELECT order_id, order_date
FROM orders
WHERE order_date BETWEEN '2026-12-03' AND '2026-12-05';
```

El formato de la sesión es **AAAA-MM-DD**, sin hora. El orden año, mes y día permite comparar estas fechas como texto cuando se respeta el mismo formato. Entran los días 3, 4 y 5 completos. La diapositiva 11 indica 6 filas.

<a id="p1"></a>

## 03 · 📝 P1 resuelta | Buscar registros

**Diapositiva 12 · 20 minutos.** Antes de leer cada solución, decide si buscas un intervalo, una lista o un patrón.

#### 1 · Pedidos entre 75 y 110 euros, incluidos

```sql
SELECT order_id, amount
FROM orders
WHERE amount BETWEEN 75 AND 110;
```

Controla los extremos con los pedidos 102 (75) y 109 (110). Los dos deben entrar.

#### 2 · Pedidos de Sur u Oeste

```sql
SELECT order_id, region
FROM orders
WHERE region IN ('Sur', 'Oeste');
```

Un pedido puede pertenecer a cualquiera de las dos regiones. Usar `region = 'Sur' AND region = 'Oeste'` exigiría que una región tuviese dos valores simultáneos.

#### 3 · Clientes cuyo nombre empieza por B

```sql
SELECT customer_id, customer_name
FROM customers
WHERE customer_name LIKE 'B%';
```

El porcentaje va después de B. El cliente Bruno debe aparecer.

#### 4 · Pedidos del 4 al 6 de diciembre de 2026

```sql
SELECT order_id, order_date
FROM orders
WHERE order_date BETWEEN '2026-12-04' AND '2026-12-06';
```

**Explicación para la entrega.** El límite inferior se compara con `>=` y el superior con `<=`. Así entran tanto el día 4 como el 6 y también el 5.

<a id="orden"></a>

## 04 · 🥇 ML05 | Ordenar, desempatar y limitar

### Los cinco pedidos de mayor importe

```sql
SELECT order_id, amount
FROM orders
ORDER BY amount DESC, order_id ASC
LIMIT 5;
```

1. `amount DESC` coloca primero los importes más altos.
2. `order_id ASC` solo decide el orden de los pedidos que empatan en importe. Si empatan 102 y 110, sale primero 102. `ASC` es la dirección por defecto.
3. `LIMIT 5` devuelve como máximo cinco pedidos. Si hay menos, devuelve los disponibles.

| Puesto | order_id | amount |
|---:|---:|---:|
| 1 | 107 | 200.00 |
| 2 | 110 | 150.00 |
| 3 | 114 | 130.00 |
| 4 | 101 | 120.00 |
| 5 | 109 | 110.00 |

### Los tres pendientes más caros

```sql
SELECT order_id, amount
FROM orders
WHERE order_status = 'pending'
ORDER BY amount DESC, order_id ASC
LIMIT 3;
```

**Diapositivas 15–16.** De 15 pedidos, 6 están pendientes. Ordenar esos 6 conserva las 6 filas. El límite deja 3.

| order_id | amount |
|---:|---:|
| 110 | 150.00 |
| 102 | 75.00 |
| 115 | 65.00 |

> ⚠️ `LIMIT 3` por sí solo fija cuántas filas pueden salir. Para saber **cuáles** deben salir, añade `ORDER BY` y un desempate que permita identificar una sola fila en cada posición.

<a id="distintos"></a>

## 05 · 🧩 DISTINCT y granularidad

### Una fila por región

```sql
SELECT DISTINCT region
FROM orders
ORDER BY region;
```

La diapositiva 17 devuelve **4 filas** en orden alfabético → Este, Norte, Oeste y Sur.

### Una fila por pareja de región y estado

```sql
SELECT DISTINCT region, order_status
FROM orders
ORDER BY region, order_status;
```

La diapositiva 18 devuelve **10 filas**. Entre las primeras aparecen estas combinaciones.

| region | order_status |
|---|---|
| Este | cancelled |
| Este | paid |
| Este | pending |
| Norte | paid |
| Norte | pending |

**¿Por qué aparece Este tres veces?** `DISTINCT` compara la fila completa seleccionada. Cambiar el estado produce otra pareja. Si añades un `order_id` único a la selección, cada pedido volverá a ser distinguible. Ninguna de estas consultas borra registros de `orders`.

<a id="p2"></a>

## 06 · 📝 P2 resuelta | Construir prioridades

**Diapositivas 19–20 · 30 minutos.** Decide primero si quieres conservar pedidos individuales o ver valores únicos.

#### 1 · Todos los pedidos, del más barato al más caro

```sql
SELECT order_id, amount
FROM orders
ORDER BY amount ASC, order_id ASC;
```

Los 15 pedidos siguen presentes. Si dos importes coinciden, aparece primero el identificador menor.

#### 2 · Los cinco pedidos pagados de mayor importe

```sql
SELECT order_id, amount
FROM orders
WHERE order_status = 'paid'
ORDER BY amount DESC, order_id ASC
LIMIT 5;
```

Cambia `'pending'` por `'paid'` para buscar pagados. El límite se aplica a los pedidos que cumplen ese filtro. El ejemplo de la diapositiva 14 incluye todos los estados, así que su lista de identificadores no sirve como solución de este ejercicio.

#### 3 · Estados distintos en orden alfabético

```sql
SELECT DISTINCT order_status
FROM orders
ORDER BY order_status ASC;
```

Cada fila representa un estado. Incluir el identificador del pedido alteraría la granularidad.

#### 4 · Combinaciones distintas de región y estado

```sql
SELECT DISTINCT region, order_status
FROM orders
ORDER BY region ASC, order_status ASC;
```

**Explicación para la entrega.** El identificador resuelve los empates de importe en las dos primeras consultas. En la última salida se obtienen 10 parejas únicas. Primero se ordenan por región y, dentro de cada región, por estado.

<a id="null"></a>

## 07 · 📭 ML06 | Información ausente

**Diapositivas 21–26.** La completitud indica si están disponibles los datos que necesitamos. Para contactar por correo necesitamos una dirección registrada. Comprobar que hay un valor es el primer paso.

| Valor | Qué sabemos | ¿Cumple `IS NULL`? |
|---|---|---|
| `NULL` | El valor falta o se desconoce. | Sí |
| `0` | Conocemos el número y vale cero. | No |
| `''` | Hay una cadena de longitud cero. | No |
| `'NULL'` | Hay un texto de cuatro letras. | No |

### ¿Por qué falla `email = NULL`?

Comparar con un valor desconocido mediante `=` da un resultado desconocido. `WHERE` solo conserva las condiciones verdaderas. Usa `email IS NULL` para localizar ausencias y `email IS NOT NULL` para buscar valores registrados.

### Mostrar un aviso con COALESCE

```sql
SELECT customer_id,
       COALESCE(email, 'Sin correo') AS contacto
FROM customers
WHERE customer_id IN (1, 6);
```

1. `IN (1, 6)` selecciona los dos clientes del ejemplo.
2. `COALESCE` lee sus argumentos de izquierda a derecha y devuelve el primero que no sea `NULL`.
3. `AS contacto` pone nombre a la columna resultante.

| customer_id | contacto |
|---:|---|
| 1 | ana@example.com |
| 6 | Sin correo |

El cliente 6 sigue teniendo `NULL` en la tabla. El aviso solo aparece en el resultado. Si el correo contuviera `''`, la función devolvería esa cadena vacía.

> ⚠️ **Importes desconocidos.** Sustituir un importe ausente por cero equivale a afirmar que sabemos cuánto vale. Eso puede cambiar una media. Antes de reemplazarlo, aclara qué significa la ausencia.

<a id="p3"></a>

## 08 · 📝 P3 resuelta | Auditoría de completitud

**Diapositiva 27 · 35 minutos.** Los dos primeros ejercicios recuperan los ejemplos de las diapositivas 22 y 23.

#### 1 · Localizar clientes sin correo

```sql
SELECT customer_id, customer_name, email
FROM customers
WHERE email IS NULL;
```

**1 fila.** Fátima, con identificador 6, carece de correo registrado.

#### 2 · Localizar clientes con correo registrado

```sql
SELECT customer_id, customer_name
FROM customers
WHERE email IS NOT NULL
ORDER BY customer_id;
```

**6 filas.** La diapositiva 23 enseña cinco. El filtro confirma que existe un valor, aunque no garantiza que sea una dirección válida.

#### 3 · Buscar correos terminados en @example.com

```sql
SELECT customer_id, customer_name, email
FROM customers
WHERE email LIKE '%@example.com'
ORDER BY customer_id;
```

El comodín inicial acepta distintos nombres de usuario. Al acabar el patrón en `.com`, no se permiten caracteres posteriores. El PDF confirma al menos el correo de Ana, sin mostrar el recuento completo de esta búsqueda.

#### 4 · Mostrar a todos los clientes con un aviso

```sql
SELECT customer_id, customer_name,
       COALESCE(email, 'Sin correo') AS contacto
FROM customers
ORDER BY customer_id;
```

**7 filas** deducidas de los dos primeros ejercicios. Al quitar el filtro de identificadores de la diapositiva 25, aparecen los seis clientes con correo y la clienta sin correo.

#### 5 · Comprobar si existen pedidos sin importe

```sql
SELECT order_id, amount
FROM orders
WHERE amount IS NULL
ORDER BY order_id;
```

Si la consulta devuelve cero filas, ningún pedido tiene `amount` nulo. Si devuelve filas, sus identificadores permiten localizar los pedidos que hay que revisar.

| Consulta | Filas de referencia |
|---|---|
| Sin correo | 1 |
| Con correo registrado | 6 |
| Dominio @example.com | Por comprobar en DBeaver |
| Todos con columna contacto | 7 |
| Importe ausente | Por comprobar en DBeaver |

**Interpretación.** En estos datos, una de las siete personas no tiene correo registrado. Mostrar «Sin correo» facilita revisar el listado, pero sigue faltando una dirección para contactar con ella.

<a id="reto"></a>

## 09 · 🎯 Reto individual | Atención al Cliente

**Diapositiva 28 · 25 minutos.** Priorizar hasta tres pedidos pendientes de Sur o Norte, con importes entre 60 y 150 euros, y localizar los clientes sin correo. El reto se resuelve sin `JOIN` ni agregaciones.

### Traducción del enunciado

| Petición | Decisión SQL |
|---|---|
| Pendientes | `order_status = 'pending'` |
| Sur o Norte | `region IN ('Sur', 'Norte')` |
| De 60 a 150, incluidos | `amount BETWEEN 60 AND 150` |
| Cumplir los tres requisitos | Unirlos mediante `AND` |
| Los más caros primero | `ORDER BY amount DESC` |
| Orden estable al empatar | `order_id ASC` como segundo criterio |
| Hasta tres | `LIMIT 3` |

### Consulta 1 · Pedidos prioritarios

```sql
SELECT order_id AS pedido,
       customer_id AS cliente,
       amount AS importe
FROM orders
WHERE order_status = 'pending'
  AND region IN ('Sur', 'Norte')
  AND amount BETWEEN 60 AND 150
ORDER BY amount DESC, order_id ASC
LIMIT 3;
```

Para mostrar al cliente sin unir tablas, la solución supone que `orders` contiene `customer_id`. La diapositiva 28 pide «cliente» pero no detalla el nombre de ese campo en `orders`.

**Comprobación.** Aplica los filtros antes del límite. Si partes solo de los tres primeros pendientes de la diapositiva 15, podrías descartar uno de otra región y dejar fuera otro pedido válido. El resultado final puede contener de 0 a 3 filas. El PDF no muestra el recuento exacto de esta combinación de filtros.

### Consulta 2 · Clientes sin correo

```sql
SELECT customer_id, customer_name
FROM customers
WHERE email IS NULL
ORDER BY customer_id;
```

**1 fila** según la diapositiva 22, con el identificador 6 y el nombre Fátima. Esta consulta revisa a todos los clientes. Por sí sola no indica si Fátima hizo alguno de los pedidos prioritarios.

### Dos conclusiones para la entrega

1. **Prioridad.** Tras ejecutar la primera consulta, completa «Cumplen los criterios y aparecen en la lista ___ pedidos. El primero es el pedido ___, con ___ €». Si no hay filas, indica que ningún pedido cumple todos los criterios.
2. **Contacto.** Fátima carece de correo registrado. Para contactar con ella por esa vía, Atención al Cliente tendrá que obtener su dirección.

<a id="repaso"></a>

## 10 · ✅ Autoevaluación y errores frecuentes

**Diapositivas 29–33.** Tapa la columna de respuestas e intenta explicarlas con tus palabras.

| Pregunta de salida | Respuesta breve |
|---|---|
| ¿Qué diferencia hay entre `BETWEEN` e `IN`? | El primero cubre un intervalo cerrado. El segundo admite los valores indicados en una lista. |
| ¿Por qué usar un orden con `LIMIT`? | El límite fija el máximo de filas. El orden y el desempate determinan cuáles ocupan los primeros puestos. |
| ¿Qué representa una fila tras `SELECT DISTINCT region`? | Una región distinta. |
| ¿Por qué falla `email = NULL`? | La comparación devuelve desconocido. Para detectar ausencias se utiliza `IS NULL`. |
| ¿Qué modifica `COALESCE`? | El valor que se muestra en la consulta. Los datos originales se conservan. |

### Si el resultado te sorprende…

| Síntoma | Qué revisar |
|---|---|
| Faltan 60 o 100 en el intervalo | Comprueba si usaste `>` o `<` en vez de incluir los extremos. |
| No aparece ningún pedido al buscar dos regiones | Usa `IN` o `OR` para las alternativas. |
| Salen pedidos de otro estado | Agrupa las opciones de región y exige el estado con `AND`. |
| El listado cambia cuando hay empates | Añade el identificador como segundo criterio de orden. |
| Siguen apareciendo regiones repetidas | Revisa todas las columnas del `SELECT DISTINCT`. |
| El aviso de ausencia no sustituye un texto vacío | `COALESCE` solo salta valores `NULL`. |

### Antes de entregar

- [ ] Puedo explicar qué pregunta de negocio resuelve cada consulta.
- [ ] He comprobado las columnas, la granularidad y los extremos del filtro.
- [ ] Si pido los primeros registros, he definido el orden y el desempate.
- [ ] He anotado el número total de filas y distinguido las muestras parciales.
- [ ] Puedo explicar las ausencias sin sustituir información desconocida por datos inventados.
- [ ] He guardado las consultas sin modificar las tablas originales.

[↑ Volver al índice](#indice) · [Continuar con los apuntes de la sesión 3](../../Sesiones%20de%20Clase/SQL%20Sesion%203/Apuntes_SQL_Sesion_3.md)
