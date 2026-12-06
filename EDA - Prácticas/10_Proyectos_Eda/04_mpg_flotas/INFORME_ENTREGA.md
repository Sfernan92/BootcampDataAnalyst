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
|---|---|---|---|
| [nombre] | [clasificación] | [razón] | [tipo de resumen] |

## 5. EDA univariante

### Cualitativas

[Comenta distribuciones y categorías si las hay.]

### Cuantitativas

[Interpreta centro, variabilidad y valores extremos, con unidades.]

## 6. Gráficos

[Incluye o referencia los gráficos del notebook y escribe una lectura de cada uno.]

## 7. Hallazgos principales

**Hallazgo 1:** [completar]  
**Hallazgo 2:** [completar]  
**Hallazgo 3:** [opcional]

## 8. Recomendación y límites

**Recomendación prudente:** [completar]  
**Limitaciones y datos que faltan:** [completar]

## 9. Control de versiones

[Resume brevemente qué avances has registrado y qué cambiarías en la siguiente iteración.]
