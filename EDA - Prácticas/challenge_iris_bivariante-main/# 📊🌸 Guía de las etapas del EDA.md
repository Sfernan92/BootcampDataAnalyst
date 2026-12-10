# 📊🌸 Guía de las etapas del EDA

## 🌸 Proyecto: del EDA univariante al bivariante

Este proyecto consiste en ampliar un **análisis exploratorio de datos**, también conocido como **EDA** (*Exploratory Data Analysis*), utilizando el conjunto de datos Iris.

Partiremos de un análisis univariante realizado anteriormente para dar un paso más y estudiar la relación entre dos variables numéricas: la longitud y la anchura de los pétalos.

El objetivo es descubrir qué patrones aparecen al representar ambas características conjuntamente y comprobar si la especie permite explicar las agrupaciones observadas.

> 🎯 **Pregunta principal del proyecto:**
> ¿Podría la especie explicar las agrupaciones que observamos en la relación entre longitud y anchura de los pétalos?

---

## 🧭 ¿Qué es un EDA?

Un EDA es el proceso de **explorar y entender los datos antes de obtener conclusiones**.

En este proyecto vamos a dar un paso más respecto al análisis univariante:

- **Análisis univariante:** estudia una variable cada vez, por ejemplo, la distribución de la longitud de los pétalos.
- **Análisis bivariante:** estudia la relación entre dos variables, por ejemplo, la longitud y la anchura de los pétalos.
- **Análisis multivariante:** incorpora más de dos variables para estudiar cómo se relacionan o interactúan entre sí.

Durante el análisis buscamos responder preguntas como:

- ¿Qué representa cada punto del gráfico?
- ¿Existe una relación entre la longitud y la anchura de los pétalos?
- ¿Qué patrones o agrupaciones podemos observar?
- ¿Las agrupaciones coinciden con las distintas especies?
- ¿Se solapan las especies o se diferencian claramente?
- ¿Qué podemos concluir y qué no?

El análisis no siempre es completamente lineal: si una visualización muestra algo inesperado, podemos volver a revisar los datos o nuestras interpretaciones.

---

# 1️⃣ Etapa 01: Identificar las variables

## 🎯 ¿Qué hacemos?

Identificamos las variables que vamos a utilizar y estudiamos qué representa cada una.

También las clasificamos según las escalas **NOIR** para comprender qué tipo de información contienen y qué operaciones tienen sentido.

En este proyecto trabajaremos con tres variables:

- Longitud del pétalo.
- Anchura del pétalo.
- Especie de la flor.

## 🌸 En este proyecto

Las dos primeras variables son cuantitativas y representan medidas físicas expresadas en centímetros.

La especie es una variable cualitativa que identifica a qué categoría pertenece cada flor.

| Variable | Significado | Escala NOIR | Papel en el análisis |
| --- | --- | --- | --- |
| `Petal.Length` | Longitud del pétalo | Razón | Eje X |
| `Petal.Width` | Anchura del pétalo | Razón | Eje Y |
| `Species` | Especie de la flor | Nominal | Variable de segmentación |

Cada variable tiene una función diferente:

- **Longitud del pétalo:** nos permite situar cada flor horizontalmente.
- **Anchura del pétalo:** nos permite situar cada flor verticalmente.
- **Especie:** permite diferenciar visualmente los grupos mediante colores u otras propiedades visuales.

## 💡 ¿Por qué es importante?

Identificar correctamente las variables permite elegir una representación adecuada.

Por ejemplo, no tendría sentido utilizar la especie como un eje numérico, ya que sus categorías no representan cantidades ni tienen un orden natural.

Sin embargo, sí podemos utilizarla para diferenciar los puntos mediante colores, incorporando información adicional al gráfico sin necesidad de crear un tercer eje.

## ✅ ¿Qué debemos obtener?

- Una tabla con las tres variables.
- Su clasificación según las escalas NOIR.
- Una justificación de cada clasificación.
- Una explicación del papel que desempeña cada variable en el análisis.

---

# 2️⃣ Etapa 02: Preparar los datos

## 🔍 ¿Qué hacemos?

Preparamos los datos que necesitamos para realizar el análisis bivariante.

En esta etapa identificamos las categorías de la variable `Species` y diferenciamos las observaciones correspondientes a cada especie.

También comprobamos que los datos originales se mantienen correctamente y que no perdemos registros durante la preparación.

## 🌸 En este proyecto

Trabajaremos con las tres especies incluidas en el conjunto Iris:

