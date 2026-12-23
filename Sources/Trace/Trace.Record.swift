public import Log
public import Time

extension Trace {
    public struct Record: Sendable {
        public var name: String
        public let kind: Kind
        public let start: Time.Instant
        public private(set) var end: Time.Instant?
        public var status: Status?
        public var attributes: Log.Metadata
        public var events: [Event]
        public var failure: Log.Failure?
        public var links: [Link]

        public init(_ name: String, kind: Kind, start: Time.Instant, links: [Link] = []) {
            self.name = name
            self.kind = kind
            self.start = start
            self.attributes = [:]
            self.events = []
            self.links = links
        }
    }
}

extension Trace.Record {
    public mutating func finish(at instant: Time.Instant) {
        guard end == nil else { return }
        end = instant
    }
}
