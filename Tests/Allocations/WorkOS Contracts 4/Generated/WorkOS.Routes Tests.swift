#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import WorkOS_Contracts_4

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("WorkOSContracts4.Widgets.Token.Create.route", expected: 2) { Benchmark.consume(WorkOSContracts4.Widgets.Token.Create.route) }
        }
    }
#endif
