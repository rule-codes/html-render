import HTML_Attributes_Rendering
import WHATWG_HTML_Elements

@available(*, deprecated, message: "Use CSS for font styling instead.")
extension WHATWG.HTML.Font.Element {
    public func callAsFunction(
        @WHATWG.HTML.Builder _ content: () -> some WHATWG.HTML.View
    ) -> some WHATWG.HTML.View {
        WHATWG.HTML.Tag.Element(for: Self.self) { content() }
            .color(self.color)
            .face(self.face)
            .size(self.size)
    }
}
