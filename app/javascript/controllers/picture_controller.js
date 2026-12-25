import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
    static targets = ["image"]

    preview(event) {
        const file = event.target.files[0]
        if (!file) return

        // CSP(img-src)가 blob: 을 허용하지 않으므로 data: URL 로 읽는다
        const reader = new FileReader()
        reader.onload = () => {
            this.imageTarget.src = reader.result
            this.imageTarget.style.display = "block"
            this.imageTarget.style.opacity = "1"
        }
        reader.readAsDataURL(file)
    }

    toggleDelete(event) {
        if (event.target.checked) {
            this.imageTarget.style.opacity = "0.4"
        } else {
            this.imageTarget.style.opacity = "1"
        }
    }
}
