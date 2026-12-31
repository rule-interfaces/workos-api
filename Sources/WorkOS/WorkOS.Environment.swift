public import WorkOS_Types_1

extension WorkOS {
    @frozen public enum Environment: Hashable, CaseIterable {
        case production
        case staging
    }
}
