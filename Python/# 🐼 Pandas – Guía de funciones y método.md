# 🐼 Pandas – Guía de funciones y métodos

> 📚 **Chuleta de referencia de Pandas para análisis de datos con Python.**
>
> Recopilación de las principales funciones, métodos y propiedades para crear, explorar, limpiar, transformar, analizar y consultar conjuntos de datos.

---

# 1. 🏗️ Creación y estructura de datos

Funciones para construir y organizar estructuras de datos.

### 🔹 `pd.DataFrame(...)`

- **¿Qué hace?** Construye una tabla (*DataFrame*) a partir de un diccionario, listas o arreglos.
- **¿Para qué se usa?** Para estructurar los datos en filas y columnas organizadas.

### 🔹 `pd.Series(...)`

- **¿Qué hace?** Crea una estructura de datos unidimensional, similar a una columna o lista etiquetada.
- **¿Para qué se usa?** Para agrupar datos y aplicarles funciones de análisis.

### 🔹 `pd.date_range(...)`

- **¿Qué hace?** Genera una secuencia de fechas con una frecuencia determinada.
- **¿Para qué se usa?** Para crear índices temporales o trabajar con series de tiempo.

### 🔹 `pd.Categorical(...)`

- **¿Qué hace?** Convierte datos en una estructura categórica.
- **¿Para qué se usa?** Para trabajar con variables cualitativas que tienen un conjunto limitado de categorías.

---

# 2. 📥 Lectura y escritura de archivos

Funciones para importar datos desde diferentes formatos y guardar los resultados de nuestros análisis.

### 🔹 `pd.read_csv("archivo.csv")`

- **¿Qué hace?** Lee un archivo CSV y lo convierte en un DataFrame.
- **¿Para qué se usa?** Para cargar conjuntos de datos almacenados en archivos CSV.

### 🔹 `pd.read_excel("archivo.xlsx")`

- **¿Qué hace?** Lee un archivo Excel y lo convierte en un DataFrame.
- **¿Para qué se usa?** Para importar datos de hojas de cálculo.

### 🔹 `pd.read_json("archivo.json")`

- **¿Qué hace?** Lee datos almacenados en formato JSON.
- **¿Para qué se usa?** Para importar información procedente de APIs o archivos JSON.

### 🔹 `.to_csv("archivo.csv", index=False)`

- **¿Qué hace?** Exporta un DataFrame a un archivo CSV.
- **¿Para qué se usa?** Para guardar los resultados del análisis y compartirlos.

### 🔹 `.to_excel("archivo.xlsx", index=False)`

- **¿Qué hace?** Exporta un DataFrame a un archivo Excel.
- **¿Para qué se usa?** Para generar informes y guardar tablas de resultados.

---

# 3. 🔍 Exploración y resumen rápido

Propiedades y métodos para conocer la estructura y obtener una primera visión del conjunto de datos.

### 🔹 `.shape` — Propiedad

- **¿Qué hace?** Devuelve una tupla con el tamaño del DataFrame: `(filas, columnas)`.
- **¿Para qué se usa?** Para comprobar cuántos registros y variables contiene el dataset.

### 🔹 `.head(n)`

- **¿Qué hace?** Muestra las primeras `n` filas (por defecto, 5).
- **¿Para qué se usa?** Para visualizar rápidamente los primeros registros.

### 🔹 `.tail(n)`

- **¿Qué hace?** Muestra las últimas `n` filas (por defecto, 5).
- **¿Para qué se usa?** Para comprobar los últimos registros del conjunto de datos.

### 🔹 `.info()`

- **¿Qué hace?** Muestra información general del DataFrame: columnas, cantidad de valores no nulos y tipos de datos.
- **¿Para qué se usa?** Para conocer la estructura del dataset y detectar posibles problemas con los tipos de datos o valores ausentes.

### 🔹 `.describe()`

- **¿Qué hace?** Genera un resumen estadístico con la media, desviación estándar, mínimo, máximo y cuartiles.
- **¿Para qué se usa?** Para analizar la distribución de las variables numéricas.

### 🔹 `.columns` — Propiedad

- **¿Qué hace?** Devuelve los nombres de las columnas del DataFrame.
- **¿Para qué se usa?** Para consultar las variables disponibles o comprobar sus nombres.

### 🔹 `.index` — Propiedad

