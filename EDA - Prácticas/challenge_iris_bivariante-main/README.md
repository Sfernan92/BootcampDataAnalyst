# 🌸 Challenge Iris — Análisis bivariante

### Del análisis exploratorio univariante al bivariante

Un proyecto de análisis de datos centrado en el conjunto de datos **Iris**, cuyo objetivo es profundizar en el análisis exploratorio y estudiar la relación entre dos variables numéricas: la longitud y la anchura de los pétalos.

A través de la manipulación de datos y la visualización, exploraremos cómo se relacionan ambas características y qué patrones aparecen al diferenciar las tres especies de flores.

<p align="center">
  <img src="https://img.shields.io/badge/Estado-Completado-green" alt="Estado: Completado">
  <img src="https://img.shields.io/badge/An%C3%A1lisis-EDA%20Bivariante-orange" alt="Análisis: EDA bivariante">
  <img src="https://img.shields.io/badge/Datos-Iris%20Dataset-purple" alt="Datos: Iris Dataset">
  <img src="https://img.shields.io/badge/Python-Pandas%20%7C%20Matplotlib-blue" alt="Tecnologías: Python, Pandas y Matplotlib">
</p>


## 🎯 ¿De qué trata el proyecto?

Un vivero quiere decidir si una ficha descriptiva general es suficiente para representar su catálogo de flores o si sería más útil elaborar fichas diferenciadas por especie.

Para ello, partiremos del análisis exploratorio univariante realizado anteriormente y ampliaremos el estudio para observar cómo se relacionan dos características de las flores.

En concreto, analizaremos la longitud y la anchura de los pétalos, incorporando la especie como variable de segmentación para identificar posibles agrupaciones y diferencias.

> **Pregunta principal:** ¿Podría la especie explicar las agrupaciones que observamos en la relación entre longitud y anchura de los pétalos?

## 🧭 Objetivos

- 🔍 Comprender el contexto del problema y definir qué queremos investigar.
- 🏷️ Clasificar las variables según las escalas **NOIR**: nominal, ordinal, intervalo y razón.
- 🐼 Manipular y preparar los datos utilizando Pandas.
- 🌸 Analizar la relación entre la longitud y la anchura de los pétalos.
- 📊 Crear una visualización que permita comparar los resultados por especie.
- 💡 Interpretar los patrones observados y extraer conclusiones.
- 📝 Elaborar una recomendación teniendo en cuenta el contexto del negocio y las limitaciones del análisis.

## 📁 Datos y variables

Trabajaremos con una copia local del conjunto de datos **Iris**, disponible en [`datos/datos.csv`](datos/datos.csv).

