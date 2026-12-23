import Testing
import Trace
import Trace_Test_Support

@Suite struct `Trace.Tracer Tests` {
    @Test func `nested closures give parent and child`() {
        let recorder = Trace.Recorder()
        let value = recorder.span("request", kind: .server) { _ in
            recorder.span("query", kind: .client) { _ in 7 }
        }

        #expect(value == 7)
        #expect(recorder.names == ["request", "query"])
        #expect(recorder.spans.map(\.record.kind) == [.server, .client])
        #expect(recorder.parent(of: "request") == nil)
        #expect(recorder.parent(of: "query") == "request")
        #expect(recorder.ends == [1, 1])
        #expect(Context.current[Trace.Recorder.Key.self] == nil)
    }

    @Test func `siblings have one parent and what follows a span is not its child`() {
        let recorder = Trace.Recorder()
        recorder.span("request") { _ in
            recorder.span("first") { _ in }
            recorder.span("second") { _ in }
        }
        recorder.span("next") { _ in }

        #expect(recorder.parent(of: "first") == "request")
        #expect(recorder.parent(of: "second") == "request")
        #expect(recorder.parent(of: "next") == nil)
    }

    @Test func `child tasks and task groups find the span they were made in`() async {
        let recorder = Trace.Recorder()
        await recorder.span("request") { _ in
            async let one: Void = recorder.span("child") { _ async in }
            await withTaskGroup(of: Void.self) { group in
                for index in 0..<8 {
                    group.addTask { await recorder.span("group \(index)") { _ async in } }
                }
            }
            await one
            await Task { recorder.span("task") { _ in } }.value
            await Task.detached { recorder.span("detached") { _ in } }.value
        }

        #expect(recorder.parent(of: "child") == "request")
        #expect((0..<8).allSatisfy { recorder.parent(of: "group \($0)") == "request" })
        #expect(recorder.parent(of: "task") == "request")
        #expect(recorder.parent(of: "detached") == nil)
        #expect(recorder.ends == [Int](repeating: 1, count: 12))
    }

    @Test func `a stated context goes before the current one`() {
        let recorder = Trace.Recorder()
        let other = recorder.start("other")
        recorder.span("request") { _ in
            recorder.span("elsewhere", in: other.context) { _ in }
            recorder.span("alone", in: Context()) { _ in }
        }

        #expect(recorder.parent(of: "elsewhere") == "other")
        #expect(recorder.parent(of: "alone") == nil)
    }

    @Test func `an error ends the span once and stands in it`() async {
        let recorder = Trace.Recorder()
        #expect(throws: Refusal()) {
            try recorder.span("plain") { _ throws(Refusal) in throw Refusal() }
        }
        await #expect(throws: Refusal()) {
            try await recorder.span("asynchronous") { _ async throws(Refusal) in throw Refusal() }
        }

        #expect(recorder.ends == [1, 1])
        #expect(recorder.spans.allSatisfy { $0.record.status == .failed("refused") })
        #expect(recorder.spans.allSatisfy { $0.record.failure == Log.Failure(Refusal()) })
    }

    @Test func `cancellation ends the span once`() async {
        let recorder = Trace.Recorder()
        let task = Task {
            try await recorder.span("waiting") { _ async throws in
                let (stream, continuation) = AsyncStream<Int>.makeStream()
                for await _ in stream {}
                continuation.finish()
                try Task.checkCancellation()
            }
        }
        task.cancel()

        await #expect(throws: CancellationError.self) { try await task.value }
        #expect(recorder.ends == [1])
        #expect(recorder.spans.first?.record.failure?.base is CancellationError)
    }

    @Test func `a stated start and end are kept`() {
        let recorder = Trace.Recorder()
        let (start, end) = (Time.Instant(secondsSinceUnixEpoch: 100), Time.Instant(secondsSinceUnixEpoch: 160))
        recorder.start("past", kind: .inside, links: [], at: start, in: Context()).end(at: end)

        #expect(recorder.spans.map(\.record.start) == [start])
        #expect(recorder.spans.map(\.record.end) == [end])
    }
}
