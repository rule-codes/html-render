import HTML_Attributes_Rendering
import WHATWG_HTML_Elements

extension WHATWG.HTML.TableHeader.Element {
    public func callAsFunction(
        @WHATWG.HTML.Builder _ content: () -> some WHATWG.HTML.View
    ) -> some WHATWG.HTML.View {
        WHATWG.HTML.Tag.Element(for: Self.self) { content() }
            .abbr(self.abbr)
            .colspan(self.colspan)
            .headers(self.headers)
            .rowspan(self.rowspan)
            .scope(self.scope)
    }
}
