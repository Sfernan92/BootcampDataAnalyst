# 🚗 EDA Cars Fuel Efficiency

### Análisis exploratorio de la eficiencia de automóviles

Un proyecto de análisis de datos para explorar un catálogo histórico de coches y comparar su rendimiento de combustible en ciudad y carretera. A través de estadísticas y visualizaciones, estudiaremos las características de los vehículos y comunicaremos conclusiones teniendo en cuenta las limitaciones de los datos.

<p align="center">
  <img src="https://img.shields.io/badge/Estado-En%20desarrollo-blue" alt="Estado: en desarrollo">
  <img src="https://img.shields.io/badge/An%C3%A1lisis-EDA-orange" alt="Análisis: EDA">
  <img src="https://img.shields.io/badge/Datos-ggplot2%20mpg-green" alt="Datos: ggplot2 mpg">
</p>

## 🎯 ¿De qué trata el proyecto?

Una empresa de movilidad está revisando un catálogo histórico de automóviles y necesita describir su eficiencia y sus segmentos de forma clara.

En este proyecto realizaremos un **análisis exploratorio de datos (EDA)** para conocer las características de los modelos y estudiar su rendimiento en ciudad y carretera.

> **Pregunta principal:** ¿Cómo podemos resumir la eficiencia urbana y en carretera sin interpretar equivocadamente los códigos y las categorías del catálogo?

## 🧭 Objetivos

- 🔍 Inspeccionar la estructura y la calidad de los datos.
- 🏷️ Clasificar las variables según las escalas **NOIR**: nominal, ordinal, intervalo y razón.
- 🚘 Explorar las categorías de vehículos y los tipos de tracción.
- ⛽ Analizar la eficiencia en ciudad y carretera mediante medidas descriptivas.
- 📊 Crear visualizaciones e interpretar sus resultados.
- 💡 Comunicar conclusiones útiles y sus limitaciones.

## 📁 Datos y variables

Trabajaremos con la copia local de `mpg`, disponible en [`datos/datos.csv`](datos/datos.csv).

El conjunto procede de `ggplot2` y la copia incluida en el proyecto procede de `plotnine`. La [documentación del conjunto](https://vincentarelbundock.github.io/Rdatasets/doc/ggplot2/mpg.html) explica sus variables.

| Variable | Descripción |
| --- | --- |
| `manufacturer` | Fabricante del automóvil |
| `model` | Modelo |
| `class` | Categoría del vehículo |
| `drv` | Código de tracción |
| `year` | Año del modelo |
| `displ` | Cilindrada del motor, en litros |
| `cyl` | Número de cilindros |
| `cty` | Rendimiento en ciudad, en millas por galón |
| `hwy` | Rendimiento en carretera, en millas por galón |
| `trans` | Tipo de transmisión |
| `fl` | Código de combustible |

💡 En millas por galón (**mpg**), un valor más alto significa que se recorren más millas por cada galón de combustible.

## 🛠️ Plan de trabajo

1. **Contexto:** definir el problema y qué representa cada registro.
2. **Calidad:** revisar estructura, valores ausentes, códigos y posibles anomalías.
3. **Escalas NOIR:** clasificar y justificar las variables.
4. **Categorías:** estudiar las frecuencias de clases de vehículos y tipos de tracción.
5. **Medidas descriptivas:** analizar el centro, la dispersión y los valores extremos de la eficiencia.
6. **Visualización:** crear un gráfico de barras para `class`, un histograma para `hwy` y un diagrama de caja para `cty`.
7. **Comunicación:** presentar hallazgos, recomendaciones prudentes y limitaciones.

## 🗂️ Estructura del proyecto

```text
├── datos/
│   └── datos.csv             # Datos utilizados en el análisis
├── notebook_eda.ipynb        # Desarrollo del EDA
├── INFORME_ENTREGA.md        # Informe de resultados
├── UNIDAD_DIDACTICA.md       # Enunciado y etapas del proyecto
├── CHECKLIST_INICIAL.md      # Lista de comprobación inicial
├── PISTAS.md                 # Pistas para avanzar
└── README.md                 # Presentación del proyecto
```

## 🧑‍💻 Mi trabajo y solución

En esta sección compartiré cómo voy resolviendo el reto, desde la revisión inicial de los datos hasta la interpretación de los resultados:

- 📓 **[Notebook de análisis](notebook_eda.ipynb):** contendrá los pasos del EDA, el código, las comprobaciones, los gráficos y las explicaciones de lo observado.
- 📝 **[Informe de entrega](INFORME_ENTREGA.md):** recogerá los hallazgos principales, las conclusiones, las recomendaciones y las limitaciones del análisis.

## ▶️ ¿Quieres hacer el proyecto desde cero?

Cuando quieras realizar el proyecto por tu cuenta, encontrarás todos los **archivos necesarios en la carpeta `HAZLO TÚ`**. Allí tendrás las plantillas sin resolver: el notebook preparado para empezar, el informe vacío y las listas de comprobación sin marcar.

💡 **¡Es tu turno!** Utiliza estos archivos para poner en práctica lo aprendido y completar el proyecto desde cero, sin consultar las soluciones.

1. **Clona o descarga** el repositorio y trabaja en tu propia copia.
2. Lee [`UNIDAD_DIDACTICA.md`](UNIDAD_DIDACTICA.md) para conocer el reto y sus etapas.
3. Abre el notebook de la carpeta de plantillas en Jupyter o un entorno compatible y utiliza `datos/datos.csv` como fuente de datos.
4. Desarrolla tu análisis y completa el informe y las listas de comprobación de las plantillas.
5. Consulta [`PISTAS.md`](PISTAS.md) si necesitas ayuda y, cuando quieras, compara tu trabajo con mi solución.

## ⚠️ Alcance y limitaciones

El conjunto contiene un **subconjunto histórico de modelos**. La frecuencia de registros describe el catálogo disponible, no el número de vehículos vendidos ni la distribución de todo el mercado.

Las conclusiones deberán interpretarse dentro de ese alcance.

## 📌 Estado

<kbd>🟢 Proyecto Completado</kbd>

✅ **Archivos finalizados:** ambos archivos están disponibles para que puedas consultarlos como ejemplo de una posible solución y compararlos con tu propio análisis. Recuerda que puede haber otras formas válidas de resolver el reto.

---

<p align="center">
  <b>Explorar los datos, comprender los vehículos y descubrir el camino hacia una mayor eficiencia. 🚗📊</b>
  <br/>
  <sub>Data Analytics · Python · EDA · Eficiencia de combustible</sub>
</p>
