# Informe individual — Catálogo de eficiencia de automóviles

**Autor/a:** Sandra Fernández Cañete  
**Fecha:** 06/12/2026  
**Versión de los datos:** `datos/datos.csv`

## 1. Problema de negocio

[Define la pregunta y quién usaría el informe.]

* **Pregunta de negocio:** ¿Qué resumen del rendimiento y consumo de combustible (en ciudad `cty` y carretera `hwy`) se puede comunicar a la empresa de movilidad a partir del catálogo histórico sin generar interpretaciones erróneas de los códigos del catálogo? 
* **Destinatario del informe:** El equipo de producto y la dirección de la empresa de movilidad para la revisión estratégica del catálogo de vehículos.

## 2. Unidad de observación y alcance

[Describe qué representa una fila y qué conclusiones NO permite.]

- **Unidad de observación:** Cada una de las 234 filas del conjunto de datos representa una variante o configuración homologada de un modelo de automóvil en un año de catálogo específico (1999 o 2008), incluyendo sus especificaciones mecánicas (cilindrada, tracción, transmisión) y consumos medidos por la EPA. 

- **Alcance y limitaciones (lo que NO permite afirmar):** Este dataset representa una muestra de modelos de catálogo y **NO constituye un registro de ventas reales de mercado**. Por tanto, la frecuencia de un tipo de vehículo en la tabla no refleja cuotas de ventas ni volumen de compras de los usuarios, ni permite extraer conclusiones sobre hábitos de conducción

- **Lo que SÍ representa:** Cada fila (los 234 registros) representa **una variante o configuración específica de un modelo de vehículo en un año concreto de catálogo** (evaluado por la EPA).
- **Lo que NO representa (crucial para no cometer errores de negocio):**

    * **NO** representa una venta individual de coche[4].
    * **NO** representa a un conductor ni a un hábito de conducción[4].
    * **NO** indica la cuota de mercado ni la popularidad de compra de un vehículo

La unidad de observación es una configuración o variante homologada de modelo de automóvil en un año de catálogo determinado. Este conjunto de datos no permite extraer conclusiones sobre volumen de ventas, preferencias de los consumidores ni hábitos de conducción reales de la población.

## 3. Calidad de datos

[Documenta ausencias, valores sospechosos y decisiones tomadas.]

Se ha auditado la estructura del archivo `datos/datos.csv`, que contiene
234 filas y 11 columnas:

- **Ausencias:** no se registran valores nulos en ninguna de las
  11 variables; la completitud es del 100 % según esta comprobación.

- **Unidades:** las variables de rendimiento de combustible (`cty` y
  `hwy`) están expresadas en millas por galón (mpg). Un valor mayor
  indica que el vehículo recorre más distancia por cada galón.

- **Códigos y temporalidad:** la variable `year` contiene dos años de
  modelo: 1999 y 2008. Las variables `drv`, `class` y `fl` utilizan
  códigos o categorías que deben interpretarse según la documentación
  del conjunto de datos.

- **Decisión tomada:** mantener los 234 registros para el análisis
  descriptivo, sin aplicar filtros de descarte ni imputación de datos.

## 4. Clasificación NOIR


| Variable | Escala NOIR | Justificación | Resumen apropiado |
| :--- | :--- | :--- | :--- |
| **`manufacturer`** | Nominal | Etiqueta de la marca; carece de orden implícito. | Moda y Frecuencias (%) |
| **`model`** | Nominal | Nombre comercial del modelo. | Moda y Frecuencias (%) |
| **`displ`** | Razón | Cilindrada en litros; cero absoluto físico real. | Media, Mediana, Desv. Típica, IQR |
| **`year`** | Intervalo | Año de catálogo (1999/2008); diferencia medible sin cero absoluto. | Frecuencia por edición / Conteo |
| **`cyl`** | Razón | Conteo físico de cilindros; permite proporciones directas. | Mediana, Moda, Rango |
| **`trans`** | Nominal | Tipo y modo de transmisión (automático/manual). | Moda y Frecuencias (%) |
| **`drv`** | Nominal | Código de tracción (`f`, `r`, `4`); `'4'` es etiqueta, no número. | Moda y Frecuencias (%) |
| **`cty`** | Razón | Consumo urbano en mpg; cero absoluto y proporciones válidas. | Media, Mediana, Desv. Típica, IQR |
| **`hwy`** | Razón | Consumo en carretera en mpg; cero absoluto y proporciones válidas. | Media, Mediana, Desv. Típica, IQR |
| **`fl`** | Nominal | Categoría de combustible (`p`, `r`, `e`, `d`, `c`). | Moda y Frecuencias (%) |
| **`class`** | Nominal | Tipo de vehículo (`compact`, `suv`, etc.); no representa un ranking. | Moda y Frecuencias (%) |

## 5. EDA univariante


### Cualitativas

[Comenta distribuciones y categorías si las hay.]

El análisis de frecuencias sobre las variables cualitativas nominales refleja la siguiente estructura dentro del catálogo de 234 modelos:

- **Segmento de vehículo (`class`):** Concentración principal en `suv` (62 modelos, 26,50%), `compact` (47 modelos, 20,09%) y `midsize` (41 modelos, 17,52%). Las menos frecuentes son `minivan` (11 modelos, 4,70%) y `2seater` (5 modelos, 2,14%).

