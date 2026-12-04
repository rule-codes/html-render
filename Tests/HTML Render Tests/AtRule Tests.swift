import Testing
import W3C_CSS_Media_Queries

@testable import HTML_Rendering_Core

enum `HTML.AtRule Tests` {}

extension `HTML.AtRule Tests` {
    @Suite
    struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
        @Suite struct Integration {}
    }
}

extension `HTML.AtRule Tests`.Test.Unit {

    @Test
    func `basic initialization`() {
        let atRule = WHATWG.HTML.AtRule(rawValue: "@media print")
        #expect(atRule.rawValue == "@media print")
    }

    @Test
    func `complex media query`() {
        let atRule = WHATWG.HTML.AtRule(rawValue: "@media (min-width: 768px) and (max-width: 1024px)")
        #expect(atRule.rawValue == "@media (min-width: 768px) and (max-width: 1024px)")
    }

    @Test
    func `screen media`() {
        let atRule = WHATWG.HTML.AtRule(rawValue: "@media screen")
        #expect(atRule.rawValue == "@media screen")
    }

    @Test
    func `RawRepresentable conformance`() {
        let atRule = WHATWG.HTML.AtRule(rawValue: "@media (hover: hover)")
        let recreated = WHATWG.HTML.AtRule(rawValue: atRule.rawValue)
        #expect(atRule == recreated)
    }

    @Test
    func `equality - same values`() {
        let atRule1 = WHATWG.HTML.AtRule(rawValue: "@media print")
        let atRule2 = WHATWG.HTML.AtRule(rawValue: "@media print")
        #expect(atRule1 == atRule2)
    }

    @Test
    func `equality - different values`() {
        let atRule1 = WHATWG.HTML.AtRule(rawValue: "@media print")
        let atRule2 = WHATWG.HTML.AtRule(rawValue: "@media screen")
        #expect(atRule1 != atRule2)
    }

    @Test
    func `deduplication`() {
        let print1 = WHATWG.HTML.AtRule(rawValue: "@media print")
        let screen = WHATWG.HTML.AtRule(rawValue: "@media screen")
        let printDuplicate = WHATWG.HTML.AtRule(rawValue: "@media print")

        let atRules: [WHATWG.HTML.AtRule] = [print1, screen, printDuplicate]
        var seen: [WHATWG.HTML.AtRule] = []
        for rule in atRules {
            if !seen.contains(where: { $0 == rule }) {
                seen.append(rule)
            }
        }

        #expect(seen.count == 2)
    }

    @Test
    func `is Sendable`() async {
        let atRule = WHATWG.HTML.AtRule(rawValue: "@media print")

        let result = await Task {
            atRule.rawValue
        }.value

        #expect(result == "@media print")
    }

    @Test
    func `prefers-color-scheme dark`() {
        let atRule = WHATWG.HTML.AtRule(rawValue: "@media (prefers-color-scheme: dark)")
        #expect(atRule.description.contains("prefers-color-scheme"))
        #expect(atRule.description.contains("dark"))
    }

    @Test
    func `prefers-reduced-motion`() {
        let atRule = WHATWG.HTML.AtRule(rawValue: "@media (prefers-reduced-motion: reduce)")
        #expect(atRule.description.contains("prefers-reduced-motion"))
    }

    @Test
    func `orientation`() {
        let landscape = WHATWG.HTML.AtRule(rawValue: "@media (orientation: landscape)")
        let portrait = WHATWG.HTML.AtRule(rawValue: "@media (orientation: portrait)")
        #expect(landscape.description.contains("landscape"))
        #expect(portrait.description.contains("portrait"))
    }

    @Test
    func `min-width breakpoint`() {
        let atRule = WHATWG.HTML.AtRule(rawValue: "@media (min-width: 1200px)")
        #expect(atRule.rawValue == "@media (min-width: 1200px)")
    }

    @Test
    func `max-width breakpoint`() {
        let atRule = WHATWG.HTML.AtRule(rawValue: "@media (max-width: 576px)")
        #expect(atRule.rawValue == "@media (max-width: 576px)")
    }

    @Test
    func `combined breakpoints`() {
        let atRule = WHATWG.HTML.AtRule(rawValue: "@media (min-width: 768px) and (max-width: 991px)")
        #expect(atRule.description.contains("min-width"))
        #expect(atRule.description.contains("max-width"))
    }
}

extension `HTML.AtRule Tests`.Test.Integration {

    @Test
    func `used with Style`() {
        let atRule = WHATWG.HTML.AtRule(rawValue: "@media print")
        let style = WHATWG.HTML.Style.Rule(declaration: "display:none", atRule: atRule)

        #expect(style.atRule == atRule)
        #expect(style.declaration == "display:none")
    }

    @Test
    func `as lookup key`() {
        let print = WHATWG.HTML.AtRule(rawValue: "@media print")
        let screen = WHATWG.HTML.AtRule(rawValue: "@media screen")

        let styles: [(key: WHATWG.HTML.AtRule, value: String)] = [
            (print, "display: none"),
            (screen, "display: block"),
        ]

        #expect(styles.first(where: { $0.key == print })?.value == "display: none")
        #expect(styles.first(where: { $0.key == screen })?.value == "display: block")
    }
}

extension `HTML.AtRule Tests`.Test.Unit {

    @Test
    func `a media rule inside another holds where both hold, the media type first`() {
        let outer = WHATWG.HTML.AtRule(.print)
        let inner = WHATWG.HTML.AtRule(.prefersColorScheme(.dark))
        #expect(outer.joined(with: inner).rawValue == "@media print and (prefers-color-scheme: dark)")
        #expect(inner.joined(with: outer).rawValue == "@media print and (prefers-color-scheme: dark)")
    }

    @Test
    func `nested modifiers join their media queries`() {
        let outer = WHATWG.HTML.Style.Rule.Context(atRule: WHATWG.HTML.AtRule(.screen))
        let merged = outer.merging(with: .init(atRule: WHATWG.HTML.AtRule(.hover)))
        #expect(merged.atRule?.rawValue == "@media screen and (hover: hover)")
    }

    @Test
    func `an at-rule kept as text gives way to the inner one`() {
        let outer = WHATWG.HTML.AtRule(rawValue: "@supports (display: grid)")
        #expect(outer.joined(with: WHATWG.HTML.AtRule(.print)).rawValue == "@media print")
        #expect(outer.joined(with: nil) == outer)
    }
}
