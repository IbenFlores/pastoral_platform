// app/javascript/controllers/index.js
import { application } from "./application"

// Importa la función desde el paquete correcto
import { eagerLoadControllersFrom } from "@hotwired/stimulus-webpack-helpers"

// Carga todos los controladores de la carpeta 'controllers'
eagerLoadControllersFrom("controllers", application)