# ============================================================================
# APP PRINCIPAL - Aplicación Shiny Modular
# ============================================================================
# Este archivo carga los módulos ui.R y server.R y ejecuta la aplicación
# ============================================================================

library(shiny)

# Cargar la interfaz de usuario (UI)
source("ui.R")

# Cargar el servidor (Server)
source("server.R")

# Ejecutar la aplicación
shinyApp(ui = ui, server = server)
