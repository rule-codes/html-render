import HTML_Attributes_Rendering
import WHATWG_HTML_Elements

extension WHATWG.HTML.Link.Element: WHATWG.HTML.View, @retroactive Renderer.Document.View {
    public var body: some WHATWG.HTML.View {
        WHATWG.HTML.Tag.Element(for: Self.self) { WHATWG.HTML.Empty() }
            .`as`(self.`as`)
            .blocking(self.blocking)
            .crossorigin(self.crossorigin)
            .disabled(self.disabled)
            .fetchPriority(self.fetchpriority)
            .href(self.href)
            .hreflang(self.hreflang)
            .sizes(self.imagesizes)
            .imagesrcset(self.imagesrcset)
            .integrity(self.integrity)
            .media(self.media)
            .referrerPolicy(self.referrerpolicy)
            .rel(self.rel)
            .sizes(self.sizes)
            .title(self.title)
            .type(self.type)
    }
}
