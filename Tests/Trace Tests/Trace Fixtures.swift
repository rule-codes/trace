import Trace
import Trace_Test_Support

struct Refusal: Swift.Error, Equatable, CustomStringConvertible {
    let description = "refused"
}

struct Headers: Trace.Carrier, Equatable {
    var fields: [(name: String, value: String)] = []

    subscript(name: String) -> String? {
        get { fields.first { $0.name == name }?.value }
        set {
            fields.removeAll { $0.name == name }
            if let newValue { fields.append((name, newValue)) }
        }
    }

    static func == (lhs: Self, rhs: Self) -> Bool {
        lhs.fields.map(\.name) == rhs.fields.map(\.name) && lhs.fields.map(\.value) == rhs.fields.map(\.value)
    }
}

extension Trace.Recorder {
    var names: [String] { spans.map(\.record.name) }

    var ends: [Int] { spans.map(\.ends) }

    func parent(of name: String) -> String? {
        spans.first { $0.record.name == name }?.parent.map { spans[$0].record.name }
    }
}
