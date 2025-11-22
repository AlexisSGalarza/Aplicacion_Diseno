

library(shiny)
library(readr)

server <- function(input, output, session) {
  
  # ==========================================================================
  # IMPORTACIÓN DE CSV - Variables reactivas
  # ==========================================================================
  csv_data_anova <- reactiveVal(NULL)
  csv_data_bifactorial <- reactiveVal(NULL)
  
  # ==========================================================================
  # PR1: Lesly - Generación dinámica de inputs 
  # ==========================================================================
  # Función: Genera automáticamente cajas de texto para ingresar datos
  # Permite al usuario especificar cuántos grupos quiere analizar
  # Cada grupo representa una fila (r1, r2, r3, etc.) con sus observaciones
  
  # Limpiar CSV ANOVA
  observeEvent(input$limpiar_csv_anova, {
    csv_data_anova(NULL)
    updateNumericInput(session, "num_grupos", value = 5)
    
    # Restaurar valores por defecto
    valores_default <- list(
      "33.6, 31.4, 29.8, 32.1",
      "32.5, 30.1, 28.5, 29.9",
      "35.3, 33.2, 29.5, 28.7",
      "34.4, 28.6, 33.9, 30.1",
      "37.3, 34.1, 28.5, 29.4",
      "36.2, 32.8, 30.1, 31.5",
      "34.7, 31.9, 29.2, 30.8",
      "35.8, 33.5, 28.9, 31.2"
    )
    
    for(i in 1:5) {
      updateTextInput(session, paste0("fila", i), value = valores_default[[i]])
    }
    
    showNotification(
      "♻️ CSV limpiado. Valores restablecidos por defecto.",
      type = "warning",
      duration = 3
    )
  })
  
  # Importar CSV para ANOVA
  observeEvent(input$csv_anova, {
    req(input$csv_anova)
    tryCatch({
      df <- read.csv(input$csv_anova$datapath, header = FALSE)
      csv_data_anova(df)
      
      # Actualizar número de grupos según FILAS del CSV
      num_filas <- nrow(df)
      updateNumericInput(session, "num_grupos", value = num_filas)
      
      # Actualizar cada input con los datos del CSV (cada fila es un r)
      for(i in 1:min(num_filas, 8)) {
        valores <- paste(df[i, ], collapse = ", ")
        updateTextInput(session, paste0("fila", i), value = valores)
      }
      
      showNotification(
        paste0("✅ CSV cargado exitosamente: ", num_filas, " grupos detectados"),
        type = "message",
        duration = 4
      )
    }, error = function(e) {
      showNotification(
        paste0("❌ Error al cargar CSV: ", e$message),
        type = "error",
        duration = 5
      )
    })
  })
  
  # Observar cuando los inputs ANOVA se hayan renderizado y actualizar con CSV
  observeEvent(input$num_grupos, {
    df <- csv_data_anova()
    if(!is.null(df)) {
      # Actualizar cada input con los datos del CSV (cada FILA es un vector)
      num_filas <- nrow(df)
      for(i in 1:min(num_filas, 8)) {
        valores <- paste(df[i, ], collapse = ", ")
        updateTextInput(session, paste0("fila", i), value = valores)
      }
    }
  }, ignoreInit = TRUE)
  
  output$inputs_anova <- renderUI({
    # Obtiene el número de grupos desde la interfaz
    num <- input$num_grupos
    if(is.null(num) || num < 2) num <- 5 
    
    lista_inputs <- lapply(1:num, function(i) {
      valor_default <- switch(i,
                             "33.6, 31.4, 29.8, 32.1",
                             "32.5, 30.1, 28.5, 29.9",
                             "35.3, 33.2, 29.5, 28.7",
                             "34.4, 28.6, 33.9, 30.1",
                             "37.3, 34.1, 28.5, 29.4",
                             "36.2, 32.8, 30.1, 31.5",
                             "34.7, 31.9, 29.2, 30.8",
                             "35.8, 33.5, 28.9, 31.2")
      
      textInput(
        inputId = paste0("fila", i),
        label = paste0("r", i, " <- c("),
        value = valor_default,
        placeholder = "valor1, valor2, valor3, ..."
      )
    })
    
    do.call(tagList, lista_inputs)
  })
  
  # Limpiar CSV Bifactorial
  observeEvent(input$limpiar_csv_bifactorial, {
    csv_data_bifactorial(NULL)
    updateNumericInput(session, "num_niveles_bi", value = 4)
    
    # Restaurar valores por defecto
    valores_default <- list(
      "75, 73, 60, 70, 86",
      "78, 71, 64, 72, 90",
      "80, 69, 62, 70, 85",
      "73, 67, 63, 80, 92",
      "76, 74, 65, 71, 88",
      "79, 72, 66, 73, 91",
      "77, 70, 64, 69, 87",
      "75, 68, 62, 68, 85"
    )
    
    for(i in 1:4) {
      updateTextInput(session, paste0("bi_fila", i), value = valores_default[[i]])
    }
    
    showNotification(
      "♻️ CSV limpiado. Valores restablecidos por defecto.",
      type = "warning",
      duration = 3
    )
  })
  
  # Importar CSV para Bifactorial
  observeEvent(input$csv_bifactorial, {
    req(input$csv_bifactorial)
    tryCatch({
      df <- read.csv(input$csv_bifactorial$datapath, header = FALSE)
      csv_data_bifactorial(df)
      
      # Actualizar número de niveles según FILAS del CSV
      num_filas <- nrow(df)
      updateNumericInput(session, "num_niveles_bi", value = num_filas)
      
      showNotification(
        paste0("✅ CSV cargado exitosamente: ", num_filas, " vectores detectados"),
        type = "message",
        duration = 4
      )
    }, error = function(e) {
      showNotification(
        paste0("❌ Error al cargar CSV: ", e$message),
        type = "error",
        duration = 5
      )
    })
  })
  
  # Observar cuando los inputs bifactoriales se hayan renderizado y actualizar con CSV
  observeEvent(input$num_niveles_bi, {
    df <- csv_data_bifactorial()
    if(!is.null(df)) {
      # Actualizar cada input con los datos del CSV (cada FILA es un vector)
      num_filas <- nrow(df)
      for(i in 1:min(num_filas, 8)) {
        valores <- paste(df[i, ], collapse = ", ")
        updateTextInput(session, paste0("bi_fila", i), value = valores)
      }
    }
  }, ignoreInit = TRUE)
  
  output$inputs_bifactorial <- renderUI({
    num <- input$num_niveles_bi
    if(is.null(num) || num < 2) num <- 4
    
    lista_inputs <- lapply(1:num, function(i) {
      valor_default <- switch(i,
                             "75, 73, 60, 70, 86",
                             "78, 71, 64, 72, 90",
                             "80, 69, 62, 70, 85",
                             "73, 67, 63, 80, 92",
                             "76, 74, 65, 71, 88",
                             "79, 72, 66, 73, 91",
                             "77, 70, 64, 69, 87",
                             "75, 68, 62, 68, 85")
      
      textInput(
        inputId = paste0("bi_fila", i),
        label = paste0("r", i, " <- c("),
        value = valor_default,
        placeholder = "valor1, valor2, valor3, ..."
      )
    })
    
    do.call(tagList, lista_inputs)
  })
  
  # ==========================================================================
  # gael: Procesamiento de datos ANOVA 
  # ==========================================================================
  # Función: Procesa los datos ingresados y los estructura para ANOVA
  # Convierte texto separado por comas en vectores numéricos
  # Crea el factor 'fc' (columnas) para el análisis unifactorial
  # Calcula estadísticas descriptivas (medias, desviaciones estándar)
  
  datos_anova <- eventReactive(input$calcular_anova, {
    num_grupos <- input$num_grupos
    if(is.null(num_grupos)) num_grupos <- 5
    
    # Declaraciones explícitas de r1, r2, r3, etc.
    # Se agrega c() automáticamente a los valores ingresados por el usuario
    r1 <- tryCatch(eval(parse(text = paste0("c(", input$fila1, ")"))), error = function(e) c(33.6, 31.4, 29.8, 32.1))
    r2 <- tryCatch(eval(parse(text = paste0("c(", input$fila2, ")"))), error = function(e) c(32.5, 30.1, 28.5, 29.9))
    r3 <- tryCatch(eval(parse(text = paste0("c(", input$fila3, ")"))), error = function(e) c(35.3, 33.2, 29.5, 28.7))
    r4 <- tryCatch(eval(parse(text = paste0("c(", input$fila4, ")"))), error = function(e) c(34.4, 28.6, 33.9, 30.1))
    r5 <- tryCatch(eval(parse(text = paste0("c(", input$fila5, ")"))), error = function(e) c(37.3, 34.1, 28.5, 29.4))
    r6 <- tryCatch(eval(parse(text = paste0("c(", input$fila6, ")"))), error = function(e) c(36.2, 32.8, 30.1, 31.5))
    r7 <- tryCatch(eval(parse(text = paste0("c(", input$fila7, ")"))), error = function(e) c(34.7, 31.9, 29.2, 30.8))
    r8 <- tryCatch(eval(parse(text = paste0("c(", input$fila8, ")"))), error = function(e) c(35.8, 33.5, 28.9, 31.2))
    
    # Concatenación explícita según num_grupos
    if(num_grupos == 2) {
      y <- c(r1, r2)
      lista_datos <- list(r1, r2)
    } else if(num_grupos == 3) {
      y <- c(r1, r2, r3)
      lista_datos <- list(r1, r2, r3)
    } else if(num_grupos == 4) {
      y <- c(r1, r2, r3, r4)
      lista_datos <- list(r1, r2, r3, r4)
    } else if(num_grupos == 5) {
      y <- c(r1, r2, r3, r4, r5)
      lista_datos <- list(r1, r2, r3, r4, r5)
    } else if(num_grupos == 6) {
      y <- c(r1, r2, r3, r4, r5, r6)
      lista_datos <- list(r1, r2, r3, r4, r5, r6)
    } else if(num_grupos == 7) {
      y <- c(r1, r2, r3, r4, r5, r6, r7)
      lista_datos <- list(r1, r2, r3, r4, r5, r6, r7)
    } else {
      y <- c(r1, r2, r3, r4, r5, r6, r7, r8)
      lista_datos <- list(r1, r2, r3, r4, r5, r6, r7, r8)
    }
    
    # fc <- factor(rep(1:4, times = 5))
    # Cada r1, r2, r3... es una FILA (renglón)
    n_cols <- length(r1)  # número de columnas en cada fila
    fc <- factor(rep(1:n_cols, times = num_grupos))  # agrupa por columna vertical
    
    # Estadísticas descriptivas
    lista_medias <- sapply(lista_datos, mean)
    lista_sd <- sapply(lista_datos, sd)
    longitudes <- sapply(lista_datos, length)
    
    list(
      y = y,
      fc = fc,
      lista_datos = lista_datos,
      num_grupos = num_grupos,
      longitudes = longitudes,
      medias = lista_medias,
      desviaciones = lista_sd
    )
  })

  # ==========================================================================
  # Melani - Visualización gráfica ANOVA 
  # ==========================================================================
  # Función: Genera 2 gráficas para visualizar el análisis unifactorial
  # GRÁFICA 1: Boxplot - Muestra la distribución de datos por columna
  #            Incluye media global y medias por grupo para comparar variabilidad
  # GR  ÁFICA 2: Barras con error - Muestra las medias con barras de error estándar
  #            Permite identificar qué grupos son diferentes entre sí
  
  output$grafico_anova <- renderPlot({
    datos <- datos_anova()  # Obtiene los datos procesados
    
    # Configuración: 2 gráficas lado a lado
    par(mfrow = c(1, 2), mar = c(5, 5, 4, 2), bg = "white", family = "sans")
    
    num_columnas <- length(unique(datos$fc))  # Número de columnas/grupos
    colores <- c("#667eea", "#764ba2", "#f093fb", "#f5576c", "#feca57", "#48dbfb", "#ff9ff3", "#54a0ff")
    
    # Gráfico 1: Boxplot por columna - Muestra distribución completa de datos
    boxplot(
      datos$y ~ datos$fc,
      col = colores[1:num_columnas],
      main = "Distribución de Valores por Columna",
      xlab = "Factor (fc)",
      ylab = "Valores Observados",
      border = "#2c3e50",
      lwd = 2.5,
      las = 1,
      names = 1:num_columnas,
      boxwex = 0.6,
      outcol = "#e74c3c",
      outpch = 19,
      outcex = 1.5
    )
    
    grid(nx = NA, ny = NULL, col = "gray90", lty = 1, lwd = 0.8)
    
    media_global <- mean(datos$y)
    abline(h = media_global, col = "#e74c3c", lty = 2, lwd = 3)
    
    medias_por_col <- tapply(datos$y, datos$fc, mean)
    points(1:num_columnas, medias_por_col, pch = 18, col = "#2c3e50", cex = 2.5)
    
    legend("topright", 
           legend = c(paste("Media Global:", round(media_global, 2)), "Medias por Columna"),
           col = c("#e74c3c", "#2c3e50"),
           lty = c(2, NA),
           pch = c(NA, 18),
           lwd = c(3, NA),
           pt.cex = c(NA, 2.5),
           bty = "n",
           cex = 1.1)
    
    # Gráfico 2: Barras con error estándar - Compara medias entre grupos
    medias <- tapply(datos$y, datos$fc, mean)  # Calcula media por columna
    sds <- tapply(datos$y, datos$fc, sd)  # Desviación estándar
    ses <- sds / sqrt(tapply(datos$y, datos$fc, length))  # Error estándar
    
    bp <- barplot(
      medias,
      col = colores[1:num_columnas],
      border = "#2c3e50",
      lwd = 2,
      main = "Medias por Columna con Error Estándar",
      xlab = "Factor (fc)",
      ylab = "Media",
      las = 1,
      ylim = c(0, max(medias + ses) * 1.2),
      names.arg = 1:num_columnas
    )
    
    grid(nx = NA, ny = NULL, col = "gray90", lty = 1, lwd = 0.8)
    
    # Agrega barras de error (intervalos de confianza)
    arrows(bp, medias - ses, bp, medias + ses, 
           angle = 90, code = 3, length = 0.1, lwd = 2.5, col = "#2c3e50")
    
    # Etiquetas con valores exactos de las medias
    text(bp, medias + ses + max(medias) * 0.05, 
         labels = round(medias, 2), 
         pos = 3, cex = 1.1, font = 2, col = "#2c3e50")
    
    # Línea de referencia: media global
    abline(h = media_global, col = "#e74c3c", lty = 2, lwd = 2.5)
  })
  
  # ==========================================================================
  # Diana: Análisis estadístico ANOVA 
  # ==========================================================================
  # Función: Realiza la prueba ANOVA unifactorial (aov)
  # Determina si hay diferencias significativas entre los grupos (columnas)
  # Imprime la tabla ANOVA: grados de libertad, sumas de cuadrados, F, p-valor
  # Interpreta automáticamente si el resultado es significativo según alfa
  
  output$resultado_anova <- renderPrint({
    datos <- datos_anova()  # Obtiene los datos estructurados
    
    # Crear variables locales para evitar datos$ en la salida
    y <- datos$y
    fc <- datos$fc
    y.aov <- aov(y ~ fc)
    
    resumen <- summary(y.aov)
    
    cat("═══════════════════════════════════════════════════════\n")
    cat("           ANÁLISIS DE VARIANZA UNIFACTORIAL\n")
    cat("═══════════════════════════════════════════════════════\n\n")
    cat("CÓDIGO EJECUTADO:\n")
    cat(paste0("  y <- c(r1, r2, ..., r", datos$num_grupos, ")\n"))
    cat(paste0("  fc <- factor(rep(1:", length(unique(datos$fc)), ", times = ", datos$num_grupos, "))\n"))
    cat("  y.aov <- aov(y ~ fc)\n")
    cat("  summary(y.aov)\n\n")
    
    cat("TABLA ANOVA:\n")
    print(resumen)
    
    cat("\n")
    cat("═══════════════════════════════════════════════════════\n")
    cat("                    INTERPRETACIÓN\n")
    cat("═══════════════════════════════════════════════════════\n\n")
    
    p_fc <- resumen[[1]]$`Pr(>F)`[1]
    alpha <- input$alpha_anova
    
    cat(sprintf("Nivel de significancia: α = %s\n\n", alpha))
    
    cat("FACTOR COLUMNA (fc):\n")
    cat(sprintf("  p-valor = %s\n", format(p_fc, scientific = FALSE)))
    if(!is.na(p_fc)) {
      if(p_fc < alpha) {
        cat("  ✓ RESULTADO SIGNIFICATIVO\n")
        cat(sprintf("  → Con %.1f%% de confianza, hay diferencias entre columnas\n", (1-alpha)*100))
        cat("  → Las medias de las columnas (Col1, Col2, Col3...) NO son iguales\n")
      } else {
        cat("  ✗ NO SIGNIFICATIVO\n")
        cat("  → No hay evidencia de diferencia entre columnas\n")
        cat("  → Las medias de las columnas pueden considerarse iguales\n")
      }
    }
    
    cat("\n")
    cat("ESTADÍSTICAS DESCRIPTIVAS:\n")
    cat(sprintf("  Total de observaciones: %d\n", length(datos$y)))
    cat(sprintf("  Media global: %s\n", mean(datos$y)))
    cat(sprintf("  Varianza global: %s\n", var(datos$y)))
    
    cat("\nESTADÍSTICAS POR FILA/RENGLÓN (r1, r2, r3...):\n")
    for(i in 1:datos$num_grupos) {
      varianza <- var(datos$lista_datos[[i]])
      cat(sprintf("  r%d: Media = %s, Varianza = %s, n = %d\n",
                  i, datos$medias[i], varianza, datos$longitudes[i]))
    }
    
    medias_fc <- tapply(datos$y, datos$fc, mean)
    varianzas_fc <- tapply(datos$y, datos$fc, var)
    cat("\nESTADÍSTICAS POR COLUMNA (fc - analizado por ANOVA):\n")
    for(i in seq_along(medias_fc)) {
      cat(sprintf("  Col%d: Media = %s, Varianza = %s\n", i, medias_fc[i], varianzas_fc[i]))
    }
    
    cat("\n═══════════════════════════════════════════════════════\n")
  })
  
  # ==========================================================================
  # alexis - Procesamiento Bifactorial 
  # ==========================================================================
  # Función: Procesa datos para diseño bifactorial (dos factores)
  # Crea dos factores: 'fr' (filas/Factor A) y 'fc' (columnas/Factor B)
  # Permite analizar el efecto de DOS factores simultáneamente
  # Estructura los datos en formato adecuado para ANOVA de dos vías
  
  datos_bifactorial <- eventReactive(input$calcular_bifactorial, {
    num_niveles <- input$num_niveles_bi
    if(is.null(num_niveles)) num_niveles <- 4
    
    # Declaraciones explícitas de r1, r2, r3, etc.
    # Se agrega c() automáticamente a los valores ingresados por el usuario
    r1 <- tryCatch(eval(parse(text = paste0("c(", input$bi_fila1, ")"))), error = function(e) c(75, 73, 60, 70, 86))
    r2 <- tryCatch(eval(parse(text = paste0("c(", input$bi_fila2, ")"))), error = function(e) c(78, 71, 64, 72, 90))
    r3 <- tryCatch(eval(parse(text = paste0("c(", input$bi_fila3, ")"))), error = function(e) c(80, 69, 62, 70, 85))
    r4 <- tryCatch(eval(parse(text = paste0("c(", input$bi_fila4, ")"))), error = function(e) c(73, 67, 63, 80, 92))
    r5 <- tryCatch(eval(parse(text = paste0("c(", input$bi_fila5, ")"))), error = function(e) c(76, 74, 65, 71, 88))
    r6 <- tryCatch(eval(parse(text = paste0("c(", input$bi_fila6, ")"))), error = function(e) c(79, 72, 66, 73, 91))
    r7 <- tryCatch(eval(parse(text = paste0("c(", input$bi_fila7, ")"))), error = function(e) c(77, 70, 64, 69, 87))
    r8 <- tryCatch(eval(parse(text = paste0("c(", input$bi_fila8, ")"))), error = function(e) c(75, 68, 62, 68, 85))
    
    # Concatenación explícita según num_niveles
    if(num_niveles == 2) {
      y <- c(r1, r2)
      lista_datos <- list(r1, r2)
    } else if(num_niveles == 3) {
      y <- c(r1, r2, r3)
      lista_datos <- list(r1, r2, r3)
    } else if(num_niveles == 4) {
      y <- c(r1, r2, r3, r4)
      lista_datos <- list(r1, r2, r3, r4)
    } else if(num_niveles == 5) {
      y <- c(r1, r2, r3, r4, r5)
      lista_datos <- list(r1, r2, r3, r4, r5)
    } else if(num_niveles == 6) {
      y <- c(r1, r2, r3, r4, r5, r6)
      lista_datos <- list(r1, r2, r3, r4, r5, r6)
    } else if(num_niveles == 7) {
      y <- c(r1, r2, r3, r4, r5, r6, r7)
      lista_datos <- list(r1, r2, r3, r4, r5, r6, r7)
    } else {  # 8 niveles
      y <- c(r1, r2, r3, r4, r5, r6, r7, r8)
      lista_datos <- list(r1, r2, r3, r4, r5, r6, r7, r8)
    }
    
    # Creación de factores
    n_cols <- length(r1)
    fr <- factor(rep(1:num_niveles, each = n_cols))
    fc <- factor(rep(1:n_cols, times = num_niveles))
    
    list(
      y = y,
      fr = fr,
      fc = fc,
      lista_datos = lista_datos,
      num_niveles = num_niveles
    )
  })
  
  output$grafico_bifactorial <- renderPlot({
    datos <- datos_bifactorial()
    
    par(mfrow = c(2, 2), mar = c(5, 5, 4, 2), bg = "white", family = "sans")
    
    num_niveles_fc <- length(unique(datos$fc))
    colores_fc <- c("#11998e", "#38ef7d", "#00d2ff", "#3a7bd5", "#00b09b", "#96c93d")
    colores_fr <- c("#667eea", "#764ba2", "#f093fb", "#f5576c", "#feca57", "#48dbfb", "#ff9ff3", "#54a0ff")
    
    # Gráfico 1: Interacción entre factores
    interaction.plot(
      x.factor = datos$fr,
      trace.factor = datos$fc,
      response = datos$y,
      col = colores_fc[1:num_niveles_fc],
      lwd = 3.5,
      lty = 1,
      main = "Gráfico de Interacción (Factor A × Factor B)",
      xlab = "Factor A (fr)",
      ylab = "Media de Respuesta",
      trace.label = "Factor B",
      las = 1,
      pch = c(15, 16, 17, 18, 19)[1:num_niveles_fc],
      cex = 2,
      type = "b"
    )
    
    grid(nx = NA, ny = NULL, col = "gray90", lty = 1, lwd = 0.8)
    
    # Gráfico 2: Boxplot Factor A
    boxplot(
      datos$y ~ datos$fr,
      col = colores_fr[1:datos$num_niveles],
      main = "Distribución por Factor A (fr)",
      xlab = "Niveles del Factor A",
      ylab = "Valores",
      border = "#2c3e50",
      lwd = 2.5,
      las = 1,
      names = 1:datos$num_niveles,
      boxwex = 0.6
    )
    
    grid(nx = NA, ny = NULL, col = "gray90", lty = 1, lwd = 0.8)
    
    media_global <- mean(datos$y)
    abline(h = media_global, col = "#e74c3c", lty = 2, lwd = 3)
    
    medias_fr <- tapply(datos$y, datos$fr, mean)
    points(1:length(medias_fr), medias_fr, pch = 18, col = "#2c3e50", cex = 2.5)
    
    # Gráfico 3: Boxplot Factor B
    boxplot(
      datos$y ~ datos$fc,
      col = colores_fc[1:num_niveles_fc],
      main = "Distribución por Factor B (fc)",
      xlab = "Niveles del Factor B",
      ylab = "Valores",
      border = "#2c3e50",
      lwd = 2.5,
      las = 1,
      names = 1:num_niveles_fc,
      boxwex = 0.6
    )
    
    grid(nx = NA, ny = NULL, col = "gray90", lty = 1, lwd = 0.8)
    abline(h = media_global, col = "#e74c3c", lty = 2, lwd = 3)
    
    medias_fc <- tapply(datos$y, datos$fc, mean)
    points(1:length(medias_fc), medias_fc, pch = 18, col = "#2c3e50", cex = 2.5)
    
    # Gráfico 4: Heatmap de medias
    matriz_medias <- tapply(datos$y, list(datos$fr, datos$fc), mean)
    
    image(1:nrow(matriz_medias), 1:ncol(matriz_medias), matriz_medias,
          col = hcl.colors(20, "Spectral", rev = TRUE),
          main = "Mapa de Calor de Medias",
          xlab = "Factor A (fr)",
          ylab = "Factor B (fc)",
          las = 1,
          axes = FALSE)
    
    axis(1, at = 1:nrow(matriz_medias), labels = 1:nrow(matriz_medias))
    axis(2, at = 1:ncol(matriz_medias), labels = 1:ncol(matriz_medias), las = 1)
    box()
    
    for(i in 1:nrow(matriz_medias)) {
      for(j in 1:ncol(matriz_medias)) {
        text(i, j, round(matriz_medias[i,j], 1), 
             col = ifelse(matriz_medias[i,j] > median(matriz_medias, na.rm=TRUE), "white", "black"),
             font = 2, cex = 1.2)
      }
    }
  })
  
  # ==========================================================================
  # emiliano : Análisis Bifactorial 
  # ==========================================================================
  # Función: Realiza ANOVA bifactorial (two-way ANOVA)
  # Evalúa el efecto de DOS factores simultáneamente
  # Determina si Factor A (fr) es significativo
  # Determina si Factor B (fc) es significativo
  # Muestra tabla con p-valores para cada factor
  
  output$resultado_bifactorial <- renderPrint({
    datos <- datos_bifactorial()  # Obtiene datos bifactoriales
    
    # Crear variables locales para evitar datos$ en la salida
    y <- datos$y
    fr <- datos$fr
    fc <- datos$fc
    y.aov <- aov(y ~ fr + fc)
    
    resumen <- summary(y.aov)
    
    cat("CÓDIGO EJECUTADO:\n")
    cat(paste0("  y <- c(r1, r2, ..., r", datos$num_niveles, ")\n"))
    n_cols <- length(unique(datos$fc))
    cat(paste0("  fr <- factor(rep(1:", datos$num_niveles, ", each = ", n_cols, "))\n"))
    cat(paste0("  fc <- factor(rep(1:", n_cols, ", times = ", datos$num_niveles, "))\n"))
    cat("  y.aov <- aov(y ~ fr + fc)\n")
    cat("  summary(y.aov)\n\n")
    
    cat("TABLA ANOVA:\n")
    print(resumen)
    
    cat("\n")
    cat("═══════════════════════════════════════════════════════\n")
    cat("              INTERPRETACIÓN BIFACTORIAL\n")
    cat("═══════════════════════════════════════════════════════\n\n")
    
    p_fr <- resumen[[1]]$`Pr(>F)`[1]
    p_fc <- resumen[[1]]$`Pr(>F)`[2]
    alpha <- input$alpha_bi
    
    cat(sprintf("Nivel de significancia: α = %s\n\n", alpha))
    
    cat("EFECTO DEL FACTOR RENGLÓN (fr - Filas r1, r2, r3, r4...):\n")
    cat(sprintf("  p-valor = %s\n", format(p_fr, scientific = FALSE)))
    if(!is.na(p_fr)) {
      if(p_fr < alpha) {
        cat("  ✓ EFECTO SIGNIFICATIVO\n")
        cat("  → Las diferentes filas (r1, r2, r3, r4...) producen\n")
        cat("    respuestas estadísticamente diferentes\n")
      } else {
        cat("  ✗ EFECTO NO SIGNIFICATIVO\n")
        cat("  → Las filas no difieren significativamente\n")
      }
    }
    
    cat("\nEFECTO DEL FACTOR COLUMNA (fc - Columnas Col1, Col2, Col3...):\n")
    cat(sprintf("  p-valor = %s\n", format(p_fc, scientific = FALSE)))
    if(!is.na(p_fc)) {
      if(p_fc < alpha) {
        cat("  ✓ EFECTO SIGNIFICATIVO\n")
        cat("  → Las diferentes columnas (Col1, Col2, Col3...) son significativas\n")
        cat("  → Se recomienda mantener este factor en el modelo\n")
      } else {
        cat("  ✗ EFECTO NO SIGNIFICATIVO\n")
        cat("  → Las columnas no afectan significativamente\n")
      }
    }
    
    medias_fr <- tapply(datos$y, datos$fr, mean)
    medias_fc <- tapply(datos$y, datos$fc, mean)
    
    cat("\n")
    cat("MEDIAS POR NIVEL:\n")
    cat("  Factor Renglón (fr - Filas r1, r2, r3...):\n")
    for(i in 1:length(medias_fr)) {
      cat(sprintf("    r%d: Media = %s\n", i, medias_fr[i]))
    }
    
    cat("  Factor Columna (fc - Columnas Col1, Col2, Col3...):\n")
    for(i in 1:length(medias_fc)) {
      cat(sprintf("    Col%d: Media = %s\n", i, medias_fc[i]))
    }
    
    cat("\n═══════════════════════════════════════════════════════\n")
  })
  
  # ==========================================================================
  #  ame - Regresión Lineal Completa 
  # ==========================================================================
  # Función: Procesa datos para regresión lineal simple (y ~ x)
  # Convierte texto de X e Y en vectores numéricos
  # Valida que ambos vectores tengan la misma longitud
  # Permite predecir valores de Y para nuevos valores de X
  
  datos_regresion <- eventReactive(input$calcular_regresion, {
    x_texto <- input$datos_x  # Variable independiente
    y_texto <- input$datos_y  # Variable dependiente
    
    x <- as.numeric(unlist(strsplit(x_texto, ",")))
    y <- as.numeric(unlist(strsplit(y_texto, ",")))
    
    x <- x[!is.na(x)]
    y <- y[!is.na(y)]
    
    if(length(x) != length(y)) {
      return(NULL)
    }
    
    data.frame(x = x, y = y)
  })
  
  output$grafico_regresion <- renderPlot({
    datos <- datos_regresion()
    
    if(is.null(datos)) {
      plot.new()
      text(0.5, 0.5, "Error: X e Y deben tener la misma longitud",
           cex = 1.5, col = "red")
      return()
    }
    
    modelo <- lm(y ~ x, data = datos)
    
    par(mar = c(5, 5, 4, 2))
    
    plot(datos$x, datos$y,
         pch = 19,
         col = "#3498db",
         cex = 2,
         main = "Regresión Lineal\nMétodo de Mínimos Cuadrados",
         xlab = "Variable X (Independiente)",
         ylab = "Variable Y (Dependiente)",
         las = 1,
         cex.main = 1.5,
         cex.lab = 1.2)
    
    abline(modelo, col = "#e74c3c", lwd = 3)
    
    grid(nx = NULL, ny = NULL, col = "lightgray", lty = "dotted")
    
    coef <- coefficients(modelo)
    ecuacion <- sprintf("y = %.3f + %.3f·x", coef[1], coef[2])
    
    r2 <- summary(modelo)$r.squared
    
    legend("topleft", 
           legend = c(ecuacion, sprintf("R² = %.4f", r2)),
           bty = "n",
           text.col = c("#e74c3c", "#2c3e50"),
           cex = 1.3)
    
    lines(datos$x, fitted(modelo), col = "#e74c3c", lwd = 3)
    
    if(!is.null(input$nuevo_x)) {
      nuevo_y <- predict(modelo, newdata = data.frame(x = input$nuevo_x))
      points(input$nuevo_x, nuevo_y, pch = 19, col = "#2ecc71", cex = 2.5)
      points(input$nuevo_x, nuevo_y, pch = 1, col = "#2ecc71", cex = 3.5, lwd = 3)
      text(input$nuevo_x, nuevo_y, 
           labels = sprintf("  Predicción\n  (%.1f, %.1f)", input$nuevo_x, nuevo_y),
           pos = 4, col = "#2ecc71", cex = 1.2, font = 2)
    }
  })
  
  output$prediccion_regresion <- renderPrint({
    datos <- datos_regresion()
    
    if(is.null(datos)) {
      cat("No se puede realizar predicción sin datos válidos.\n")
      return()
    }
    
    # --- CORRECCIÓN AQUÍ ---
    # 1. Usamos data = datos para que las variables se llamen "y" y "x" limpiamente
    modelo <- lm(y ~ x, data = datos)
    
    nuevo_x <- input$nuevo_x
    
    # 2. Ahora en newdata llamamos a la columna "x", que coincide con el modelo
    prediccion <- predict(modelo, 
                          newdata = data.frame(x = nuevo_x), 
                          interval = "prediction", 
                          level = 0.95)
    # -----------------------
    
    cat("═══════════════════════════════════════════════════════\n")
    cat("                      PREDICCIÓN\n")
    cat("═══════════════════════════════════════════════════════\n\n")
    
    cat(sprintf("Para X = %.2f:\n", nuevo_x))
    cat(sprintf("  Y predicho = %.4f\n\n", prediccion[1]))
    
    cat("Intervalo de predicción (95%):\n")
    cat(sprintf("  Límite inferior: %.4f\n", prediccion[2]))
    cat(sprintf("  Límite superior: %.4f\n", prediccion[3]))
    
    cat("\n═══════════════════════════════════════════════════════\n")
    cat("                   SUMMARY DEL MODELO\n")
    cat("═══════════════════════════════════════════════════════\n\n")
    print(summary(modelo))
  })
}