El conjunto de datos procede de **Iris**, un dataset clásico introducido por Ronald Fisher y disponible en la biblioteca `scikit-learn`. La [documentación oficial de scikit-learn](https://scikit-learn.org/stable/modules/generated/sklearn.datasets.load_iris.html) describe el conjunto, sus características y las tres especies de flores incluidas.

Se trata de uno de los conjuntos de datos más conocidos en análisis de datos y aprendizaje automático. Contiene mediciones de tres especies de flores del género Iris, con cuatro características numéricas por registro.

Las variables principales del conjunto son:

| Variable       | Descripción         |
| -------------- | ------------------- |
| `sepal_length` | Longitud del sépalo |
| `sepal_width`  | Anchura del sépalo  |
| `petal_length` | Longitud del pétalo |
| `petal_width`  | Anchura del pétalo  |
| `species`      | Especie de la flor  |

💡 **En este reto nos centraremos especialmente en `petal_length` y `petal_width`**, utilizando `species` para diferenciar las agrupaciones observadas en el gráfico.

La copia local procede del conjunto Iris de Scikit-learn, con los nombres de columnas y las etiquetas adaptados al formato del conjunto de referencia de R. Se recomienda utilizar el CSV incluido en el proyecto para mantener la reproducibilidad del análisis.

## 🛠️ Plan de trabajo

El reto está diseñado para completarse en aproximadamente **60 minutos**, combinando un ejemplo docente inicial con el desarrollo individual de cinco etapas.

1. **Contexto:** comprender el problema de negocio, definir la pregunta directora y establecer qué queremos descubrir.
2. **Escalas NOIR:** identificar y clasificar las variables del conjunto de datos según su escala de medida.
3. **Manipulación de datos:** preparar los datos necesarios para estudiar la relación entre las variables seleccionadas.
4. **Visualización:** construir un gráfico bivariante segmentado por especie para observar las posibles agrupaciones.
5. **Interpretación y recomendación:** explicar los resultados, valorar si conviene elaborar fichas diferenciadas por especie y comunicar una conclusión razonada.

## 🗂️ Estructura del proyecto

```text
challenge_iris_bivariante/
│
├── datos/
│   └── datos.csv          # Conjunto de datos Iris
│
├── challenge.ipynb        # Notebook con ejemplo y reto
├── CHECKLIST.md           # Lista de comprobación
├── PISTAS.md               # Pistas para completar las etapas
├── INFORME.md              # Plantilla del informe final
├── requirements.txt        # Dependencias del proyecto
├── .gitignore              # Archivos excluidos de Git
└── README.md               # Presentación del proyecto
```

## 🧑‍💻 Mi trabajo y solución

En este proyecto se recoge el desarrollo del reto, desde la comprensión inicial del problema hasta la interpretación de los resultados.

- 📓 **[Notebook de análisis](challenge.ipynb):** incluye un ejemplo resuelto y el planteamiento del reto para desarrollar individualmente las distintas etapas.
- 📝 **[Informe de entrega](INFORME.md):** plantilla para documentar el análisis, recoger los principales hallazgos, interpretar la visualización y presentar una recomendación.
- ☑️ **[Checklist](CHECKLIST.md):** permite comprobar los pasos de preparación y revisar que se han completado los aspectos fundamentales del reto.
- 💡 **[Pistas](PISTAS.md):** incluye diferentes niveles de ayuda para avanzar en cada etapa cuando surjan dificultades.

## ▶️ ¿Quieres hacer el proyecto desde cero?

Si quieres realizar el reto por tu cuenta, encontrarás todos los **archivos necesarios en la raíz del repositorio**. El notebook incluye el ejemplo docente y el planteamiento sin resolver, mientras que el informe y la checklist te permitirán desarrollar y documentar tu propio análisis.

💡 **¡Es tu turno!** Intenta completar el reto antes de consultar el ejemplo resuelto. Así podrás poner en práctica lo aprendido y comparar después tus resultados con una posible solución.

1. **Clona o descarga** el repositorio y trabaja en tu propia copia.
2. Lee el contexto del proyecto en este README para conocer el objetivo y la pregunta principal.
3. Completa [`CHECKLIST.md`](CHECKLIST.md) para preparar el entorno y organizar el trabajo.
4. Abre [`challenge.ipynb`](challenge.ipynb) en VS Code o Jupyter y selecciona tu entorno Python. Ejecuta el notebook desde la raíz del repositorio.
5. Utiliza [`datos/datos.csv`](datos/datos.csv) como fuente de datos.
6. Desarrolla individualmente las cinco etapas del reto y completa [`INFORME.md`](INFORME.md).
7. Consulta [`PISTAS.md`](PISTAS.md) si necesitas ayuda, avanzando un nivel cada vez.
8. Cuando termines, compara tu análisis con el ejemplo docente y revisa tus conclusiones.

### ⚙️ Instalación de dependencias

El proyecto utiliza Python y las siguientes bibliotecas:

- `pandas`: manipulación y análisis de datos.
- `matplotlib`: creación de visualizaciones.

Puedes instalar las dependencias desde la raíz del repositorio:

```bash
pip install -r requirements.txt
```

## ⚠️ Alcance y limitaciones

Este reto tiene un enfoque **descriptivo y exploratorio**. Su finalidad es identificar patrones y estudiar las relaciones entre las características de las flores, no demostrar relaciones causales.

Es importante tener en cuenta que:

- El conjunto de datos contiene tres especies y cuatro características numéricas.
- La segmentación por especie permite incorporar una tercera variable al análisis visual.
- Las agrupaciones observadas deben interpretarse dentro del conjunto de datos disponible.
- No se exige realizar análisis de correlación, regresión ni pruebas de inferencia estadística.

Por tanto, el gráfico segmentado constituye una primera aproximación al análisis multivariante descriptivo, pero no permite establecer relaciones de causalidad.

## 📌 Evaluación

El reto contempla los siguientes criterios de evaluación:

| Criterio                            |      Peso |
| ----------------------------------- | --------: |
| Comprensión del contexto de negocio |      10 % |
| Clasificación de variables (NOIR)   |      10 % |
| Manipulación de datos               |      20 % |
| Elaboración del gráfico             |      20 % |
| Interpretación de resultados        |      25 % |
| Recomendación final                 |      15 % |
| **Total**                           | **100 %** |

## 📌 Estado

<kbd>🟢 Completado</kbd>

✅ **Proyecto terminado.** El [notebook de análisis](challenge.ipynb) y el [informe de entrega](INFORME.md) recogen el EDA completo, desde la preparación de los datos hasta la recomendación para el vivero. También puedes leer el [resumen de conclusiones](CONCLUSION.md).

🌱 Si quieres resolver el reto por tu cuenta, empieza en la carpeta [Hazlo TÚ](Hazlo%20T%C3%9A) y consulta mi análisis cuando quieras comparar tus resultados. Hay varias formas válidas de resolver el reto si las conclusiones se apoyan en los datos.

Recuerda que puede haber otras formas válidas de resolver el reto y de interpretar los resultados, siempre que estén correctamente justificadas.

---

<p align="center"><b>De explorar variables por separado a descubrir las relaciones que esconden los datos. 🌸📊</b>   
<br/><sub>Data Analytics · Python · Pandas · Matplotlib · EDA Bivariante</sub></p>
