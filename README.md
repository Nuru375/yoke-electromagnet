# yoke-electromagnet

## Resumen
La técnica física para el estudio de superficies basada en el efecto magneto-óptico de Kerr (*MOKE*) requiere de un electroimán que someta la muestra a un campo magnético uniforme y constante.

En este repositorio se desarrolló un algoritmo de optimización de parámetros para el diseño de dicho electroimán. Se tienen en cuenta limitaciones asociadas a la corriente suministrada, la temperatura y potencia disipada del bobinado, el ángulo de incidencia del láser, el material del núcleo y del bobinado, entre otras.

## Directorios
El directorio `/LEGACY` contiene los scripts desarrollados inicialmente en **MATLAB**, así como distintas configuraciones obtenidas para dicho algoritmo.

En el directorio `/electroiman` puede hallarse la migración a **Python** del proyecto, donde se mejoró también el algoritmo y el cálculo de algunas magnitudes mediante métodos numéricos.
