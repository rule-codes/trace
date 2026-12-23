public import Trace

extension Trace.Recorder {
    public struct Recorded: Sendable {
        public let parent: Int?
        public internal(set) var record: Trace.Record
        public internal(set) var ends = 0
    }
}
