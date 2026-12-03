import HTML_Attributes_Rendering
import WHATWG_HTML_Elements

extension WHATWG.HTML.Base.Element {
    @WHATWG.HTML.Builder
    public func callAsFunction(
        @WHATWG.HTML.Builder _ content: () -> some WHATWG.HTML.View
    ) -> some WHATWG.HTML.View {
        let element = WHATWG.HTML.Tag.Element(for: Self.self) { content() }
        switch self.configuration {
        case .href(let href):
            element.href(href)

        case .target(let target):
            element.target(target)

        case .both(let href, let target):
            element
                .href(href)
                .target(target)
        }
    }
}