- `setosa`
- `versicolor`
- `virginica`

Necesitamos distinguir las observaciones de cada especie para poder representarlas de forma diferenciada en el gráfico.

Algunas comprobaciones relevantes son:

- Identificar las categorías existentes en `Species`.
- Separar las observaciones correspondientes a cada especie.
- Comprobar cuántos registros pertenecen a cada categoría.
- Verificar que las mediciones originales no han cambiado.
- Comprobar que los subconjuntos conservan todas las observaciones.

## 💡 ¿Por qué es importante?

Preparar correctamente los datos evita errores en la representación y en la interpretación posterior.

Por ejemplo, si al separar las especies perdemos registros accidentalmente, el gráfico podría no representar toda la información disponible.

Además, comprobar que los tamaños de los subconjuntos suman el total original nos ayuda a verificar que no hemos dejado observaciones fuera.

## ✅ ¿Qué debemos obtener?

- La identificación de las tres especies.
- Los subconjuntos de datos correspondientes a cada especie.
- Una comprobación de que no se han perdido registros.
- Una justificación de cómo se han preparado los datos.

---

# 3️⃣ Etapa 03: Construir el gráfico bivariante

## 📊 ¿Qué hacemos?

Creamos una visualización que permita estudiar la relación entre dos variables cuantitativas.

En este caso utilizaremos un **diagrama de dispersión** (*scatter plot*), donde cada punto representa una observación del conjunto de datos.

A diferencia de los gráficos univariantes, aquí utilizamos dos ejes para representar simultáneamente dos características.

## 🌸 En este proyecto

Construiremos un gráfico de dispersión utilizando:

- **Eje X:** longitud del pétalo (`Petal.Length`).
- **Eje Y:** anchura del pétalo (`Petal.Width`).

Primero partiremos del gráfico global, donde todas las flores aparecen representadas conjuntamente.

Después crearemos una nueva versión en la que diferenciaremos las tres especies mediante colores u otra propiedad visual.

De esta forma podremos comparar las agrupaciones que aparecen en el conjunto completo con las que observamos al segmentar por especie.

### 📍 ¿Qué representa cada punto?

Cada punto representa una flor concreta.

Su posición depende de sus medidas:

- Cuanto más a la derecha, mayor es la longitud del pétalo.
- Cuanto más arriba, mayor es la anchura del pétalo.

La especie se identifica mediante una propiedad visual, como el color.

### 💡 ¿Por qué es importante?

El gráfico de dispersión permite descubrir relaciones y patrones que no siempre podemos identificar estudiando cada variable por separado.

Por ejemplo, podemos observar si las flores con pétalos más largos tienden también a tener pétalos más anchos y si aparecen agrupaciones diferenciadas según la especie.

## ⚠️ ¿Qué debe incluir el gráfico?

- Un título descriptivo.
- Los nombres de ambos ejes.
- Las unidades de medida: centímetros (cm).
- Las especies diferenciadas visualmente.
- Una leyenda que permita identificar cada categoría.

## ✅ ¿Qué debemos obtener?

- Un gráfico de dispersión global.
- Una segunda versión segmentada por especie.
- Una visualización clara y correctamente etiquetada.
- Una explicación de las decisiones tomadas al construir el gráfico.

---

# 4️⃣ Etapa 04: Interpretar los resultados

## 🔎 ¿Qué hacemos?

Analizamos la información que nos proporciona el gráfico y buscamos responder a la pregunta principal del proyecto.

No se trata únicamente de describir lo que vemos, sino de interpretar los patrones y comprobar si la segmentación por especie aporta información adicional.

## 🌸 En este proyecto

Compararemos las dos visualizaciones: el gráfico global y el gráfico diferenciado por especies.

Nos centraremos en varias cuestiones:

- ¿Las agrupaciones observadas coinciden con las distintas especies?
- ¿Existen especies que aparecen claramente separadas?
- ¿Hay zonas donde los grupos se solapan?
- ¿Se mantiene el patrón creciente entre longitud y anchura dentro de cada especie?
- ¿Podemos identificar inequívocamente una especie utilizando únicamente estas dos medidas?
- ¿Qué evidencias del gráfico respaldan nuestras observaciones?

### 📈 Dirección del patrón

Observaremos si existe una tendencia creciente o decreciente entre las dos variables.

Por ejemplo, podemos comprobar si, a medida que aumenta la longitud del pétalo, también suele aumentar su anchura.

