public import Log
public import Time

extension Trace {
    public struct Event: Hashable, Sendable {
        public var name: String
        public var instant: Time.Instant
        public var attributes: Log.Metadata

        public init(_ name: String, at instant: Time.Instant, attributes: Log.Metadata = [:]) {
            self.name = name
            self.instant = instant
            self.attributes = attributes
        }
    }
}
