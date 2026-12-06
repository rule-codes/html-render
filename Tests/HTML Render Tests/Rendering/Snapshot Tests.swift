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
    let result = WHATWG.HTML.Context.Configuration.$current.withValue(configuration) {
        Result { () throws(WHATWG.HTML.Context.Configuration.Error) in
            try String(document())
        }
    }
    switch result {
    case .success(let rendered):
        #expect(rendered == expected(), sourceLocation: sourceLocation)

    case .failure(let error):
        Issue.record(error, sourceLocation: sourceLocation)
    }
}
