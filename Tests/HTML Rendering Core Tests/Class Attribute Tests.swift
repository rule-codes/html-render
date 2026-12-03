import HTML_Rendering
import HTML_Rendering_Core
import Testing
import WHATWG_HTML

extension WHATWG.HTML.Class.Name {
    fileprivate static let row: Self = "row"
    fileprivate static let on: Self = "on"
    fileprivate static let shell: Self = "shell"
    fileprivate static let open: Self = "open"
}

@Suite struct `Class Attribute Tests` {
    @Test func `class names become the class attribute`() throws {
        let html = tag("div") { WHATWG.HTML.Text("x") }.class(.row, .on)
        #expect(try String(html) == #"<div class="row on">x</div>"#)
    }

    @Test func `a list of class names chosen at run time becomes the class attribute`() throws {
        let chosen = true
        let html = tag("div") { WHATWG.HTML.Text("x") }.class(chosen ? [.row, .on] : [.row])
        #expect(try String(html) == #"<div class="row on">x</div>"#)
    }

    @Test func `names given in two calls join into one class attribute`() throws {
        let rendered = try String(tag("div") { WHATWG.HTML.Text("x") }.class(.shell).class(.open))
        #expect(rendered.contains(#"class=""#))
        #expect(rendered.contains("shell") && rendered.contains("open"))
    }

    @Test func `a one-off name is written as a literal`() throws {
        let html = tag("div") { WHATWG.HTML.Text("x") }.class("solo")
        #expect(try String(html) == #"<div class="solo">x</div>"#)
    }

    @Test func `a class set on a styled element keeps the generated class`() throws {
        let html = tag("div") { WHATWG.HTML.Text("x") }.class(.row).inlineStyle("color", "red")
        let rendered = try String(WHATWG.HTML.Document { html })
        #expect(rendered.contains("row"))
        #expect(rendered.contains("color-0"))
    }
}
