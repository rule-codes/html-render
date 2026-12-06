public import Async
public import Async_Channel
public import Byte
public import Cardinal
import Ownership
import Renderer
import Renderer_Document
public import WHATWG_HTML

#if !hasFeature(Embedded)
    extension Async::Async.Channel<ArraySlice<Byte>>.Bounded {

        /// A channel that holds a view's bytes, rendered at once, in chunks of `chunkSize` bytes.
        public init<View: WHATWG.HTML.View & Sendable>(
            chunkSize: Cardinal = 4096,
            configuration: WHATWG.HTML.Context.Configuration? = nil,
            @WHATWG.HTML.Builder _ view: () -> View
        ) {
            let state = Ownership.Mutable(WHATWG.HTML.Context(configuration ?? .current))
            var context = Renderer.Document.Context.html(state: state)
            context.render(view())
            self.init(bytes: state.value.bytes, chunkSize: chunkSize)
        }

        /// A channel that holds a document's bytes, rendered at once, in chunks of `chunkSize` bytes.
        public init<Document: WHATWG.HTML.Document.`Protocol` & Sendable>(
            chunkSize: Cardinal = 4096,
            configuration: WHATWG.HTML.Context.Configuration? = nil,
            @WHATWG.HTML.Builder _ document: () -> Document
        ) {
            var context = WHATWG.HTML.Context(configuration ?? .current)
            Document._renderHTMLDocument(document(), context: &context)
            self.init(bytes: context.bytes, chunkSize: chunkSize)
        }

        /// A closed channel with room for every chunk of `bytes`, each already sent.
        private init(bytes: ContiguousArray<Byte>, chunkSize: Cardinal) {
            let size = Swift.max(Int(clamping: chunkSize), 1)
            let chunks = Swift.max((bytes.count + size - 1) / size, 1)
            self.init(capacity: Index<ArraySlice<Byte>>.Count(UInt(chunks)))
            var offset = 0
            while offset < bytes.count {
                let end = Swift.min(offset + size, bytes.count)
                do throws(Async::Async.Channel<ArraySlice<Byte>>.Error) {
                    try self.sender.send.immediate(ArraySlice(bytes[offset..<end]))
                } catch {
                }
                offset = end
            }
            self.sender.close()
        }
    }

    extension Async::Async.Channel<ArraySlice<Byte>>.Bounded {

        @available(*, deprecated, message: "chunkSize takes a Cardinal: write Cardinal(UInt(clamping: chunkSize)).")
        @_disfavoredOverload
        public init<View: WHATWG.HTML.View & Sendable>(
            chunkSize: some BinaryInteger,
            configuration: WHATWG.HTML.Context.Configuration? = nil,
            @WHATWG.HTML.Builder _ view: () -> View
        ) {
            self.init(chunkSize: Cardinal(UInt(clamping: chunkSize)), configuration: configuration, view)
        }

        @available(*, deprecated, message: "chunkSize takes a Cardinal: write Cardinal(UInt(clamping: chunkSize)).")
        @_disfavoredOverload
        public init<Document: WHATWG.HTML.Document.`Protocol` & Sendable>(
            chunkSize: some BinaryInteger,
            configuration: WHATWG.HTML.Context.Configuration? = nil,
            @WHATWG.HTML.Builder _ document: () -> Document
        ) {
            self.init(chunkSize: Cardinal(UInt(clamping: chunkSize)), configuration: configuration, document)
        }
    }
#endif
