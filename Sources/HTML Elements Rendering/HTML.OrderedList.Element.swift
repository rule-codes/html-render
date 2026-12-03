import HTML_Attributes_Rendering
import WHATWG_HTML_Elements

extension WHATWG.HTML.OrderedList.Element {
    public func callAsFunction(
        @WHATWG.HTML.Builder _ content: () -> some WHATWG.HTML.View
    ) -> some WHATWG.HTML.View {
        WHATWG.HTML.Tag.Element(for: Self.self) { content() }
            .reversed(self.reversed)
            .start(self.start)
            .type(self.type)
    }
}
