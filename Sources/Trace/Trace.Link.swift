public import Context
public import Log

extension Trace {
    public struct Link: Sendable {
        public var context: Context
        public var attributes: Log.Metadata

        public init(_ context: Context, attributes: Log.Metadata = [:]) {
            self.context = context
            self.attributes = attributes
        }
    }
}
