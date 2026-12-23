extension Trace {
    public enum Kind: Hashable, Sendable, CaseIterable {
        case inside
        case server
        case client
        case sender
        case receiver
    }
}