- **¿Qué hace?** Devuelve las etiquetas del índice de las filas.
- **¿Para qué se usa?** Para consultar los índices que identifican cada registro.

### 🔹 `.dtypes` — Propiedad

- **¿Qué hace?** Devuelve el tipo de dato de cada columna.
- **¿Para qué se usa?** Para comprobar si las variables son numéricas, texto, fechas, booleanas, etc.

### 🔹 `.memory_usage()`

- **¿Qué hace?** Devuelve el consumo de memoria de las columnas.
- **¿Para qué se usa?** Para conocer cuánto espacio ocupa un DataFrame en memoria.

---

# 4. 📊 Conteo y análisis de frecuencias

Funciones para contar registros, analizar categorías y detectar datos ausentes.

### 🔹 `.value_counts()`

- **¿Qué hace?** Cuenta cuántas veces aparece cada valor único.
- **¿Para qué se usa?** Para calcular las frecuencias absolutas de variables cualitativas, como métodos de pago o niveles de satisfacción.

### 🔹 `.count()`

- **¿Qué hace?** Cuenta el número de valores no nulos.
- **¿Para qué se usa?** Para conocer cuántas respuestas válidas tenemos en una columna.

### 🔹 `.unique()`

- **¿Qué hace?** Devuelve los valores únicos de una Serie, sin repetirlos.
- **¿Para qué se usa?** Para conocer qué categorías o valores diferentes existen en una variable.

### 🔹 `.nunique()`

- **¿Qué hace?** Cuenta cuántos valores únicos existen.
- **¿Para qué se usa?** Para conocer la cantidad de categorías diferentes de una columna.

### 🔹 `.isna()` / `.isnull()`

- **¿Qué hace?** Devuelve `True` si encuentra un valor ausente y `False` si contiene un valor válido.
- **¿Para qué se usa?** Para detectar datos ausentes y combinarlos con `.sum()` para contarlos.

**Ejemplo:**

```python
df["Edad"].isna().sum()
```

### 🔹 `.notna()` / `.notnull()`

- **¿Qué hace?** Devuelve `True` cuando el valor no está ausente y `False` cuando es nulo.
- **¿Para qué se usa?** Para identificar los registros que contienen información válida.

---

# 5. 🎯 Selección y localización de datos

Métodos y operadores para acceder a filas, columnas y valores concretos.

### 🔹 `.loc[fila, columna]`

- **¿Qué hace?** Accede a filas y columnas utilizando sus etiquetas o nombres.
- **¿Para qué se usa?** Para seleccionar registros o consultar valores específicos mediante etiquetas.

**Ejemplo:**

```python
df.loc[0, "Nombre"]
```

### 🔹 `.iloc[fila, columna]`

- **¿Qué hace?** Accede a filas y columnas utilizando sus posiciones numéricas, empezando desde `0`.
- **¿Para qué se usa?** Para seleccionar registros o valores según su posición dentro del DataFrame.

**Ejemplos:**

```python
df.iloc[0, 0]      # Primera fila, primera columna
df.iloc[1, 2]      # Segunda fila, tercera columna
df.iloc[:5, :]     # Primeras cinco filas
df.iloc[:, 0]      # Primera columna completa
```

### 🔹 `.at[fila, columna]`

- **¿Qué hace?** Accede a un único valor utilizando las etiquetas de la fila y la columna.
- **¿Para qué se usa?** Para consultar o modificar rápidamente una celda concreta.

### 🔹 `.iat[fila, columna]`

- **¿Qué hace?** Accede a un único valor utilizando posiciones numéricas.
- **¿Para qué se usa?** Para consultar o modificar una celda concreta mediante su posición.

### 🔹 `df["columna"]`

- **¿Qué hace?** Selecciona una columna del DataFrame y devuelve una Serie.
- **¿Para qué se usa?** Para trabajar directamente con una variable.

### 🔹 `df[["columna1", "columna2"]]`

- **¿Qué hace?** Selecciona varias columnas y devuelve otro DataFrame.
- **¿Para qué se usa?** Para trabajar únicamente con las variables que necesitamos.

---

# 6. 🔎 Filtrado de datos

Herramientas para seleccionar registros que cumplen determinadas condiciones.

### 🔹 `df[condición]`

- **¿Qué hace?** Filtra las filas que cumplen una condición lógica.
- **¿Para qué se usa?** Para obtener registros que cumplen criterios concretos.

**Ejemplo:**

