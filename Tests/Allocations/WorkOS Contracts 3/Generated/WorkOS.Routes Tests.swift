#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import WorkOS_Contracts_3

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("WorkOSContracts3.UserManagement.Authenticate.Create.route", expected: 2) { Benchmark.consume(WorkOSContracts3.UserManagement.Authenticate.Create.route) }
            Self.record("WorkOSContracts3.UserManagement.AuthkitOauthResources.List.route", expected: 3) { Benchmark.consume(WorkOSContracts3.UserManagement.AuthkitOauthResources.List.route) }
            Self.record("WorkOSContracts3.UserManagement.AuthkitOauthResources.Create.route", expected: 3) { Benchmark.consume(WorkOSContracts3.UserManagement.AuthkitOauthResources.Create.route) }
            Self.record("WorkOSContracts3.UserManagement.AuthkitOauthResources.Delete.route", expected: 3) { Benchmark.consume(WorkOSContracts3.UserManagement.AuthkitOauthResources.Delete.route) }
            Self.record("WorkOSContracts3.UserManagement.Authorize.Device.Create.route", expected: 2) { Benchmark.consume(WorkOSContracts3.UserManagement.Authorize.Device.Create.route) }
            Self.record("WorkOSContracts3.UserManagement.Authorize.Get.route", expected: 2) { Benchmark.consume(WorkOSContracts3.UserManagement.Authorize.Get.route) }
            Self.record("WorkOSContracts3.UserManagement.CorsOrigins.List.route", expected: 2) { Benchmark.consume(WorkOSContracts3.UserManagement.CorsOrigins.List.route) }
            Self.record("WorkOSContracts3.UserManagement.CorsOrigins.Create.route", expected: 2) { Benchmark.consume(WorkOSContracts3.UserManagement.CorsOrigins.Create.route) }
            Self.record("WorkOSContracts3.UserManagement.CorsOrigins.Delete.route", expected: 2) { Benchmark.consume(WorkOSContracts3.UserManagement.CorsOrigins.Delete.route) }
            Self.record("WorkOSContracts3.UserManagement.EmailVerification.Get.route", expected: 3) { Benchmark.consume(WorkOSContracts3.UserManagement.EmailVerification.Get.route) }
            Self.record("WorkOSContracts3.UserManagement.Invitations.ByToken.Get.route", expected: 2) { Benchmark.consume(WorkOSContracts3.UserManagement.Invitations.ByToken.Get.route) }
            Self.record("WorkOSContracts3.UserManagement.Invitations.List.route", expected: 2) { Benchmark.consume(WorkOSContracts3.UserManagement.Invitations.List.route) }
            Self.record("WorkOSContracts3.UserManagement.Invitations.Create.route", expected: 2) { Benchmark.consume(WorkOSContracts3.UserManagement.Invitations.Create.route) }
            Self.record("WorkOSContracts3.UserManagement.Invitations.Get.route", expected: 2) { Benchmark.consume(WorkOSContracts3.UserManagement.Invitations.Get.route) }
            Self.record("WorkOSContracts3.UserManagement.Invitations.Accept.route", expected: 3) { Benchmark.consume(WorkOSContracts3.UserManagement.Invitations.Accept.route) }
            Self.record("WorkOSContracts3.UserManagement.Invitations.Resend.route", expected: 3) { Benchmark.consume(WorkOSContracts3.UserManagement.Invitations.Resend.route) }
            Self.record("WorkOSContracts3.UserManagement.Invitations.Revoke.route", expected: 3) { Benchmark.consume(WorkOSContracts3.UserManagement.Invitations.Revoke.route) }
            Self.record("WorkOSContracts3.UserManagement.JwtTemplate.Get.route", expected: 2) { Benchmark.consume(WorkOSContracts3.UserManagement.JwtTemplate.Get.route) }
            Self.record("WorkOSContracts3.UserManagement.JwtTemplate.Update.route", expected: 2) { Benchmark.consume(WorkOSContracts3.UserManagement.JwtTemplate.Update.route) }
            Self.record("WorkOSContracts3.UserManagement.LogoutUris.List.route", expected: 2) { Benchmark.consume(WorkOSContracts3.UserManagement.LogoutUris.List.route) }
            Self.record("WorkOSContracts3.UserManagement.LogoutUris.Create.route", expected: 2) { Benchmark.consume(WorkOSContracts3.UserManagement.LogoutUris.Create.route) }
            Self.record("WorkOSContracts3.UserManagement.LogoutUris.Delete.route", expected: 2) { Benchmark.consume(WorkOSContracts3.UserManagement.LogoutUris.Delete.route) }
            Self.record("WorkOSContracts3.UserManagement.MagicAuth.Create.route", expected: 2) { Benchmark.consume(WorkOSContracts3.UserManagement.MagicAuth.Create.route) }
            Self.record("WorkOSContracts3.UserManagement.MagicAuth.Get.route", expected: 2) { Benchmark.consume(WorkOSContracts3.UserManagement.MagicAuth.Get.route) }
            Self.record("WorkOSContracts3.UserManagement.OrganizationMemberships.Deactivate.Replace.route", expected: 4) {
                Benchmark.consume(WorkOSContracts3.UserManagement.OrganizationMemberships.Deactivate.Replace.route)
            }
            Self.record("WorkOSContracts3.UserManagement.OrganizationMemberships.Reactivate.Replace.route", expected: 4) {
                Benchmark.consume(WorkOSContracts3.UserManagement.OrganizationMemberships.Reactivate.Replace.route)
            }
            Self.record("WorkOSContracts3.UserManagement.OrganizationMemberships.Groups.List.route", expected: 4) {
                Benchmark.consume(WorkOSContracts3.UserManagement.OrganizationMemberships.Groups.List.route)
            }
            Self.record("WorkOSContracts3.UserManagement.OrganizationMemberships.List.route", expected: 3) { Benchmark.consume(WorkOSContracts3.UserManagement.OrganizationMemberships.List.route) }
            Self.record("WorkOSContracts3.UserManagement.OrganizationMemberships.Create.route", expected: 3) {
                Benchmark.consume(WorkOSContracts3.UserManagement.OrganizationMemberships.Create.route)
            }
            Self.record("WorkOSContracts3.UserManagement.OrganizationMemberships.Get.route", expected: 3) { Benchmark.consume(WorkOSContracts3.UserManagement.OrganizationMemberships.Get.route) }
            Self.record("WorkOSContracts3.UserManagement.OrganizationMemberships.Update.route", expected: 3) {
                Benchmark.consume(WorkOSContracts3.UserManagement.OrganizationMemberships.Update.route)
            }
            Self.record("WorkOSContracts3.UserManagement.OrganizationMemberships.Delete.route", expected: 3) {
                Benchmark.consume(WorkOSContracts3.UserManagement.OrganizationMemberships.Delete.route)
            }
            Self.record("WorkOSContracts3.UserManagement.PasswordReset.Confirm.Create.route", expected: 2) { Benchmark.consume(WorkOSContracts3.UserManagement.PasswordReset.Confirm.Create.route) }
            Self.record("WorkOSContracts3.UserManagement.PasswordReset.Create.route", expected: 2) { Benchmark.consume(WorkOSContracts3.UserManagement.PasswordReset.Create.route) }
            Self.record("WorkOSContracts3.UserManagement.PasswordReset.Get.route", expected: 2) { Benchmark.consume(WorkOSContracts3.UserManagement.PasswordReset.Get.route) }
            Self.record("WorkOSContracts3.UserManagement.RadarChallenges.Create.route", expected: 3) { Benchmark.consume(WorkOSContracts3.UserManagement.RadarChallenges.Create.route) }
            Self.record("WorkOSContracts3.UserManagement.RadarChallenges.Get.route", expected: 3) { Benchmark.consume(WorkOSContracts3.UserManagement.RadarChallenges.Get.route) }
            Self.record("WorkOSContracts3.UserManagement.RedirectUris.List.route", expected: 2) { Benchmark.consume(WorkOSContracts3.UserManagement.RedirectUris.List.route) }
            Self.record("WorkOSContracts3.UserManagement.RedirectUris.Create.route", expected: 2) { Benchmark.consume(WorkOSContracts3.UserManagement.RedirectUris.Create.route) }
            Self.record("WorkOSContracts3.UserManagement.RedirectUris.Get.route", expected: 2) { Benchmark.consume(WorkOSContracts3.UserManagement.RedirectUris.Get.route) }
            Self.record("WorkOSContracts3.UserManagement.RedirectUris.Update.route", expected: 2) { Benchmark.consume(WorkOSContracts3.UserManagement.RedirectUris.Update.route) }
            Self.record("WorkOSContracts3.UserManagement.RedirectUris.Delete.route", expected: 2) { Benchmark.consume(WorkOSContracts3.UserManagement.RedirectUris.Delete.route) }
            Self.record("WorkOSContracts3.UserManagement.Sessions.Logout.Get.route", expected: 2) { Benchmark.consume(WorkOSContracts3.UserManagement.Sessions.Logout.Get.route) }
            Self.record("WorkOSContracts3.UserManagement.Sessions.Revoke.Create.route", expected: 2) { Benchmark.consume(WorkOSContracts3.UserManagement.Sessions.Revoke.Create.route) }
            Self.record("WorkOSContracts3.UserManagement.Users.ExternalId.Get.route", expected: 2) { Benchmark.consume(WorkOSContracts3.UserManagement.Users.ExternalId.Get.route) }
            Self.record("WorkOSContracts3.UserManagement.Users.Identities.Get.route", expected: 2) { Benchmark.consume(WorkOSContracts3.UserManagement.Users.Identities.Get.route) }
            Self.record("WorkOSContracts3.UserManagement.Users.Identities.List.route", expected: 4) { Benchmark.consume(WorkOSContracts3.UserManagement.Users.Identities.List.route) }
            Self.record("WorkOSContracts3.UserManagement.Users.EmailChange.Confirm.Create.route", expected: 3) {
                Benchmark.consume(WorkOSContracts3.UserManagement.Users.EmailChange.Confirm.Create.route)
            }
            Self.record("WorkOSContracts3.UserManagement.Users.EmailChange.Send.Create.route", expected: 3) { Benchmark.consume(WorkOSContracts3.UserManagement.Users.EmailChange.Send.Create.route) }
            Self.record("WorkOSContracts3.UserManagement.Users.EmailVerification.Confirm.Create.route", expected: 4) {
                Benchmark.consume(WorkOSContracts3.UserManagement.Users.EmailVerification.Confirm.Create.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("WorkOSContracts3.UserManagement.Users.EmailVerification.Send.Create.route", expected: 4) {
                Benchmark.consume(WorkOSContracts3.UserManagement.Users.EmailVerification.Send.Create.route)
            }
            Self.record("WorkOSContracts3.UserManagement.Users.Sessions.List.route", expected: 4) { Benchmark.consume(WorkOSContracts3.UserManagement.Users.Sessions.List.route) }
            Self.record("WorkOSContracts3.UserManagement.Users.ApiKeys.List.route", expected: 4) { Benchmark.consume(WorkOSContracts3.UserManagement.Users.ApiKeys.List.route) }
            Self.record("WorkOSContracts3.UserManagement.Users.ApiKeys.Create.route", expected: 3) { Benchmark.consume(WorkOSContracts3.UserManagement.Users.ApiKeys.Create.route) }
            Self.record("WorkOSContracts3.UserManagement.Users.FeatureFlags.List.route", expected: 4) { Benchmark.consume(WorkOSContracts3.UserManagement.Users.FeatureFlags.List.route) }
            Self.record("WorkOSContracts3.UserManagement.Users.AuthorizedApplications.List.route", expected: 4) {
                Benchmark.consume(WorkOSContracts3.UserManagement.Users.AuthorizedApplications.List.route)
            }
            Self.record("WorkOSContracts3.UserManagement.Users.AuthorizedApplications.Delete.route", expected: 3) {
                Benchmark.consume(WorkOSContracts3.UserManagement.Users.AuthorizedApplications.Delete.route)
            }
            Self.record("WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Get.route", expected: 4) { Benchmark.consume(WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Get.route) }
            Self.record("WorkOSContracts3.UserManagement.Users.ConnectedAccounts.UpdateIdSlugQueryHeaders.route", expected: 3) {
                Benchmark.consume(WorkOSContracts3.UserManagement.Users.ConnectedAccounts.UpdateIdSlugQueryHeaders.route)
            }
            Self.record("WorkOSContracts3.UserManagement.Users.ConnectedAccounts.UpdateIdSlugQueryRequest.route", expected: 3) {
                Benchmark.consume(WorkOSContracts3.UserManagement.Users.ConnectedAccounts.UpdateIdSlugQueryRequest.route)
            }
            Self.record("WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Delete.route", expected: 3) {
                Benchmark.consume(WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Delete.route)
            }
            Self.record("WorkOSContracts3.UserManagement.Users.DataProviders.List.route", expected: 4) { Benchmark.consume(WorkOSContracts3.UserManagement.Users.DataProviders.List.route) }
            Self.record("WorkOSContracts3.UserManagement.Users.PendingAuths.Revoke.Create.route", expected: 3) {
                Benchmark.consume(WorkOSContracts3.UserManagement.Users.PendingAuths.Revoke.Create.route)
            }
            Self.record("WorkOSContracts3.UserManagement.Users.AuthFactors.List.route", expected: 4) { Benchmark.consume(WorkOSContracts3.UserManagement.Users.AuthFactors.List.route) }
            Self.record("WorkOSContracts3.UserManagement.Users.AuthFactors.Create.route", expected: 3) { Benchmark.consume(WorkOSContracts3.UserManagement.Users.AuthFactors.Create.route) }
            Self.record("WorkOSContracts3.UserManagement.Users.List.route", expected: 2) { Benchmark.consume(WorkOSContracts3.UserManagement.Users.List.route) }
            Self.record("WorkOSContracts3.UserManagement.Users.Create.route", expected: 2) { Benchmark.consume(WorkOSContracts3.UserManagement.Users.Create.route) }
            Self.record("WorkOSContracts3.UserManagement.Users.Get.route", expected: 2) { Benchmark.consume(WorkOSContracts3.UserManagement.Users.Get.route) }
            Self.record("WorkOSContracts3.UserManagement.Users.Update.route", expected: 2) { Benchmark.consume(WorkOSContracts3.UserManagement.Users.Update.route) }
            Self.record("WorkOSContracts3.UserManagement.Users.Delete.route", expected: 2) { Benchmark.consume(WorkOSContracts3.UserManagement.Users.Delete.route) }
            Self.record("WorkOSContracts3.UserManagement.WaitlistEntries.Delete.route", expected: 3) { Benchmark.consume(WorkOSContracts3.UserManagement.WaitlistEntries.Delete.route) }
            Self.record("WorkOSContracts3.UserManagement.WaitlistEntries.Approve.route", expected: 4) { Benchmark.consume(WorkOSContracts3.UserManagement.WaitlistEntries.Approve.route) }
            Self.record("WorkOSContracts3.UserManagement.WaitlistEntries.Deny.route", expected: 4) { Benchmark.consume(WorkOSContracts3.UserManagement.WaitlistEntries.Deny.route) }
            Self.record("WorkOSContracts3.UserManagement.Waitlists.Entries.List.route", expected: 3) { Benchmark.consume(WorkOSContracts3.UserManagement.Waitlists.Entries.List.route) }
            Self.record("WorkOSContracts3.UserManagement.Waitlists.Entries.Create.route", expected: 3) { Benchmark.consume(WorkOSContracts3.UserManagement.Waitlists.Entries.Create.route) }
            Self.record("WorkOSContracts3.UserManagement.Waitlists.List.route", expected: 2) { Benchmark.consume(WorkOSContracts3.UserManagement.Waitlists.List.route) }
            Self.record("WorkOSContracts3.UserManagement.Waitlists.Get.route", expected: 2) { Benchmark.consume(WorkOSContracts3.UserManagement.Waitlists.Get.route) }
            Self.record("WorkOSContracts3.Vault.V1.Keys.DataKey.Create.route", expected: 2) { Benchmark.consume(WorkOSContracts3.Vault.V1.Keys.DataKey.Create.route) }
            Self.record("WorkOSContracts3.Vault.V1.Keys.Decrypt.Create.route", expected: 2) { Benchmark.consume(WorkOSContracts3.Vault.V1.Keys.Decrypt.Create.route) }
            Self.record("WorkOSContracts3.Vault.V1.Keys.Metadata.Replace.route", expected: 2) { Benchmark.consume(WorkOSContracts3.Vault.V1.Keys.Metadata.Replace.route) }
            Self.record("WorkOSContracts3.Vault.V1.Keys.Rekey.Create.route", expected: 2) { Benchmark.consume(WorkOSContracts3.Vault.V1.Keys.Rekey.Create.route) }
            Self.record("WorkOSContracts3.Vault.V1.Keys.GetQuery.route", expected: 2) { Benchmark.consume(WorkOSContracts3.Vault.V1.Keys.GetQuery.route) }
            Self.record("WorkOSContracts3.Vault.V1.Keys.GetId.route", expected: 2) { Benchmark.consume(WorkOSContracts3.Vault.V1.Keys.GetId.route) }
            Self.record("WorkOSContracts3.Vault.V1.Keys.Update.route", expected: 3) { Benchmark.consume(WorkOSContracts3.Vault.V1.Keys.Update.route) }
            Self.record("WorkOSContracts3.Vault.V1.Keys.Delete.route", expected: 2) { Benchmark.consume(WorkOSContracts3.Vault.V1.Keys.Delete.route) }
            Self.record("WorkOSContracts3.Vault.V1.Kv.Name.Get.route", expected: 2) { Benchmark.consume(WorkOSContracts3.Vault.V1.Kv.Name.Get.route) }
            Self.record("WorkOSContracts3.Vault.V1.Kv.Metadata.Get.route", expected: 4) { Benchmark.consume(WorkOSContracts3.Vault.V1.Kv.Metadata.Get.route) }
            Self.record("WorkOSContracts3.Vault.V1.Kv.Versions.Get.route", expected: 4) { Benchmark.consume(WorkOSContracts3.Vault.V1.Kv.Versions.Get.route) }
            Self.record("WorkOSContracts3.Vault.V1.Kv.GetQuery.route", expected: 2) { Benchmark.consume(WorkOSContracts3.Vault.V1.Kv.GetQuery.route) }
            Self.record("WorkOSContracts3.Vault.V1.Kv.Create.route", expected: 2) { Benchmark.consume(WorkOSContracts3.Vault.V1.Kv.Create.route) }
            Self.record("WorkOSContracts3.Vault.V1.Kv.GetId.route", expected: 2) { Benchmark.consume(WorkOSContracts3.Vault.V1.Kv.GetId.route) }
            Self.record("WorkOSContracts3.Vault.V1.Kv.Update.route", expected: 2) { Benchmark.consume(WorkOSContracts3.Vault.V1.Kv.Update.route) }
            Self.record("WorkOSContracts3.Vault.V1.Kv.Delete.route", expected: 2) { Benchmark.consume(WorkOSContracts3.Vault.V1.Kv.Delete.route) }
            Self.record("WorkOSContracts3.WebhookEndpoints.List.route", expected: 2) { Benchmark.consume(WorkOSContracts3.WebhookEndpoints.List.route) }
            Self.record("WorkOSContracts3.WebhookEndpoints.Create.route", expected: 2) { Benchmark.consume(WorkOSContracts3.WebhookEndpoints.Create.route) }
            Self.record("WorkOSContracts3.WebhookEndpoints.Get.route", expected: 2) { Benchmark.consume(WorkOSContracts3.WebhookEndpoints.Get.route) }
            Self.record("WorkOSContracts3.WebhookEndpoints.Update.route", expected: 2) { Benchmark.consume(WorkOSContracts3.WebhookEndpoints.Update.route) }
            Self.record("WorkOSContracts3.WebhookEndpoints.Delete.route", expected: 2) { Benchmark.consume(WorkOSContracts3.WebhookEndpoints.Delete.route) }
        }
    }
#endif
