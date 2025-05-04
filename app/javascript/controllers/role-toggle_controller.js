import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["doctorFields", "roleSelect"]

  connect() {
    this.toggleFields()
  }

  change() {
    this.toggleFields()
  }

  toggleFields() {
    if (this.roleSelectTarget.value === "doctor") {
      console.log(this.doctorFieldsTarget)
      this.doctorFieldsTarget.classList.remove("hidden")
    } else {
      this.doctorFieldsTarget.classList.add("hidden")
    }
  }
}
