public import Byte
import Ownership
import Renderer
import Renderer_Document
public import WHATWG_HTML_Shared

extension RangeReplaceableCollection<Byte> {

    public init<View: WHATWG.HTML.View>(
        _ view: View,
        configuration: WHATWG.HTML.Context.Configuration? = nil
    ) {
        let state = Ownership.Mutable(WHATWG.HTML.Context(configuration ?? .current))
        var context = Renderer.Document.Context.html(state: state)
        context.render(view)
        self.init(state.value.bytes)
    }
}

extension RangeReplaceableCollection<Byte> {

    public init<View: WHATWG.HTML.View>(
        _ view: View,
        configuration: WHATWG.HTML.Context.Configuration? = nil
    ) async {
        await Task.yield()
        let state = Ownership.Mutable(WHATWG.HTML.Context(configuration ?? .current))
        var context = Renderer.Document.Context.html(state: state)
        context.render(view)
        self.init(state.value.bytes)
    }
}

extension RangeReplaceableCollection<Byte> {

    @inlinable
    public init<Document: WHATWG.HTML.Document.`Protocol`>(
        _ document: Document,
        configuration: WHATWG.HTML.Context.Configuration? = nil
    ) {
        var context = WHATWG.HTML.Context(configuration ?? .current)
        Document._renderHTMLDocument(document, context: &context)
        self.init(context.bytes)
    }
}

extension RangeReplaceableCollection<Byte> {

    @inlinable
    public init<Document: WHATWG.HTML.Document.`Protocol`>(
        _ document: Document,
        configuration: WHATWG.HTML.Context.Configuration? = nil
    ) async {
        await Task.yield()
        var context = WHATWG.HTML.Context(configuration ?? .current)
        Document._renderHTMLDocument(document, context: &context)
        self.init(context.bytes)
    }
}
