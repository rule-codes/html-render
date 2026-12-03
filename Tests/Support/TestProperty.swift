public struct TestProperty: W3C_CSS_Shared.Property, GlobalConvertible {
    public static var property: String { "" }
    public let name: String
    public let value: String

    public init(_ name: String, _ value: String) {
        self.name = name
        self.value = value
    }

    public static func global(_ global: Global) -> Self {
        Self("", global.description)
    }

    public var description: String {
        value
    }

    public var declaration: Declaration {
        Declaration(name: .init(name), value: value)
    }
}

extension WHATWG.HTML.View {
    public func inlineStyle(
        _ property: String,
        _ value: String,
        atRule: WHATWG.HTML.AtRule? = nil,
        selector: WHATWG.HTML.Selector? = nil,
        pseudo: WHATWG.HTML.Pseudo? = nil
    ) -> WHATWG.HTML.Styled<Self, TestProperty> {
        WHATWG.HTML.Styled(
            self,
            TestProperty(property, value),
            atRule: atRule,
            selector: selector,
            pseudo: pseudo
        )
    }
}
