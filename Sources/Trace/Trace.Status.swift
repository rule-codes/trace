extension Trace {
    public enum Status: Hashable, Sendable {
        case succeeded
        case failed(String?)
    }
}
