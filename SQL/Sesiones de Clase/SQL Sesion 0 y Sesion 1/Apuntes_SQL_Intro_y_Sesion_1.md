# 📘 SQL · Introducción y sesión 1 | De la primera tabla a la primera consulta

**Guía conjunta de SQL Intro.pdf y SQL Sesion 1.pdf** · Diapositivas 1–30 · SQLite en DBeaver

Los dos PDF comparten las mismas diapositivas. Aquí se recogen una sola vez, con los ejemplos de clase, soluciones propuestas para las prácticas y comprobaciones para saber si una consulta responde a la pregunta.

> 🎯 **El encargo de Atención al Cliente** consiste en localizar pedidos que requieren revisión. Antes de escribir código, decide qué representa una fila, qué datos quieres ver y qué condiciones debe cumplir cada pedido.

<a id="indice"></a>

## 🧭 Índice de consulta

| Quiero… | Ir a | Diapositivas |
|---|---|---|
| Recordar una palabra o un símbolo | [01 · Chuleta rápida](#chuleta) | 11–22, 28–30 |
| Entender las tablas y las claves | [02 · Modelo de datos](#modelo) | 1–8 |
| Abrir la base y comprobar la relación entre pedidos y clientes | [03 · DBeaver y P1](#p1) | 9–10 |
| Leer una consulta, usar alias y calcular porcentajes | [04 · SELECT, FROM y AS](#select) | 11–14 |
| Practicar la selección de columnas | [05 · P2 resuelta](#p2) | 15–16 |
| Elegir las filas y acertar con los límites | [06 · WHERE y comparadores](#where) | 17–18 |
| Combinar condiciones sin errores | [07 · AND, OR, NOT](#logica) | 19–22 |
| Resolver cinco filtros de pedidos | [08 · P3 resuelta](#p3) | 23–24 |
| Traducir una petición de negocio a SQL | [09 · Reto individual](#reto) | 25 |
| Corregir errores y repasar | [10 · Autoevaluación y glosario](#repaso) | 26–30 |

<a id="chuleta"></a>

## 01 · ⚡ Chuleta rápida

### Una consulta que puedes leer en tres preguntas

```sql
SELECT order_id, amount AS importe_euros
FROM orders
WHERE order_status = 'pending';
```

| Pregunta | Fragmento | Interpretación |
|---|---|---|
| ¿Qué quiero ver? | `SELECT order_id, amount AS importe_euros` | El identificador y el importe con un encabezado más claro. |
| ¿Dónde está? | `FROM orders` | En la tabla de pedidos. |
| ¿Qué filas me interesan? | `WHERE order_status = 'pending'` | Solo las que tienen el estado pendiente. |

**Orden de escritura** → `SELECT` → `FROM` → `WHERE`.

**Orden lógico para razonar** → `FROM` elige el origen → `WHERE` conserva filas → `SELECT` prepara las columnas de salida.

Puedes filtrar por `order_status` sin mostrarlo. El resultado de arriba tiene dos columnas aunque la consulta utiliza tres campos.

### Diccionario de sintaxis

| Código | Cómo leerlo |
|---|---|
| `SELECT *` | Muestra todas las columnas. |
| `SELECT order_id, amount` | Muestra únicamente esos dos campos, en ese orden. |
| `AS importe_euros` | Da un alias al encabezado del resultado. |
| `amount * 0.05` | Multiplica el importe por 0,05 para obtener el 5 %. |
| `WHERE` | Conserva las filas que cumplen la condición. |
| `AND` | Deben cumplirse las dos condiciones. |
| `OR` | Basta con que se cumpla una. También admite que se cumplan ambas. |
| `NOT` | Niega la condición siguiente. |
| `( )` | Agrupan condiciones para controlar cómo se interpretan. |
| `'paid'` | Las comillas simples delimitan texto. Los números se escriben sin comillas. |
| `,` y `;` | La coma separa expresiones. El punto y coma termina la consulta. |
| `--` | Comentario hasta el final de la línea, parecido a `//` en Java. |
| `_` | Separa palabras en nombres como `order_id`. Esta convención se llama *snake_case*. |

**Dos usos del asterisco.** En `SELECT *` pide todas las columnas. Entre dos valores, como en `amount * 0.10`, realiza una multiplicación.

<a id="modelo"></a>

## 02 · 🗂️ ML01 | Tablas, claves y granularidad

### Del CSV y pandas a SQL

| Término | Para qué sirve |
|---|---|
| CSV | Archivo que guarda datos en forma de texto organizado por campos. |
| DataFrame | Estructura de pandas para trabajar con filas y columnas. |
| Base de datos | Organiza información en tablas que pueden relacionarse. |
| `tienda.db` | Archivo de la base de datos de prácticas. |
| SQLite | Motor que interpreta y ejecuta las consultas sobre esta base. |
| DBeaver | Programa desde el que abres la conexión, escribes SQL y revisas resultados. |
| SQL | Lenguaje con el que describes qué información quieres obtener. |

SQL es **declarativo**. Si vienes de Java, piensa en la tarea de revisar una colección de pedidos. En SQL describes qué pedidos te interesan y qué campos quieres ver. El motor decide cómo obtenerlos.

### Cómo leer el extracto de la diapositiva 5

| order_id | customer_id | region | amount |
|---:|---:|---|---:|
| 101 | 1 | Norte | 120.00 |
| 102 | 1 | Sur | 75.00 |
| 103 | 2 | Sur | 49.99 |

- Una **tabla** reúne registros del mismo tipo. Aquí se muestran tres registros de `orders`.
- Una **fila** describe una observación. La segunda corresponde al pedido 102.
- Una **columna** describe una propiedad. `amount` contiene el importe de cada pedido.
- Una **celda** contiene un valor concreto. El importe del pedido 102 es 75.
- La **granularidad** responde a «¿qué representa una fila?». Aquí representa un pedido.

Hay **3 pedidos y 2 clientes distintos** en el extracto. El valor 1 aparece dos veces en `customer_id` porque esa persona hizo dos pedidos.

### Claves y relaciones

| Tabla | Una fila representa… | Qué identifica esa fila |
|---|---|---|
| `customers` | Un cliente | `customer_id` |
| `orders` | Un pedido | `order_id` |
| `order_items` | Una línea de un pedido | Identificador de línea. La diapositiva 8 no especifica su nombre técnico. |

**Clave primaria (PK).** Identifica una fila de forma única. Dos pedidos distintos no pueden compartir el mismo `order_id`.

**Clave foránea (FK).** Hace referencia a una clave de otra tabla. En `orders`, `customer_id` permite saber qué cliente hizo el pedido. Puede repetirse.

```text
customers                         orders
Ana   · customer_id = 1 ──┬───── pedido 101 · 120,00 €
                          └───── pedido 102 ·  75,00 €

Bruno · customer_id = 2 ──────── pedido 103 ·  49,99 €
```

Es una relación **uno a muchos (1:N)**. Cada cliente puede tener varios pedidos y cada pedido puede contener varias líneas de producto.

<a id="p1"></a>

## 03 · 🖥️ DBeaver y P1 | Explorar la base

### Recorrido de la demostración

1. Crea o abre una conexión SQLite en DBeaver y selecciona `tienda.db`.
2. Despliega la conexión y localiza las tablas.
3. Abre los datos de `orders` y compara las filas 101 y 102.
4. Anota el `customer_id` que comparten. Busca ese valor en `customers`.
5. Comprueba el nombre del cliente. El ejemplo de clase lo identifica como Ana.

### 📝 P1 resuelta · 20 minutos

| Pregunta | Respuesta razonada |
|---|---|
| 1. ¿Qué representa una fila de `orders`? | Un pedido completo. El número de filas indica cuántos pedidos hay. |
| 2. ¿Cómo distingo los campos? | `order_id` y `customer_id` identifican entidades, `region` y `order_status` contienen texto y `amount` es una cantidad numérica. |
| 3. ¿Es un error que 101 y 102 compartan cliente? | Es correcto. Son pedidos diferentes de Ana. |
| 4. ¿Cómo dibujo la relación? | Dibuja una rama desde Ana hacia 101 y otra hacia 102, como en el esquema anterior. |
| 5. ¿Por qué el importe no indica el número de productos? | Un pedido de 120 € podría contener una unidad de 120 € o dos de 60 €. El importe por sí solo no permite distinguirlos. |

> 💡 Un identificador puede estar escrito con números y seguir siendo una etiqueta. Sumar importes tiene sentido para conocer el valor de las compras. Sumar identificadores de pedido carece de esa interpretación.

<a id="select"></a>

## 04 · 🧱 ML02 | Construir la primera consulta

### A · Explorar todas las columnas

```sql
-- Explorar la estructura de los pedidos
SELECT *
FROM orders;
```

El comentario explica la intención. `SELECT *` pide todas las columnas de `orders`. Como no hay filtro, entran todos los pedidos. El punto y coma cierra la sentencia.

### B · Elegir solo lo necesario

```sql
SELECT order_id, customer_id, amount
FROM orders;
```

La consulta muestra tres columnas. El número de pedidos se mantiene. Si quitas `customer_id`, el resultado tendrá dos columnas y las mismas filas. El PDF enseña un extracto y el orden de las filas no está garantizado.

### C · Cambiar el encabezado con AS

```sql
SELECT order_id, amount AS importe_euros
FROM orders;
```

| order_id | importe_euros |
|---:|---:|
| 101 | 120.00 |
| 102 | 75.00 |

`amount` es el campo original. `importe_euros` es el nombre que verá quien lea el resultado. Si vuelves a abrir la tabla, el campo sigue llamándose `amount`.

### D · Crear una columna calculada

```sql
SELECT order_id,
       amount,
       amount * 0.10 AS tasa_simulada
FROM orders;
```

La última expresión toma el importe de **cada fila**, lo multiplica por 0.10 y muestra el resultado con el encabezado `tasa_simulada`. En código SQL se usa punto decimal.

| order_id | amount | Operación | tasa_simulada |
|---:|---:|---|---:|
| 101 | 120.00 | 120 × 0,10 | 12.00 |
| 102 | 75.00 | 75 × 0,10 | 7.50 |

La tasa es hipotética. La consulta calcula únicamente el 10 % del importe. Para obtener el total con ese recargo habría que sumar también el importe original. La tabla permanece intacta.

<a id="p2"></a>

## 05 · 📝 P2 resuelta | Seleccionar y calcular

**Diapositiva 15 · 30 minutos.** Intenta escribir cada consulta antes de mirar el código. En los cuatro casos, una fila sigue representando un pedido.

#### 1 · Mostrar identificador y estado

```sql
SELECT order_id, order_status
FROM orders;
```

Dos columnas. `order_status` contiene el estado, por ejemplo `'paid'` (pagado), `'pending'` (pendiente) o `'cancelled'` (cancelado).

#### 2 · Mostrar identificador, región e importe

```sql
SELECT order_id, region, amount
FROM orders;
```

Tres columnas. El pedido 101 debe aparecer con Norte y 120.

#### 3 · Renombrar el importe

```sql
SELECT order_id, amount AS importe_euros
FROM orders;
```

Se conserva el identificador para reconocer a qué pedido corresponde cada importe. El alias solo afecta a la segunda columna.

#### 4 · Calcular un recargo hipotético del 5 %

```sql
SELECT order_id,
       amount,
       amount * 0.05 AS recargo_simulado
FROM orders;
```

Para el pedido 101 deben salir 6 € y para el 102, 3,75 €. El factor es 5 ÷ 100 = 0,05. Multiplicar por 5 daría una cifra cien veces mayor.

**Frase para la entrega.** Seleccionar recupera valores de la tabla. Calcular aplica una expresión a esos valores y genera una columna en el resultado.

### Verificación intermedia · Diapositiva 16

- ¿Añadir una columna al `SELECT` cambia el número de filas? En estas consultas se mantiene el número de filas.
- ¿`AS` cambia la base? El alias solo se aplica al resultado.
- ¿Qué pasa si escribes `ammount`? SQLite no encontrará esa columna. Revisa el encabezado original, `amount`.

[↑ Volver al índice](#indice)

<a id="where"></a>

## 06 · 🔍 ML03 | WHERE y los operadores de comparación

### Elegir filas por estado

```sql
SELECT order_id, order_status, amount
FROM orders
WHERE order_status = 'pending';
```

El motor comprueba la condición para cada fila. `WHERE` conserva las filas para las que se cumple. Las demás siguen en la tabla.

| Pedido del extracto | Estado | ¿Se muestra? |
|---:|---|---|
| 101 | paid | No |
| 102 | pending | Sí |
| 103 | paid | No |

En `order_status = 'pending'`, el primer término nombra la columna, `=` compara y el texto entre comillas indica el valor buscado. En este contexto SQL utiliza `=` para comparar, frente al `==` que conoces al comparar números en Java.

### El límite que cambia el resultado

| Expresión | Significado | ¿Entra 59? | ¿Entra 60? | ¿Entra 61? |
|---|---|---|---|---|
| `amount = 60` | Exactamente 60 | No | Sí | No |
| `amount <> 60` | Distinto de 60 | Sí | No | Sí |
| `amount > 60` | Más de 60 | No | No | Sí |
| `amount < 60` | Menos de 60 | Sí | No | No |
| `amount >= 60` | Al menos 60 | No | Sí | Sí |
| `amount <= 60` | Como máximo 60 | Sí | Sí | No |

**Truco para revisar el enunciado.** Sustituye mentalmente el importe por el valor límite. ¿Un pedido de 60 cumple «al menos 60»? Sí. ¿Cumple «superior a 60»? No.

<a id="logica"></a>

## 07 · 🧠 Combinar condiciones con AND, OR y NOT

### AND exige ambas condiciones

```sql
SELECT order_id, order_status, amount
FROM orders
WHERE order_status = 'paid'
  AND amount >= 100;
```

Llama **A** a «está pagado» y **B** a «alcanza 100 €». La diapositiva 19 permite seguir la decisión para cuatro pedidos.

| Pedido | A | B | ¿Entra con AND? |
|---:|---|---|---|
| 101 | Sí | Sí | Sí |
| 102 | No | No | No |
| 103 | Sí | No | No |
| 107 | Sí | Sí | Sí |

El pedido 103 está pagado, pero sus 49,99 € no alcanzan el mínimo. Una sola condición verdadera resulta insuficiente.

### Tabla de verdad para condiciones de sí o no

| A | B | A AND B | A OR B | NOT A |
|---|---|---|---|---|
| Sí | Sí | Sí | Sí | No |
| Sí | No | No | Sí | No |
| No | Sí | No | Sí | Sí |
| No | No | No | No | Sí |

Si vienes de Java, puedes asociar `AND` con `&&`, `OR` con `||` y `NOT` con `!`. Esta tabla corresponde a condiciones verdaderas o falsas, como en la diapositiva 20.

### OR admite alternativas. Los paréntesis deciden qué condiciones van juntas

Queremos revisar pedidos pendientes o cancelados que alcancen los 50 €. La cantidad mínima debe aplicarse a ambos estados.

```sql
SELECT order_id, order_status, amount
FROM orders
WHERE (order_status = 'pending' OR order_status = 'cancelled')
  AND amount >= 50;
```

1. Dentro del paréntesis basta con estar pendiente o cancelado.
2. Fuera del paréntesis se exige además alcanzar los 50 €.

**¿Qué cambia si quitas los paréntesis?** `AND` tiene prioridad sobre `OR`. Esta versión deja entrar cualquier pedido pendiente, incluso uno de 20 €.

```sql
-- Ejemplo de error de lógica para esta petición
SELECT order_id, order_status, amount
FROM orders
WHERE order_status = 'pending'
   OR order_status = 'cancelled' AND amount >= 50;
```

| Caso hipotético para probar el filtro | Con paréntesis | Sin paréntesis |
|---|---|---|
| Pendiente de 20 € | Fuera | Entra por error |
| Pendiente de 50 € | Entra | Entra |
| Cancelado de 20 € | Fuera | Fuera |
| Pagado de 80 € | Fuera | Fuera |

### NOT invierte una condición

```sql
SELECT order_id, order_status
FROM orders
WHERE NOT (order_status = 'cancelled');
```

Un pedido pendiente sí aparece porque no está cancelado. Para los estados de este ejemplo también puedes escribir `WHERE order_status <> 'cancelled'`.

<a id="p3"></a>

## 08 · 📝 P3 resuelta | Filtrar pedidos

**Diapositiva 23 · 35 minutos.** En estas soluciones se muestran los campos necesarios para comprobar cada filtro.

#### 1 · Pedidos pagados

```sql
SELECT order_id, order_status, amount
FROM orders
WHERE order_status = 'paid';
```

Comprueba que ves el 101 y el 103. El 102 está pendiente y queda fuera.

#### 2 · Pedidos de la región Norte

```sql
SELECT order_id, region, amount
FROM orders
WHERE region = 'Norte';
```

Se compara texto. En el extracto de clase entra el 101 y quedan fuera el 102 y el 103.

#### 3 · Pedidos de importe inferior a 60 €

```sql
SELECT order_id, amount
FROM orders
WHERE amount < 60;
```

Entra el pedido 103, de 49,99 €. Si un pedido vale exactamente 60 €, queda fuera.

#### 4 · Pedidos pagados de importe superior a 100 €

```sql
SELECT order_id, order_status, amount
FROM orders
WHERE order_status = 'paid'
  AND amount > 100;
```

En la diapositiva 19 se practicó `>= 100`. El ejercicio 4 pide **superior a 100**, así que aquí corresponde `> 100`. Un pedido pagado de exactamente 100 queda fuera.

#### 5 · Pendientes o cancelados de al menos 50 €

```sql
SELECT order_id, order_status, amount
FROM orders
WHERE (order_status = 'pending' OR order_status = 'cancelled')
  AND amount >= 50;
```

**Explicación para la entrega.** El quinto ejercicio necesita `OR` porque acepta dos estados alternativos. El paréntesis los reúne para exigir a ambos el mismo importe mínimo. Un pedido con un único estado no puede estar pendiente y cancelado a la vez.

<a id="reto"></a>

## 09 · 🎯 Reto individual | Atención al Cliente

**Diapositiva 25 · 25 minutos.** El equipo necesita identificar los pedidos pendientes de la región Sur por un importe de al menos 60 €, con encabezados comprensibles.

### Paso 1 · Traducir la petición

| Petición | Decisión |
|---|---|
| Ver pedido, cliente, estado e importe | Seleccionar cuatro columnas de `orders`. |
| Reconocer al cliente | Usar `customer_id`. Para esta práctica basta con el identificador. |
| Encabezados claros | Añadir un alias a cada columna. |
| Región Sur | `region = 'Sur'` |
| Solo pendientes | `order_status = 'pending'` |
| Al menos 60 € | `amount >= 60` |
| Los tres requisitos son obligatorios | Unirlos mediante `AND`. |

### Paso 2 · Escribir la consulta

```sql
SELECT order_id AS pedido,
       customer_id AS cliente,
       order_status AS estado,
       amount AS importe_euros
FROM orders
WHERE region = 'Sur'
  AND order_status = 'pending'
  AND amount >= 60;
```

### Paso 3 · Predecir y comprobar

| Pedido del PDF | ¿Sur? | ¿Pendiente? | ¿Al menos 60? | ¿Entra? |
|---:|---|---|---|---|
| 101 | No | No | Sí | No |
| 102 | Sí | Sí | Sí | **Sí** |
| 103 | Sí | No | No | No |

**Fila confirmada con los ejemplos de las diapositivas 5 y 17**

| pedido | cliente | estado | importe_euros |
|---:|---:|---|---:|
| 102 | 1 | pending | 75.00 |

El PDF muestra un extracto. Sabemos que el resultado tiene **cuatro columnas y al menos una fila**. Para completar la entrega, ejecuta la consulta en DBeaver y anota el total de filas del resultado completo. Si quieres revisar `region` a simple vista, añádela temporalmente al `SELECT`.

### Paso 4 · Explicar la decisión en dos frases

> La consulta localiza los pedidos pendientes de la región Sur cuyo importe alcanza o supera los 60 €. Atención al Cliente puede usar la lista para revisar qué impide completar esos pedidos y decidir a qué clientes contactar.

<a id="repaso"></a>

## 10 · ✅ Autoevaluación y glosario

### Diagnóstico de errores frecuentes

| Problema | Qué revisar |
|---|---|
| SQLite indica que no existe una columna | Comprueba el nombre del campo y la tabla del `FROM`. Si has escrito `paid` sin comillas, SQL puede interpretarlo como un identificador. |
| Error cerca de `FROM` | Revisa si quedó una coma después de la última columna. |
| Falta el pedido que vale exactamente 60 | Lee si el enunciado incluye el límite y revisa `>` frente a `>=`. |
| Se cuelan pendientes de importe bajo | Agrupa los estados con paréntesis antes de aplicar el mínimo. |
| Parece que hay clientes duplicados | Comprueba si estás viendo pedidos. Un mismo cliente puede tener varios. |
| El recargo es 100 veces mayor de lo esperado | Para calcular el 5 % multiplica por `0.05`. |

### Ticket de salida · Diapositiva 26

Intenta responder sin mirar la columna derecha.

| Pregunta | Respuesta |
|---|---|
| ¿Qué representa una fila de `orders`? | Un pedido. |
| ¿Qué hacen `FROM` y `SELECT`? | El primero identifica la tabla de origen. El segundo elige columnas y expresiones. |
| ¿`AS` modifica la tabla? | Solo da un nombre al resultado. |
| ¿`amount >= 60` incluye 60? | Sí, porque admite la igualdad. |
| ¿Qué significa `WHERE region = 'Sur' AND order_status = 'paid'`? | Solo se muestran pedidos de la región Sur que están pagados. |

### Glosario para leer los enunciados

| Término | Significado |
|---|---|
| Registro u observación | Una fila de la tabla. |
| Atributo | Una propiedad representada por una columna. |
| Granularidad | Qué representa exactamente una fila. |
| Identificador | Valor que permite reconocer una entidad. |
| Consulta | Petición de información al motor de la base de datos. |
| Expresión | Cálculo o combinación de valores, como `amount * 0.05`. |
| Alias | Nombre asignado a una columna o expresión en la salida. |
| Condición | Prueba que se aplica a una fila para decidir si cumple un requisito. |
| Comparador | Operador que relaciona dos valores, como `>=`. |
| Precedencia | Prioridad con que se interpretan los operadores. |

### Antes de dar por terminada una práctica

- [ ] Puedo explicar qué significa una fila.
- [ ] He elegido la tabla y las columnas adecuadas.
- [ ] He anticipado qué pedidos deberían aparecer y cuáles deberían quedar fuera.
- [ ] He probado el valor exacto del límite y las distintas combinaciones de condiciones.
- [ ] He revisado las filas obtenidas y puedo explicar para qué sirve el resultado.
- [ ] He conservado las consultas de lectura sin modificar los datos originales.

[↑ Volver al índice](#indice)
