import Renderer
public import WHATWG_HTML_Shared

extension WHATWG.HTML {

    public struct Pseudo: RawRepresentable, Hashable, Sendable, ExpressibleByStringLiteral,
        ExpressibleByStringInterpolation
    {

        public var rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }

        public init(stringLiteral value: String) {
            self.init(rawValue: value)
        }
    }
}

extension WHATWG.HTML.Pseudo {

    public static func + (lhs: Self, rhs: Self) -> Self {
        Self(rawValue: lhs.rawValue + rhs.rawValue)
    }
}

extension WHATWG.HTML.Pseudo {

    public static let after: Self = "::after"

    public static let before: Self = "::before"

    // swift-linter:disable:next compound identifier
    // REASON: the name of the CSS selector `::first-line` in Selectors Level 4
    public static let firstLine: Self = "::first-line"
}

extension WHATWG.HTML.Pseudo {

    public static let active: Self = ":active"

    public static let hover: Self = ":hover"

    public static let focus: Self = ":focus"

    public static let visited: Self = ":visited"

    public static let link: Self = ":link"

    public static let checked: Self = ":checked"

    public static let disabled: Self = ":disabled"

    public static let enabled: Self = ":enabled"

    public static let required: Self = ":required"

    public static let optional: Self = ":optional"

    public static let valid: Self = ":valid"

    public static let invalid: Self = ":invalid"

    // swift-linter:disable:next compound identifier
    // REASON: the name of the CSS selector `:in-range` in Selectors Level 4
    public static let inRange: Self = ":in-range"

    // swift-linter:disable:next compound identifier
    // REASON: the name of the CSS selector `:out-of-range` in Selectors Level 4
    public static let outOfRange: Self = ":out-of-range"

    // swift-linter:disable:next compound identifier
    // REASON: the name of the CSS selector `:read-only` in Selectors Level 4
    public static let readOnly: Self = ":read-only"

    // swift-linter:disable:next compound identifier
    // REASON: the name of the CSS selector `:read-write` in Selectors Level 4
    public static let readWrite: Self = ":read-write"

    public static let placeholderShown: Self = ":placeholder-shown"

    // swift-linter:disable:next compound identifier
    // REASON: the name of the CSS selector `:first-child` in Selectors Level 4
    public static let firstChild: Self = ":first-child"

    // swift-linter:disable:next compound identifier
    // REASON: the name of the CSS selector `:last-child` in Selectors Level 4
    public static let lastChild: Self = ":last-child"

    // swift-linter:disable:next compound identifier
    // REASON: the name of the CSS selector `:only-child` in Selectors Level 4
    public static let onlyChild: Self = ":only-child"

    // swift-linter:disable:next compound identifier
    // REASON: the name of the CSS selector `:first-of-type` in Selectors Level 4
    public static let firstOfType: Self = ":first-of-type"

    // swift-linter:disable:next compound identifier
    // REASON: the name of the CSS selector `:last-of-type` in Selectors Level 4
    public static let lastOfType: Self = ":last-of-type"

    // swift-linter:disable:next compound identifier
    // REASON: the name of the CSS selector `:only-of-type` in Selectors Level 4
    public static let onlyOfType: Self = ":only-of-type"

    public static let empty: Self = ":empty"

    public static let root: Self = ":root"

    public static let target: Self = ":target"

    public static let lang: Self = ":lang"

    // swift-linter:disable:next compound identifier
    // REASON: the name of the CSS selector `:nth-child()` in Selectors Level 4
    public static func nthChild(_ n: some CustomStringConvertible) -> Self {
        ":nth-child(\(n))"
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name of the CSS selector `:nth-last-child()` in Selectors Level 4
    public static func nthLastChild(_ n: some CustomStringConvertible) -> Self {
        ":nth-last-child(\(n))"
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name of the CSS selector `:nth-of-type()` in Selectors Level 4
    public static func nthOfType(_ n: some CustomStringConvertible) -> Self {
        ":nth-of-type(\(n))"
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name of the CSS selector `:nth-last-of-type()` in Selectors Level 4
    public static func nthLastOfType(_ n: some CustomStringConvertible) -> Self {
        ":nth-last-of-type(\(n))"
    }

    public static func `is`(_ s: some CustomStringConvertible) -> Self {
        ":is(\(s))"
    }

    public static func not(_ other: Self) -> Self {
        ":not(\(other.rawValue))"
    }
}
