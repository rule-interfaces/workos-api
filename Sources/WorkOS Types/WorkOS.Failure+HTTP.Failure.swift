public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import WorkOS_Types_1

extension WorkOS.Failure: HTTP.Failure {
    public static var refusal: Refusal { Refusal() }

    public static func unreachable(_ error: any Swift.Error) -> Self { .unreachable }

    public static func unreadable(_ error: HTTP.Router.Error) -> Self { .unreadable }
}
