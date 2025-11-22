# ============================================================================
# UI - Interfaz de Usuario
# ============================================================================
# Aplicación modular de Diseño de Experimentos
# Navegación lateral con 3 módulos de análisis estadístico
# ============================================================================

library(shiny)
library(shinydashboard)

# Estructura principal: dashboardPage de shinydashboard
# Permite crear una interfaz con barra lateral y contenido principal
ui <- dashboardPage(
  skin = "purple",  # Tema de color morado para la aplicación
  
  # ========================================================================
  # ENCABEZADO (Header) - Barra superior de la aplicación
  # ========================================================================
  # Contiene el título principal y se mantiene fijo al hacer scroll
  dashboardHeader(
    title = span(
      icon("chart-pie", style = "margin-right: 8px;"),  # Ícono de gráfico circular
      strong("Diseño de Experimentos", style = "font-weight: 700;")  # Título en negrita
    ),
    titleWidth = 300  # Ancho del título (debe coincidir con ancho del sidebar)
  ),
  
  # ========================================================================
  # BARRA LATERAL  - Menú de navegación
  # ========================================================================
  # Contiene los enlaces a los 3 módulos de análisis estadístico
  dashboardSidebar(
    width = 300,  # Ancho de 300px para el sidebar
    
    # CSS personalizado para estilizar la barra lateral
    tags$style(HTML("
      /* Estilo cuando un elemento está activo o al pasar el mouse */
      .skin-purple .sidebar-menu > li.active > a,
      .skin-purple .sidebar-menu > li:hover > a {
        border-left: 5px solid #667eea !important;  /* Borde morado al seleccionar */
        background: rgba(102,126,234,0.15) !important;  /* Fondo semi-transparente */
      }
      /* Estilo general de los elementos del menú */
      .sidebar-menu > li > a {
        padding: 15px 15px 15px 20px !important;  /* Espaciado interno */
        font-size: 15px !important;  /* Tamaño de fuente */
        font-weight: 500 !important;  /* Peso de fuente medio */
        transition: all 0.3s ease !important;  /* Animación suave */
      }
      /* Color de fondo del sidebar */
      .sidebar {
        background: #2c3e50 !important;  /* Azul oscuro sólido */
      }
      /* Estilo del contenedor principal del sidebar */
      .main-sidebar {
        background: #2c3e50 !important;  /* Color uniforme */
        border-radius: 0 15px 15px 0 !important;  /* Bordes redondeados a la derecha */
        box-shadow: 3px 0 15px rgba(0,0,0,0.2) !important;  /* Sombra para profundidad */
      }
      /* Color del logo en el header */
      .skin-purple .main-header .logo {
        background: #2c3e50 !important;  /* Mismo color que sidebar */
      }
      .skin-purple .main-header .logo:hover {
        background: #2c3e50 !important;  /* Sin cambio al pasar mouse */
      }
    ")),
    # Menú de navegación con 3 módulos
    sidebarMenu(
      id = "sidebar",  # ID para identificar qué pestaña está activa
      br(),  # Espacio en blanco
      
      # ====================================================================
      # MÓDULO 1: ANOVA Unifactorial
      # ====================================================================
      # Análisis de varianza con UN SOLO FACTOR (columnas)
      # Determina si hay diferencias significativas entre grupos
      menuItem(
        text = div(  # Contenedor personalizado para el texto
          div(style = "display: flex; align-items: center;",  # Alineación horizontal
              icon("chart-column", style = "font-size: 20px; margin-right: 12px;"),  # Ícono de columnas
              div(
                strong("ANOVA Unifactorial"),  # Título principal
                br(),
                span("Diseño de bloques", style = "font-size: 11px; color: #95a5a6;")  # Subtítulo
              )
          )
        ),
        tabName = "anova",  # Nombre de la pestaña para vincular con el contenido
        icon = NULL  # Sin ícono predeterminado (ya incluido en 'text')
      ),
      
      # ====================================================================
      # MÓDULO 2: Diseño Bifactorial
      # ====================================================================
      # Análisis de varianza con DOS FACTORES (filas Y columnas)
      # Permite analizar el efecto de dos variables independientes
      # y detectar si existe interacción entre ellas
      menuItem(
        text = div(
          div(style = "display: flex; align-items: center;",
              icon("layer-group", style = "font-size: 20px; margin-right: 12px;"),  # Ícono de capas
              div(
                strong("Diseño Bifactorial"),  # Título principal
                br(),
                span("Dos factores", style = "font-size: 11px; color: #95a5a6;")  # Descripción
              )
          )
        ),
        tabName = "bifactorial",  # Vincula con la pestaña de contenido bifactorial
        icon = NULL
      ),
      
      # ====================================================================
      # MÓDULO 3: Regresión Lineal (Mínimos Cuadrados)
      # ====================================================================
      # Análisis de regresión para predecir Y en función de X
      # Método de mínimos cuadrados para ajustar una línea recta
      menuItem(
        text = div(
          div(style = "display: flex; align-items: center;",
              icon("chart-line", style = "font-size: 20px; margin-right: 12px;"),  # Ícono de línea
              div(
                strong("Mínimos Cuadrados"),  # Título principal
                br(),
                span("Regresión lineal", style = "font-size: 11px; color: #95a5a6;")  # Descripción
              )
          )
        ),
        tabName = "regresion",  # Vincula con la pestaña de regresión
        icon = NULL
      )
    ),
    
    # ======================================================================
    # FOOTER - Pie de página fijo en la parte inferior del sidebar
    # ======================================================================
    # Se mantiene visible siempre al final de la barra lateral
    # Muestra información de la materia y semestre
    tags$div(
      style = "position: fixed; bottom: 0; left: 0; width: 300px; 
               padding: 20px; text-align: center; color: #95a5a6; font-size: 12px; 
               background: #2c3e50; border-top: 1px solid rgba(255,255,255,0.1);",
      icon("university", style = "font-size: 24px; color: #667eea; margin-bottom: 10px;"),  # Ícono universidad
      br(),
      strong("Diseño de Experimentos", style = "color: #ecf0f1;"),  # Nombre de la materia
      br(),
      "Semestre 5 • 2025",  # Información del semestre
      br(),
      br(),
      # Iconos decorativos representando los módulos
      div(style = "display: flex; justify-content: center; gap: 10px; margin-top: 10px;",
          icon("flask", style = "color: #667eea;"),  # Matraz - experimentos
          icon("chart-bar", style = "color: #38ef7d;"),  # Gráficos - análisis
          icon("calculator", style = "color: #f5576c;")  # Calculadora - cálculos
      )
    )
  ),
  
  # ========================================================================
  # CUERPO PRINCIPAL (Dashboard Body) - Contenido de cada módulo
  # ========================================================================
  # Aquí se muestran las pestañas con el contenido de cada análisis
  # Contiene 3 tabItems: "anova", "bifactorial", "regresion"
  dashboardBody(
    # CSS personalizado para mejorar la apariencia visual
    tags$head(
      tags$style(HTML("
        /* Fondo general de la aplicación */
        .content-wrapper, .right-side {
          background-color: #ecf0f1;  /* Gris claro para el fondo */
        }
        
        /* Estilo de las cajas/boxes que contienen contenido */
        .box {
          border-radius: 8px;  /* Bordes redondeados */
          box-shadow: 0 2px 8px rgba(0,0,0,0.1);  /* Sombra suave */
          margin-bottom: 20px;  /* Espacio entre cajas */
        }
        
        /* Encabezado de las cajas */
        .box-header {
          border-radius: 8px 8px 0 0;  /* Solo redondea arriba */
          font-weight: 600;  /* Texto en semi-negrita */
        }
        
        /* Estilo general de botones */
        .btn {
          border-radius: 6px;  /* Bordes redondeados */
          font-weight: 600;  /* Texto en semi-negrita */
          text-transform: uppercase;  /* Texto en mayúsculas */
          letter-spacing: 0.5px;  /* Espaciado entre letras */
          transition: all 0.3s ease;  /* Animación suave */
        }
        
        /* Botón primario (morado) */
        .btn-primary {
          background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);  /* Gradiente morado */
          border: none;  /* Sin borde */
        }
        
        /* Efecto hover en botón primario */
        .btn-primary:hover {
          transform: translateY(-2px);  /* Se eleva al pasar mouse */
          box-shadow: 0 4px 12px rgba(102, 126, 234, 0.4);  /* Sombra morada */
        }
        
        /* Botón de éxito (verde) */
        .btn-success {
          background: linear-gradient(135deg, #11998e 0%, #38ef7d 100%);  /* Gradiente verde */
          border: none;
        }
        
        /* Efecto hover en botón de éxito */
        .btn-success:hover {
          transform: translateY(-2px);  /* Elevación */
          box-shadow: 0 4px 12px rgba(56, 239, 125, 0.4);  /* Sombra verde */
        }
        
        .btn-warning {
          background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
          border: none;
          color: white;
        }
        
        .btn-warning:hover {
          transform: translateY(-2px);
          box-shadow: 0 4px 12px rgba(245, 87, 108, 0.4);
        }
        
        /* Inputs mejorados */
        .form-control {
          border-radius: 6px;
          border: 2px solid #e0e6ed;
          transition: all 0.3s ease;
        }
        
        .form-control:focus {
          border-color: #667eea;
          box-shadow: 0 0 0 0.2rem rgba(102, 126, 234, 0.15);
        }
        
        /* Sliders */
        .irs-bar {
          background: linear-gradient(to right, #667eea, #764ba2);
        }
        
        .irs-from, .irs-to, .irs-single {
          background: #667eea;
        }
        
        /* Help text */
        .help-block {
          color: #6c757d;
          font-size: 13px;
          margin-top: 5px;
        }
        
        /* Títulos */
        h3, h4, h5 {
          color: #2c3e50;
          font-weight: 700;
        }
        
        /* Verbatim output */
        pre {
          background-color: #1e272e;
          color: #ecf0f1;
          border-radius: 8px;
          padding: 15px;
          border: none;
          font-family: 'Courier New', monospace;
          font-size: 13px;
          line-height: 1.6;
        }
        
        /* Separadores */
        hr {
          border-top: 2px solid #dfe6e9;
          margin: 20px 0;
        }
        
        /* Box info especial */
        .box-primary { border-top-color: #667eea; }
        .box-success { border-top-color: #38ef7d; }
        .box-warning { border-top-color: #f5576c; }
        
        /* Info boxes */
        .info-box {
          border-radius: 8px;
          box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }
        
        /* Animación de carga */
        @keyframes pulse {
          0% { transform: scale(1); }
          50% { transform: scale(1.05); }
          100% { transform: scale(1); }
        }
        
        .shiny-plot-output {
          border-radius: 8px;
          background: white;
          padding: 10px;
        }
      "))
    ),
    
    # ======================================================================
    # CONTENEDOR DE PESTAÑAS (tabItems)
    # ======================================================================
    # Cada tabItem corresponde a un menuItem del sidebar
    # El tabName debe coincidir con el tabName del menuItem
    tabItems(
      # ====================================================================
      # PESTAÑA 1: ANOVA UNIFACTORIAL
      # ====================================================================
      # Contenido del módulo de análisis de varianza unifactorial
      # Permite ingresar datos, realizar análisis y visualizar resultados
      tabItem(tabName = "anova",  # Debe coincidir con menuItem
              fluidRow(
                box(
                  title = NULL, width = 12, status = "primary",
                  div(style = "text-align: center; padding: 20px 0;",
                      icon("chart-column", style = "font-size: 48px; color: #667eea;"),
                      h2(style = "margin-top: 10px; color: #2c3e50; font-weight: 700;", 
                         "Análisis de Varianza Unifactorial"),
                      p(style = "color: #6c757d; font-size: 16px;",
                        "Modelo: y ~ fc (factor por columnas)")
                  )
                )
              ),
              fluidRow(
                column(4,
                       box(
                         title = tagList(icon("cog"), " Configuración"), 
                         width = NULL, status = "primary",
                         solidHeader = TRUE, collapsible = TRUE,
                         
                         div(style = "background: #f8f9fa; padding: 12px; border-radius: 6px; margin-bottom: 15px;",
                             icon("info-circle", style = "color: #667eea;"),
                             span(style = "margin-left: 8px; color: #495057;",
                                  "Ingresa solo los números separados por comas")
                         ),
                         
                         numericInput("num_grupos", 
                                      label = tagList(icon("list-ol"), " Número de niveles (r1, r2, ...):"),
                                      value = 5, min = 2, max = 8, step = 1),
                         
                         hr(),
                         div(style = "background: #e8f4f8; padding: 12px; border-radius: 6px; margin-bottom: 15px; border-left: 4px solid #17a2b8;",
                             icon("file-csv", style = "color: #17a2b8;"),
                             strong(style = "margin-left: 8px; color: #0c5460;", "Importar desde CSV"),
                             br(),
                             span(style = "font-size: 11px; color: #0c5460;", "Formato: cada columna = un grupo")
                         ),
                         fileInput("csv_anova", NULL,
                                   accept = c(".csv", "text/csv", "text/comma-separated-values,text/plain"),
                                   buttonLabel = tagList(icon("upload"), " Seleccionar CSV"),
                                   placeholder = "Ningún archivo seleccionado"),
                         actionButton("limpiar_csv_anova",
                                      tagList(icon("trash"), " Limpiar CSV"),
                                      class = "btn-warning btn-sm",
                                      style = "margin-top: 5px;"),
                         
                         hr(),
                         h5(icon("database"), " Vectores de Datos (r1, r2, r3...):", style = "color: #667eea; font-weight: 600;"),
                         p(style = "font-size: 12px; color: #6c757d;", "Ingresa solo números separados por comas"),
                         uiOutput("inputs_anova"),
                         
                         hr(),
                         div(style = "background: #fff3cd; padding: 10px; border-radius: 6px; border-left: 4px solid #ffc107;",
                             icon("exclamation-triangle", style = "color: #856404;"),
                             strong(style = "margin-left: 8px;", "Nivel de significancia")
                         ),
                         sliderInput("alpha_anova", NULL,
                                     min = 0.01, max = 0.10, value = 0.05, step = 0.01),
                         
                         actionButton("calcular_anova", 
                                      tagList(icon("calculator"), " Calcular ANOVA"),
                                      class = "btn-primary btn-block",
                                      style = "margin-top: 15px; padding: 12px; font-size: 16px;")
                       )
                ),
                
                column(8,
                       box(
                         title = tagList(icon("chart-simple"), " Visualización Gráfica"),
                         width = NULL, status = "info", solidHeader = TRUE,
                         collapsible = TRUE,
                         plotOutput("grafico_anova", height = "420px")
                       ),
                       box(
                         title = tagList(icon("file-lines"), " Resultados Estadísticos"),
                         width = NULL, status = "info", solidHeader = TRUE,
                         collapsible = TRUE,
                         verbatimTextOutput("resultado_anova")
                       )
                )
              )
      ),
      
      # ========================================================================
      # TAB 2: DISEÑO BIFACTORIAL
      # ========================================================================
      tabItem(tabName = "bifactorial",
              fluidRow(
                box(
                  title = NULL, width = 12, status = "success",
                  div(style = "text-align: center; padding: 20px 0;",
                      icon("layer-group", style = "font-size: 48px; color: #38ef7d;"),
                      h2(style = "margin-top: 10px; color: #2c3e50; font-weight: 700;", 
                         "Diseño Bifactorial"),
                      p(style = "color: #6c757d; font-size: 16px;",
                        "Análisis de dos factores con interacciones")
                  )
                )
              ),
              fluidRow(
                column(4,
                       box(
                         title = tagList(icon("sliders"), " Configuración"), 
                         width = NULL, status = "success",
                         solidHeader = TRUE, collapsible = TRUE,
                         
                         div(style = "background: #d4edda; padding: 12px; border-radius: 6px; margin-bottom: 15px; border-left: 4px solid #28a745;",
                             icon("lightbulb", style = "color: #155724;"),
                             span(style = "margin-left: 8px; color: #155724;",
                                  strong("Analiza dos factores simultáneamente"),
                                  br(),
                                  "Ingresa solo números separados por comas. Ejemplo: 75, 73, 60, 70, 86")
                         ),
                         
                         numericInput("num_niveles_bi", 
                                      label = tagList(icon("layer-group"), " Número de niveles (r1, r2, r3...):"),
                                      value = 4, min = 2, max = 8, step = 1),
                         
                         hr(),
                         div(style = "background: #e8f4f8; padding: 12px; border-radius: 6px; margin-bottom: 15px; border-left: 4px solid #17a2b8;",
                             icon("file-csv", style = "color: #17a2b8;"),
                             strong(style = "margin-left: 8px; color: #0c5460;", "Importar desde CSV"),
                             br(),
                             span(style = "font-size: 11px; color: #0c5460;", "Formato: cada columna = un vector")
                         ),
                         fileInput("csv_bifactorial", NULL,
                                   accept = c(".csv", "text/csv", "text/comma-separated-values,text/plain"),
                                   buttonLabel = tagList(icon("upload"), " Seleccionar CSV"),
                                   placeholder = "Ningún archivo seleccionado"),
                         actionButton("limpiar_csv_bifactorial",
                                      tagList(icon("trash"), " Limpiar CSV"),
                                      class = "btn-warning btn-sm",
                                      style = "margin-top: 5px;"),
                         
                         hr(),
                         h5(icon("table"), " Vectores de Datos (r1, r2, r3...):", style = "color: #38ef7d; font-weight: 600;"),
                         p(style = "font-size: 12px; color: #6c757d;", "Ingresa solo números separados por comas"),
                         uiOutput("inputs_bifactorial"),
                         
                         hr(),
                         div(style = "background: #fff3cd; padding: 10px; border-radius: 6px; border-left: 4px solid #ffc107;",
                             icon("percentage", style = "color: #856404;"),
                             strong(style = "margin-left: 8px;", "Nivel de significancia")
                         ),
                         sliderInput("alpha_bi", NULL,
                                     min = 0.01, max = 0.10, value = 0.05, step = 0.01),
                         
                         actionButton("calcular_bifactorial", 
                                      tagList(icon("play"), " Analizar Diseño"),
                                      class = "btn-success btn-block",
                                      style = "margin-top: 15px; padding: 12px; font-size: 16px;")
                       )
                ),
                
                column(8,
                       box(
                         title = tagList(icon("chart-area"), " Gráficos de Interacción y Efectos"),
                         width = NULL, status = "success", solidHeader = TRUE,
                         collapsible = TRUE,
                         plotOutput("grafico_bifactorial", height = "420px")
                       ),
                       box(
                         title = tagList(icon("square-poll-vertical"), " Análisis Estadístico"),
                         width = NULL, status = "success", solidHeader = TRUE,
                         collapsible = TRUE,
                         verbatimTextOutput("resultado_bifactorial")
                       )
                )
              )
      ),
      
      # ========================================================================
      # TAB 3: MÍNIMOS CUADRADOS
      # ========================================================================
      tabItem(tabName = "regresion",
              fluidRow(
                box(
                  title = NULL, width = 12, status = "warning",
                  div(style = "text-align: center; padding: 20px 0;",
                      icon("chart-line", style = "font-size: 48px; color: #f5576c;"),
                      h2(style = "margin-top: 10px; color: #2c3e50; font-weight: 700;", 
                         "Regresión por Mínimos Cuadrados"),
                      p(style = "color: #6c757d; font-size: 16px;",
                        "Análisis de relación lineal entre variables")
                  )
                )
              ),
              fluidRow(
                column(4,
                       box(
                         title = tagList(icon("database"), " Datos de Entrada"), 
                         width = NULL, status = "warning",
                         solidHeader = TRUE, collapsible = TRUE,
                         
                         div(style = "background: #fff3e0; padding: 12px; border-radius: 6px; margin-bottom: 15px; border-left: 4px solid #ff9800;",
                             icon("info-circle", style = "color: #e65100;"),
                             span(style = "margin-left: 8px; color: #e65100;",
                                  strong("Ingresa los valores separados por comas"),
                                  br(),
                                  "Ej: tiempo-costo, edad-peso, etc.")
                         ),
                         
                         textInput("datos_x", 
                                   label = tagList(icon("arrow-right"), " Variable X (independiente):"),
                                   value = "8, 5, 11, 13, 10, 5, 18, 15, 2, 8"),
                         
                         textInput("datos_y", 
                                   label = tagList(icon("arrow-up"), " Variable Y (dependiente):"),
                                   value = "56, 44, 79, 72, 70, 54, 94, 85, 33, 65"),
                         
                         hr(),
                         
                         div(style = "background: #e3f2fd; padding: 12px; border-radius: 6px; border-left: 4px solid #2196f3;",
                             h5(icon("bullseye"), " Predicción", style = "color: #1976d2; margin-top: 0;")
                         ),
                         
                         numericInput("nuevo_x", 
                                      label = tagList(icon("question-circle"), " Valor de X para predecir Y:"),
                                      value = 10, step = 0.5),
                         
                         hr(),
                         actionButton("calcular_regresion", 
                                      tagList(icon("calculator"), " Calcular Regresión"),
                                      class = "btn-warning btn-block",
                                      style = "margin-top: 15px; padding: 12px; font-size: 16px;")
                       )
                ),
                
                column(8,
                       box(
                         title = tagList(icon("chart-simple"), " Visualización y Residuos"),
                         width = NULL, status = "warning", solidHeader = TRUE,
                         collapsible = TRUE,
                         plotOutput("grafico_regresion", height = "420px")
                       ),
                       box(
                         title = tagList(icon("square-root-variable"), " Ecuación y Coeficientes"),
                         width = NULL, status = "warning", solidHeader = TRUE,
                         collapsible = TRUE,
                         verbatimTextOutput("resultado_regresion")
                       ),
                       box(
                         title = tagList(icon("wand-magic-sparkles"), " Predicción del Modelo"),
                         width = NULL, status = "warning", solidHeader = TRUE,
                         collapsible = TRUE,
                         verbatimTextOutput("prediccion_regresion")
                       )
                )
              )
      )
    )
  )
)
