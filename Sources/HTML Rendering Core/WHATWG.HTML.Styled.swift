import Renderer
import Renderer_Document
public import W3C_CSS_Shared
public import WHATWG_HTML_Shared

extension WHATWG.HTML {

    public struct Styled<Content, P: W3C.CSS.Property> {

        public let content: Renderer.Document.Indirect<Content>

        public let property: P?

        public let style: WHATWG.HTML.Style.Rule?

        public let atRule: WHATWG.HTML.AtRule?

        public let selector: WHATWG.HTML.Selector?

        public let pseudo: WHATWG.HTML.Pseudo?

        public init(
            _ content: Content,
            _ property: P?,
            atRule: WHATWG.HTML.AtRule? = nil,
            selector: WHATWG.HTML.Selector? = nil,
            pseudo: WHATWG.HTML.Pseudo? = nil
        ) {
            self.content = Renderer.Document.Indirect(content)
            self.property = property
            self.style = property.map {
                WHATWG.HTML.Style.Rule($0, atRule: atRule, selector: selector, pseudo: pseudo)
            }
            self.atRule = atRule
            self.selector = selector
            self.pseudo = pseudo
        }
    }
}

extension WHATWG.HTML.Styled: Renderer.Document.View where Content: WHATWG.HTML.View {
    public typealias Body = Never
    public var body: Never { Self.unrendered }

    public static func _render(
        _ view: borrowing Self,
        context: inout Renderer.Document.Context
    ) {
        context.open(push: .style, pop: .style)
        var handled = false
        if let property = view.property {
            handled = context.apply(inlineStyle: property)
        }
        if !handled, let style = view.style {
            if let className = context.register(
                style: style.declaration,
                atRule: style.atRule.map { String($0) },
                selector: style.selector.map { String($0) },
                pseudo: style.pseudo.map { String($0) }
            ) {
                context.add(class: className)
            }
        }
        Content._render(view.content.value, context: &context)
    }
}

extension WHATWG.HTML.Styled: WHATWG.HTML.View where Content: WHATWG.HTML.View {}

extension WHATWG.HTML.Styled: Sendable where Content: Sendable, P: Sendable {}

extension WHATWG.HTML.View {

    @available(*, deprecated, renamed: "inline(style:)")
    public func inlineStyle<P: W3C.CSS.Property>(
        _ property: P?
    ) -> WHATWG.HTML.Styled<Self, P> {
        inline(style: property)
    }

    public func inline<P: W3C.CSS.Property>(
        style property: P?
    ) -> WHATWG.HTML.Styled<Self, P> {
        let ctx = WHATWG.HTML.Style.Rule.Context.current
        return WHATWG.HTML.Styled(
            self,
            property,
            atRule: ctx.atRule,
            selector: ctx.selector,
            pseudo: ctx.pseudo
        )
    }
}
