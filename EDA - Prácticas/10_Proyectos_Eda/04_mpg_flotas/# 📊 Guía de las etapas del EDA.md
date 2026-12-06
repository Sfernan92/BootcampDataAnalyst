# 📊 Guía de las etapas del EDA

## 🚗 Proyecto: eficiencia de automóviles

Este proyecto consiste en realizar un **análisis exploratorio de datos**, también conocido como **EDA** (*Exploratory Data Analysis*), sobre un catálogo histórico de automóviles.

El objetivo es conocer los datos, revisar su calidad y estudiar el rendimiento de combustible de los vehículos en ciudad y carretera.

> 🎯 **Pregunta principal del proyecto:**  
> ¿Cómo podemos resumir la eficiencia urbana y en carretera sin interpretar equivocadamente los códigos y las categorías del catálogo?

---

## 🧭 ¿Qué es un EDA?

Un EDA es el proceso de **explorar y entender los datos antes de obtener conclusiones**.

Durante el análisis buscamos responder preguntas como:

- ¿Qué representa cada fila?
- ¿Qué información contiene cada columna?
- ¿Hay datos ausentes o valores extraños?
- ¿Qué categorías son más frecuentes?
- ¿Cómo se distribuyen los valores numéricos?
- ¿Qué podemos concluir y qué no?

El análisis no siempre es completamente lineal: si un gráfico muestra algo extraño, podemos volver a revisar los datos o la documentación.

---

# 1️⃣ Etapa 01: Problema y unidad de observación

## 🎯 ¿Qué hacemos?

Definimos el problema que queremos estudiar y aclaramos **qué representa cada fila** del conjunto de datos.

También planteamos una pregunta de negocio que pueda responderse con la información disponible.

## 🚗 En este proyecto

Cada fila describe una configuración de un modelo de automóvil para un año de modelo concreto. Entre sus características encontramos el fabricante, el motor, la transmisión, la tracción y el rendimiento de combustible.

Una pregunta posible sería:

> ¿Cómo se distribuye el rendimiento de combustible en ciudad y carretera según el tipo de vehículo y la tracción de los modelos incluidos en el catálogo?

## 💡 ¿Por qué es importante?

Entender qué representa una fila evita interpretar mal los resultados.

Por ejemplo, si hay muchas filas de SUV, podemos decir que hay muchas **configuraciones de SUV en este conjunto de datos**. No podemos decir que sean los coches más vendidos, porque no tenemos datos de ventas.

## ✅ ¿Qué debemos obtener?

- Una descripción de la unidad de observación.
- Una pregunta de negocio realista.
- Una explicación de lo que los datos permiten y no permiten afirmar.

---

# 2️⃣ Etapa 02: Inspección y calidad de los datos

## 🔍 ¿Qué hacemos?

Revisamos la estructura y el contenido del archivo para detectar posibles problemas antes de analizarlo.

Podemos comprobar:

- El número de filas y columnas.
- Los nombres y tipos de las variables.
- Los valores ausentes.
- Los registros duplicados.
- Los códigos utilizados.
- Las unidades de medida.
- Los valores que parezcan extraños o imposibles.

## 🚗 En este proyecto

Algunas comprobaciones relevantes son:

- Revisar los códigos de tracción en `drv`.
- Comprobar qué años aparecen en `year`.
- Entender las unidades de `cty` y `hwy`.
- Contar los valores nulos de cada columna.

Las variables `cty` y `hwy` se expresan en **millas por galón** o **mpg**. Un valor mayor significa que el vehículo recorre más distancia por cada galón de combustible.

## 💡 ¿Por qué es importante?

Un código mal interpretado o una unidad confundida puede llevar a conclusiones incorrectas.

Además, encontrar un valor extraño no significa automáticamente que sea un error: primero hay que investigarlo.

## ✅ ¿Qué debemos obtener?

- Un resumen de la calidad del conjunto.
- Al menos dos verificaciones concretas.
- Las decisiones tomadas sobre posibles problemas encontrados.

---

# 3️⃣ Etapa 03: Clasificación de variables con NOIR

## 🏷️ ¿Qué hacemos?

Clasificamos las variables según su **escala de medida**. Esto ayuda a decidir qué operaciones, resúmenes y gráficos tienen sentido.

| Escala | ¿Qué representa? | Ejemplo |
| --- | --- | --- |
| **N — Nominal** | Categorías sin orden natural | Fabricante o tipo de tracción |
| **O — Ordinal** | Categorías con un orden | Valoración baja, media o alta |
| **I — Intervalo** | Valores con diferencias comparables, pero sin cero absoluto | Año de modelo |
| **R — Razón** | Cantidades con un cero que representa ausencia de la magnitud | Cilindrada o número de cilindros |

