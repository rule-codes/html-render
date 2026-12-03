import Byte
import Renderer
public import WHATWG_HTML_Shared

extension StringProtocol {

    public init(
        _ html: some WHATWG.HTML.View,
        configuration: WHATWG.HTML.Context.Configuration? = nil
    ) throws(WHATWG.HTML.Context.Configuration.Error) {
        let bytes = ContiguousArray<Byte>(html, configuration: configuration)
        self = Self(decoding: bytes.lazy.map({ $0.bitPattern }), as: UTF8.self)
    }
}

extension StringProtocol {

    @inlinable
    public init<T: WHATWG.HTML.View>(
        _ view: T,
        configuration: WHATWG.HTML.Context.Configuration? = nil
    ) async {
        let bytes = await [Byte](view, configuration: configuration)
        self = Self(decoding: bytes.lazy.map({ $0.bitPattern }), as: UTF8.self)
    }
}

extension StringProtocol {

    public init(
        _ document: some WHATWG.HTML.Document.`Protocol`,
        configuration: WHATWG.HTML.Context.Configuration? = nil
    ) throws(WHATWG.HTML.Context.Configuration.Error) {
        let bytes = ContiguousArray<Byte>(document, configuration: configuration)
        self = Self(decoding: bytes.lazy.map({ $0.bitPattern }), as: UTF8.self)
    }
}

extension StringProtocol {

    @inlinable
    public init<T: WHATWG.HTML.Document.`Protocol`>(
        _ document: T,
        configuration: WHATWG.HTML.Context.Configuration? = nil
    ) async {
        let bytes = await [Byte](document, configuration: configuration)
        self = Self(decoding: bytes.lazy.map({ $0.bitPattern }), as: UTF8.self)
    }
}
