# trace

What one request did, across tasks and programs.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/trace", branch: "main")`
- `.product(name: "Trace", package: "trace")`
- `.product(name: "Trace Test Support", package: "trace")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Lazy` here has the same name as the one of guillermomuntaner/Burritos; to use both, write:

`.product(name: "Burritos", package: "Burritos", moduleAliases: ["Lazy": "BurritosLazy"])`

Module `Log` here has the same name as the one of dmytro-anokhin/url-image, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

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
- `Trace.Recorder.Key.Value` (typealias)
- `Trace.Recorder.Recorded` (struct)
- `Trace.Recorder.Span` (struct)
