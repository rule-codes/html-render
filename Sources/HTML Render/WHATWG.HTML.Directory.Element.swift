import HTML_Attributes_Rendering
import WHATWG_HTML_Elements

@available(*, deprecated, message: "Use <ul> instead.")
extension WHATWG.HTML.Directory.Element {
    public func callAsFunction(
        @WHATWG.HTML.Builder _ content: () -> some WHATWG.HTML.View
    ) -> some WHATWG.HTML.View {
        WHATWG.HTML.Tag.Element(for: Self.self) { content() }
            .compact(self.compact)
    }
}
