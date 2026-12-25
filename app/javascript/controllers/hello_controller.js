import { Controller } from "@hotwired/stimulus"
// Bootstrap JS(드롭다운, 모바일 메뉴 등)는 여기서만 불러오므로 지우면 안 된다
import "bootstrap"

export default class extends Controller {
    static targets = ["row", "rowLink", "media"]
}
