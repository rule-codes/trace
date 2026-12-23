internal import Synchronization
public import Trace

extension Trace.Recorder {
    public struct Span: Trace.Span {
        let recorder: Trace.Recorder
        public let place: Int
        public let context: Context
    }
}

extension Trace.Recorder.Span {
    public func change(_ body: (inout Trace.Record, Time.Instant) -> Void) {
        recorder.state.withLock { state in
            guard state.spans[place].record.end == nil else { return }
            let now = state.tick()
            body(&state.spans[place].record, now)
        }
    }

    public func end(at instant: Time.Instant?) {
        recorder.state.withLock { state in
            state.spans[place].ends += 1
            guard state.spans[place].record.end == nil else { return }
            state.spans[place].record.finish(at: instant ?? state.tick())
        }
    }
}
