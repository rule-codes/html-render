import Testing

@MainActor
@Suite(.serialized)
struct `Snapshot Tests` {}

extension WHATWG.HTML.Context.Configuration {
    /// The configuration the snapshot tests render with.
    static var html: Self { .pretty }
}

/// Renders a document with a configuration and expects the given text.
func snapshot<Document: WHATWG.HTML.Document.`Protocol`>(
    as configuration: WHATWG.HTML.Context.Configuration,
    of document: () -> Document,
    matches expected: () -> String,
    sourceLocation: SourceLocation = #_sourceLocation
) {
    do {
        let rendered = try WHATWG.HTML.Context.Configuration.$current.withValue(configuration) {
            try String(document())
        }
        #expect(rendered == expected(), sourceLocation: sourceLocation)
    } catch {
        Issue.record(error, sourceLocation: sourceLocation)
    }
}
