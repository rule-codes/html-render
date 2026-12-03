import HTML_Attributes_Rendering
import WHATWG_HTML_Elements

extension WHATWG.HTML.Image.Element: WHATWG.HTML.View, @retroactive Renderer.Document.View {
    public var body: some WHATWG.HTML.View {
        WHATWG.HTML.Tag.Element(for: Self.self)
            .src(self.src)
            .alt(self.alt)
            .srcset(self.srcset)
            .sizes(self.sizes)
            .crossorigin(self.crossorigin)
            .usemap(self.usemap)
            .isMap(self.ismap)
            .width(self.width)
            .height(self.height)
            .referrerPolicy(self.referrerpolicy)
            .decoding(self.decoding)
            .loading(self.loading)
            .fetchPriority(self.fetchpriority)
    }
}