## 🚗 En este proyecto

Podemos analizar variables como:

- `manufacturer`: identifica al fabricante.
- `drv`: identifica el tipo de tracción mediante un código.
- `year`: indica el año del modelo.
- `displ`: mide la cilindrada.
- `cyl`: indica el número de cilindros.
- `cty` y `hwy`: miden rendimiento de combustible.

Hay que prestar especial atención a los códigos. Por ejemplo, el `4` de `drv` identifica una categoría de tracción; no es una cantidad sobre la que tenga sentido calcular una media.

## 💡 ¿Por qué es importante?

La escala permite elegir análisis adecuados. Por ejemplo:

- Podemos **contar** cuántas veces aparece cada fabricante.
- Podemos calcular la **mediana** de una medida numérica.
- No tiene sentido calcular la media de los códigos de tracción.

## ✅ ¿Qué debemos obtener?

Una tabla con:

1. El nombre de cada variable.
2. Su escala NOIR.
3. Una justificación.
4. Un resumen apropiado para esa variable.

---

# 4️⃣ Etapa 04: Análisis de categorías

## 🚘 ¿Qué hacemos?

Estudiamos las **variables cualitativas**, es decir, aquellas que identifican categorías.

Para ello podemos contar:

- Cuántas veces aparece cada categoría.
- Qué proporción representa cada una dentro del conjunto.

## 🚗 En este proyecto

Analizaremos por separado:

- `class`: categorías o tipos de vehículo.
- `drv`: tipos de tracción.

Por ejemplo, podemos contar cuántos registros pertenecen a cada clase y cuántos utilizan cada tipo de tracción.

## 💡 ¿Por qué es importante?

Nos permite conocer qué tipos de vehículo y de tracción están representados en el catálogo.

> ⚠️ Las frecuencias describen los registros disponibles. No indican cuántos coches se vendieron ni cuáles prefieren los clientes.

## ✅ ¿Qué debemos obtener?

- Una tabla de frecuencias de `class`.
- Una tabla de frecuencias de `drv`.
- Una interpretación de ambas tablas.

---

# 5️⃣ Etapa 05: Medidas de tendencia central

## 📍 ¿Qué hacemos?

Calculamos medidas que describen el **centro** de una variable numérica.

Las más conocidas son:

- **Media:** suma de los valores dividida entre el número de registros.
- **Mediana:** valor central después de ordenar los datos.
- **Moda:** valor que aparece con mayor frecuencia.

## 🚗 En este proyecto

Estudiaremos el rendimiento de combustible en:

- `cty`: ciudad.
- `hwy`: carretera.

Podemos calcular la media y la mediana de ambas variables para conocer sus valores centrales y compararlos.

## ⛽ ¿Cómo interpretamos los mpg?

**Mpg** significa *millas por galón*.

Por ejemplo, un vehículo con 30 mpg recorre más distancia por galón que otro con 20 mpg. Por eso, un valor mayor indica un mejor rendimiento de combustible.

## 💡 ¿Por qué es importante?

Las medidas centrales resumen los datos, pero cada una aporta algo distinto. La media puede verse más afectada por valores extremos; la mediana describe el punto central de los datos ordenados.

## ✅ ¿Qué debemos obtener?

- Medidas centrales de `cty` y `hwy`.
- Las unidades correctas: **mpg**.
- Una interpretación escrita de los resultados.

---

# 6️⃣ Etapa 06: Dispersión y valores singulares

## 📏 ¿Qué hacemos?

Analizamos cuánto varían los valores y localizamos registros que destacan por ser especialmente altos o bajos.

Algunas medidas útiles son:

- **Mínimo:** valor más bajo.
- **Máximo:** valor más alto.
- **Rango:** diferencia entre el máximo y el mínimo.
- **Cuartiles:** valores que dividen los datos ordenados en cuatro partes.
- **Rango intercuartílico:** distancia entre el primer y el tercer cuartil.

## 🚗 En este proyecto

Podemos escoger una variable, como `cty` o `hwy`, y revisar:

- Su valor mínimo y máximo.
- Sus cuartiles.
- Qué modelos aparecen en los extremos.
- Si esos valores son plausibles según sus características.

## 💡 ¿Por qué es importante?

Una media por sí sola no muestra cuánto varían los datos. Dos grupos pueden tener una media parecida, aunque uno sea mucho más variable.

> ⚠️ Un valor extremo no es necesariamente un error. Puede corresponder a un vehículo real con características particulares.

## ✅ ¿Qué debemos obtener?

