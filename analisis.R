
# ==========================================
# PRACTICA CALIFICADA
# SISTEMATIZACION Y METODOS ESTADISTICOS
# ==========================================

# 1. IMPORTAR LOS DATOS
datos <- read.csv("datos/practica.csv",
                  stringsAsFactors = FALSE,
                  na.strings = "NA")

# 2. VERIFICAR LAS COLUMNAS
if (!all(c("id", "horas", "puntaje") %in% names(datos))) {
  stop("Faltan columnas en el archivo CSV")
}

# 3. VERIFICAR IDENTIFICADORES
if (any(is.na(datos$id)) || anyDuplicated(datos$id) > 0) {
  stop("Los identificadores estan vacios o repetidos")
}

# 4. VERIFICAR LOS RANGOS
if (any(datos$horas < 0, na.rm = TRUE)) {
  stop("Las horas no pueden ser negativas")
}

if (any(datos$puntaje < 0 | datos$puntaje > 20,
        na.rm = TRUE)) {
  stop("El puntaje debe estar entre 0 y 20")
}

# 5. SELECCIONAR REGISTROS COMPLETOS
completos <- complete.cases(datos[, c("horas", "puntaje")])
analizados <- datos[completos, ]
excluidos <- datos[!completos, ]

recibidos <- nrow(datos)
n <- nrow(analizados)

# 6. CALCULAR MEDIA Y DESVIACION ESTANDAR
media_horas <- mean(analizados$horas)
sd_horas <- sd(analizados$horas)

media_puntaje <- mean(analizados$puntaje)
sd_puntaje <- sd(analizados$puntaje)

# 7. CORRELACION DE PEARSON
prueba <- cor.test(
  analizados$horas,
  analizados$puntaje,
  method = "pearson",
  alternative = "two.sided",
  conf.level = 0.95
)

# 8. CREAR CARPETA DE RESULTADOS
if (!dir.exists("resultados")) {
  dir.create("resultados")
}

# 9. GUARDAR RESUMEN ESTADISTICO
resumen <- data.frame(
  variable = c("Horas", "Puntaje"),
  media = c(media_horas, media_puntaje),
  desviacion_estandar = c(sd_horas, sd_puntaje)
)

write.csv(
  resumen,
  "resultados/resumen.csv",
  row.names = FALSE
)

# 10. CREAR GRAFICO DE DISPERSION
png("resultados/dispersion.png",
    width = 1000,
    height = 700)

plot(
  analizados$horas,
  analizados$puntaje,
  main = "Horas de practica y puntaje de estadistica",
  xlab = "Horas semanales de practica con R",
  ylab = "Puntaje de estadistica",
  pch = 19
)

abline(
  lm(puntaje ~ horas, data = analizados),
  lwd = 2
)

dev.off()

# 11. GUARDAR RESULTADOS DE PEARSON
resultado <- c(
  paste("Registros recibidos:", recibidos),
  paste("Registros analizados:", n),
  paste("Registros excluidos:", nrow(excluidos)),
  paste("Identificador excluido:", paste(excluidos$id, collapse = ", ")),
  paste("Media de horas:", round(media_horas, 4)),
  paste("Desviacion estandar de horas:", round(sd_horas, 4)),
  paste("Media de puntaje:", round(media_puntaje, 4)),
  paste("Desviacion estandar de puntaje:", round(sd_puntaje, 4)),
  "CORRELACION DE PEARSON",
  paste("n:", n),
  paste("r:", round(unname(prueba$estimate), 4)),
  paste("Valor p:", format.pval(prueba$p.value, digits = 5)),
  paste("IC 95%:", paste(round(prueba$conf.int, 4), collapse = " a ")),
  "Nivel de significancia: 0.05"
)

writeLines(resultado, "resultados/correlacion.txt")

# 12. GUARDAR INFORMACION DE LA SESION
writeLines(
  capture.output(sessionInfo()),
  "resultados/sesion.txt"
)

# 13. MOSTRAR RESULTADOS
cat(resultado, sep = "\n")

