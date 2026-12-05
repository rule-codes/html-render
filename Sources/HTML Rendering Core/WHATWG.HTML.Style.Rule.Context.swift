public import WHATWG_HTML_Shared

extension WHATWG.HTML.Style.Rule {

    public struct Context: Sendable, Hashable {

        // swift-linter:disable:next compound identifier
        // REASON: `atRule` names the CSS at-rule (CSS Syntax Level 3) under which the rule applies, the same word as the `atRule:` labels of this package
        public let atRule: WHATWG.HTML.AtRule?

        public let selector: WHATWG.HTML.Selector?

        public let pseudo: WHATWG.HTML.Pseudo?

        public init(
            atRule: WHATWG.HTML.AtRule? = nil,
            selector: WHATWG.HTML.Selector? = nil,
            pseudo: WHATWG.HTML.Pseudo? = nil
        ) {
            self.atRule = atRule
            self.selector = selector
            self.pseudo = pseudo
        }

        public init(media: WHATWG.HTML.AtRule.Media?) {
            self.atRule = media
            self.selector = nil
            self.pseudo = nil
        }

        public init(pseudo: WHATWG.HTML.Pseudo?) {
            self.atRule = nil
            self.selector = nil
            self.pseudo = pseudo
        }

        public init(selector: WHATWG.HTML.Selector?) {
            self.atRule = nil
            self.selector = selector
            self.pseudo = nil
        }
    }
}

extension WHATWG.HTML.Style.Rule.Context {

    public static let `default` = Self(atRule: nil, selector: nil, pseudo: nil)

    @TaskLocal public static var current: Self = .default
}

extension WHATWG.HTML.Style.Rule.Context {

    /// The context of a modifier applied inside this one: the at-rules joined (see
    /// `HTML.AtRule.joined(with:)`), the inner selector in place of the outer, the pseudo-classes
    /// one after the other.
    public func merging(with other: Self) -> Self {
        Self(
            atRule: self.atRule.map { $0.joined(with: other.atRule) } ?? other.atRule,
            selector: other.selector ?? self.selector,
            pseudo: combinePseudo(self.pseudo, other.pseudo)
        )
    }

    private func combinePseudo(_ lhs: WHATWG.HTML.Pseudo?, _ rhs: WHATWG.HTML.Pseudo?) -> WHATWG.HTML.Pseudo? {
        switch (lhs, rhs) {
        case (nil, nil): return nil
        case (let p?, nil): return p
        case (nil, let p?): return p
        case (let l?, let r?): return l + r
        }
    }
}
