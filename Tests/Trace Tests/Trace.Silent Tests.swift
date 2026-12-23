import Testing
import Trace
import Trace_Test_Support

@Suite struct `Trace.Silent Tests` {
    @Test func `the silent tracer runs the work and builds nothing for it`() {
        var built = 0
        func count<Value>(_ value: Value) -> Value {
            built += 1
            return value
        }
        let value = Trace.Silent().span("work") { span in
            span.set("rows", to: count(1))
            span.mark("sent", attributes: count(["bytes": 1]))
            span.change { _, _ in built += 1 }
            return 7
        }

        #expect(value == 7)
        #expect(built == 0)
    }

    @Test func `the silent tracer passes errors on`() {
        #expect(throws: Refusal()) {
            try Trace.Silent().span("work") { _ throws(Refusal) in throw Refusal() }
        }
    }

    @Test func `the silent tracer keeps the context and leaves carriers alone`() {
        let recorder = Trace.Recorder()
        let silent: any Trace.Tracer = Trace.Silent()
        recorder.span("request") { _ in
            silent.span("unseen") { _ in recorder.span("query") { _ in } }
        }
        #expect(recorder.names == ["request", "query"])
        #expect(recorder.parent(of: "query") == "request")

        var headers = Headers()
        var context = recorder.start("work").context
        silent.write(context, to: &headers)
        silent.read(from: [Trace.Recorder.field: "0"], into: &context)
        #expect(headers == Headers())
        #expect(context[Trace.Recorder.Key.self] == 2)
    }
}
