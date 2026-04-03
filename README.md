# Diseño de Experimentos - Aplicación Shiny

Aplicación web interactiva desarrollada con R Shiny para el análisis estadístico en la materia de **Diseño de Experimentos** (Semestre 5 · 2025).

## Módulos

### 1. ANOVA Unifactorial — Diseño de Bloques
- Análisis de varianza con un solo factor (columnas).
- Soporta de 2 a 8 grupos (renglones).
- Genera boxplot y gráfica de barras con error estándar.
- Muestra tabla de ANOVA, estadísticas descriptivas y conclusión automática.

### 2. Diseño Bifactorial — Dos Factores
- Análisis de varianza con dos factores independientes.
- Detecta efectos principales e interacción entre factores.
- Soporta de 2 a 8 niveles por factor.

### 3. Mínimos Cuadrados — Regresión Lineal
- Ajuste de línea recta por el método de mínimos cuadrados.
- Calcula coeficientes β₀ y β₁, R² y ecuación del modelo.
- Genera gráfica de dispersión con línea de regresión.

## Ingreso de Datos

Cada módulo acepta datos de dos formas:
- **Manual:** valores separados por comas en los campos de texto.
- **Importación CSV:** archivo sin encabezado donde cada fila representa un vector de observaciones.

## Tecnologías

| Paquete | Uso |
|---------|-----|
| `shiny` | Framework de la aplicación |
| `shinydashboard` | Interfaz con barra lateral y tema visual |
| `readr` | Lectura de archivos CSV |

## Instalación y Ejecución

```r
# Instalar dependencias
install.packages(c("shiny", "shinydashboard", "readr"))

# Ejecutar la aplicación
shiny::runApp()
```

O desde RStudio, abrir `app.R` y hacer clic en **Run App**.

## Estructura del Proyecto

```
Aplicacion_Diseno/
├── app.R       # Punto de entrada — carga ui.R y server.R
├── ui.R        # Interfaz de usuario (dashboard con 3 pestañas)
└── server.R    # Lógica de servidor (cálculos y gráficas)
```
