import ASCII
public import Byte
public import Cardinal
import Renderer
public import WHATWG_HTML_Shared

extension WHATWG.HTML.Context {

    public struct Configuration: Sendable {

        public let forceImportant: Bool

        public let indentation: [Byte]

        public let newline: [Byte]

        public let reservedCapacity: Int

        public init(
            forceImportant: Bool,
            indentation: [Byte],
            newline: [Byte],
            reservedCapacity: Cardinal
        ) {
            self.forceImportant = forceImportant
            self.indentation = indentation
            self.newline = newline
            self.reservedCapacity = Int(clamping: reservedCapacity)
        }
    }
}

extension WHATWG.HTML.Context.Configuration {

    @available(
        *,
        deprecated,
        message: "rewrite: init(forceImportant: $0, indentation: $1, newline: $2, reservedCapacity: Cardinal(UInt(clamping: $3)))"
    )
    @_disfavoredOverload
    public init(
        forceImportant: Bool,
        indentation: [Byte],
        newline: [Byte],
        reservedCapacity: some BinaryInteger
    ) {
        self.init(
            forceImportant: forceImportant,
            indentation: indentation,
            newline: newline,
            reservedCapacity: Cardinal(UInt(clamping: reservedCapacity))
        )
    }
}

extension WHATWG.HTML.Context.Configuration {

    public static let `default` = Self(
        forceImportant: false,
        indentation: [],
        newline: [],
        reservedCapacity: 1024
    )

    public static let pretty = Self(
        forceImportant: false,
        indentation: [.ascii.space, .ascii.space],
        newline: [.ascii.lf],
        reservedCapacity: 2048
    )

    public static let email = Self(
        forceImportant: true,
        indentation: [.ascii.space],
        newline: [.ascii.lf],
        reservedCapacity: 2048
    )

    public static let optimized = Self(
        forceImportant: false,
        indentation: [],
        newline: [],
        reservedCapacity: 4096
    )
}

extension WHATWG.HTML.Context.Configuration {

    @TaskLocal public static var current: Self = .default
}

extension WHATWG.HTML.Context.Configuration {
}
