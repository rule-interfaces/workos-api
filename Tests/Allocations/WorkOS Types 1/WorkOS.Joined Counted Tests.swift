#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Form
    import Testing
    import WorkOS_Types_1

    extension Allocations {
        @Test
        func `Shape of a joined list`() {
            // CEILING: the shape is an indirect enumeration that names the element's shape, so it is built in boxes.
            Self.record("WorkOS.Joined.Fields.shape", expected: 12) { Benchmark.consume(WorkOS.Joined<String>.fields.shape) }
        }
    }
#endif
