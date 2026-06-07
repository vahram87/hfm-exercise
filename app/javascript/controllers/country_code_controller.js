import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["country", "code"]
  static values = { codes: Object }

  update() {
    const country = this.countryTarget.value
    this.codeTarget.value = this.codesValue[country] || ""
  }
}