import HTML_Attributes_Rendering
import WHATWG_HTML_Elements

extension WHATWG.HTML.LineBreakOpportunity.Element: WHATWG.HTML.View, @retroactive Renderer.Document.View {
    public var body: WHATWG.HTML.Tag.Element<WHATWG.HTML.Empty> {
        WHATWG.HTML.Tag.Element(for: Self.self) { WHATWG.HTML.Empty() }
    }
}