```python
df[df["Edad"] > 30]
```

### 🔹 `.isin(lista)`

- **¿Qué hace?** Comprueba si los valores pertenecen a una lista de elementos.
- **¿Para qué se usa?** Para filtrar registros que contienen alguno de los valores indicados.

**Ejemplo:**

```python
df[df["Ciudad"].isin(["Madrid", "Málaga"])]
```

### 🔹 `.between(valor1, valor2)`

- **¿Qué hace?** Comprueba si los valores están dentro de un intervalo, incluyendo sus límites por defecto.
- **¿Para qué se usa?** Para filtrar datos comprendidos entre dos valores.

**Ejemplo:**

```python
df[df["Edad"].between(18, 30)]
```

### 🔹 `.all()`

- **¿Qué hace?** Devuelve `True` si todos los valores de una serie booleana son `True`. Si encuentra algún `False`, devuelve `False`.
- **¿Para qué se usa?** Para comprobar si todas las filas cumplen una condición.

**Ejemplo. Comprobar si todas las edades están entre 0 y 120 años**

```python
edades_validas = df["age"].between(0, 120)
todas_validas = edades_validas.all()

print(todas_validas)
```

La comprobación funciona en dos pasos:

1. `.between(0, 120)` devuelve un `True` o un `False` **por cada edad**.
2. `.all()` reúne esos resultados en **una sola respuesta**.

| Edades | Resultado de `.between(0, 120)` | Resultado de `.all()` |
|---|---|---|
| `17`, `34`, `65` | `True`, `True`, `True` | `True` |
| `17`, `121`, `65` | `True`, `False`, `True` | `False` |

**¿Y si quiero comprobar que todas las personas tienen una edad registrada?**

```python
df["age"].notna().all()
```

`.notna()` devuelve `True` para cada edad presente y `False` para cada edad ausente. Por tanto, si falta una sola edad, `.all()` devuelve `False`.

### 🔹 `.query("condición")`

- **¿Qué hace?** Permite filtrar filas mediante una expresión escrita como texto.
- **¿Para qué se usa?** Para realizar filtros de forma más legible.

**Ejemplo:**

```python
df.query("Edad > 30")
```

### 🔹 `.where(condición)`

- **¿Qué hace?** Mantiene los valores que cumplen una condición y sustituye los demás por valores ausentes o por el valor indicado.
- **¿Para qué se usa?** Para conservar la estructura de los datos mientras aplicamos condiciones.

---

# 7. 🧹 Limpieza y tratamiento de datos

Funciones fundamentales para preparar los datos antes de realizar un análisis.

### 🔹 `.dropna()`

- **¿Qué hace?** Elimina las filas o columnas que contienen valores ausentes.
- **¿Para qué se usa?** Para eliminar registros incompletos cuando sea adecuado.

### 🔹 `.fillna(valor)`

- **¿Qué hace?** Sustituye los valores ausentes por el valor indicado.
- **¿Para qué se usa?** Para completar datos que faltan, utilizando valores como `0`, una media o una categoría.

**Ejemplo:**

```python
df["Edad"] = df["Edad"].fillna(0)
```

### 🔹 `.drop_duplicates()`

- **¿Qué hace?** Elimina los registros duplicados.
- **¿Para qué se usa?** Para evitar contar varias veces la misma información.

### 🔹 `.duplicated()`

- **¿Qué hace?** Identifica las filas duplicadas y devuelve valores booleanos.
- **¿Para qué se usa?** Para detectar registros repetidos antes de eliminarlos.

### 🔹 `.replace(valor_antiguo, valor_nuevo)`

- **¿Qué hace?** Sustituye valores concretos por otros.
- **¿Para qué se usa?** Para corregir categorías, unificar nombres o reemplazar valores incorrectos.

**Ejemplo:**

```python
df["Ciudad"] = df["Ciudad"].replace("Malaga", "Málaga")
```

### 🔹 `.drop()`

- **¿Qué hace?** Elimina filas o columnas determinadas.
- **¿Para qué se usa?** Para quitar información que no necesitamos.

**Ejemplo:**

```python
df.drop(columns=["Edad"])
```

### 🔹 `.isna().sum()`

- **¿Qué hace?** Cuenta los valores ausentes de cada columna.
- **¿Para qué se usa?** Para realizar una auditoría rápida de los datos incompletos.

---

# 8. ✏️ Transformación y modificación de datos

