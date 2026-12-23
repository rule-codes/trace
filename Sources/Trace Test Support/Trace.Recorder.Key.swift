public import Trace

extension Trace.Recorder {
    public enum Key {}
}

extension Trace.Recorder.Key: Context.Key {
    public typealias Value = Int

    public static let name = "trace"
}