### 🌸 Agrupaciones y solapamientos

También estudiaremos cómo se distribuyen las tres especies.

Es importante comprobar si aparecen grupos diferenciados o si existen zonas donde las observaciones de distintas especies coinciden.

## 💡 ¿Por qué es importante?

La visualización permite descubrir información que no siempre resulta evidente al estudiar las variables por separado.

La segmentación puede ayudarnos a comprender mejor las agrupaciones y a detectar diferencias entre especies.

Sin embargo, debemos distinguir entre lo que observamos y lo que podemos demostrar.

> ⚠️ **Una asociación no implica causalidad.** Que dos variables presenten un patrón conjunto no significa que una sea la causa de la otra.

## ✅ ¿Qué debemos obtener?

- Una comparación entre el gráfico global y el segmentado.
- Una descripción de la dirección del patrón.
- Una interpretación de las agrupaciones y posibles solapamientos.
- Evidencias que respalden nuestras conclusiones.
- Una explicación de las limitaciones de la visualización.

---

# 5️⃣ Etapa 05: Recomendación de negocio

## 💡 ¿Qué hacemos?

Utilizamos los resultados obtenidos para responder a la necesidad inicial del negocio.

En esta última etapa debemos transformar las observaciones del análisis en una recomendación clara, razonada y respaldada por los datos.

## 🌸 En este proyecto

El vivero quiere decidir si una ficha descriptiva general es suficiente para representar su catálogo de flores o si sería más conveniente elaborar fichas diferenciadas por especie.

Para tomar una decisión debemos valorar:

- Si las especies presentan agrupaciones diferenciadas.
- Si las dos medidas permiten observar diferencias entre ellas.
- Si existen solapamientos que dificultan su identificación.
- Qué información adicional podría resultar necesaria.

La recomendación debe responder a la pregunta:

> ¿Es preferible utilizar una ficha general para todas las flores o elaborar fichas diferenciadas por especie?

## 💡 ¿Por qué es importante?

El objetivo de un análisis de datos no es únicamente crear gráficos o calcular estadísticas.

También debemos ser capaces de **comunicar los resultados y utilizarlos para apoyar decisiones**.

Una recomendación debe estar relacionada con las evidencias obtenidas y reconocer las limitaciones del análisis.

## ⚠️ Limitaciones que debemos recordar

- El análisis se centra en dos características de las flores.
- La especie se utiliza como variable de segmentación.
- Las agrupaciones observadas no demuestran relaciones causales.
- Dos medidas pueden no ser suficientes para identificar inequívocamente todas las especies.
- Las conclusiones se limitan a la información disponible en el conjunto de datos.

## ✅ ¿Qué debemos obtener?

Una recomendación de entre cinco y diez líneas que incluya:

1. Una decisión sobre el uso de fichas generales o diferenciadas.
2. Las evidencias gráficas que respaldan esa decisión.
3. Las limitaciones del análisis.
4. Una posible línea de investigación futura.

---

## 🔭 Pregunta para el siguiente EDA

Una vez terminado el reto, podemos plantear una nueva pregunta para seguir profundizando en el análisis:

> ¿La relación entre la longitud y la anchura del pétalo se debe a las características individuales de las flores o a las diferencias existentes entre especies?

Esta pregunta nos invita a investigar con mayor profundidad el comportamiento de las variables dentro de cada grupo.

Podemos formular una hipótesis y pensar qué información o análisis adicional necesitaríamos para estudiarla.

---

## 🗺️ Resumen del proceso

| Etapa | Pregunta principal | Resultado esperado |
| --- | --- | --- |
| **01. Identificar variables** | ¿Qué variables vamos a estudiar y qué representa cada una? | Tabla NOIR justificada |
| **02. Preparar datos** | ¿Cómo diferenciamos las observaciones por especie? | Datos separados y comprobados |
| **03. Construir gráfico** | ¿Cómo representamos la relación entre las dos medidas? | Gráfico de dispersión global y segmentado |
| **04. Interpretar** | ¿Qué patrones y agrupaciones podemos observar? | Interpretación basada en evidencias |
| **05. Recomendar** | ¿Qué tipo de fichas debería utilizar el vivero? | Recomendación y limitaciones |

---

<p align="center">
  <br/>
  <b>Identificar · Preparar · Visualizar · Interpretar · Recomendar 🌸📊</b>
  <br/>
  <sub>Data Analytics · Python · Pandas · Matplotlib · EDA Bivariante</sub>
</p>