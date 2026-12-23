#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Trace

    extension Allocations {
        static let silent: any Trace.Tracer = Trace.Silent()
        static let unseen = Self.silent.start("work", in: Context())

        @Test
        func `Trace.Tracer.start(_:kind:links:in:)`() {
            Self.record("Trace.Tracer.start(_:kind:links:in:)", expected: 0) {
                Benchmark.consume(Self.silent.start("work", in: Context()))
            }
        }

        @Test
        func `Trace.Span.set(_:to:)`() {
            Self.record("Trace.Span.set(_:to:)", expected: 0) {
                Self.unseen.set("path", to: .string(String(repeating: "x", count: 64)))
            }
        }

        @Test
        func `Trace.Span.mark(_:attributes:)`() {
            Self.record("Trace.Span.mark(_:attributes:)", expected: 0) {
                Self.unseen.mark("sent", attributes: ["path": .string(String(repeating: "x", count: 64))])
            }
        }
    }
#endif
