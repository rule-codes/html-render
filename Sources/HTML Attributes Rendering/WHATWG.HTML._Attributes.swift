import HTML_Rendering_Core
import WHATWG_HTML_Attributes

extension WHATWG.HTML._Attributes {
    package func attribute(
        _ name: String,
        _ value: (some CustomStringConvertible)? = ""
    ) -> WHATWG.HTML._Attributes<Content> {
        self.attribute(name, value?.description)
    }
}
