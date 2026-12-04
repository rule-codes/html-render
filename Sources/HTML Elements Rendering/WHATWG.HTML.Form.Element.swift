import HTML_Attributes_Rendering
import WHATWG_HTML_Elements

extension WHATWG.HTML.Form.Element {
    public func callAsFunction(
        @WHATWG.HTML.Builder _ content: () -> some WHATWG.HTML.View
    ) -> some WHATWG.HTML.View {
        WHATWG.HTML.Tag.Element(for: Self.self) { content() }
            .accept((self as any Accepting).accept)
            .acceptCharset(self.acceptCharset)
            .autocapitalize(self.autocapitalize)
            .autocomplete(self.autocomplete)
            .name(self.name)
            .rel(self.rel)
            .action(self.action)
            .EncType(self.enctype)
            .method(self.method)
            .novalidate(self.novalidate)
            .target(self.target)
    }
}

// WHATWG HTML deprecates `accept` on a form, but a form that sets it still renders it.
// Read through this requirement, the property gives no deprecation warning.
private protocol Accepting {
    var accept: WHATWG.HTML.Accept.Attribute? { get }
}

extension WHATWG.HTML.Form.Element: Accepting {}
