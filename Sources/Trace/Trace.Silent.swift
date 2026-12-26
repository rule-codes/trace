public import Context
public import Time

extension Trace {
    public struct Silent: Tracer {
        public init() {}
    }
}

extension Trace.Silent {
    public func start(
        _: String,
        kind _: Trace.Kind,
        links _: [Trace.Link],
        at _: Time.Instant?,
        in context: Context
    ) -> any Trace.Span {
        Span(context: context)
    }

    public func write(_: Context, to _: inout some Trace.Carrier) {}

    public func read(from _: some Trace.Carrier, into _: inout Context) {}
}

extension Trace.Silent: Swift.Equatable {}
extension Trace.Silent: Swift.Hashable {}
