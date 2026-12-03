import HTML_Attributes_Rendering
import WHATWG_HTML_Elements

extension WHATWG.HTML.Option.Element: WHATWG.HTML.View, @retroactive Renderer.Document.View {
    public var body: some WHATWG.HTML.View {
        WHATWG.HTML.Tag.Element(for: Self.self)
            .disabled(self.disabled)
            .label(self.label)
            .selected(self.selected)
            .value(self.value)
    }

    public func callAsFunction(
        @WHATWG.HTML.Builder _ content: () -> some WHATWG.HTML.View
    ) -> some WHATWG.HTML.View {
        WHATWG.HTML.Tag.Element(for: Self.self) { content() }
            .disabled(self.disabled)
            .label(self.label)
            .selected(self.selected)
            .value(self.value)
    }
}
