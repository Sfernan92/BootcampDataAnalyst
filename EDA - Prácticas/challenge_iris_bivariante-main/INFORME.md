# Informe de entrega
Autor/a: Sandra Fernández

## Pregunta de negocio

La pregunta sería **¿Le conviene al vivero usar una ficha general o preparar una por especie?**

## Unidad de observación y variables

Cada fila representa una flor. La longitud y la anchura del pétalo se miden en centímetros y son variables de razón. La especie es nominal.

## Evidencia gráfica

Referencia a las celdas del notebook: El global está en Ejemplo docente y el segmentado en Etapa 3.

## Hallazgos

- En el conjunto de las flores, los pétalos más largos tienden a ser también más anchos. Dentro de cada especie, esta tendencia se aprecia con mayor claridad en `versicolor`.

- En el gráfico por especies, `setosa` forma un grupo separado, con los pétalos más cortos y estrechos. Las observaciones de `versicolor` y `virginica` se solapan en parte, por lo que algunas flores de ambas especies tienen medidas parecidas.

## Recomendación de negocio

Recomiendo que el vivero prepare una ficha por especie e incluya los rangos de longitud y anchura del pétalo. Las fichas permitirían describir características propias de cada especie, como el menor tamaño de los pétalos de `setosa`. Para distinguir flores de `versicolor` y `virginica` en la zona de solapamiento, convendría incluir otras características.

## Limitaciones

El análisis se basa en dos medidas del pétalo y en una muestra de 150 flores, 50 por especie. Los gráficos muestran una asociación descriptiva. El solapamiento entre `versicolor` y `virginica` limita la identificación de algunas flores usando solo estas dos medidas.

## Siguiente pregunta de investigación

¿Es más fuerte la relación entre la longitud y la anchura del pétalo en el conjunto de las flores que dentro de cada especie? Mi hipótesis es que las diferencias de tamaño entre especies contribuyen a la tendencia creciente que se observa en el gráfico global. Para evaluarla, compararía la correlación global con la correlación dentro de cada especie.
