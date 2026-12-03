public import WHATWG_HTML_Shared

@_spi(DynamicHTML)
@inlinable
public func tag<T: WHATWG.HTML.View>(
    _ tagName: String,
    @WHATWG.HTML.Builder _ content: () -> T = { WHATWG.HTML.Empty() }
) -> WHATWG.HTML.Tag.Element<T> {
    WHATWG.HTML.Tag.Element(tag: tagName, content: content)
}

@_spi(DynamicHTML)
@inlinable
public func tag(_ tagName: String) -> WHATWG.HTML.Tag.Element<WHATWG.HTML.Empty> {
    WHATWG.HTML.Tag.Element(tag: tagName) { WHATWG.HTML.Empty() }
}
