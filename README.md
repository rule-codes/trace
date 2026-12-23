# trace

What one request did, across tasks and programs.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/trace", branch: "main")`
- `.product(name: "Trace", package: "trace")`
- `.product(name: "Trace Test Support", package: "trace")`

## Products

- `Trace` (library)
- `Trace Test Support` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Trace

- `Trace` (enum)
- `Trace.Carrier` (protocol)
- `Trace.Event` (struct)
- `Trace.Kind` (enum)
- `Trace.Link` (struct)
- `Trace.Propagator` (protocol)
- `Trace.Record` (struct)
- `Trace.Silent` (struct)
- `Trace.Silent.Span` (struct)
- `Trace.Span` (protocol)
- `Trace.Status` (enum)
- `Trace.Tracer` (protocol)

### Trace_Test_Support

- `Trace.Recorder` (class)
- `Trace.Recorder.Key` (enum)
- `Trace.Recorder.Recorded` (struct)
- `Trace.Recorder.Span` (struct)
