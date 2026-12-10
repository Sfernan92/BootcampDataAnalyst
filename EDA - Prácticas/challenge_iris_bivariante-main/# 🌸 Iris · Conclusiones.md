# 🌸 Iris · Conclusiones del EDA bivariante

## 🎯 La pregunta del vivero

¿Basta una ficha general para describir las flores del catálogo o conviene preparar una por especie? Para responder, pasamos de observar cada medida por separado en el EDA univariante a estudiar cómo se relacionan la longitud y la anchura del pétalo. Después incorporamos la especie para entender mejor las agrupaciones.

## 🔎 Los datos y las variables

Cada fila de [`datos/datos.csv`](datos/datos.csv) representa una flor. Trabajamos con **150 observaciones**, 50 de cada especie (`setosa`, `versicolor` y `virginica`), y comprobamos que las columnas tenían cero valores nulos.

| Variable | Escala NOIR | Papel en el análisis |
| --- | --- | --- |
| `Petal.Length` | Razón | Longitud del pétalo en cm, eje horizontal |
| `Petal.Width` | Razón | Anchura del pétalo en cm, eje vertical |
| `Species` | Nominal | Especie de la flor, diferenciada por color |

Las medidas tienen un cero que representa ausencia de la magnitud. La especie identifica categorías sin un orden natural.

## 📊 Lo que mostraron los gráficos

En el [notebook](challenge.ipynb) construimos dos diagramas de dispersión. El **gráfico global**, en el ejemplo docente, muestra una tendencia creciente y dos concentraciones de puntos. El **gráfico por especie**, en la etapa 3, conserva los mismos ejes y añade un color para cada especie. Ambos representan las 150 flores.

- 🌱 **`setosa`** forma el grupo de pétalos más cortos y estrechos. Su longitud va de **1 a 1,9 cm**, claramente separada de las otras dos especies en esta muestra.
- 🌿 **`versicolor` y `virginica`** se solapan parcialmente. Sus rangos se cruzan entre **4,5 y 5,1 cm** de longitud y entre **1,4 y 1,8 cm** de anchura. En esa zona, las dos medidas por sí solas dejan casos ambiguos.
- 📈 **Dentro de cada especie**, la tendencia creciente se aprecia con mayor claridad en `versicolor` y es más débil en `setosa` y `virginica`. La nube global recoge tanto la variación entre flores de una misma especie como las diferencias de tamaño entre especies.

## 🪴 Recomendación para el vivero

**Preparar una ficha descriptiva por especie** con los rangos de longitud y anchura del pétalo. Así se pueden comunicar diferencias como el menor tamaño del pétalo de `setosa` y dejar visible el solapamiento entre `versicolor` y `virginica`. Para distinguir flores en esa zona, valdría la pena explorar también la longitud y la anchura del sépalo.

La recomendación se basa en dos medidas de 150 flores. Los gráficos muestran asociaciones en esta muestra y la identificación de una flor concreta puede requerir más características.

## 🔭 Hipótesis para el siguiente EDA

**Esperamos que la relación entre longitud y anchura del pétalo sea más fuerte en el conjunto de las flores que dentro de cada especie.** Para evaluar la hipótesis, calcularíamos la correlación global y la compararíamos con las tres correlaciones por especie. Una correlación global mayor que las de los tres grupos apoyaría la idea de que las diferencias entre especies contribuyen al patrón observado.

---

📓 [Notebook de análisis](challenge.ipynb) · 📝 [Informe de entrega](INFORME.md) · ✅ [Checklist](CHECKLIST.md)
