# 🚗 Resumen Ejecutivo: Análisis Exploratorio de Eficiencia Vehicular (EPA)

## 🎯 1. Objetivo y alcance del análisis

El objetivo de este análisis es estudiar la estructura y el comportamiento de los datos de eficiencia vehicular del catálogo EPA, identificando patrones, diferencias y posibles valores atípicos.

El conjunto de datos contiene **234 modelos de vehículos**, correspondientes a los años 1999 y 2008. Cada registro representa una variante de modelo homologada, por lo que los resultados describen la composición del catálogo y no las ventas ni las preferencias de los consumidores.

## 📊 2. Estructura y composición del catálogo

### 🚙 Segmento de vehículo (`class`)

La distribución de los modelos refleja una mayor presencia de las siguientes categorías:

| Segmento | Modelos | Porcentaje |
|---|---:|---:|
| SUV | 62 | 26,50 % |
| Compact | 47 | 20,09 % |
| Midsize | 41 | 17,52 % |
| Subcompact | 35 | 14,96 % |
| Pickup | 33 | 14,10 % |
| Minivan | 11 | 4,70 % |
| 2seater | 5 | 2,14 % |

Los segmentos SUV, Compact y Midsize concentran conjuntamente el **64,11 % del catálogo**.

### ⚙️ Tipo de tracción (`drv`)

En cuanto al sistema de tracción, predominan los vehículos de tracción delantera y 4x4:

| Tracción | Modelos | Porcentaje |
|---|---:|---:|
| Delantera (`f`) | 106 | 45,30 % |
| 4x4 (`4`) | 103 | 44,02 % |
| Trasera (`r`) | 25 | 10,68 % |

Ambas configuraciones representan conjuntamente el **89,32 % de los modelos analizados**.

## ⛽ 3. Rendimiento y eficiencia del combustible

El análisis de las variables de consumo permite establecer una referencia general del rendimiento de los vehículos:

| Indicador | Ciudad (`cty`) | Carretera (`hwy`) |
|---|---:|---:|
| Media | 16,86 mpg | 23,44 mpg |
| Mediana | 17 mpg | 24 mpg |
| Desviación estándar | 4,26 | 5,95 |
| Rango intercuartílico (IQR) | 5 | 9 |
| Mínimo | 9 mpg | 12 mpg |
| Máximo | 35 mpg | 44 mpg |

**Principales observaciones:**

- La eficiencia media es superior en carretera, con aproximadamente **23,44 mpg**, frente a los **16,86 mpg** registrados en ciudad.
- Las medianas se sitúan en 17 mpg para ciudad y 24 mpg para carretera.
- El consumo en carretera presenta una mayor dispersión, tanto en su desviación estándar como en su rango intercuartílico.

## 🔎 4. Análisis de valores atípicos (Outliers)

Se han identificado **5 valores atípicos de alta eficiencia**, correspondientes a vehículos que presentan consumos considerablemente superiores a los del resto del catálogo.

Estos modelos alcanzan valores de hasta:

- **35 mpg en ciudad.**
- **44 mpg en carretera.**

Entre sus características destacan la presencia de motores diésel (`fl = 'd'`) y vehículos de segmentos compactos. Algunos ejemplos son el Volkswagen Jetta y el New Beetle.

Estos valores no deben interpretarse automáticamente como errores en los datos, ya que pueden representar características reales de determinadas tecnologías y configuraciones de vehículos.

## 💡 5. Conclusiones y recomendaciones de negocio

A partir del análisis exploratorio, se extraen las siguientes conclusiones:

1. **Composición del catálogo:** existe una concentración importante de modelos SUV, compactos y medianos.
2. **Configuración de tracción:** la tracción delantera y 4x4 representan la mayor parte de los modelos registrados.
3. **Diferencias de eficiencia:** los vehículos presentan mejores valores de rendimiento en carretera que en ciudad.
4. **Variabilidad:** el consumo en carretera muestra una mayor dispersión entre modelos.
5. **Valores atípicos:** algunos modelos diésel compactos destacan por su elevada eficiencia.

### 📌 Recomendación

No resulta adecuado utilizar un único indicador global de eficiencia para comparar todos los vehículos. Es recomendable segmentar el análisis teniendo en cuenta:

- **Categoría del vehículo:** SUV, compactos, medianos, etc.
- **Tipo de tracción:** delantera, trasera o 4x4.
- **Entorno de conducción:** ciudad o carretera.
- **Tecnología de combustible:** gasolina, diésel y otras configuraciones disponibles.

De esta forma, las comparaciones serán más representativas y permitirán identificar diferencias entre vehículos con características similares.

## ⚠️ 6. Limitaciones del análisis

Es importante tener en cuenta algunas limitaciones antes de interpretar los resultados:

- El conjunto de datos recoge modelos homologados por la EPA correspondientes a los años 1999 y 2008.
- Cada registro representa una variante de vehículo, no una unidad vendida.
- Los porcentajes reflejan la distribución del catálogo, no la cuota de mercado ni las preferencias de los consumidores.
- Los valores de consumo corresponden a pruebas de homologación y no necesariamente representan el comportamiento real de los vehículos en carretera.

## 🏁 7. Conclusión final

El análisis permite obtener una visión general de la composición y eficiencia del catálogo de vehículos estudiado, identificando diferencias entre segmentos, configuraciones de tracción y condiciones de conducción.

La principal conclusión es que **la eficiencia debe analizarse teniendo en cuenta las características de cada vehículo**, evitando comparaciones globales que puedan resultar poco representativas.

Este análisis exploratorio proporciona una base para realizar estudios posteriores más específicos y profundizar en las relaciones entre las características de los vehículos y su rendimiento.