import Testing
import Trace
import Trace_Test_Support

@Suite struct `Trace.Span Tests` {
    @Test func `a span takes attributes events a status and a new name`() {
        let recorder = Trace.Recorder()
        recorder.span("GET") { span in
            span.set("path", to: "/orders")
            span.set("rows", to: 12)
            span.set("path", to: nil)
            span.mark("sent", attributes: ["bytes": 512])
            span.change { record, _ in
                record.name = "GET /orders"
                record.status = .succeeded
            }
        }

        let record = recorder.spans[0].record
        #expect(record.name == "GET /orders")
        #expect(record.status == .succeeded)
        #expect(record.attributes == ["rows": 12])
        #expect(record.events.map(\.name) == ["sent"])
        #expect(record.events.map(\.attributes) == [["bytes": 512]])
        #expect(record.failure == nil)
    }

    @Test func `each event has its own instant between start and end`() throws {
        let recorder = Trace.Recorder()
        recorder.span("work") { span in
            span.mark("first")
            span.mark("second")
        }

        let record = recorder.spans[0].record
        let instants = [record.start] + record.events.map(\.instant) + [try #require(record.end)]
        #expect(instants.map(\.seconds) == [1, 2, 3, 4])
    }

    @Test func `after its end nothing changes a span`() {
        let recorder = Trace.Recorder()
        let span = recorder.start("work")
        span.set("rows", to: 1)
        span.end()
        let end = recorder.spans[0].record.end

        var calls = 0
        span.change { _, _ in calls += 1 }
        span.set("rows", to: 2)
        span.mark("late")
        span.fail(Refusal())
        span.end()

        let record = recorder.spans[0].record
        #expect(calls == 0)
        #expect(record.attributes == ["rows": 1])
        #expect(record.events.isEmpty)
        #expect(record.status == nil && record.failure == nil)
        #expect(record.end == end)
        #expect(recorder.ends == [2])
    }

    @Test func `a span links to others that are not its parent`() {
        let recorder = Trace.Recorder()
        let sender = recorder.start("send", kind: .sender)
        recorder.span("receive", kind: .receiver, links: [Trace.Link(sender.context, attributes: ["order": 1])]) { _ in }

        let links = recorder.spans[1].record.links
        #expect(links.map { $0.context[Trace.Recorder.Key.self] } == [0])
        #expect(links.map(\.attributes) == [["order": 1]])
        #expect(recorder.parent(of: "receive") == nil)
    }

    @Test func `changes of many tasks are all kept`() async {
        let recorder = Trace.Recorder()
        let span = recorder.start("work")
        await withTaskGroup(of: Void.self) { group in
            for index in 0..<200 { group.addTask { span.mark("\(index)") } }
        }

        #expect(Set(recorder.spans[0].record.events.map(\.name)).count == 200)
    }
}
