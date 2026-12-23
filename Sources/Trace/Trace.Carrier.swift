extension Trace {
    public protocol Carrier {
        subscript(name: String) -> String? { get set }
    }
}

extension Dictionary: Trace.Carrier where Key == String, Value == String {}
