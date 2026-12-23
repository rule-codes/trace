import Trace

extension Trace.Recorder {
    struct State {
        var spans: [Recorded] = []
        var seconds: Int64 = 0
    }
}

extension Trace.Recorder.State {
    mutating func tick() -> Time.Instant {
        seconds += 1
        return Time.Instant(secondsSinceUnixEpoch: seconds)
    }
}
