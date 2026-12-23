public import Context
public import Time

extension Trace {
    public protocol Tracer: Propagator {
        func start(
            _ name: String,
            kind: Kind,
            links: [Link],
            at instant: Time.Instant?,
            in context: Context
        ) -> any Span
    }
}

extension Trace.Tracer {
    public func start(
        _ name: String,
        kind: Trace.Kind = .inside,
        links: [Trace.Link] = [],
        in context: Context = .current
    ) -> any Trace.Span {
        start(name, kind: kind, links: links, at: nil, in: context)
    }

    public func span<Value, Failure: Swift.Error>(
        _ name: String,
        kind: Trace.Kind = .inside,
        links: [Trace.Link] = [],
        in context: Context = .current,
        operation: (any Trace.Span) throws(Failure) -> Value
    ) throws(Failure) -> Value {
        let span = start(name, kind: kind, links: links, in: context)
        defer { span.end() }
        return try Context.with(
            { $0 = span.context },
            operation: { () throws(Failure) -> Value in
                do throws(Failure) {
                    return try operation(span)
                } catch {
                    span.fail(error)
                    throw error
                }
            }
        )
    }

    nonisolated(nonsending)
        public func span<Value, Failure: Swift.Error>(
            _ name: String,
            kind: Trace.Kind = .inside,
            links: [Trace.Link] = [],
            in context: Context = .current,
            operation: nonisolated(nonsending) (any Trace.Span) async throws(Failure) -> Value
        ) async throws(Failure) -> Value
    {
        let span = start(name, kind: kind, links: links, in: context)
        defer { span.end() }
        return try await Context.with(
            { $0 = span.context },
            operation: { () async throws(Failure) -> Value in
                do throws(Failure) {
                    return try await operation(span)
                } catch {
                    span.fail(error)
                    throw error
                }
            }
        )
    }
}
