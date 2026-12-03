import HTML_Attributes_Rendering
import WHATWG_HTML_Elements

extension WHATWG.HTML.Output.Element {
    public func callAsFunction(
        @WHATWG.HTML.Builder _ content: () -> some WHATWG.HTML.View
    ) -> some WHATWG.HTML.View {
        WHATWG.HTML.Tag.Element(for: Self.self) { content() }
            .`for`(self.`for`)
            .form(self.form)
            .name(self.name)
    }
}
