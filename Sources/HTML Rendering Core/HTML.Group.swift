public import Renderer
public import Renderer_Document
public import WHATWG_HTML_Shared

extension WHATWG.HTML {
    public typealias Group = Renderer.Document.Group
}

extension Renderer.Document.Group: WHATWG.HTML.View where Content: WHATWG.HTML.View {}
