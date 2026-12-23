public import Context
public import Log
public import Time

extension Trace {
    public protocol Span: Sendable {
        var context: Context { get }

        func change(_ body: (_ record: inout Record, _ now: Time.Instant) -> Void)

        func end(at instant: Time.Instant?)
    }
}

extension Trace.Span {
    public func end() {
        end(at: nil)
    }

    public func set(_ name: String, to value: @autoclosure () -> Log.Value?) {
        change { record, _ in record.attributes[name] = value() }
    }

    public func mark(_ name: String, attributes: @autoclosure () -> Log.Metadata = [:]) {
        change { record, now in record.events.append(Trace.Event(name, at: now, attributes: attributes())) }
    }

    public func fail(_ error: any Swift.Error) {
        change { record, _ in
            let failure = Log.Failure(error)
            record.failure = failure
            record.status = .failed(failure.description)
        }
    }
}
