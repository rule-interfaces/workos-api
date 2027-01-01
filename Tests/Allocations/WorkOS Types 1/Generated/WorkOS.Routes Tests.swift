#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Form
    import JSON
    import Testing
    import WorkOS_Types_1

    extension Allocations {
        @Test
        func `Routes 1`() {
            do {
                let bytes = [Byte](utf8: "1")
                let coder = WorkOS.Alternatives<Swift.Int64>(read: { _ in 1 }, write: { _ in JSON.null })
                Self.record("WorkOS.Alternatives.parse(_:)", expected: 0) {
                    let span = bytes.span
                    var events = JSON.Span.Stream(span)
                    do { Benchmark.consume(try coder.parse(&events)) } catch {}
                }
            }
            do {
                let coder = WorkOS.Alternatives<Swift.Int64>(read: { _ in 1 }, write: { _ in JSON.null })
                let value = Swift.Int64(1)
                var buffer = WorkOS.Alternatives<Swift.Int64>.Buffer()
                buffer.reserveCapacity(64)
                Self.record("WorkOS.Alternatives.serialize(_:into:)", expected: 0) { do { Benchmark.consume(try coder.serialize(value, into: &buffer)) } catch {} }
            }
            Self.record("WorkOS.Joined.Fields.shape", expected: 2) { Benchmark.consume(WorkOS.Joined<Swift.Int64>.fields.shape) }
            do {
                var trail = Form.Shape.Trail()
                Self.record("WorkOS.Joined.Fields.shape(in:)", expected: 2) { Benchmark.consume(WorkOS.Joined<Swift.Int64>.fields.shape(in: &trail)) }
            }
            do {
                var node = Form.Node.value("1,2")
                Self.record("WorkOS.Joined.Fields.parse(_:)", expected: 3) { do { Benchmark.consume(try WorkOS.Joined<Swift.Int64>.fields.parse(&node)) } catch {} }
            }
            do {
                var node = Form.Node.empty
                let joined: WorkOS.Joined<Swift.Int64> = [1, 2]
                Self.record("WorkOS.Joined.Fields.serialize(_:into:)", expected: 0) { do { Benchmark.consume(try WorkOS.Joined<Swift.Int64>.fields.serialize(joined, into: &node)) } catch {} }
            }
        }
    }
#endif
