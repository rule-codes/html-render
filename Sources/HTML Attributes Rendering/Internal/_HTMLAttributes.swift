import HTML_Rendering_Core
import WHATWG_HTML_Attributes

extension WHATWG.HTML.View {
    package func attribute(
        _ value: String,
        _ condition: @autoclosure () -> Bool?
    ) -> WHATWG.HTML._Attributes<Self> {
        self.attribute(value, condition() == true ? "" : String?.none)
    }

    package func attribute<Attribute: WHATWG.HTML.BooleanAttribute>(
        boolean value: Attribute?
    ) -> WHATWG.HTML._Attributes<Self> {
        self.attribute(Attribute.attribute, value == true)
    }
}

extension WHATWG.HTML._Attributes {
    package func attribute(
        _ name: String,
        _ value: (some CustomStringConvertible)? = ""
    ) -> WHATWG.HTML._Attributes<Content> {
        self.attribute(name, value?.description)
    }
}
