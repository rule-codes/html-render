import HTML_Rendering
import HTML_Rendering_Core
import Testing
import WHATWG_HTML

@Suite struct `Meta Element Tests` {
    @Test func `an Open Graph tag writes its key into property`() throws {
        let html = WHATWG.HTML.Meta.Element.openGraph(property: "og:title", content: "Home")
        let rendered = try String(html)
        #expect(rendered.contains(#"property="og:title""#))
        #expect(rendered.contains(#"content="Home""#))
        #expect(!rendered.contains("name="))
    }
}
