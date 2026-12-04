# PRACTICA-CALIFICADA-04
# PRÁCTICA CALIFICADA 04
## Sistematización y métodos estadísticos con R

### 1. Descripción del proyecto
Este proyecto tiene como finalidad analizar la relación entre las horas semanales de práctica con R y el puntaje obtenido en estadística, utilizando el lenguaje de programación R.

### 2. Objetivo
Evaluar la relación entre las horas de práctica y el rendimiento académico mediante estadística descriptiva y el coeficiente de correlación de Pearson.

### 3. Estructura del proyecto

- `datos/`: contiene la base de datos practica.csv.
- `analisis.R`: contiene el código para realizar el análisis estadístico.
- `resultados/`: carpeta generada automáticamente al ejecutar el programa.

### 4. Resultados del análisis

Se recibieron 11 registros, de los cuales 10 fueron analizados y uno fue excluido por presentar un dato faltante (E11).

| Indicador | Resultado |
|---|---:|
| Media de horas | 5.50 |
| Desviación estándar de horas | 3.0277 |
| Media del puntaje | 15.30 |
| Desviación estándar del puntaje | 2.7508 |
| Correlación de Pearson | 0.9406 |
| Valor p | 0.000050798 |
| Intervalo de confianza del 95 % | 0.7625 – 0.9862 |

### 5. Interpretación

Se encontró una correlación positiva fuerte entre las horas semanales de práctica con R y el puntaje de estadística (r = 0.9406). El resultado fue estadísticamente significativo (p < 0.05).

Esto indica que, en los datos analizados, a mayor cantidad de horas de práctica se observa una tendencia a obtener mayores puntajes. Sin embargo, la correlación no demuestra causalidad.

### 6. Ejecución del proyecto

Para reproducir el análisis:

1. Abrir el proyecto en RStudio.
2. Verificar que exista el archivo `datos/practica.csv`.
3. Abrir `analisis.R`.
4. Ejecutar el archivo mediante el botón Source.
5. Revisar los archivos generados en la carpeta resultados.

### 7. Archivos generados

- `resumen.csv`: resumen estadístico.
- `dispersion.png`: gráfico de dispersión.
- `correlacion.txt`: resultados de la correlación de Pearson.
- `sesion.txt`: información de la sesión de R.

8. Conclusión
### 8. Conclusión

El análisis permitió identificar una asociación positiva fuerte y estadísticamente significativa entre las horas de práctica y el puntaje de estadística en los registros completos evaluados.
El análisis permitió identificar una asociación positiva fuerte y estadísticamente significativa entre las horas de práctica con R y el puntaje de estadística en los registros completos evaluados.