Métodos para modificar columnas, cambiar tipos de datos y reorganizar información.

### 🔹 `.astype(tipo)`

- **¿Qué hace?** Cambia el tipo de dato de una columna o Serie.
- **¿Para qué se usa?** Para convertir datos, por ejemplo, de texto a números enteros.

**Ejemplo:**

```python
df["Edad"] = df["Edad"].astype(int)
```

### 🔹 `pd.cut(...)`

- **¿Qué hace?** Agrupa valores numéricos en intervalos y asigna a cada fila la categoría que le corresponde.
- **¿Para qué se usa?** Para crear grupos como tramos de edad, rangos de precios o niveles de ingresos.

```python
df["tramo_edad"] = pd.cut(
    df["age"],
    bins=[-0.1, 17, 34, 120],
    labels=["0-17", "18-34", "35+"]
)
```

#### ¿Qué significa cada parte?

- **`df["age"]`** es la columna de origen y contiene las edades exactas.
- **`bins`** define los límites de los intervalos. Cada pareja de límites consecutivos forma un intervalo, así que **4 límites crean 3 intervalos**.
- **`labels`** asigna un nombre a cada intervalo, en el mismo orden. Debe haber **una etiqueta por intervalo**.
- **`df["tramo_edad"]`** es la nueva columna donde se guarda la etiqueta que le corresponde a cada edad.

| Intervalo definido por `bins` | Edades enteras que incluye | Etiqueta de `labels` |
|---|---|---|
| Mayor que `-0.1` y menor o igual que `17` | 0 a 17 | `0-17` |
| Mayor que `17` y menor o igual que `34` | 18 a 34 | `18-34` |
| Mayor que `34` y menor o igual que `120` | 35 a 120 | `35+` |

Por defecto, `pd.cut()` **excluye el límite izquierdo e incluye el derecho**. Por eso, `17` queda en el primer tramo y `18` en el segundo. El límite `-0.1` permite que `0` entre en el primer tramo.

Las etiquetas son los nombres que se muestran. **Los límites de `bins` deciden qué valores entran en cada grupo**. Por ejemplo, aunque la última etiqueta sea `35+`, una edad de `121` queda fuera y aparece como `NaN`. Si quieres que el último tramo no tenga límite superior, sustituye `120` por `float("inf")`.

### 🔹 `.rename()`

- **¿Qué hace?** Cambia el nombre de filas o columnas.
- **¿Para qué se usa?** Para mejorar la claridad y uniformidad de los nombres.

**Ejemplo:**

```python
df.rename(columns={"Nombre": "Cliente"})
```

### 🔹 `.assign()`

- **¿Qué hace?** Crea nuevas columnas o modifica columnas existentes y devuelve un nuevo DataFrame.
- **¿Para qué se usa?** Para añadir variables calculadas.

**Ejemplo:**

```python
df.assign(IVA=df["Precio"] * 0.21)
```

### 🔹 `.apply(función)`

- **¿Qué hace?** Aplica una función a los elementos de una Serie o a las filas o columnas de un DataFrame.
- **¿Para qué se usa?** Para realizar transformaciones o cálculos personalizados.

**Ejemplo:**

```python
df["Edad"].apply(lambda x: x + 1)
```

### 🔹 `.map(diccionario)`

- **¿Qué hace?** Sustituye o transforma los valores de una Serie utilizando un diccionario o una función.
- **¿Para qué se usa?** Para convertir categorías en otros valores o asignar equivalencias.

**Ejemplo:**

```python
df["Sexo"].map({
    "H": "Hombre",
    "M": "Mujer"
})
```

### 🔹 `.reindex(lista, fill_value=0)`

- **¿Qué hace?** Reorganiza los índices de una Serie o DataFrame según los elementos indicados.
- **¿Para qué se usa?** Para mantener todas las categorías de una variable ordinal, incluso cuando alguna no tiene respuestas, asignándole una frecuencia de `0`.

### 🔹 `.cumsum()`

- **¿Qué hace?** Suma los valores progresivamente.
- **¿Para qué se usa?** Para calcular frecuencias acumuladas y responder preguntas como «¿cuántos clientes tienen una satisfacción como máximo de nivel 3?».

### 🔹 `.sort_values()`

- **¿Qué hace?** Ordena los valores de una columna o Serie de menor a mayor o viceversa.
- **¿Para qué se usa?** Para organizar los registros y facilitar su análisis.

