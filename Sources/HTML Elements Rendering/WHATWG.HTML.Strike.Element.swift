import HTML_Attributes_Rendering
import WHATWG_HTML_Elements

@available(*, deprecated, message: "Use <s> for generic strikethrough or <del> for deleted text.")
extension WHATWG.HTML.Strike.Element {
    public func callAsFunction<Content: WHATWG.HTML.View>(
        @WHATWG.HTML.Builder _ content: () -> Content
    ) -> WHATWG.HTML.Tag.Element<Content> {
        WHATWG.HTML.Tag.Element(for: Self.self) { content() }
    }
}
