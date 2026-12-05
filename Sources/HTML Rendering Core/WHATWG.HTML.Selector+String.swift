public import WHATWG_HTML_Shared

extension String {
    public init(_ selector: WHATWG.HTML.Selector) {
        self = selector.rawValue
    }
}