- **Tipo de tracción (`drv`):** Predominio de la tracción delantera `f` (106 modelos, 45,30%) y la tracción integral 4x4 `4` (103 modelos, 44,02%), con una presencia minoritaria de tracción trasera `r` (25 modelos, 10,68%).

*Contexto de negocio:* Estos porcentajes describen la variedad de la muestra ensayada en el catálogo y no representan cuotas de ventas de mercado.

### Cuantitativas

[Interpreta centro, variabilidad y valores extremos, con unidades.]

El análisis métrico de los consumos en millas por galón (mpg) revela los siguientes parámetros clave:

- **Consumo urbano (`cty`):** Media de **16,86 mpg** y mediana de **17,00 mpg**. Presenta una desviación típica de **4,26 mpg** y un **IQR de 5,00 mpg** ($Q1=14$, $Q3=19$).

- **Consumo en carretera (`hwy`):** Media de **23,44 mpg** y mediana de **24,00 mpg**. Presenta una desviación típica de **5,95 mpg** y un **IQR de 9,00 mpg** ($Q1=18$, $Q3=27$).

- **Singularidades (Outliers):** Se detectan 5 modelos con eficiencias atípicamente altas (hasta 35 mpg en ciudad y 44 mpg en carretera), correspondientes principalmente a vehículos con motorización diésel (`fl = 'd'`) de la marca Volkswagen.

## 6. Gráficos

[Incluye o referencia los gráficos del notebook y escribe una lectura de cada uno.]

Se han construido tres gráficos univariantes representativos acordes a la escala de medida de cada variable:

1. **Diagrama de barras para `class` (Nominal):** Muestra gráficamente la hegemonía de los segmentos `suv` (26,5%) y `compact` (20,1%) en la estructura del catálogo de la EPA, evidenciando la diversidad de la muestra.

2. **Histograma para `hwy` (Razón):** Ilustra una distribución unimodal con una marcada concentración entre las 18 y 27 mpg en carretera, confirmando la convergencia de la media (23,4 mpg) y la mediana (24,0 mpg).

3. **Diagrama de caja (Boxplot) para `cty` (Razón):** Delimita el 50% central del consumo urbano entre las 14 y 19 mpg ($IQR = 5$), visibilizando de manera clara las observaciones atípicas (outliers) situadas en el extremo superior de eficiencia (modelos diésel/compactos por encima de 26 mpg).

## 7. Hallazgos principales

**Hallazgo 1:** [completar]  
**Hallazgo 2:** [completar]  
**Hallazgo 3:** [opcional]



1. **Hallazgo 1: Predominio estructural de SUVs y tracción delantera/4x4:** El catálogo ensayado por la EPA concentra más del 46% de sus modelos entre las categorías `suv` (26,5%) y `compact` (20,1%), situando el 89,3% de las opciones entre tracción delantera (45,3%) y 4x4 (44,0%).

2. **Hallazgo 2: Estabilidad en ciudad vs. variabilidad en carretera:** El rendimiento urbano muestra una gran simetría central alrededor de **17,0 mpg** ($IQR = 5,0$ mpg). El consumo en carretera alcanza un valor representativo de **24,0 mpg**, pero con mayor dispersión ($IQR = 9,0$ mpg) debido a diferencias entre cilindradas.

3. **Hallazgo 3: Outliers de alta eficiencia ligados a motorización diésel:** Los valores máximos de eficiencia energética (33-35 mpg en ciudad y 41-44 mpg en carretera) no corresponden a errores de medición, sino a modelos específicos con motorización diésel (`fl = 'd'`).

## 8. Recomendación y límites

**Recomendación prudente:** Se aconseja a la empresa de movilidad evaluar la eficiencia de su catálogo mediante rangos segmentados por tipo de vehículo y entorno (urbano vs. carretera), evitando comunicar promedios globales únicos que puedan inducir a error. Asimismo, se sugiere considerar la incorporación de tecnologías de alta eficiencia (como diésel o híbridos) en segmentos compactos.

**Limitaciones y datos que faltan:** - **Naturaleza del dato:** La unidad de observación es la variante de modelo en catálogo (234 registros de los años 1999 y 2008), no un registro de vehículos matriculados o vendidos.
- **Sin inferencia de mercado:** Los porcentajes por categoría no reflejan cuota de mercado ni ventas reales.
- **Sin hábitos de conducción:** Las cifras mpg provienen de ciclos de prueba EPA y no miden variaciones por estilo de conducción o carga.


## 9. Control de versiones

[Resume brevemente qué avances has registrado y qué cambiarías en la siguiente iteración.]

- `commit 1`: `docs: completar etapa 01 (unidad de observacion) y etapa 02 (calidad de datos)`
- `commit 2`: `docs: completar etapa 03 de clasificacion de escalas NOIR`
- `commit 3`: `docs: completar etapa 04 de analisis de frecuencias de categorias`
- `commit 4`: `docs: completar etapa 05 de tendencia central de consumos`
- `commit 5`: `docs: completar etapa 06 de dispersion y deteccion de outliers`
- `commit 6`: `docs: completar etapa 07 de graficos univariantes (barras, histograma y boxplot)`
- `commit 7`: `docs: completar etapa 08 de conclusiones de negocio y entrega final del proyecto`
