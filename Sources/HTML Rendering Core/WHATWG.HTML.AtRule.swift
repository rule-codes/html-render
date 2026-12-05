import Renderer
public import W3C_CSS_Media_Queries
public import WHATWG_HTML_Shared

extension WHATWG.HTML {

    /// The at-rule a style rule is written under, such as `@media print`.
    ///
    /// A `@media` rule made from a media query list keeps that list as a value, so that a rule
    /// nested in another holds where both hold (see `joined(with:)`). An at-rule made from text
    /// is kept as that text. Two at-rules are equal when their text is.
    public struct AtRule: RawRepresentable, Hashable, Sendable {

        /// The media query list, for a `@media` rule made from one.
        public let media: W3C.CSS.Media?

        public let rawValue: String

        public init(rawValue: String) {
            self.media = nil
            self.rawValue = rawValue
        }

        public init(_ media: W3C.CSS.Media) {
            self.media = media
            self.rawValue = media.rawValue
        }
    }
}

extension WHATWG.HTML.AtRule: CustomStringConvertible {

    public var description: String { rawValue }
}

extension WHATWG.HTML.AtRule {

    public static func == (lhs: Self, rhs: Self) -> Bool {
        lhs.rawValue == rhs.rawValue
    }

    public func hash(into hasher: inout Hasher) {
        hasher.combine(rawValue)
    }
}

extension WHATWG.HTML.AtRule {
    public typealias Media = WHATWG.HTML.AtRule
}

extension WHATWG.HTML.AtRule {

    /// The at-rule for a rule written under `inner` inside a rule written under `self`.
    ///
    /// Two `@media` rules made from query lists give one `@media` rule where both hold: each query
    /// of the one joined with each query of the other, a media type leading its query (Media
    /// Queries Level 4, section 2). An at-rule kept as text cannot be joined, so `inner` is used.
    public func joined(with inner: WHATWG.HTML.AtRule?) -> WHATWG.HTML.AtRule {
        guard let inner else { return self }
        guard let outer = media, let nested = inner.media else { return inner }
        return WHATWG.HTML.AtRule(outer.and(nested))
    }
}
