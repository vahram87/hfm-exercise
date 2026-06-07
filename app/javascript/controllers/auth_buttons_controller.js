import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["loginButton", "registerButton"]

  connect() {
    this.boundShowBoth = this.showBoth.bind(this)
    window.addEventListener("modal:closed", this.boundShowBoth)
  }

  disconnect() {
    window.removeEventListener("modal:closed", this.boundShowBoth)
  }

  showLoginOnly() {
    this.loginButtonTarget.classList.remove("hidden")
    this.registerButtonTarget.classList.add("hidden")
  }

  showRegisterOnly() {
    this.loginButtonTarget.classList.add("hidden")
    this.registerButtonTarget.classList.remove("hidden")
  }

  showBoth() {
    this.loginButtonTarget.classList.remove("hidden")
    this.registerButtonTarget.classList.remove("hidden")
  }
}