public import Renderer
public import Renderer_Document
public import WHATWG_HTML_Shared

extension WHATWG.HTML {

    public typealias Empty = Renderer.Document.Empty
}

extension Renderer.Document.Empty: WHATWG.HTML.View {}
