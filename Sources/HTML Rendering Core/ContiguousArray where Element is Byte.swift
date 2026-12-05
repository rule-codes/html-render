public import Byte
public import WHATWG_HTML_Shared

extension ContiguousArray where Element == Byte {
    public static var html: WHATWG.HTML.Type {
        WHATWG.HTML.self
    }
}
