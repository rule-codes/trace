import Testing
import Trace
import Trace_Test_Support

@Suite struct `Trace.Propagator Tests` {
    @Test func `a context written to a carrier is read back on the other side`() {
        let recorder = Trace.Recorder()
        var headers = Headers(fields: [("accept", "text/html")])
        recorder.span("call", kind: .client) { span in recorder.write(span.context, to: &headers) }
        #expect(headers == Headers(fields: [("accept", "text/html"), (Trace.Recorder.field, "0")]))

        var context = Context()
        recorder.read(from: headers, into: &context)
        recorder.span("answer", kind: .server, in: context) { _ in }
        #expect(recorder.parent(of: "answer") == "call")
    }

    @Test func `a dictionary is a carrier`() {
        let recorder = Trace.Recorder()
        var carrier: [String: String] = [:]
        recorder.write(recorder.start("call").context, to: &carrier)

        #expect(carrier == [Trace.Recorder.field: "0"])
    }

    @Test func `a carrier without a context or with a broken one leaves the context as it was`() {
        let recorder = Trace.Recorder()
        var context = recorder.start("work").context
        recorder.read(from: Headers(), into: &context)
        recorder.read(from: [Trace.Recorder.field: "broken"], into: &context)
        #expect(context[Trace.Recorder.Key.self] == 0)
    }

    @Test func `a context without a span writes nothing`() {
        var headers = Headers()
        Trace.Recorder().write(Context(), to: &headers)
        #expect(headers == Headers())
    }
}
