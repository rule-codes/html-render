public import WHATWG_HTML_Shared

extension String {
    public init(_ pseudo: WHATWG.HTML.Pseudo) {
        self = pseudo.rawValue
    }
}