- Una descripción de la dispersión de una variable de eficiencia.
- Una revisión de los posibles valores singulares.
- Una interpretación de lo que estos resultados nos indican.

---

# 7️⃣ Etapa 07: Visualizaciones univariantes

## 📊 ¿Qué hacemos?

Creamos gráficos para estudiar **una variable cada vez**. A esto lo llamamos análisis *univariante*.

Cada gráfico debe tener:

- Un título claro.
- Ejes identificados.
- Unidades cuando corresponda.
- Una interpretación escrita.
- Leyenda cuando sea necesaria.

## 🚗 Gráficos solicitados en este proyecto

### 📊 Gráfico de barras para `class`

Muestra cuántos registros hay en cada categoría de vehículo.

**Nos ayuda a preguntar:**

- ¿Qué categorías aparecen?
- ¿Cuáles tienen más registros?
- ¿Hay categorías poco representadas?

### 📈 Histograma para `hwy`

Muestra cómo se distribuyen los valores de rendimiento en carretera.

**Nos ayuda a preguntar:**

- ¿En qué intervalos se concentran los valores?
- ¿Hay valores muy alejados del resto?
- ¿La distribución parece simétrica o está inclinada hacia algún lado?

Hay que indicar cómo se han elegido los intervalos del histograma.

### 📦 Diagrama de caja para `cty`

Resume la distribución del rendimiento en ciudad.

**Nos ayuda a observar:**

- La mediana.
- La dispersión.
- Los cuartiles.
- Posibles valores singulares.

## 💡 ¿Por qué es importante?

Los gráficos facilitan la identificación de patrones, diferencias y valores que pueden pasar desapercibidos en una tabla.

El gráfico debe ir acompañado de una explicación: **mostrar no es lo mismo que interpretar**.

## ✅ ¿Qué debemos obtener?

- Un gráfico de barras de `class`.
- Un histograma de `hwy`.
- Un diagrama de caja de `cty`.
- Una interpretación escrita de cada gráfico.

---

# 8️⃣ Etapa 08: Conclusión de negocio

## 💡 ¿Qué hacemos?

Reunimos los resultados más importantes y respondemos a la pregunta inicial del proyecto.

Las conclusiones deben:

- Estar apoyadas en los datos.
- Ser claras para una persona que no haya realizado el análisis.
- Mantener las unidades correctas.
- Reconocer las limitaciones del conjunto.

## 🚗 En este proyecto

El objetivo es preparar una nota que ayude a revisar el catálogo de vehículos y a comunicar sus características de eficiencia sin confundir los códigos ni exagerar lo que los datos permiten afirmar.

Podemos presentar:

1. Tres hallazgos sustentados en el análisis.
2. Una recomendación prudente.
3. Al menos una limitación del conjunto de datos.

## ⚠️ Limitaciones que debemos recordar

- Los datos corresponden a un subconjunto histórico de modelos.
- El conjunto contiene modelos de 1999 y 2008.
- Las filas no representan ventas.
- No podemos deducir las preferencias de los clientes.
- Los valores de rendimiento son estimaciones y pueden diferir de la conducción real.

## ✅ ¿Qué debemos obtener?

Una conclusión que conecte los resultados con la pregunta de negocio y explique claramente hasta dónde llegan nuestras afirmaciones.

---

## 🗺️ Resumen del proceso

| Etapa | Pregunta principal | Resultado esperado |
| --- | --- | --- |
| **01. Problema** | ¿Qué queremos estudiar y qué representa cada fila? | Pregunta y alcance definidos |
| **02. Calidad** | ¿Qué contienen los datos y qué problemas presentan? | Revisión de estructura y calidad |
| **03. NOIR** | ¿Qué representa cada variable y cómo podemos analizarla? | Tabla de clasificación justificada |
| **04. Categorías** | ¿Qué tipos de vehículos y tracción aparecen? | Tablas de frecuencias interpretadas |
| **05. Tendencia central** | ¿Cuáles son los valores centrales de eficiencia? | Media, mediana e interpretación |
| **06. Dispersión** | ¿Cuánto varían los valores y cuáles destacan? | Medidas de dispersión y revisión de extremos |
| **07. Gráficos** | ¿Cómo se distribuyen visualmente los datos? | Barras, histograma y caja interpretados |
| **08. Conclusión** | ¿Qué podemos comunicar al negocio? | Hallazgos, recomendación y limitaciones |

---

<p align="center">
  <br/>
  <b>Entender · Revisar · Analizar · Visualizar · Comunicar 🚗📊</b>
  <br/>
  <sub>Data Analytics · Python · EDA · Aprendizaje continuo</sub>
</p>