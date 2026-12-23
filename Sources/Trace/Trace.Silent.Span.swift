public import Context
public import Time

extension Trace.Silent {
    public struct Span: Trace.Span {
        public let context: Context
    }
}

extension Trace.Silent.Span {
    public func change(_: (inout Trace.Record, Time.Instant) -> Void) {}

    public func end(at _: Time.Instant?) {}
}
