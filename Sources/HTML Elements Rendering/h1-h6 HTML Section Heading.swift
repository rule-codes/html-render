import HTML_Attributes_Rendering
import WHATWG_HTML_Elements

extension WHATWG.HTML.H1.Element {
    public func callAsFunction<Content: WHATWG.HTML.View>(
        @WHATWG.HTML.Builder _ content: () -> Content
    ) -> WHATWG.HTML.Tag.Element<Content> {
        WHATWG.HTML.Tag.Element(for: Self.self) { content() }
    }
}

extension WHATWG.HTML.H2.Element {
    public func callAsFunction<Content: WHATWG.HTML.View>(
        @WHATWG.HTML.Builder _ content: () -> Content
    ) -> WHATWG.HTML.Tag.Element<Content> {
        WHATWG.HTML.Tag.Element(for: Self.self) { content() }
    }
}

extension WHATWG.HTML.H3.Element {
    public func callAsFunction<Content: WHATWG.HTML.View>(
        @WHATWG.HTML.Builder _ content: () -> Content
    ) -> WHATWG.HTML.Tag.Element<Content> {
        WHATWG.HTML.Tag.Element(for: Self.self) { content() }
    }
}

extension WHATWG.HTML.H4.Element {
    public func callAsFunction<Content: WHATWG.HTML.View>(
        @WHATWG.HTML.Builder _ content: () -> Content
    ) -> WHATWG.HTML.Tag.Element<Content> {
        WHATWG.HTML.Tag.Element(for: Self.self) { content() }
    }
}

extension WHATWG.HTML.H5.Element {
    public func callAsFunction<Content: WHATWG.HTML.View>(
        @WHATWG.HTML.Builder _ content: () -> Content
    ) -> WHATWG.HTML.Tag.Element<Content> {
        WHATWG.HTML.Tag.Element(for: Self.self) { content() }
    }
}

extension WHATWG.HTML.H6.Element {
    public func callAsFunction<Content: WHATWG.HTML.View>(
        @WHATWG.HTML.Builder _ content: () -> Content
    ) -> WHATWG.HTML.Tag.Element<Content> {
        WHATWG.HTML.Tag.Element(for: Self.self) { content() }
    }
}
