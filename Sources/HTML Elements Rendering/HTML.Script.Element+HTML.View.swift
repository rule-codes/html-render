import HTML_Attributes_Rendering
import WHATWG_HTML_Elements
public import RFC_8259

extension WHATWG.HTML.Script.Element {
    /// A script element with its text, written as it is.
    ///
    /// The text is the standard's script text, which already meets the restriction on the
    /// contents of script elements, so nothing is rewritten here.
    public struct Filled: WHATWG.HTML.View {
        @usableFromInline let element: WHATWG.HTML.Script.Element
        @usableFromInline let text: WHATWG.HTML.Script.Text

        @usableFromInline
        init(element: WHATWG.HTML.Script.Element, text: WHATWG.HTML.Script.Text) {
            self.element = element
            self.text = text
        }
    }

    public func callAsFunction(
        _ script: () -> WHATWG.HTML.Script.Text = { .empty }
    ) -> Filled {
        Filled(element: self, text: script())
    }

    /// The element holding a JSON value: the text of a data block such as
    /// `application/ld+json`, an import map or speculation rules.
    public func callAsFunction(
        json value: IETF.RFC.`8259`.Value
    ) -> Filled {
        Filled(element: self, text: WHATWG.HTML.Script.Text(json: value))
    }
}

extension WHATWG.HTML.Script.Text {
    /// A JSON value as the text of a script element.
    ///
    /// Every `<` is written as `\u003C`. In JSON a `<` can only stand inside a string, where
    /// that escape means the same character, so the text is the same JSON value and holds no
    /// `<`, which meets the restriction on script contents.
    public init(json value: IETF.RFC.`8259`.Value) {
        var bytes: [UInt8] = []
        for byte in IETF.RFC.`8259`.Encode.encode(value) {
            if byte == 0x3C {
                bytes.append(contentsOf: #"\u003C"#.utf8)
            } else {
                bytes.append(byte)
            }
        }
        do {
            self = try Self(validating: String(decoding: bytes, as: UTF8.self))
        } catch {
            preconditionFailure("JSON text without a less-than sign meets the script restriction")
        }
    }
}

extension WHATWG.HTML.Script.Element.Filled {
    public var body: some WHATWG.HTML.View {
        WHATWG.HTML.Tag.Element(for: WHATWG.HTML.Script.Element.self) {
            if text.rawValue.isEmpty { WHATWG.HTML.Empty() } else { WHATWG.HTML.Raw(text.rawValue) }
        }
        .src(element.src)
        .`async`(element.`async`)
        .`defer`(element.`defer`)
        .type(element.type)
        .integrity(element.integrity)
        .referrerPolicy(element.referrerpolicy)
        .nomodule(element.nomodule)
        .fetchPriority(element.fetchpriority)
        .blocking(element.blocking)
        .crossorigin(element.crossorigin)
        .nonce(element.nonce)
        .attributionSrc(element.attributionsrc)
    }
}

extension WHATWG.HTML.Script.Element: WHATWG.HTML.View, @retroactive Renderer.Document.View {
    public var body: some WHATWG.HTML.View {
        callAsFunction()
    }
}
