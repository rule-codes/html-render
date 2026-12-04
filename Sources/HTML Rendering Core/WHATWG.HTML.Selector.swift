import Renderer
public import WHATWG_HTML_Shared

extension WHATWG.HTML {

    public struct Selector: RawRepresentable, Hashable, Sendable, ExpressibleByStringLiteral,
        ExpressibleByStringInterpolation
    {

        public var rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }

        public init(stringLiteral value: String) {
            self.init(rawValue: value)
        }
    }
}

extension WHATWG.HTML.Selector {

    public func descendant(of other: WHATWG.HTML.Selector) -> WHATWG.HTML.Selector {
        .init(rawValue: other.rawValue + " " + self.rawValue)
    }

    public func child(of other: WHATWG.HTML.Selector) -> WHATWG.HTML.Selector {
        .init(rawValue: other.rawValue + " > " + self.rawValue)
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name of the next-sibling combinator `+` in Selectors Level 4
    public func nextSibling(of other: WHATWG.HTML.Selector) -> WHATWG.HTML.Selector {
        .init(rawValue: other.rawValue + " + " + self.rawValue)
    }

    public func adjacent(to other: WHATWG.HTML.Selector) -> WHATWG.HTML.Selector {
        nextSibling(of: other)
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name of the subsequent-sibling combinator `~` in Selectors Level 4
    public func subsequentSibling(of other: WHATWG.HTML.Selector) -> WHATWG.HTML.Selector {
        .init(rawValue: other.rawValue + " ~ " + self.rawValue)
    }

    public func sibling(of other: WHATWG.HTML.Selector) -> WHATWG.HTML.Selector {
        subsequentSibling(of: other)
    }

    public func column(of other: WHATWG.HTML.Selector) -> WHATWG.HTML.Selector {
        .init(rawValue: other.rawValue + " || " + self.rawValue)
    }
}

extension WHATWG.HTML.Selector {

    public func or(_ other: WHATWG.HTML.Selector) -> WHATWG.HTML.Selector {
        .init(rawValue: self.rawValue + ", " + other.rawValue)
    }

    public func or(_ others: WHATWG.HTML.Selector...) -> WHATWG.HTML.Selector {
        let allSelectors = [self] + others
        return .init(rawValue: allSelectors.map({ $0.rawValue }).joined(separator: ", "))
    }

    public func and(_ other: WHATWG.HTML.Selector) -> WHATWG.HTML.Selector {
        .init(rawValue: self.rawValue + other.rawValue)
    }
}

extension WHATWG.HTML.Selector {

    public func and(class className: String) -> WHATWG.HTML.Selector {
        self.and(.class(className))
    }

    public func and(id idName: String) -> WHATWG.HTML.Selector {
        self.and(.id(idName))
    }

    public func and(attribute name: String, equals value: String) -> WHATWG.HTML.Selector {
        self.and(.attribute(name, equals: value))
    }

    public func and(pseudo: WHATWG.HTML.Pseudo) -> WHATWG.HTML.Selector {
        .init(rawValue: self.rawValue + pseudo.rawValue)
    }

    @available(*, deprecated, renamed: "and(class:)")
    public func withClass(_ className: String) -> WHATWG.HTML.Selector {
        self.and(class: className)
    }

    @available(*, deprecated, renamed: "and(id:)")
    public func withId(_ idName: String) -> WHATWG.HTML.Selector {
        self.and(id: idName)
    }

    @available(*, deprecated, renamed: "and(attribute:equals:)")
    public func withAttribute(_ name: String, equals value: String) -> WHATWG.HTML.Selector {
        self.and(attribute: name, equals: value)
    }

    @available(*, deprecated, renamed: "and(pseudo:)")
    public func withPseudo(_ pseudo: WHATWG.HTML.Pseudo) -> WHATWG.HTML.Selector {
        self.and(pseudo: pseudo)
    }
}

extension WHATWG.HTML.Selector {

    public static let universal: Self = "*"

    public func namespace(_ ns: String) -> WHATWG.HTML.Selector {
        .init(rawValue: "\(ns)|\(self.rawValue)")
    }

    public static func namespace(_ ns: String, element: WHATWG.HTML.Selector) -> WHATWG.HTML.Selector {
        element.namespace(ns)
    }
}

extension WHATWG.HTML.Selector {

    public static func hasAttribute(_ name: String) -> Self {
        "[\(name)]"
    }

    public static func attribute(_ name: String, equals value: String) -> Self {
        "[\(name)=\"\(value)\"]"
    }

    public static func attribute(_ name: String, containsWord value: String) -> Self {
        "[\(name)~=\"\(value)\"]"
    }

    public static func attribute(_ name: String, startsWith value: String) -> Self {
        "[\(name)^=\"\(value)\"]"
    }

    public static func attribute(_ name: String, endsWith value: String) -> Self {
        "[\(name)$=\"\(value)\"]"
    }

    public static func attribute(_ name: String, contains value: String) -> Self {
        "[\(name)*=\"\(value)\"]"
    }

    public static func attribute(_ name: String, startsWithOrHyphen value: String) -> Self {
        "[\(name)|=\"\(value)\"]"
    }
}

extension WHATWG.HTML.Selector {

    public static func `class`(_ name: String) -> Self {
        ".\(name)"
    }

    public static func id(_ name: String) -> Self {
        "#\(name)"
    }
}

extension WHATWG.HTML.Selector {

    public static func input(type: String) -> Self {
        "input[type=\"\(type)\"]"
    }

    public static func input(_ type: WHATWG.HTML.Input.`Type`.Attribute) -> Self {
        input(type: type.description)
    }

    @available(*, deprecated, renamed: "input(type:)")
    public static func inputType(_ type: String) -> Self {
        input(type: type)
    }

    @available(*, deprecated, message: "rewrite: input(.text)")
    public static var inputText: Self { input(.text) }

    @available(*, deprecated, message: "rewrite: input(.password)")
    public static var inputPassword: Self { input(.password) }

    @available(*, deprecated, message: "rewrite: input(.email)")
    public static var inputEmail: Self { input(.email) }

    @available(*, deprecated, message: "rewrite: input(.number)")
    public static var inputNumber: Self { input(.number) }

    @available(*, deprecated, message: "rewrite: input(.tel)")
    public static var inputTel: Self { input(.tel) }

    @available(*, deprecated, message: "rewrite: input(.url)")
    public static var inputUrl: Self { input(.url) }

    @available(*, deprecated, message: "rewrite: input(.search)")
    public static var inputSearch: Self { input(.search) }

    @available(*, deprecated, message: "rewrite: input(.date)")
    public static var inputDate: Self { input(.date) }

    @available(*, deprecated, message: "rewrite: input(.time)")
    public static var inputTime: Self { input(.time) }

    @available(*, deprecated, message: "rewrite: input(.datetimeLocal)")
    public static var inputDatetime: Self { input(.datetimeLocal) }

    @available(*, deprecated, message: "rewrite: input(.month)")
    public static var inputMonth: Self { input(.month) }

    @available(*, deprecated, message: "rewrite: input(.week)")
    public static var inputWeek: Self { input(.week) }

    @available(*, deprecated, message: "rewrite: input(.color)")
    public static var inputColor: Self { input(.color) }

    @available(*, deprecated, message: "rewrite: input(.range)")
    public static var inputRange: Self { input(.range) }

    @available(*, deprecated, message: "rewrite: input(.file)")
    public static var inputFile: Self { input(.file) }

    @available(*, deprecated, message: "rewrite: input(.checkbox)")
    public static var inputCheckbox: Self { input(.checkbox) }

    @available(*, deprecated, message: "rewrite: input(.radio)")
    public static var inputRadio: Self { input(.radio) }

    @available(*, deprecated, message: "rewrite: input(.submit)")
    public static var inputSubmit: Self { input(.submit) }

    @available(*, deprecated, message: "rewrite: input(.reset)")
    public static var inputReset: Self { input(.reset) }

    @available(*, deprecated, message: "rewrite: input(.button)")
    public static var inputButton: Self { input(.button) }

    @available(*, deprecated, message: "rewrite: input(.hidden)")
    public static var inputHidden: Self { input(.hidden) }
}