**Ejemplo:**

```python
df.sort_values(by="Edad", ascending=False)
```

### 🔹 `.sort_index()`

- **¿Qué hace?** Ordena las filas o columnas según sus etiquetas de índice.
- **¿Para qué se usa?** Para organizar los datos según el índice.

### 🔹 `.reset_index(drop=True)`

- **¿Qué hace?** Reinicia los índices numéricos de las filas. Con `drop=True`, elimina el índice anterior.
- **¿Para qué se usa?** Para reorganizar los índices después de ordenar o filtrar registros.

### 🔹 `.set_index("columna")`

- **¿Qué hace?** Establece una columna como índice del DataFrame.
- **¿Para qué se usa?** Para utilizar una variable como identificador de los registros.

### 🔹 `.sample(n)`

- **¿Qué hace?** Selecciona una muestra aleatoria de `n` filas.
- **¿Para qué se usa?** Para revisar una selección aleatoria de registros o realizar pruebas.
### 🔹 `.tolist()`

- **¿Qué hace?** Convierte una Serie de Pandas o un array de NumPy en una lista normal de Python (`list`).
- **¿Para qué se usa?** Para extraer los valores y trabajar con ellos utilizando las operaciones propias de las listas de Python.

**Ejemplo:**

```python
edades = df["Edad"].tolist()
```

---

# 9. 📈 Estadística y agrupación de datos

Funciones para obtener medidas estadísticas y analizar grupos de información.

### 🔹 `.mean()`

- **¿Qué hace?** Calcula la media aritmética.
- **¿Para qué se usa?** Para conocer el promedio de una variable numérica.

### 🔹 `.median()`

- **¿Qué hace?** Calcula la mediana, el valor central de los datos ordenados.
- **¿Para qué se usa?** Para conocer el valor que divide los datos en dos mitades.

### 🔹 `.mode()`

- **¿Qué hace?** Devuelve el valor o los valores que más se repiten.
- **¿Para qué se usa?** Para identificar la moda de una variable.

### 🔹 `.sum()`

- **¿Qué hace?** Suma los valores de una Serie o DataFrame.
- **¿Para qué se usa?** Para calcular totales y frecuencias acumuladas de forma sencilla.

### 🔹 `.min()` / `.max()`

- **¿Qué hace?** Devuelve el valor mínimo o máximo.
- **¿Para qué se usa?** Para conocer los extremos de una variable.

### 🔹 `.std()`

- **¿Qué hace?** Calcula la desviación estándar.
- **¿Para qué se usa?** Para medir cuánto se dispersan los datos respecto a la media.

### 🔹 `.var()`

- **¿Qué hace?** Calcula la varianza.
- **¿Para qué se usa?** Para medir la dispersión de los datos respecto a la media, expresada en unidades al cuadrado.

### 🔹 `.quantile(valor)`

- **¿Qué hace?** Calcula el cuantil indicado.
- **¿Para qué se usa?** Para conocer valores que dividen la distribución en determinadas proporciones.

**Ejemplo:**

```python
df["Edad"].quantile(0.75)
```

### 🔹 `.corr()`

- **¿Qué hace?** Calcula la correlación entre las variables numéricas.
- **¿Para qué se usa?** Para estudiar la relación entre variables.

### 🔹 `.groupby("columna")`

- **¿Qué hace?** Agrupa los registros según los valores de una o varias columnas.
- **¿Para qué se usa?** Para realizar análisis separados por categorías.

**Ejemplo:**

```python
df.groupby("Ciudad")["Edad"].mean()
```

### 🔹 `.agg()`

- **¿Qué hace?** Aplica una o varias funciones de agregación.
- **¿Para qué se usa?** Para obtener diferentes estadísticas de una misma variable o grupo.

**Ejemplo:**

```python
df.groupby("Ciudad")["Edad"].agg(["mean", "min", "max"])
```

---

# 10. 🔗 Unión y combinación de tablas

Funciones para combinar información procedente de diferentes DataFrames.

### 🔹 `pd.concat([df1, df2])`

- **¿Qué hace?** Concatena dos o más DataFrames.
- **¿Para qué se usa?** Para unir conjuntos de datos por filas o columnas.

**Ejemplo:**

```python
pd.concat([df1, df2], axis=0)
```

### 🔹 `pd.merge(df1, df2, on="ID")`

