import HTML_Attributes_Rendering
import WHATWG_HTML_Elements

@available(*, deprecated, message: "Use <iframe> and modern CSS layout instead.")
extension WHATWG.HTML.Frameset.Element {
    public func callAsFunction(
        @WHATWG.HTML.Builder _ content: () -> some WHATWG.HTML.View
    ) -> some WHATWG.HTML.View {
        WHATWG.HTML.Tag.Element(for: Self.self) { content() }
            .cols(self.cols)
            .rows(self.rows)
    }
}
