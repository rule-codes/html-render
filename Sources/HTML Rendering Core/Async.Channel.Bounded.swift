public import Async_Channel
public import Async_Primitive
public import Byte
import Ownership
import Renderer
import Renderer_Document
public import WHATWG_HTML_Shared

#if !hasFeature(Embedded)
    extension Async_Primitive::Async.Channel<ArraySlice<Byte>>.Bounded {

        public init<View: WHATWG.HTML.View & Sendable>(
            chunkSize: Int = 4096,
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
                    let end = min(offset + chunkSize, allBytes.count)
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
            chunkSize: Int = 4096,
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
                    let end = min(offset + chunkSize, allBytes.count)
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
#endif
