import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
    static targets = ["modal", "galleryImage", "blogImage"]  // 타겟 정의 추가

    static values = { labels: Object }

    connect() {
        // 각 이미지 그룹 독립적으로 처리
        this.loadGalleryImages()
        this.loadBlogImages()
    }


    disconnect() {
        this.close()
    }

    // 사진을 누르면 PhotoSwipe 로 원본을 보여준다. PhotoSwipe 는 처음 누를 때만 내려받는다.
    async open(event) {
        // 새 탭으로 열기(Ctrl, Cmd, Shift 클릭)는 브라우저에 맡긴다
        if (event.ctrlKey || event.metaKey || event.shiftKey) return
        event.preventDefault()
        if (this.opening || this.viewer) return

        this.opening = true
        const link = event.currentTarget
        try {
            const [{ default: PhotoSwipe }, photo] = await Promise.all([import("photoswipe"), this.loadPhoto(link)])
            if (!this.element.isConnected) return

            this.viewer = new PhotoSwipe({
                dataSource: [photo],
                bgOpacity: 0.9,
                showHideAnimationType: "fade",
                ...this.labelsValue
            })
            this.viewer.on("destroy", () => { this.viewer = null })
            this.viewer.init()
        } catch {
            window.location.assign(link.href)
        } finally {
            this.opening = false
        }
    }

    // 뷰어를 연 채로 이동했다가 뒤로 왔을 때 열린 모습이 남지 않게 한다
    close() {
        this.viewer?.destroy()
    }

    // PhotoSwipe 는 원본의 가로세로 크기를 미리 알아야 한다
    loadPhoto(link) {
        return new Promise((resolve) => {
            const image = new Image()
            image.onload = image.onerror = () => resolve({
                src: link.href,
                width: image.naturalWidth || 1200,
                height: image.naturalHeight || 900,
                alt: link.title
            })
            image.src = link.href
        })
    }

    // 갤러리 이미지 처리
    loadGalleryImages() {
        // galleryImageTargets가 존재하는 경우에만 처리
        if (this.hasGalleryImageTarget) {
            this.galleryImageTargets.forEach(img => {
                const originalSrc = img.getAttribute('data-original')
                if (originalSrc) {
                    img.src = originalSrc
                    img.removeAttribute('data-original')
                }
            })
        }
    }

    // 블로그 이미지 처리
    loadBlogImages() {
        // blogImageTargets가 존재하는 경우에만 처리
        if (this.hasBlogImageTarget) {
            this.blogImageTargets.forEach(img => {
                const originalSrc = img.getAttribute('data-original')
                if (originalSrc) {
                    img.src = originalSrc
                    img.removeAttribute('data-original')
                }
            })
        }
    }
}