- **¿Qué hace?** Combina dos DataFrames utilizando una columna común.
- **¿Para qué se usa?** Para relacionar información de diferentes tablas, como si realizáramos un JOIN en SQL.

**Ejemplo:**

```python
pd.merge(df1, df2, on="ID", how="inner")
```

### 🔹 `.join()`

- **¿Qué hace?** Combina DataFrames utilizando principalmente sus índices.
- **¿Para qué se usa?** Para unir información relacionada mediante índices compartidos.

---

# 11. 🔠 Manipulación de cadenas de texto

Métodos para limpiar, transformar y analizar columnas que contienen texto.

> 💡 Estos métodos suelen utilizar el accesor `.str` de Pandas.

### 🔹 `.str.lower()`

- **¿Qué hace?** Convierte todos los caracteres a minúsculas.
- **¿Para qué se usa?** Para unificar textos y evitar diferencias entre mayúsculas y minúsculas.

### 🔹 `.str.upper()`

- **¿Qué hace?** Convierte todos los caracteres a mayúsculas.
- **¿Para qué se usa?** Para normalizar textos.

### 🔹 `.str.strip()`

- **¿Qué hace?** Elimina espacios en blanco al principio y al final del texto.
- **¿Para qué se usa?** Para limpiar datos de texto que contienen espacios innecesarios.

### 🔹 `.str.replace("antiguo", "nuevo")`

- **¿Qué hace?** Sustituye partes del texto por otras.
- **¿Para qué se usa?** Para corregir o unificar información textual.

### 🔹 `.str.contains("texto")`

- **¿Qué hace?** Comprueba si una cadena contiene un texto determinado.
- **¿Para qué se usa?** Para localizar registros que contienen una palabra o expresión.

### 🔹 `.str.len()`

- **¿Qué hace?** Devuelve la longitud de cada cadena.
- **¿Para qué se usa?** Para conocer el número de caracteres de cada valor.

### 🔹 `.str.split("separador")`

- **¿Qué hace?** Divide una cadena en diferentes partes utilizando un separador.
- **¿Para qué se usa?** Para separar información que se encuentra agrupada en una misma columna.

---

# 12. 📐 Reestructuración de datos

Funciones para cambiar la organización de las tablas y facilitar su interpretación.

### 🔹 `.pivot_table()`

- **¿Qué hace?** Crea una tabla dinámica que resume los datos utilizando una función de agregación.
- **¿Para qué se usa?** Para cruzar variables y obtener resúmenes estadísticos por categorías.

### 🔹 `.pivot()`

- **¿Qué hace?** Reorganiza los datos convirtiendo los valores de una columna en nuevas columnas.
- **¿Para qué se usa?** Para transformar datos de formato largo a formato ancho, sin realizar agregaciones.

### 🔹 `.melt()`

- **¿Qué hace?** Transforma columnas en filas, pasando de formato ancho a formato largo.
- **¿Para qué se usa?** Para reorganizar conjuntos de datos y facilitar determinados análisis.

### 🔹 `pd.crosstab()`

- **¿Qué hace?** Genera una tabla de contingencia que muestra la frecuencia de combinación entre dos o más variables.
- **¿Para qué se usa?** Para estudiar la relación entre variables cualitativas y comparar sus frecuencias.

### 🔹 `.explode()`

- **¿Qué hace?** Transforma los elementos de una lista almacenada en una celda en filas individuales.
- **¿Para qué se usa?** Para separar registros que contienen varios valores agrupados en una misma celda.

---

# 13. 💡 Resumen rápido de funciones y métodos

