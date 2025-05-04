// Import and register all your controllers from the importmap via controllers/**/*_controller
import { application } from "controllers/application"
import { eagerLoadControllersFrom } from "@hotwired/stimulus-loading"
import RoleController from "./role-toggle_controller"
application.register("role", RoleController)

eagerLoadControllersFrom("controllers", application)
