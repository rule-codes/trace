internal import Synchronization
public import Trace

extension Trace {
    public final class Recorder: Tracer {
        // SAFETY: a lock, because tasks change spans at once through a contract that is synchronous, so no actor can own them; this one owns its value.
        let state = Mutex(State())

        public init() {}
    }
}

extension Trace.Recorder {
    public static let field = "trace-recorder"

    public var spans: [Recorded] {
        state.withLock { $0.spans }
    }

    public func start(
        _ name: String,
        kind: Trace.Kind,
        links: [Trace.Link],
        at instant: Time.Instant?,
        in context: Context
    ) -> any Trace.Span {
        let place = state.withLock { state in
            let place = state.spans.count
            let record = Trace.Record(name, kind: kind, start: instant ?? state.tick(), links: links)
            state.spans.append(Recorded(parent: context[Key.self], record: record))
            return place
        }
        var context = context
        context[Key.self] = place
        return Span(recorder: self, place: place, context: context)
    }

    public func write(_ context: Context, to carrier: inout some Trace.Carrier) {
        guard let place = context[Key.self] else { return }
        carrier[Self.field] = String(place)
    }

    public func read(from carrier: some Trace.Carrier, into context: inout Context) {
        guard let place = carrier[Self.field].flatMap(Int.init) else { return }
        context[Key.self] = place
    }
}
