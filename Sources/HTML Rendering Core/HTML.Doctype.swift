import Byte
import Renderer
public import WHATWG_HTML_Shared

extension WHATWG.HTML {

    public struct Doctype: WHATWG.HTML.View {

        public init() {}
    }
}

extension WHATWG.HTML.Doctype {

    public var body: some WHATWG.HTML.View {
        WHATWG.HTML.Raw([Byte].html.tag.doctype)
    }
}
