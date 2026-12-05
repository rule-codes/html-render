public import Async_Channel
public import Async_Primitive
public import Byte
public import Cardinal
import Ownership
import Renderer
import Renderer_Document
public import WHATWG_HTML_Shared

#if !hasFeature(Embedded)
    extension Async_Primitive::Async.Channel<ArraySlice<Byte>>.Bounded {

        public init<View: WHATWG.HTML.View & Sendable>(
            chunkSize: Cardinal = 4096,
            configuration: WHATWG.HTML.Context.Configuration? = nil,
            @WHATWG.HTML.Builder _ view: () -> View
        ) {
            self.init(capacity: Index<ArraySlice<Byte>>.Count(UInt(1)))
            let view = view()
            let config = configuration ?? .current
            let sender = self.sender
            Task.detached {
                let state = Ownership.Mutable(WHATWG.HTML.Context(config))
                var context = Renderer.Document.Context.html(state: state)
                context.render(view)

                let allBytes = state.value.bytes
                var offset = 0
                while offset < allBytes.count {
                    let end = min(offset + Int(clamping: chunkSize), allBytes.count)
                    do throws(Async_Primitive::Async.Channel<ArraySlice<Byte>>.Error) {
                        try await sender.send(ArraySlice(allBytes[offset..<end]))
                    } catch {

                    }
                    offset = end
                }
                sender.close()
            }
        }
    }

    extension Async_Primitive::Async.Channel<ArraySlice<Byte>>.Bounded {

        public init<Document: WHATWG.HTML.Document.`Protocol` & Sendable>(
            chunkSize: Cardinal = 4096,
            configuration: WHATWG.HTML.Context.Configuration? = nil,
            @WHATWG.HTML.Builder _ document: () -> Document
        ) {
            self.init(capacity: Index<ArraySlice<Byte>>.Count(UInt(1)))
            let document = document()
            let config = configuration ?? .current
            let sender = self.sender
            Task.detached {
                var context = WHATWG.HTML.Context(config)
                Document._renderHTMLDocument(document, context: &context)
                let allBytes = context.bytes
                var offset = 0
                while offset < allBytes.count {
                    let end = min(offset + Int(clamping: chunkSize), allBytes.count)
                    do throws(Async_Primitive::Async.Channel<ArraySlice<Byte>>.Error) {
                        try await sender.send(ArraySlice(allBytes[offset..<end]))
                    } catch {

                    }
                    offset = end
                }
                sender.close()
            }
        }
    }

    extension Async_Primitive::Async.Channel<ArraySlice<Byte>>.Bounded {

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
