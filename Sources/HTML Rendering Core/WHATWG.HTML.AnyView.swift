public import Renderer
public import Renderer_Document
public import WHATWG_HTML_Shared

extension WHATWG.HTML {

    public struct AnyView: WHATWG.HTML.View, @unchecked Sendable {
        let renderInto: (inout Renderer.Document.Context) -> Void

        private init(renderInto: @escaping (inout Renderer.Document.Context) -> Void) {
            self.renderInto = renderInto
        }

        public init<T: WHATWG.HTML.View>(_ base: T) {
            if let anyView = base as? WHATWG.HTML.AnyView {
                self = anyView
            } else {
                self.renderInto = { context in T._render(base, context: &context) }
            }
        }
    }
}

extension WHATWG.HTML.AnyView {
    public typealias Body = Never
    public var body: Never { Self.unrendered }

    public static func _render(
        _ view: borrowing WHATWG.HTML.AnyView,
        context: inout Renderer.Document.Context
    ) {
        view.renderInto(&context)
    }
}

extension WHATWG.HTML.AnyView {

    public init<Content: WHATWG.HTML.View>(@WHATWG.HTML.Builder _ closure: () -> Content) {
        self.init(closure())
    }
}