| Función / Método | Utilidad principal |
|:---|:---|
| `pd.DataFrame()` | 🏗️ Crear tablas |
| `pd.Series()` | 📋 Crear Series |
| `pd.read_csv()` | 📥 Leer CSV |
| `pd.read_excel()` | 📥 Leer Excel |
| `.to_csv()` | 💾 Exportar CSV |
| `.shape` | 📐 Consultar dimensiones |
| `.head()` / `.tail()` | 👀 Visualizar registros |
| `.info()` | 🔍 Consultar estructura |
| `.describe()` | 📊 Estadísticas descriptivas |
| `.columns` | 🏷️ Consultar columnas |
| `.dtypes` | 🔠 Consultar tipos de datos |
| `.value_counts()` | 🔢 Calcular frecuencias |
| `.count()` | ✅ Contar valores no nulos |
| `.unique()` | 💎 Obtener valores únicos |
| `.nunique()` | 🔢 Contar valores únicos |
| `.isna()` / `.isnull()` | ⚠️ Detectar valores ausentes |
| `.loc[]` | 🎯 Seleccionar por etiquetas |
| `.iloc[]` | 🎯 Seleccionar por posiciones |
| `.at[]` / `.iat[]` | 📍 Acceder a una celda |
| `df[condición]` | 🔎 Filtrar registros |
| `.isin()` | 🔍 Buscar valores de una lista |
| `.between()` | ↔️ Filtrar por intervalos |
| `.all()` | ✅ Comprobar si todos los valores de una serie booleana son `True` |
| `.query()` | 🔎 Filtrar mediante expresiones |
| `.dropna()` | 🧹 Eliminar valores ausentes |
| `.fillna()` | 🩹 Rellenar valores ausentes |
| `.drop_duplicates()` | 🧹 Eliminar duplicados |
| `.duplicated()` | 🔍 Detectar duplicados |
| `.replace()` | 🔄 Sustituir valores |
| `.astype()` | 🔠 Cambiar tipos de datos |
| `pd.cut()` | 📊 Agrupar valores numéricos en intervalos |
| `.rename()` | ✏️ Renombrar columnas |
| `.assign()` | ➕ Crear columnas |
| `.apply()` / `.map()` | ⚙️ Aplicar transformaciones |
| `.reindex()` | 🔄 Reorganizar índices |
| `.cumsum()` | ➕ Sumar acumulativamente |
| `.sort_values()` | ↕️ Ordenar valores |
| `.reset_index()` | 🔃 Reiniciar índices |
| `.mean()` / `.median()` | 📊 Media y mediana |
| `.mode()` | 📈 Moda |
| `.std()` / `.var()` | 📉 Dispersión |
| `.corr()` | 🔗 Correlaciones |
| `.groupby()` | 📊 Agrupar datos |
| `.agg()` | 🧮 Agregar estadísticas |
| `pd.concat()` | 🔗 Concatenar tablas |
| `pd.merge()` | 🔗 Combinar tablas |
| `.str.lower()` / `.str.upper()` | 🔠 Transformar texto |
| `.str.strip()` | 🧹 Limpiar espacios |
| `.pivot_table()` | 📊 Crear tablas dinámicas |
| `pd.crosstab()` | 📊 Crear tablas de contingencia |
| `.melt()` | 🔄 Pasar de formato ancho a largo |

---

---

## ⭐ Mi recomendación: ¿qué deberías dominar primero?

No hace falta memorizarlo todo de golpe. Lo ideal es ir aprendiendo y practicando los métodos siguiendo este orden de prioridad.

| Prioridad | Métodos que conviene practicar |
|:---|:---|
| 🟢 **1. Esenciales** | `read_csv()`, `head()`, `info()`, `describe()`, `shape`, `columns` |
| 🟢 **2. Selección** | `loc[]`, `iloc[]`, `isin()`, `between()` |
| 🟢 **3. Limpieza** | `isna()`, `fillna()`, `dropna()`, `drop_duplicates()`, `astype()` |
| 🔵 **4. Análisis** | `value_counts()`, `mean()`, `median()`, `groupby()`, `agg()` |
| 🔵 **5. Transformación** | `apply()`, `map()`, `sort_values()`, `merge()`, `concat()` |

### 💡 Consejo de aprendizaje

No te limites a memorizar qué hace cada método. Intenta aplicarlo con diferentes conjuntos de datos y situaciones reales.

**La práctica es la mejor forma de aprender a trabajar con Pandas.** 🐼

## 🎓 Objetivo de esta guía

Tener una referencia práctica de las herramientas más utilizadas de Pandas durante el análisis de datos:

- 🏗️ Crear y estructurar conjuntos de datos.
- 🔍 Explorar y comprender la información.
- 🧹 Detectar y corregir problemas de calidad de datos.
- 🎯 Seleccionar y filtrar registros.
- 🔄 Transformar y preparar variables.
- 📊 Calcular estadísticas y analizar frecuencias.
- 🔗 Combinar diferentes fuentes de información.
- 📈 Obtener conclusiones a partir de los datos.

**Python · Pandas · Data Analysis**

*Guía de consulta y aprendizaje. Se irá ampliando conforme avance la formación.*