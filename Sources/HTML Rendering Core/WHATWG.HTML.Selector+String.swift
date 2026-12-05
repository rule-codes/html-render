public import WHATWG_HTML

extension String {
    public init(_ selector: WHATWG.HTML.Selector) {
        self = selector.rawValue
    }
}
