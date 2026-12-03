public import Renderer
public import Renderer_Document
public import WHATWG_HTML_Shared

extension Renderer.Document.Pair: WHATWG.HTML.View where First: WHATWG.HTML.View, Second: WHATWG.HTML.View {}
