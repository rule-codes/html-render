import Renderer
public import W3C_CSS_Shared
public import WHATWG_HTML_Shared

extension WHATWG.HTML.Style {

    public struct Rule: Hashable, Sendable {

        public let declaration: String

        // swift-linter:disable:next compound identifier
        // REASON: `atRule` names the CSS at-rule (CSS Syntax Level 3) under which the rule applies, the same word as the `atRule:` labels of this package
        public let atRule: WHATWG.HTML.AtRule?

        public let selector: WHATWG.HTML.Selector?

        public let pseudo: WHATWG.HTML.Pseudo?

        public init<P: W3C.CSS.Property>(
            _ property: P,
            atRule: WHATWG.HTML.AtRule? = nil,
            selector: WHATWG.HTML.Selector? = nil,
            pseudo: WHATWG.HTML.Pseudo? = nil
        ) {
            self.declaration = property.declaration.description
            self.atRule = atRule
            self.selector = selector
            self.pseudo = pseudo
        }

        public init(
            declaration: String,
            atRule: WHATWG.HTML.AtRule? = nil,
            selector: WHATWG.HTML.Selector? = nil,
            pseudo: WHATWG.HTML.Pseudo? = nil
        ) {
            self.declaration = declaration
            self.atRule = atRule
            self.selector = selector
            self.pseudo = pseudo
        }
    }
}

extension WHATWG.HTML.Style.Rule {

    public var propertyName: String {
        if let colonIndex = declaration.firstIndex(of: ":") {
            return String(declaration[..<colonIndex])
        }
        return declaration
    }
}

extension WHATWG.HTML.Style.Rule: Swift.Equatable {
    public static func == (lhs: borrowing Self, rhs: borrowing Self) -> Bool {
        (lhs.declaration, lhs.atRule, lhs.selector, lhs.pseudo)
            == (rhs.declaration, rhs.atRule, rhs.selector, rhs.pseudo)
    }
}

extension WHATWG.HTML.Style.Rule {
    public borrowing func hash(into hasher: inout Hasher) {
        hasher.combine(declaration)
        hasher.combine(atRule)
        hasher.combine(selector)
        hasher.combine(pseudo)
    }
}
