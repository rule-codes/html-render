public import WHATWG_HTML

extension String {
    public init(_ atRule: WHATWG.HTML.AtRule) {
        self = atRule.rawValue
    }
}
