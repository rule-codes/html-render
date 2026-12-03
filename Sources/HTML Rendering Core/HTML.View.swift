public import Renderer
public import Renderer_Document
public import WHATWG_HTML_Shared

extension WHATWG.HTML {
    public protocol View: Renderer.Document.View where Body: WHATWG.HTML.View {
        @WHATWG.HTML.Builder var body: Body { get }
    }
}

extension WHATWG.HTML.View where Body == Never {

    static var unrendered: Never {
        fatalError("Body is Never and must not be accessed.")
    }
}

extension WHATWG.HTML.View {

    public func attribute(_ name: String, _ value: String? = "") -> WHATWG.HTML._Attributes<Self> {
        var attributes = WHATWG.HTML.Context.Attributes()
        if let value {
            attributes[name] = value
        }
        return WHATWG.HTML._Attributes(content: self, attributes: attributes)
    }
}

extension CustomStringConvertible where Self: WHATWG.HTML.View {
    public var description: String {
        do throws(WHATWG.HTML.Context.Configuration.Error) {
            return try String(self)
        } catch {
            return ""
        }
    }
}
