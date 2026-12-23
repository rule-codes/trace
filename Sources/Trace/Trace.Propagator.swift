public import Context

extension Trace {
    public protocol Propagator: Sendable {
        func write(_ context: Context, to carrier: inout some Carrier)

        func read(from carrier: some Carrier, into context: inout Context)
    }
}
