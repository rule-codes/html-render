public import Renderer
public import Renderer_Document
public import WHATWG_HTML_Shared

#if canImport(SwiftUI)
    @unsafe @preconcurrency import SwiftUI
#endif

extension WHATWG.HTML {

    public struct Document<Body: WHATWG.HTML.View, Head: WHATWG.HTML.View>: WHATWG.HTML.__DocumentProtocol {

        @_implements(Renderer.Document.View,Body)
        public typealias _RenderingBody = Body

        #if canImport(SwiftUI) && canImport(WebKit) && (os(macOS) || os(iOS))
            @_implements(SwiftUI.View,Body)
            public typealias _SwiftUIBody = Never
        #endif

        public let head: Head
        public let body: Body

        public init(
            @WHATWG.HTML.Builder body: () -> Body,
            @WHATWG.HTML.Builder head: () -> Head = { WHATWG.HTML.Empty() }
        ) {
            self.body = body()
            self.head = head()
        }
    }
}

extension WHATWG.HTML.Document {

    /// A document written head first. The head is required here, so a single trailing
    /// closure is always the body.
    public init(
        @WHATWG.HTML.Builder head: () -> Head,
        @WHATWG.HTML.Builder body: () -> Body
    ) {
        self.body = body()
        self.head = head()
    }
}

extension WHATWG.HTML.Document: Sendable where Body: Sendable, Head: Sendable {}

extension WHATWG.HTML.Document {
    public typealias `Protocol` = WHATWG.HTML.__DocumentProtocol
}
