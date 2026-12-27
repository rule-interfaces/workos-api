public import WorkOS

extension WorkOS.API {
    public enum Laws {}
}

extension WorkOS.API.Laws {
    public static func reads(_ call: WorkOS.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: WorkOS.API.router)
    }
}
