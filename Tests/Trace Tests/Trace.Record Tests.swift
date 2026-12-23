import Testing
import Trace

@Suite struct `Trace.Record Tests` {
    @Test func `a record ends at the first instant it is given`() {
        let (start, first, second) = (
            Time.Instant(secondsSinceUnixEpoch: 1), Time.Instant(secondsSinceUnixEpoch: 2), Time.Instant(secondsSinceUnixEpoch: 3)
        )
        var record = Trace.Record("work", kind: .inside, start: start)
        #expect(record.end == nil)

        record.finish(at: first)
        record.finish(at: second)
        #expect(record.start == start)
        #expect(record.end == first)
    }

    @Test func `the kinds of work are five`() {
        #expect(Trace.Kind.allCases == [.inside, .server, .client, .sender, .receiver])
    }
}
