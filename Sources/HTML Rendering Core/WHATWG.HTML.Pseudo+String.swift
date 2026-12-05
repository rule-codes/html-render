public import WHATWG_HTML

extension String {
    public init(_ pseudo: WHATWG.HTML.Pseudo) {
        self = pseudo.rawValue
    }
}
