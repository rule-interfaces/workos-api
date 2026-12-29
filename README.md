# workos-api

An unofficial interface for the WorkOS API. Not affiliated with or endorsed by WorkOS.

The WorkOS API as Swift types and calls, generated from the vendor's OpenAPI description.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/workos-api", branch: "main")`
- `.product(name: "WorkOS", package: "workos-api")`
- `.product(name: "WorkOS HTTP Client", package: "workos-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "WorkOS Test Support", package: "workos-api")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `WorkOS` (library)
- `WorkOS HTTP Client` (library)
- `WorkOS Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### WorkOS

- `WorkOS.API` (typealias)
- `WorkOS.Environment` (enum)
- `WorkOS.Key` (struct)
- `WorkOS.Path` (struct)
- `WorkOS.Path.Agents` (struct)
- `WorkOS.Path.Agents.AgentBlueprint` (struct)
- `WorkOS.Path.Agents.AgentBlueprint.Tokens` (struct)
- `WorkOS.Path.Agents.AgentBlueprint.Tokens.Validate` (struct)
- `WorkOS.Path.Agents.AgentInstance` (struct)
- `WorkOS.Path.Agents.AgentInstanceSession` (struct)
- `WorkOS.Path.Agents.Blueprints` (struct)
- `WorkOS.Path.Agents.Claims` (struct)
- `WorkOS.Path.Agents.Claims.Attempts` (struct)
- `WorkOS.Path.Agents.Credentials` (struct)
- `WorkOS.Path.Agents.Credentials.Validate` (struct)
- `WorkOS.Path.Agents.Instances` (struct)
- `WorkOS.Path.Agents.Registration` (struct)
- `WorkOS.Path.Agents.Registrations` (struct)
- `WorkOS.Path.Agents.Sessions` (struct)
- `WorkOS.Path.ApiKey` (struct)
- `WorkOS.Path.ApiKeys` (struct)
- `WorkOS.Path.ApiKeys.Validations` (struct)
- `WorkOS.Path.AuditLogs` (struct)
- `WorkOS.Path.AuditLogs.Action` (struct)
- `WorkOS.Path.AuditLogs.Action.Schemas` (struct)
- `WorkOS.Path.AuditLogs.Actions` (struct)
- `WorkOS.Path.AuditLogs.Events` (struct)
- `WorkOS.Path.AuditLogs.Export` (struct)
- `WorkOS.Path.AuditLogs.Exports` (struct)
- `WorkOS.Path.Auth` (struct)
- `WorkOS.Path.Auth.Challenge` (struct)
- `WorkOS.Path.Auth.Challenges` (struct)
- `WorkOS.Path.Auth.Factor` (struct)
- `WorkOS.Path.Auth.Factors` (struct)
- `WorkOS.Path.Auth.Factors.Enroll` (struct)
- `WorkOS.Path.Authkit` (struct)
- `WorkOS.Path.Authkit.Oauth2` (struct)
- `WorkOS.Path.Authkit.Oauth2.Complete` (struct)
- `WorkOS.Path.Authorization` (struct)
- `WorkOS.Path.Authorization.Group` (struct)
- `WorkOS.Path.Authorization.Group.RoleAssignment` (struct)
- `WorkOS.Path.Authorization.Group.RoleAssignments` (struct)
- `WorkOS.Path.Authorization.Groups` (struct)
- `WorkOS.Path.Authorization.Organization` (struct)
- `WorkOS.Path.Authorization.Organization.DefaultRole` (struct)
- `WorkOS.Path.Authorization.Organization.ExternalResource` (struct)
- `WorkOS.Path.Authorization.Organization.ExternalResource.OrganizationMemberships` (struct)
- `WorkOS.Path.Authorization.Organization.ExternalResource.RoleAssignments` (struct)
- `WorkOS.Path.Authorization.Organization.Resources` (struct)
- `WorkOS.Path.Authorization.Organization.Role` (struct)
- `WorkOS.Path.Authorization.Organization.Role.Permission` (struct)
- `WorkOS.Path.Authorization.Organization.Role.Permissions` (struct)
- `WorkOS.Path.Authorization.Organization.Roles` (struct)
- `WorkOS.Path.Authorization.OrganizationMembership` (struct)
- `WorkOS.Path.Authorization.OrganizationMembership.ExternalResource` (struct)
- `WorkOS.Path.Authorization.OrganizationMembership.ExternalResource.Permissions` (struct)
- `WorkOS.Path.Authorization.OrganizationMembership.Resource` (struct)
- `WorkOS.Path.Authorization.OrganizationMembership.Resource.Permissions` (struct)
- `WorkOS.Path.Authorization.OrganizationMembership.Resources` (struct)
- `WorkOS.Path.Authorization.OrganizationMembership.RoleAssignment` (struct)
- `WorkOS.Path.Authorization.OrganizationMembership.RoleAssignments` (struct)
- `WorkOS.Path.Authorization.OrganizationMemberships` (struct)
- `WorkOS.Path.Authorization.Organizations` (struct)
- `WorkOS.Path.Authorization.Permission` (struct)
- `WorkOS.Path.Authorization.Permissions` (struct)
- `WorkOS.Path.Authorization.Resource` (struct)
- `WorkOS.Path.Authorization.Resource.OrganizationMemberships` (struct)
- `WorkOS.Path.Authorization.Resource.RoleAssignments` (struct)
- `WorkOS.Path.Authorization.Resources` (struct)
- `WorkOS.Path.Authorization.Role` (struct)
- `WorkOS.Path.Authorization.Role.Permissions` (struct)
- `WorkOS.Path.Authorization.Roles` (struct)
- `WorkOS.Path.Client` (struct)
- `WorkOS.Path.Client.Token` (struct)
- `WorkOS.Path.Connect` (struct)
- `WorkOS.Path.Connect.Application` (struct)
- `WorkOS.Path.Connect.Application.ClientSecrets` (struct)
- `WorkOS.Path.Connect.Applications` (struct)
- `WorkOS.Path.Connect.ClientSecret` (struct)
- `WorkOS.Path.Connect.ClientSecrets` (struct)
- `WorkOS.Path.Connection` (struct)
- `WorkOS.Path.Connection.SamlIdpSigningCert` (struct)
- `WorkOS.Path.Connection.SamlIdpSigningCerts` (struct)
- `WorkOS.Path.Connection.SamlSpEncryptionCert` (struct)
- `WorkOS.Path.Connection.SamlSpEncryptionCerts` (struct)
- `WorkOS.Path.Connection.SamlSpSigningCert` (struct)
- `WorkOS.Path.Connection.SamlSpSigningCertStep` (struct)
- `WorkOS.Path.Connections` (struct)
- `WorkOS.Path.DataIntegration` (struct)
- `WorkOS.Path.DataIntegration.ApiKey` (struct)
- `WorkOS.Path.DataIntegration.ClientCredentials` (struct)
- `WorkOS.Path.DataIntegration.Organization` (struct)
- `WorkOS.Path.DataIntegrations` (struct)
- `WorkOS.Path.DataIntegrations.Finish` (struct)
- `WorkOS.Path.Directories` (struct)
- `WorkOS.Path.Directory` (struct)
- `WorkOS.Path.Directory.Group` (struct)
- `WorkOS.Path.Directory.Groups` (struct)
- `WorkOS.Path.Directory.User` (struct)
- `WorkOS.Path.Directory.Users` (struct)
- `WorkOS.Path.DirectoryGroup` (struct)
- `WorkOS.Path.DirectoryGroups` (struct)
- `WorkOS.Path.DirectoryUser` (struct)
- `WorkOS.Path.DirectoryUsers` (struct)
- `WorkOS.Path.Events` (struct)
- `WorkOS.Path.FeatureFlag` (struct)
- `WorkOS.Path.FeatureFlag.Disable` (struct)
- `WorkOS.Path.FeatureFlag.Enable` (struct)
- `WorkOS.Path.FeatureFlag.Target` (struct)
- `WorkOS.Path.FeatureFlag.Targets` (struct)
- `WorkOS.Path.FeatureFlags` (struct)
- `WorkOS.Path.Organization` (struct)
- `WorkOS.Path.Organization.ApiKeys` (struct)
- `WorkOS.Path.Organization.AuditLogConfiguration` (struct)
- `WorkOS.Path.Organization.AuditLogsRetention` (struct)
- `WorkOS.Path.Organization.AuthorizedApplications` (struct)
- `WorkOS.Path.Organization.ConnectedAccount` (struct)
- `WorkOS.Path.Organization.ConnectedAccounts` (struct)
- `WorkOS.Path.Organization.Contact` (struct)
- `WorkOS.Path.Organization.DataIntegrationConfiguration` (struct)
- `WorkOS.Path.Organization.DataIntegrationConfigurations` (struct)
- `WorkOS.Path.Organization.DataProviders` (struct)
- `WorkOS.Path.Organization.FeatureFlags` (struct)
- `WorkOS.Path.Organization.Group` (struct)
- `WorkOS.Path.Organization.Group.OrganizationMembership` (struct)
- `WorkOS.Path.Organization.Group.OrganizationMemberships` (struct)
- `WorkOS.Path.Organization.Groups` (struct)
- `WorkOS.Path.Organization.IssuerTrust` (struct)
- `WorkOS.Path.Organization.IssuerTrusts` (struct)
- `WorkOS.Path.Organization.ItContacts` (struct)
- `WorkOS.Path.OrganizationDomain` (struct)
- `WorkOS.Path.OrganizationDomains` (struct)
- `WorkOS.Path.Organizations` (struct)
- `WorkOS.Path.Organizations.ExternalId` (struct)
- `WorkOS.Path.Organizations.ExternalIdStep` (struct)
- `WorkOS.Path.Platform` (struct)
- `WorkOS.Path.Platform.Team` (struct)
- `WorkOS.Path.Platform.Teams` (struct)
- `WorkOS.Path.Portal` (struct)
- `WorkOS.Path.Portal.GenerateLink` (struct)
- `WorkOS.Path.Portal.RevokeLink` (struct)
- `WorkOS.Path.ProtectedResource` (struct)
- `WorkOS.Path.ProtectedResource.AgentBlueprint` (struct)
- `WorkOS.Path.ProtectedResource.AgentBlueprints` (struct)
- `WorkOS.Path.ProtectedResource.Indicator` (struct)
- `WorkOS.Path.ProtectedResource.Indicators` (struct)
- `WorkOS.Path.ProtectedResource.Permission` (struct)
- `WorkOS.Path.ProtectedResource.Permissions` (struct)
- `WorkOS.Path.ProtectedResources` (struct)
- `WorkOS.Path.Radar` (struct)
- `WorkOS.Path.Radar.Attempt` (struct)
- `WorkOS.Path.Radar.Attempts` (struct)
- `WorkOS.Path.Radar.Detection` (struct)
- `WorkOS.Path.Radar.Detections` (struct)
- `WorkOS.Path.Radar.List` (struct)
- `WorkOS.Path.Radar.Lists` (struct)
- `WorkOS.Path.Sso` (struct)
- `WorkOS.Path.Sso.Authorize` (struct)
- `WorkOS.Path.Sso.Jwks` (struct)
- `WorkOS.Path.Sso.JwksStep` (struct)
- `WorkOS.Path.Sso.Logout` (struct)
- `WorkOS.Path.Sso.Logout.Authorize` (struct)
- `WorkOS.Path.Sso.Profile` (struct)
- `WorkOS.Path.Sso.Token` (struct)
- `WorkOS.Path.UserManagement` (struct)
- `WorkOS.Path.UserManagement.Authenticate` (struct)
- `WorkOS.Path.UserManagement.AuthkitOauthResource` (struct)
- `WorkOS.Path.UserManagement.AuthkitOauthResources` (struct)
- `WorkOS.Path.UserManagement.Authorize` (struct)
- `WorkOS.Path.UserManagement.Authorize.Device` (struct)
- `WorkOS.Path.UserManagement.CorsOrigin` (struct)
- `WorkOS.Path.UserManagement.CorsOrigins` (struct)
- `WorkOS.Path.UserManagement.EmailVerification` (struct)
- `WorkOS.Path.UserManagement.EmailVerificationStep` (struct)
- `WorkOS.Path.UserManagement.Invitation` (struct)
- `WorkOS.Path.UserManagement.Invitations` (struct)
- `WorkOS.Path.UserManagement.Invitations.ByToken` (struct)
- `WorkOS.Path.UserManagement.Invitations.Token` (struct)
- `WorkOS.Path.UserManagement.JwtTemplate` (struct)
- `WorkOS.Path.UserManagement.LogoutUri` (struct)
- `WorkOS.Path.UserManagement.LogoutUris` (struct)
- `WorkOS.Path.UserManagement.MagicAuth` (struct)
- `WorkOS.Path.UserManagement.MagicAuthStep` (struct)
- `WorkOS.Path.UserManagement.OrganizationMembership` (struct)
- `WorkOS.Path.UserManagement.OrganizationMembership.Deactivate` (struct)
- `WorkOS.Path.UserManagement.OrganizationMembership.Groups` (struct)
- `WorkOS.Path.UserManagement.OrganizationMembership.Reactivate` (struct)
- `WorkOS.Path.UserManagement.OrganizationMemberships` (struct)
- `WorkOS.Path.UserManagement.PasswordReset` (struct)
- `WorkOS.Path.UserManagement.PasswordReset.Confirm` (struct)
- `WorkOS.Path.UserManagement.PasswordResetStep` (struct)
- `WorkOS.Path.UserManagement.RadarChallenge` (struct)
- `WorkOS.Path.UserManagement.RadarChallenges` (struct)
- `WorkOS.Path.UserManagement.RedirectUri` (struct)
- `WorkOS.Path.UserManagement.RedirectUris` (struct)
- `WorkOS.Path.UserManagement.Sessions` (struct)
- `WorkOS.Path.UserManagement.Sessions.Logout` (struct)
- `WorkOS.Path.UserManagement.Sessions.Revoke` (struct)
- `WorkOS.Path.UserManagement.User` (struct)
- `WorkOS.Path.UserManagement.User.ApiKeys` (struct)
- `WorkOS.Path.UserManagement.User.Application` (struct)
- `WorkOS.Path.UserManagement.User.AuthFactors` (struct)
- `WorkOS.Path.UserManagement.User.AuthorizedApplications` (struct)
- `WorkOS.Path.UserManagement.User.ConnectedAccount` (struct)
- `WorkOS.Path.UserManagement.User.ConnectedAccounts` (struct)
- `WorkOS.Path.UserManagement.User.DataProviders` (struct)
- `WorkOS.Path.UserManagement.User.EmailChange` (struct)
- `WorkOS.Path.UserManagement.User.EmailChange.Confirm` (struct)
- `WorkOS.Path.UserManagement.User.EmailChange.Send` (struct)
- `WorkOS.Path.UserManagement.User.EmailVerification` (struct)
- `WorkOS.Path.UserManagement.User.EmailVerification.Confirm` (struct)
- `WorkOS.Path.UserManagement.User.EmailVerification.Send` (struct)
- `WorkOS.Path.UserManagement.User.FeatureFlags` (struct)
- `WorkOS.Path.UserManagement.User.Identities` (struct)
- `WorkOS.Path.UserManagement.User.PendingAuths` (struct)
- `WorkOS.Path.UserManagement.User.PendingAuths.Revoke` (struct)
- `WorkOS.Path.UserManagement.User.Sessions` (struct)
- `WorkOS.Path.UserManagement.Users` (struct)
- `WorkOS.Path.UserManagement.Users.ExternalId` (struct)
- `WorkOS.Path.UserManagement.Users.ExternalIdStep` (struct)
- `WorkOS.Path.UserManagement.Users.Identities` (struct)
- `WorkOS.Path.UserManagement.Users.Identity` (struct)
- `WorkOS.Path.UserManagement.Waitlist` (struct)
- `WorkOS.Path.UserManagement.Waitlist.Entries` (struct)
- `WorkOS.Path.UserManagement.WaitlistEntries` (struct)
- `WorkOS.Path.UserManagement.WaitlistEntry` (struct)
- `WorkOS.Path.UserManagement.Waitlists` (struct)
- `WorkOS.Path.Vault` (struct)
- `WorkOS.Path.Vault.V1` (struct)
- `WorkOS.Path.Vault.V1.Key` (struct)
- `WorkOS.Path.Vault.V1.Keys` (struct)
- `WorkOS.Path.Vault.V1.Keys.DataKey` (struct)
- `WorkOS.Path.Vault.V1.Keys.Decrypt` (struct)
- `WorkOS.Path.Vault.V1.Keys.Metadata` (struct)
- `WorkOS.Path.Vault.V1.Keys.Rekey` (struct)
- `WorkOS.Path.Vault.V1.Kv` (struct)
- `WorkOS.Path.Vault.V1.Kv.Name` (struct)
- `WorkOS.Path.Vault.V1.Kv.NameStep` (struct)
- `WorkOS.Path.Vault.V1.KvStep` (struct)
- `WorkOS.Path.Vault.V1.KvStep.Metadata` (struct)
- `WorkOS.Path.Vault.V1.KvStep.Versions` (struct)
- `WorkOS.Path.WebhookEndpoint` (struct)
- `WorkOS.Path.WebhookEndpoints` (struct)
- `WorkOS.Path.Widgets` (struct)
- `WorkOS.Path.Widgets.Token` (struct)
- `WorkOS.Token` (struct)
- `WorkOSContracts` (enum)
- `WorkOSContracts.API` (struct)
- `WorkOSContracts.API.Agents` (typealias)
- `WorkOSContracts.API.ApiKeys` (typealias)
- `WorkOSContracts.API.AuditLogs` (typealias)
- `WorkOSContracts.API.Auth` (typealias)
- `WorkOSContracts.API.Authkit` (typealias)
- `WorkOSContracts.API.Authorization` (typealias)
- `WorkOSContracts.API.Client` (typealias)
- `WorkOSContracts.API.Connect` (typealias)
- `WorkOSContracts.API.Connections` (typealias)
- `WorkOSContracts.API.DataIntegrations` (typealias)
- `WorkOSContracts.API.Directories` (typealias)
- `WorkOSContracts.API.DirectoryGroups` (typealias)
- `WorkOSContracts.API.DirectoryUsers` (typealias)
- `WorkOSContracts.API.Events` (typealias)
- `WorkOSContracts.API.FeatureFlags` (typealias)
- `WorkOSContracts.API.Interface` (protocol)
- `WorkOSContracts.API.OrganizationDomains` (typealias)
- `WorkOSContracts.API.Organizations` (typealias)
- `WorkOSContracts.API.Platform` (typealias)
- `WorkOSContracts.API.Portal` (typealias)
- `WorkOSContracts.API.ProtectedResources` (typealias)
- `WorkOSContracts.API.Radar` (typealias)
- `WorkOSContracts.API.Sso` (typealias)
- `WorkOSContracts.API.UserManagement` (typealias)
- `WorkOSContracts.API.Vault` (typealias)
- `WorkOSContracts.API.WebhookEndpoints` (typealias)
- `WorkOSContracts.API.Widgets` (typealias)

### WorkOS_Contracts_1

- `WorkOSContracts1` (enum)
- `WorkOSContracts1.Agents` (struct)
- `WorkOSContracts1.Agents.Blueprints` (struct)
- `WorkOSContracts1.Agents.Blueprints.Interface` (protocol)
- `WorkOSContracts1.Agents.Blueprints.Reply` (enum)
- `WorkOSContracts1.Agents.Blueprints.Reply.List` (struct)
- `WorkOSContracts1.Agents.Blueprints.Reply.List.ListMetadata` (struct)
- `WorkOSContracts1.Agents.Blueprints.Request` (enum)
- `WorkOSContracts1.Agents.Blueprints.Request.Create` (struct)
- `WorkOSContracts1.Agents.Blueprints.Request.Create.AllowedAuthMethods` (enum)
- `WorkOSContracts1.Agents.Blueprints.Request.Create.Connectors` (struct)
- `WorkOSContracts1.Agents.Blueprints.Request.Create.Connectors.ConnectionOwner` (enum)
- `WorkOSContracts1.Agents.Blueprints.Request.Create.InvocableAs` (struct)
- `WorkOSContracts1.Agents.Blueprints.Request.Create.InvocableAs.InstanceTypes` (enum)
- `WorkOSContracts1.Agents.Blueprints.Request.Create.InvocableBy` (struct)
- `WorkOSContracts1.Agents.Blueprints.Request.Create.Permissions` (enum)
- `WorkOSContracts1.Agents.Blueprints.Request.Create.Permissions.Object` (struct)
- `WorkOSContracts1.Agents.Blueprints.Request.Create.Permissions.Object.InstanceTypes` (enum)
- `WorkOSContracts1.Agents.Blueprints.Request.Create.PermissionsEnforcement` (enum)
- `WorkOSContracts1.Agents.Blueprints.Request.Create.SessionSettings` (struct)
- `WorkOSContracts1.Agents.Blueprints.Request.ListQuery` (struct)
- `WorkOSContracts1.Agents.Blueprints.Request.ListQuery.Order` (enum)
- `WorkOSContracts1.Agents.Blueprints.Request.Update` (struct)
- `WorkOSContracts1.Agents.Blueprints.Request.Update.AllowedAuthMethods` (enum)
- `WorkOSContracts1.Agents.Blueprints.Request.Update.Connectors` (struct)
- `WorkOSContracts1.Agents.Blueprints.Request.Update.Connectors.ConnectionOwner` (enum)
- `WorkOSContracts1.Agents.Blueprints.Request.Update.InvocableAs` (struct)
- `WorkOSContracts1.Agents.Blueprints.Request.Update.InvocableAs.InstanceTypes` (enum)
- `WorkOSContracts1.Agents.Blueprints.Request.Update.InvocableBy` (struct)
- `WorkOSContracts1.Agents.Blueprints.Request.Update.Permissions` (enum)
- `WorkOSContracts1.Agents.Blueprints.Request.Update.Permissions.Object` (struct)
- `WorkOSContracts1.Agents.Blueprints.Request.Update.Permissions.Object.InstanceTypes` (enum)
- `WorkOSContracts1.Agents.Blueprints.Request.Update.PermissionsEnforcement` (enum)
- `WorkOSContracts1.Agents.Blueprints.Request.Update.SessionSettings` (struct)
- `WorkOSContracts1.Agents.Blueprints.Tokens` (struct)
- `WorkOSContracts1.Agents.Blueprints.Tokens.Interface` (protocol)
- `WorkOSContracts1.Agents.Blueprints.Tokens.RequestValues` (enum)
- `WorkOSContracts1.Agents.Blueprints.Tokens.RequestValues.CallAsFunctionBody` (enum)
- `WorkOSContracts1.Agents.Blueprints.Tokens.RequestValues.CallAsFunctionBody.AgentDelegated` (struct)
- `WorkOSContracts1.Agents.Blueprints.Tokens.RequestValues.CallAsFunctionBody.AgentDelegated.TypeValue` (enum)
- `WorkOSContracts1.Agents.Blueprints.Tokens.RequestValues.CallAsFunctionBody.Autonomous` (struct)
- `WorkOSContracts1.Agents.Blueprints.Tokens.RequestValues.CallAsFunctionBody.Autonomous.TypeValue` (enum)
- `WorkOSContracts1.Agents.Blueprints.Tokens.RequestValues.CallAsFunctionBody.Refresh` (struct)
- `WorkOSContracts1.Agents.Blueprints.Tokens.RequestValues.CallAsFunctionBody.Refresh.TypeValue` (enum)
- `WorkOSContracts1.Agents.Blueprints.Tokens.RequestValues.CallAsFunctionBody.UserDelegated` (struct)
- `WorkOSContracts1.Agents.Blueprints.Tokens.RequestValues.CallAsFunctionBody.UserDelegated.TypeValue` (enum)
- `WorkOSContracts1.Agents.Blueprints.Tokens.Validate` (struct)
- `WorkOSContracts1.Agents.Blueprints.Tokens.Validate.Interface` (protocol)
- `WorkOSContracts1.Agents.Blueprints.Tokens.Validate.Request` (enum)
- `WorkOSContracts1.Agents.Blueprints.Tokens.Validate.Request.Create` (struct)
- `WorkOSContracts1.Agents.Claims` (struct)
- `WorkOSContracts1.Agents.Claims.Attempts` (struct)
- `WorkOSContracts1.Agents.Claims.Attempts.Interface` (protocol)
- `WorkOSContracts1.Agents.Claims.Attempts.Request` (enum)
- `WorkOSContracts1.Agents.Claims.Attempts.Request.Update` (struct)
- `WorkOSContracts1.Agents.Claims.Attempts.Request.Update.TypeValue` (enum)
- `WorkOSContracts1.Agents.Claims.Attempts.Request.Update.User` (struct)
- `WorkOSContracts1.Agents.Claims.Interface` (protocol)
- `WorkOSContracts1.Agents.Credentials` (struct)
- `WorkOSContracts1.Agents.Credentials.Interface` (protocol)
- `WorkOSContracts1.Agents.Credentials.Validate` (struct)
- `WorkOSContracts1.Agents.Credentials.Validate.Interface` (protocol)
- `WorkOSContracts1.Agents.Credentials.Validate.Request` (enum)
- `WorkOSContracts1.Agents.Credentials.Validate.Request.CreateBody` (enum)
- `WorkOSContracts1.Agents.Credentials.Validate.Request.CreateBody.AccessToken` (struct)
- `WorkOSContracts1.Agents.Credentials.Validate.Request.CreateBody.AccessToken.TypeValue` (enum)
- `WorkOSContracts1.Agents.Credentials.Validate.Request.CreateBody.ApiKey` (struct)
- `WorkOSContracts1.Agents.Credentials.Validate.Request.CreateBody.ApiKey.TypeValue` (enum)
- `WorkOSContracts1.Agents.Instances` (struct)
- `WorkOSContracts1.Agents.Instances.Interface` (protocol)
- `WorkOSContracts1.Agents.Instances.Reply` (enum)
- `WorkOSContracts1.Agents.Instances.Reply.List` (struct)
- `WorkOSContracts1.Agents.Instances.Reply.List.ListMetadata` (struct)
- `WorkOSContracts1.Agents.Instances.Request` (enum)
- `WorkOSContracts1.Agents.Instances.Request.ListQuery` (struct)
- `WorkOSContracts1.Agents.Instances.Request.ListQuery.Order` (enum)
- `WorkOSContracts1.Agents.Interface` (protocol)
- `WorkOSContracts1.Agents.Registrations` (struct)
- `WorkOSContracts1.Agents.Registrations.Interface` (protocol)
- `WorkOSContracts1.Agents.Registrations.Reply` (enum)
- `WorkOSContracts1.Agents.Registrations.Reply.List` (struct)
- `WorkOSContracts1.Agents.Registrations.Reply.List.ListMetadata` (struct)
- `WorkOSContracts1.Agents.Registrations.Request` (enum)
- `WorkOSContracts1.Agents.Registrations.Request.ListQuery` (struct)
- `WorkOSContracts1.Agents.Registrations.Request.ListQuery.Order` (enum)
- `WorkOSContracts1.Agents.Sessions` (struct)
- `WorkOSContracts1.Agents.Sessions.Interface` (protocol)
- `WorkOSContracts1.Agents.Sessions.Reply` (enum)
- `WorkOSContracts1.Agents.Sessions.Reply.List` (struct)
- `WorkOSContracts1.Agents.Sessions.Reply.List.ListMetadata` (struct)
- `WorkOSContracts1.Agents.Sessions.Request` (enum)
- `WorkOSContracts1.Agents.Sessions.Request.ListQuery` (struct)
- `WorkOSContracts1.Agents.Sessions.Request.ListQuery.Order` (enum)
- `WorkOSContracts1.ApiKeys` (struct)
- `WorkOSContracts1.ApiKeys.Interface` (protocol)
- `WorkOSContracts1.ApiKeys.Request` (enum)
- `WorkOSContracts1.ApiKeys.Request.Expire` (struct)
- `WorkOSContracts1.ApiKeys.Validations` (struct)
- `WorkOSContracts1.ApiKeys.Validations.Interface` (protocol)
- `WorkOSContracts1.ApiKeys.Validations.Request` (enum)
- `WorkOSContracts1.ApiKeys.Validations.Request.Create` (struct)
- `WorkOSContracts1.AuditLogs` (struct)
- `WorkOSContracts1.AuditLogs.Actions` (struct)
- `WorkOSContracts1.AuditLogs.Actions.Interface` (protocol)
- `WorkOSContracts1.AuditLogs.Actions.Reply` (enum)
- `WorkOSContracts1.AuditLogs.Actions.Reply.List` (struct)
- `WorkOSContracts1.AuditLogs.Actions.Reply.List.ListMetadata` (struct)
- `WorkOSContracts1.AuditLogs.Actions.Request` (enum)
- `WorkOSContracts1.AuditLogs.Actions.Request.ListQuery` (struct)
- `WorkOSContracts1.AuditLogs.Actions.Request.ListQuery.Order` (enum)
- `WorkOSContracts1.AuditLogs.Actions.Schemas` (struct)
- `WorkOSContracts1.AuditLogs.Actions.Schemas.Interface` (protocol)
- `WorkOSContracts1.AuditLogs.Actions.Schemas.Reply` (enum)
- `WorkOSContracts1.AuditLogs.Actions.Schemas.Reply.List` (struct)
- `WorkOSContracts1.AuditLogs.Actions.Schemas.Reply.List.ListMetadata` (struct)
- `WorkOSContracts1.AuditLogs.Actions.Schemas.Request` (enum)
- `WorkOSContracts1.AuditLogs.Actions.Schemas.Request.Create` (struct)
- `WorkOSContracts1.AuditLogs.Actions.Schemas.Request.ListQuery` (struct)
- `WorkOSContracts1.AuditLogs.Actions.Schemas.Request.ListQuery.Order` (enum)
- `WorkOSContracts1.AuditLogs.Events` (struct)
- `WorkOSContracts1.AuditLogs.Events.Interface` (protocol)
- `WorkOSContracts1.AuditLogs.Events.Request` (enum)
- `WorkOSContracts1.AuditLogs.Events.Request.Create` (struct)
- `WorkOSContracts1.AuditLogs.Events.Request.CreateHeaders` (struct)
- `WorkOSContracts1.AuditLogs.Events.Request.CreateHeaders.Values` (struct)
- `WorkOSContracts1.AuditLogs.Exports` (struct)
- `WorkOSContracts1.AuditLogs.Exports.Interface` (protocol)
- `WorkOSContracts1.AuditLogs.Exports.Request` (enum)
- `WorkOSContracts1.AuditLogs.Exports.Request.Create` (struct)
- `WorkOSContracts1.AuditLogs.Interface` (protocol)
- `WorkOSContracts1.Auth` (struct)
- `WorkOSContracts1.Auth.Challenges` (struct)
- `WorkOSContracts1.Auth.Challenges.Interface` (protocol)
- `WorkOSContracts1.Auth.Challenges.Request` (enum)
- `WorkOSContracts1.Auth.Challenges.Request.Verify` (struct)
- `WorkOSContracts1.Auth.Factors` (struct)
- `WorkOSContracts1.Auth.Factors.Enroll` (struct)
- `WorkOSContracts1.Auth.Factors.Enroll.Interface` (protocol)
- `WorkOSContracts1.Auth.Factors.Enroll.Request` (enum)
- `WorkOSContracts1.Auth.Factors.Enroll.Request.Create` (struct)
- `WorkOSContracts1.Auth.Factors.Enroll.Request.Create.TypeValue` (enum)
- `WorkOSContracts1.Auth.Factors.Interface` (protocol)
- `WorkOSContracts1.Auth.Factors.Request` (enum)
- `WorkOSContracts1.Auth.Factors.Request.Challenge` (struct)
- `WorkOSContracts1.Auth.Interface` (protocol)
- `WorkOSContracts1.Authkit` (struct)
- `WorkOSContracts1.Authkit.Interface` (protocol)
- `WorkOSContracts1.Authkit.Oauth2` (struct)
- `WorkOSContracts1.Authkit.Oauth2.Complete` (struct)
- `WorkOSContracts1.Authkit.Oauth2.Complete.Interface` (protocol)
- `WorkOSContracts1.Authkit.Oauth2.Complete.Request` (enum)
- `WorkOSContracts1.Authkit.Oauth2.Complete.Request.Create` (struct)
- `WorkOSContracts1.Authkit.Oauth2.Interface` (protocol)
- `WorkOSContracts1.Authorization` (struct)
- `WorkOSContracts1.Authorization.Groups` (struct)
- `WorkOSContracts1.Authorization.Groups.Interface` (protocol)
- `WorkOSContracts1.Authorization.Groups.RoleAssignments` (struct)
- `WorkOSContracts1.Authorization.Groups.RoleAssignments.Interface` (protocol)
- `WorkOSContracts1.Authorization.Groups.RoleAssignments.Request` (enum)
- `WorkOSContracts1.Authorization.Groups.RoleAssignments.Request.Create` (struct)
- `WorkOSContracts1.Authorization.Groups.RoleAssignments.Request.DeleteGroupIdRequest` (struct)
- `WorkOSContracts1.Authorization.Groups.RoleAssignments.Request.ListQuery` (struct)
- `WorkOSContracts1.Authorization.Groups.RoleAssignments.Request.ListQuery.Order` (enum)
- `WorkOSContracts1.Authorization.Groups.RoleAssignments.Request.Replace` (struct)
- `WorkOSContracts1.Authorization.Groups.RoleAssignments.Request.Update` (struct)
- `WorkOSContracts1.Authorization.Interface` (protocol)
- `WorkOSContracts1.Authorization.OrganizationMemberships` (struct)
- `WorkOSContracts1.Authorization.OrganizationMemberships.Interface` (protocol)
- `WorkOSContracts1.Authorization.OrganizationMemberships.Request` (enum)
- `WorkOSContracts1.Authorization.OrganizationMemberships.Request.Check` (struct)
- `WorkOSContracts1.Authorization.OrganizationMemberships.Resources` (struct)
- `WorkOSContracts1.Authorization.OrganizationMemberships.Resources.Interface` (protocol)
- `WorkOSContracts1.Authorization.OrganizationMemberships.Resources.Permissions` (struct)
- `WorkOSContracts1.Authorization.OrganizationMemberships.Resources.Permissions.Interface` (protocol)
- `WorkOSContracts1.Authorization.OrganizationMemberships.Resources.Permissions.Request` (enum)
- `WorkOSContracts1.Authorization.OrganizationMemberships.Resources.Permissions.Request.ListOrganizationMembershipIdResourceIdQuery` (struct)
- `WorkOSContracts1.Authorization.OrganizationMemberships.Resources.Permissions.Request.ListOrganizationMembershipIdResourceIdQuery.Order` (enum)
- `WorkOSContracts1.Authorization.OrganizationMemberships.Resources.Permissions.Request.ListOrganizationMembershipIdResourceTypeSlugQuery` (struct)
- `WorkOSContracts1.Authorization.OrganizationMemberships.Resources.Permissions.Request.ListOrganizationMembershipIdResourceTypeSlugQuery.Order` (enum)
- `WorkOSContracts1.Authorization.OrganizationMemberships.Resources.Request` (enum)
- `WorkOSContracts1.Authorization.OrganizationMemberships.Resources.Request.ListQuery` (struct)
- `WorkOSContracts1.Authorization.OrganizationMemberships.Resources.Request.ListQuery.Order` (enum)
- `WorkOSContracts1.Authorization.OrganizationMemberships.RoleAssignments` (struct)
- `WorkOSContracts1.Authorization.OrganizationMemberships.RoleAssignments.Interface` (protocol)
- `WorkOSContracts1.Authorization.OrganizationMemberships.RoleAssignments.Request` (enum)
- `WorkOSContracts1.Authorization.OrganizationMemberships.RoleAssignments.Request.Create` (struct)
- `WorkOSContracts1.Authorization.OrganizationMemberships.RoleAssignments.Request.DeleteOrganizationMembershipIdRequest` (struct)
- `WorkOSContracts1.Authorization.OrganizationMemberships.RoleAssignments.Request.ListQuery` (struct)
- `WorkOSContracts1.Authorization.OrganizationMemberships.RoleAssignments.Request.ListQuery.Order` (enum)
- `WorkOSContracts1.Authorization.OrganizationMemberships.RoleAssignments.Request.Update` (struct)
- `WorkOSContracts1.Authorization.Organizations` (struct)
- `WorkOSContracts1.Authorization.Organizations.DefaultRole` (struct)
- `WorkOSContracts1.Authorization.Organizations.DefaultRole.Interface` (protocol)
- `WorkOSContracts1.Authorization.Organizations.DefaultRole.Request` (enum)
- `WorkOSContracts1.Authorization.Organizations.DefaultRole.Request.Replace` (struct)
- `WorkOSContracts1.Authorization.Organizations.Interface` (protocol)
- `WorkOSContracts1.Authorization.Organizations.Resources` (struct)
- `WorkOSContracts1.Authorization.Organizations.Resources.Interface` (protocol)
- `WorkOSContracts1.Authorization.Organizations.Resources.OrganizationMemberships` (struct)
- `WorkOSContracts1.Authorization.Organizations.Resources.OrganizationMemberships.Interface` (protocol)
- `WorkOSContracts1.Authorization.Organizations.Resources.OrganizationMemberships.Request` (enum)
- `WorkOSContracts1.Authorization.Organizations.Resources.OrganizationMemberships.Request.ListQuery` (struct)
- `WorkOSContracts1.Authorization.Organizations.Resources.OrganizationMemberships.Request.ListQuery.Assignment` (enum)
- `WorkOSContracts1.Authorization.Organizations.Resources.OrganizationMemberships.Request.ListQuery.Order` (enum)
- `WorkOSContracts1.Authorization.Organizations.Resources.Reply` (enum)
- `WorkOSContracts1.Authorization.Organizations.Resources.Reply.Update` (struct)
- `WorkOSContracts1.Authorization.Organizations.Resources.Reply.Update.Object` (enum)
- `WorkOSContracts1.Authorization.Organizations.Resources.Request` (enum)
- `WorkOSContracts1.Authorization.Organizations.Resources.Request.DeleteQuery` (struct)
- `WorkOSContracts1.Authorization.Organizations.Resources.Request.Update` (struct)
- `WorkOSContracts1.Authorization.Organizations.Resources.RoleAssignments` (struct)
- `WorkOSContracts1.Authorization.Organizations.Resources.RoleAssignments.Interface` (protocol)
- `WorkOSContracts1.Authorization.Organizations.Resources.RoleAssignments.Request` (enum)
- `WorkOSContracts1.Authorization.Organizations.Resources.RoleAssignments.Request.ListQuery` (struct)
- `WorkOSContracts1.Authorization.Organizations.Resources.RoleAssignments.Request.ListQuery.Order` (enum)
- `WorkOSContracts1.Authorization.Organizations.Roles` (struct)
- `WorkOSContracts1.Authorization.Organizations.Roles.Interface` (protocol)
- `WorkOSContracts1.Authorization.Organizations.Roles.Permissions` (struct)
- `WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Interface` (protocol)
- `WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Reply` (enum)
- `WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Reply.Create` (struct)
- `WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Reply.Create.Object` (enum)
- `WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Reply.Create.TypeValue` (enum)
- `WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Reply.Replace` (struct)
- `WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Reply.Replace.Object` (enum)
- `WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Reply.Replace.TypeValue` (enum)
- `WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Request` (enum)
- `WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Request.Create` (struct)
- `WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Request.Replace` (struct)
- `WorkOSContracts1.Authorization.Organizations.Roles.Reply` (enum)
- `WorkOSContracts1.Authorization.Organizations.Roles.Reply.Create` (struct)
- `WorkOSContracts1.Authorization.Organizations.Roles.Reply.Create.Object` (enum)
- `WorkOSContracts1.Authorization.Organizations.Roles.Reply.Create.TypeValue` (enum)
- `WorkOSContracts1.Authorization.Organizations.Roles.Reply.Get` (struct)
- `WorkOSContracts1.Authorization.Organizations.Roles.Reply.Get.Object` (enum)
- `WorkOSContracts1.Authorization.Organizations.Roles.Reply.Get.TypeValue` (enum)
- `WorkOSContracts1.Authorization.Organizations.Roles.Reply.Update` (struct)
- `WorkOSContracts1.Authorization.Organizations.Roles.Reply.Update.Object` (enum)
- `WorkOSContracts1.Authorization.Organizations.Roles.Reply.Update.TypeValue` (enum)
- `WorkOSContracts1.Authorization.Organizations.Roles.Request` (enum)
- `WorkOSContracts1.Authorization.Organizations.Roles.Request.Create` (struct)
- `WorkOSContracts1.Authorization.Organizations.Roles.Request.Update` (struct)
- `WorkOSContracts1.Authorization.Permissions` (struct)
- `WorkOSContracts1.Authorization.Permissions.Interface` (protocol)
- `WorkOSContracts1.Authorization.Permissions.Reply` (enum)
- `WorkOSContracts1.Authorization.Permissions.Reply.Create` (struct)
- `WorkOSContracts1.Authorization.Permissions.Reply.Create.Object` (enum)
- `WorkOSContracts1.Authorization.Permissions.Request` (enum)
- `WorkOSContracts1.Authorization.Permissions.Request.Create` (struct)
- `WorkOSContracts1.Authorization.Permissions.Request.ListQuery` (struct)
- `WorkOSContracts1.Authorization.Permissions.Request.ListQuery.Order` (enum)
- `WorkOSContracts1.Authorization.Permissions.Request.Update` (struct)
- `WorkOSContracts1.Authorization.Resources` (struct)
- `WorkOSContracts1.Authorization.Resources.Interface` (protocol)
- `WorkOSContracts1.Authorization.Resources.OrganizationMemberships` (struct)
- `WorkOSContracts1.Authorization.Resources.OrganizationMemberships.Interface` (protocol)
- `WorkOSContracts1.Authorization.Resources.OrganizationMemberships.Request` (enum)
- `WorkOSContracts1.Authorization.Resources.OrganizationMemberships.Request.ListQuery` (struct)
- `WorkOSContracts1.Authorization.Resources.OrganizationMemberships.Request.ListQuery.Assignment` (enum)
- `WorkOSContracts1.Authorization.Resources.OrganizationMemberships.Request.ListQuery.Order` (enum)
- `WorkOSContracts1.Authorization.Resources.Reply` (enum)
- `WorkOSContracts1.Authorization.Resources.Reply.Create` (struct)
- `WorkOSContracts1.Authorization.Resources.Reply.Create.Object` (enum)
- `WorkOSContracts1.Authorization.Resources.Reply.Update` (struct)
- `WorkOSContracts1.Authorization.Resources.Reply.Update.Object` (enum)
- `WorkOSContracts1.Authorization.Resources.Request` (enum)
- `WorkOSContracts1.Authorization.Resources.Request.Create` (struct)
- `WorkOSContracts1.Authorization.Resources.Request.DeleteQuery` (struct)
- `WorkOSContracts1.Authorization.Resources.Request.ListQuery` (struct)
- `WorkOSContracts1.Authorization.Resources.Request.ListQuery.Order` (enum)
- `WorkOSContracts1.Authorization.Resources.Request.Update` (struct)
- `WorkOSContracts1.Authorization.Resources.RoleAssignments` (struct)
- `WorkOSContracts1.Authorization.Resources.RoleAssignments.Interface` (protocol)
- `WorkOSContracts1.Authorization.Resources.RoleAssignments.Request` (enum)
- `WorkOSContracts1.Authorization.Resources.RoleAssignments.Request.ListQuery` (struct)
- `WorkOSContracts1.Authorization.Resources.RoleAssignments.Request.ListQuery.Order` (enum)
- `WorkOSContracts1.Authorization.Roles` (struct)
- `WorkOSContracts1.Authorization.Roles.Interface` (protocol)
- `WorkOSContracts1.Authorization.Roles.Permissions` (struct)
- `WorkOSContracts1.Authorization.Roles.Permissions.Interface` (protocol)
- `WorkOSContracts1.Authorization.Roles.Permissions.Reply` (enum)
- `WorkOSContracts1.Authorization.Roles.Permissions.Reply.Create` (struct)
- `WorkOSContracts1.Authorization.Roles.Permissions.Reply.Create.Object` (enum)
- `WorkOSContracts1.Authorization.Roles.Permissions.Reply.Create.TypeValue` (enum)
- `WorkOSContracts1.Authorization.Roles.Permissions.Reply.Replace` (struct)
- `WorkOSContracts1.Authorization.Roles.Permissions.Reply.Replace.Object` (enum)
- `WorkOSContracts1.Authorization.Roles.Permissions.Reply.Replace.TypeValue` (enum)
- `WorkOSContracts1.Authorization.Roles.Permissions.Request` (enum)
- `WorkOSContracts1.Authorization.Roles.Permissions.Request.Create` (struct)
- `WorkOSContracts1.Authorization.Roles.Permissions.Request.Replace` (struct)
- `WorkOSContracts1.Authorization.Roles.Reply` (enum)
- `WorkOSContracts1.Authorization.Roles.Reply.Create` (struct)
- `WorkOSContracts1.Authorization.Roles.Reply.Create.Object` (enum)
- `WorkOSContracts1.Authorization.Roles.Reply.Create.TypeValue` (enum)
- `WorkOSContracts1.Authorization.Roles.Reply.Update` (struct)
- `WorkOSContracts1.Authorization.Roles.Reply.Update.Object` (enum)
- `WorkOSContracts1.Authorization.Roles.Reply.Update.TypeValue` (enum)
- `WorkOSContracts1.Authorization.Roles.Request` (enum)
- `WorkOSContracts1.Authorization.Roles.Request.Create` (struct)
- `WorkOSContracts1.Authorization.Roles.Request.Update` (struct)
- `WorkOSContracts1.Client` (struct)
- `WorkOSContracts1.Client.Interface` (protocol)
- `WorkOSContracts1.Client.Token` (struct)
- `WorkOSContracts1.Client.Token.Interface` (protocol)
- `WorkOSContracts1.Client.Token.Request` (enum)
- `WorkOSContracts1.Client.Token.Request.Create` (struct)
- `WorkOSContracts1.Connect` (struct)
- `WorkOSContracts1.Connect.Applications` (struct)
- `WorkOSContracts1.Connect.Applications.ClientSecrets` (struct)
- `WorkOSContracts1.Connect.Applications.ClientSecrets.Interface` (protocol)
- `WorkOSContracts1.Connect.Applications.ClientSecrets.Reply` (enum)
- `WorkOSContracts1.Connect.Applications.ClientSecrets.Reply.List` (struct)
- `WorkOSContracts1.Connect.Applications.ClientSecrets.Reply.List.Object` (enum)
- `WorkOSContracts1.Connect.Applications.Interface` (protocol)
- `WorkOSContracts1.Connect.Applications.Request` (enum)
- `WorkOSContracts1.Connect.Applications.Request.CreateBody` (enum)
- `WorkOSContracts1.Connect.Applications.Request.ListQuery` (struct)
- `WorkOSContracts1.Connect.Applications.Request.ListQuery.Order` (enum)
- `WorkOSContracts1.Connect.Applications.Request.ListQuery.RegistrationTypes` (enum)
- `WorkOSContracts1.Connect.Applications.Request.Update` (struct)
- `WorkOSContracts1.Connect.ClientSecrets` (struct)
- `WorkOSContracts1.Connect.ClientSecrets.Interface` (protocol)
- `WorkOSContracts1.Connect.Interface` (protocol)
- `WorkOSContracts1.Connections` (struct)
- `WorkOSContracts1.Connections.Interface` (protocol)
- `WorkOSContracts1.Connections.Request` (enum)
- `WorkOSContracts1.Connections.Request.Create` (struct)
- `WorkOSContracts1.Connections.Request.ListQuery` (struct)
- `WorkOSContracts1.Connections.Request.ListQuery.ConnectionType` (enum)
- `WorkOSContracts1.Connections.Request.ListQuery.Order` (enum)
- `WorkOSContracts1.Connections.Request.ListQuery.State` (enum)
- `WorkOSContracts1.Connections.Request.Update` (struct)
- `WorkOSContracts1.Connections.SamlIdpSigningCerts` (struct)
- `WorkOSContracts1.Connections.SamlIdpSigningCerts.Interface` (protocol)
- `WorkOSContracts1.Connections.SamlIdpSigningCerts.Request` (enum)
- `WorkOSContracts1.Connections.SamlIdpSigningCerts.Request.Create` (struct)
- `WorkOSContracts1.Connections.SamlSpEncryptionCerts` (struct)
- `WorkOSContracts1.Connections.SamlSpEncryptionCerts.Interface` (protocol)
- `WorkOSContracts1.Connections.SamlSpSigningCert` (struct)
- `WorkOSContracts1.Connections.SamlSpSigningCert.Interface` (protocol)

### WorkOS_Contracts_2

- `WorkOSContracts2` (enum)
- `WorkOSContracts2.DataIntegrations` (struct)
- `WorkOSContracts2.DataIntegrations.ApiKey` (struct)
- `WorkOSContracts2.DataIntegrations.ApiKey.Interface` (protocol)
- `WorkOSContracts2.DataIntegrations.ApiKey.Request` (enum)
- `WorkOSContracts2.DataIntegrations.ApiKey.Request.Create` (struct)
- `WorkOSContracts2.DataIntegrations.ApiKey.Request.Create.ConnectionIntent` (enum)
- `WorkOSContracts2.DataIntegrations.ApiKey.Request.Create.ConnectionOwner` (enum)
- `WorkOSContracts2.DataIntegrations.ApiKey.Request.CreateHeaders` (struct)
- `WorkOSContracts2.DataIntegrations.ApiKey.Request.CreateHeaders.Values` (struct)
- `WorkOSContracts2.DataIntegrations.ApiKey.Request.Replace` (struct)
- `WorkOSContracts2.DataIntegrations.ApiKey.Request.Replace.ConnectionOwner` (enum)
- `WorkOSContracts2.DataIntegrations.ClientCredentials` (struct)
- `WorkOSContracts2.DataIntegrations.ClientCredentials.Interface` (protocol)
- `WorkOSContracts2.DataIntegrations.ClientCredentials.Request` (enum)
- `WorkOSContracts2.DataIntegrations.ClientCredentials.Request.Create` (struct)
- `WorkOSContracts2.DataIntegrations.ClientCredentials.Request.Create.ConnectionIntent` (enum)
- `WorkOSContracts2.DataIntegrations.ClientCredentials.Request.Create.ConnectionOwner` (enum)
- `WorkOSContracts2.DataIntegrations.ClientCredentials.Request.CreateHeaders` (struct)
- `WorkOSContracts2.DataIntegrations.ClientCredentials.Request.CreateHeaders.Values` (struct)
- `WorkOSContracts2.DataIntegrations.ClientCredentials.Request.Replace` (struct)
- `WorkOSContracts2.DataIntegrations.ClientCredentials.Request.Replace.ConnectionOwner` (enum)
- `WorkOSContracts2.DataIntegrations.Finish` (struct)
- `WorkOSContracts2.DataIntegrations.Finish.Interface` (protocol)
- `WorkOSContracts2.DataIntegrations.Finish.Request` (enum)
- `WorkOSContracts2.DataIntegrations.Finish.Request.Create` (struct)
- `WorkOSContracts2.DataIntegrations.Interface` (protocol)
- `WorkOSContracts2.DataIntegrations.Organization` (struct)
- `WorkOSContracts2.DataIntegrations.Organization.Interface` (protocol)
- `WorkOSContracts2.DataIntegrations.Organization.Request` (enum)
- `WorkOSContracts2.DataIntegrations.Organization.Request.DeleteQuery` (struct)
- `WorkOSContracts2.DataIntegrations.Organization.Request.GetQuery` (struct)
- `WorkOSContracts2.DataIntegrations.Organization.Request.Update` (struct)
- `WorkOSContracts2.DataIntegrations.Organization.Request.UpdateQuery` (struct)
- `WorkOSContracts2.DataIntegrations.Request` (enum)
- `WorkOSContracts2.DataIntegrations.Request.Authorize` (struct)
- `WorkOSContracts2.DataIntegrations.Request.Authorize.ConnectionIntent` (enum)
- `WorkOSContracts2.DataIntegrations.Request.Authorize.ConnectionOwner` (enum)
- `WorkOSContracts2.DataIntegrations.Request.Create` (struct)
- `WorkOSContracts2.DataIntegrations.Request.Create.AuthMethods` (enum)
- `WorkOSContracts2.DataIntegrations.Request.Create.Ownership` (enum)
- `WorkOSContracts2.DataIntegrations.Request.Credentials` (struct)
- `WorkOSContracts2.DataIntegrations.Request.Credentials.ConnectionOwner` (enum)
- `WorkOSContracts2.DataIntegrations.Request.DeleteQuery` (struct)
- `WorkOSContracts2.DataIntegrations.Request.GetQuery` (struct)
- `WorkOSContracts2.DataIntegrations.Request.ListQuery` (struct)
- `WorkOSContracts2.DataIntegrations.Request.ListQuery.Order` (enum)
- `WorkOSContracts2.DataIntegrations.Request.ListQuery.Ownership` (enum)
- `WorkOSContracts2.DataIntegrations.Request.Token` (struct)
- `WorkOSContracts2.DataIntegrations.Request.Token.ConnectionOwner` (enum)
- `WorkOSContracts2.DataIntegrations.Request.Update` (struct)
- `WorkOSContracts2.DataIntegrations.Request.UpdateQuery` (struct)
- `WorkOSContracts2.Directories` (struct)
- `WorkOSContracts2.Directories.Groups` (struct)
- `WorkOSContracts2.Directories.Groups.Interface` (protocol)
- `WorkOSContracts2.Directories.Groups.Reply` (enum)
- `WorkOSContracts2.Directories.Groups.Reply.List` (struct)
- `WorkOSContracts2.Directories.Groups.Reply.List.ListMetadata` (struct)
- `WorkOSContracts2.Directories.Groups.Request` (enum)
- `WorkOSContracts2.Directories.Groups.Request.ListQuery` (struct)
- `WorkOSContracts2.Directories.Groups.Request.ListQuery.Order` (enum)
- `WorkOSContracts2.Directories.Interface` (protocol)
- `WorkOSContracts2.Directories.Reply` (enum)
- `WorkOSContracts2.Directories.Reply.DeleteReply` (enum)
- `WorkOSContracts2.Directories.Request` (enum)
- `WorkOSContracts2.Directories.Request.ListQuery` (struct)
- `WorkOSContracts2.Directories.Request.ListQuery.Order` (enum)
- `WorkOSContracts2.Directories.Users` (struct)
- `WorkOSContracts2.Directories.Users.Interface` (protocol)
- `WorkOSContracts2.Directories.Users.Reply` (enum)
- `WorkOSContracts2.Directories.Users.Reply.List` (struct)
- `WorkOSContracts2.Directories.Users.Reply.List.ListMetadata` (struct)
- `WorkOSContracts2.Directories.Users.Request` (enum)
- `WorkOSContracts2.Directories.Users.Request.ListQuery` (struct)
- `WorkOSContracts2.Directories.Users.Request.ListQuery.Order` (enum)
- `WorkOSContracts2.DirectoryGroups` (struct)
- `WorkOSContracts2.DirectoryGroups.Interface` (protocol)
- `WorkOSContracts2.DirectoryGroups.Request` (enum)
- `WorkOSContracts2.DirectoryGroups.Request.ListQuery` (struct)
- `WorkOSContracts2.DirectoryGroups.Request.ListQuery.Order` (enum)
- `WorkOSContracts2.DirectoryUsers` (struct)
- `WorkOSContracts2.DirectoryUsers.Interface` (protocol)
- `WorkOSContracts2.DirectoryUsers.Request` (enum)
- `WorkOSContracts2.DirectoryUsers.Request.ListQuery` (struct)
- `WorkOSContracts2.DirectoryUsers.Request.ListQuery.Order` (enum)
- `WorkOSContracts2.Events` (struct)
- `WorkOSContracts2.Events.Interface` (protocol)
- `WorkOSContracts2.Events.Request` (enum)
- `WorkOSContracts2.Events.Request.ListQuery` (struct)
- `WorkOSContracts2.FeatureFlags` (struct)
- `WorkOSContracts2.FeatureFlags.Disable` (struct)
- `WorkOSContracts2.FeatureFlags.Disable.Interface` (protocol)
- `WorkOSContracts2.FeatureFlags.Disable.Reply` (enum)
- `WorkOSContracts2.FeatureFlags.Disable.Reply.Replace` (struct)
- `WorkOSContracts2.FeatureFlags.Disable.Reply.Replace.Object` (enum)
- `WorkOSContracts2.FeatureFlags.Disable.Reply.Replace.Owner` (struct)
- `WorkOSContracts2.FeatureFlags.Enable` (struct)
- `WorkOSContracts2.FeatureFlags.Enable.Interface` (protocol)
- `WorkOSContracts2.FeatureFlags.Enable.Reply` (enum)
- `WorkOSContracts2.FeatureFlags.Enable.Reply.Replace` (struct)
- `WorkOSContracts2.FeatureFlags.Enable.Reply.Replace.Object` (enum)
- `WorkOSContracts2.FeatureFlags.Enable.Reply.Replace.Owner` (struct)
- `WorkOSContracts2.FeatureFlags.Interface` (protocol)
- `WorkOSContracts2.FeatureFlags.Request` (enum)
- `WorkOSContracts2.FeatureFlags.Request.ListQuery` (struct)
- `WorkOSContracts2.FeatureFlags.Request.ListQuery.Order` (enum)
- `WorkOSContracts2.FeatureFlags.Targets` (struct)
- `WorkOSContracts2.FeatureFlags.Targets.Interface` (protocol)
- `WorkOSContracts2.OrganizationDomains` (struct)
- `WorkOSContracts2.OrganizationDomains.Interface` (protocol)
- `WorkOSContracts2.OrganizationDomains.Reply` (enum)
- `WorkOSContracts2.OrganizationDomains.Reply.Create` (struct)
- `WorkOSContracts2.OrganizationDomains.Reply.Create.Object` (enum)
- `WorkOSContracts2.OrganizationDomains.Reply.Create.State` (enum)
- `WorkOSContracts2.OrganizationDomains.Reply.Create.VerificationStrategy` (enum)
- `WorkOSContracts2.OrganizationDomains.Request` (enum)
- `WorkOSContracts2.OrganizationDomains.Request.Create` (struct)
- `WorkOSContracts2.Organizations` (struct)
- `WorkOSContracts2.Organizations.ApiKeys` (struct)
- `WorkOSContracts2.Organizations.ApiKeys.Interface` (protocol)
- `WorkOSContracts2.Organizations.ApiKeys.Request` (enum)
- `WorkOSContracts2.Organizations.ApiKeys.Request.Create` (struct)
- `WorkOSContracts2.Organizations.ApiKeys.Request.ListQuery` (struct)
- `WorkOSContracts2.Organizations.ApiKeys.Request.ListQuery.Order` (enum)
- `WorkOSContracts2.Organizations.AuditLogConfiguration` (struct)
- `WorkOSContracts2.Organizations.AuditLogConfiguration.Interface` (protocol)
- `WorkOSContracts2.Organizations.AuditLogsRetention` (struct)
- `WorkOSContracts2.Organizations.AuditLogsRetention.Interface` (protocol)
- `WorkOSContracts2.Organizations.AuthorizedApplications` (struct)
- `WorkOSContracts2.Organizations.AuthorizedApplications.Interface` (protocol)
- `WorkOSContracts2.Organizations.AuthorizedApplications.Request` (enum)
- `WorkOSContracts2.Organizations.AuthorizedApplications.Request.ListQuery` (struct)
- `WorkOSContracts2.Organizations.AuthorizedApplications.Request.ListQuery.Order` (enum)
- `WorkOSContracts2.Organizations.ConnectedAccounts` (struct)
- `WorkOSContracts2.Organizations.ConnectedAccounts.Interface` (protocol)
- `WorkOSContracts2.Organizations.ConnectedAccounts.Request` (enum)
- `WorkOSContracts2.Organizations.ConnectedAccounts.Request.DeleteQuery` (struct)
- `WorkOSContracts2.Organizations.ConnectedAccounts.Request.GetQuery` (struct)
- `WorkOSContracts2.Organizations.ConnectedAccounts.Request.UpdateIdSlugHeaders` (struct)
- `WorkOSContracts2.Organizations.ConnectedAccounts.Request.UpdateIdSlugHeaders.State` (enum)
- `WorkOSContracts2.Organizations.ConnectedAccounts.Request.UpdateIdSlugHeaders2` (struct)
- `WorkOSContracts2.Organizations.ConnectedAccounts.Request.UpdateIdSlugHeaders2.Values` (struct)
- `WorkOSContracts2.Organizations.ConnectedAccounts.Request.UpdateIdSlugQuery` (struct)
- `WorkOSContracts2.Organizations.ConnectedAccounts.Request.UpdateIdSlugQuery.State` (enum)
- `WorkOSContracts2.Organizations.ConnectedAccounts.Request.UpdateIdSlugQuery2` (struct)
- `WorkOSContracts2.Organizations.DataIntegrationConfigurations` (struct)
- `WorkOSContracts2.Organizations.DataIntegrationConfigurations.Interface` (protocol)
- `WorkOSContracts2.Organizations.DataIntegrationConfigurations.Request` (enum)
- `WorkOSContracts2.Organizations.DataIntegrationConfigurations.Request.ListQuery` (struct)
- `WorkOSContracts2.Organizations.DataIntegrationConfigurations.Request.ListQuery.Ownership` (enum)
- `WorkOSContracts2.Organizations.DataIntegrationConfigurations.Request.Replace` (struct)
- `WorkOSContracts2.Organizations.DataIntegrationConfigurations.Request.ReplaceQuery` (struct)
- `WorkOSContracts2.Organizations.DataIntegrationConfigurations.Request.ReplaceQuery.Ownership` (enum)
- `WorkOSContracts2.Organizations.DataProviders` (struct)
- `WorkOSContracts2.Organizations.DataProviders.Interface` (protocol)
- `WorkOSContracts2.Organizations.DataProviders.Request` (enum)
- `WorkOSContracts2.Organizations.DataProviders.Request.ListQuery` (struct)
- `WorkOSContracts2.Organizations.ExternalId` (struct)
- `WorkOSContracts2.Organizations.ExternalId.Interface` (protocol)
- `WorkOSContracts2.Organizations.FeatureFlags` (struct)
- `WorkOSContracts2.Organizations.FeatureFlags.Interface` (protocol)
- `WorkOSContracts2.Organizations.FeatureFlags.Request` (enum)
- `WorkOSContracts2.Organizations.FeatureFlags.Request.ListQuery` (struct)
- `WorkOSContracts2.Organizations.FeatureFlags.Request.ListQuery.Order` (enum)
- `WorkOSContracts2.Organizations.Groups` (struct)
- `WorkOSContracts2.Organizations.Groups.Interface` (protocol)
- `WorkOSContracts2.Organizations.Groups.OrganizationMemberships` (struct)
- `WorkOSContracts2.Organizations.Groups.OrganizationMemberships.Interface` (protocol)
- `WorkOSContracts2.Organizations.Groups.OrganizationMemberships.Request` (enum)
- `WorkOSContracts2.Organizations.Groups.OrganizationMemberships.Request.Create` (struct)
- `WorkOSContracts2.Organizations.Groups.OrganizationMemberships.Request.ListQuery` (struct)
- `WorkOSContracts2.Organizations.Groups.OrganizationMemberships.Request.ListQuery.Order` (enum)
- `WorkOSContracts2.Organizations.Groups.OrganizationMemberships.Request.Update` (struct)
- `WorkOSContracts2.Organizations.Groups.Request` (enum)
- `WorkOSContracts2.Organizations.Groups.Request.Create` (struct)
- `WorkOSContracts2.Organizations.Groups.Request.ListQuery` (struct)
- `WorkOSContracts2.Organizations.Groups.Request.ListQuery.Order` (enum)
- `WorkOSContracts2.Organizations.Groups.Request.Update` (struct)
- `WorkOSContracts2.Organizations.Interface` (protocol)
- `WorkOSContracts2.Organizations.IssuerTrusts` (struct)
- `WorkOSContracts2.Organizations.IssuerTrusts.Interface` (protocol)
- `WorkOSContracts2.Organizations.IssuerTrusts.Request` (enum)
- `WorkOSContracts2.Organizations.IssuerTrusts.Request.Create` (struct)
- `WorkOSContracts2.Organizations.IssuerTrusts.Request.Create.TypeValue` (enum)
- `WorkOSContracts2.Organizations.IssuerTrusts.Request.Update` (struct)
- `WorkOSContracts2.Organizations.ItContacts` (struct)
- `WorkOSContracts2.Organizations.ItContacts.Interface` (protocol)
- `WorkOSContracts2.Organizations.ItContacts.Request` (enum)
- `WorkOSContracts2.Organizations.ItContacts.Request.Create` (struct)
- `WorkOSContracts2.Organizations.ItContacts.Request.Invite` (struct)
- `WorkOSContracts2.Organizations.ItContacts.Request.Invite.Intents` (enum)
- `WorkOSContracts2.Organizations.Request` (enum)
- `WorkOSContracts2.Organizations.Request.Create` (struct)
- `WorkOSContracts2.Organizations.Request.ListQuery` (struct)
- `WorkOSContracts2.Organizations.Request.ListQuery.Order` (enum)
- `WorkOSContracts2.Organizations.Request.Update` (struct)
- `WorkOSContracts2.Platform` (struct)
- `WorkOSContracts2.Platform.Interface` (protocol)
- `WorkOSContracts2.Platform.Teams` (struct)
- `WorkOSContracts2.Platform.Teams.Interface` (protocol)
- `WorkOSContracts2.Platform.Teams.Request` (enum)
- `WorkOSContracts2.Platform.Teams.Request.Create` (struct)
- `WorkOSContracts2.Portal` (struct)
- `WorkOSContracts2.Portal.GenerateLink` (struct)
- `WorkOSContracts2.Portal.GenerateLink.Interface` (protocol)
- `WorkOSContracts2.Portal.GenerateLink.Request` (enum)
- `WorkOSContracts2.Portal.GenerateLink.Request.Create` (struct)
- `WorkOSContracts2.Portal.GenerateLink.Request.Create.Intent` (enum)
- `WorkOSContracts2.Portal.Interface` (protocol)
- `WorkOSContracts2.Portal.RevokeLink` (struct)
- `WorkOSContracts2.Portal.RevokeLink.Interface` (protocol)
- `WorkOSContracts2.Portal.RevokeLink.Request` (enum)
- `WorkOSContracts2.Portal.RevokeLink.Request.Create` (struct)
- `WorkOSContracts2.ProtectedResources` (struct)
- `WorkOSContracts2.ProtectedResources.AgentBlueprints` (struct)
- `WorkOSContracts2.ProtectedResources.AgentBlueprints.Interface` (protocol)
- `WorkOSContracts2.ProtectedResources.Indicators` (struct)
- `WorkOSContracts2.ProtectedResources.Indicators.Interface` (protocol)
- `WorkOSContracts2.ProtectedResources.Indicators.Reply` (enum)
- `WorkOSContracts2.ProtectedResources.Indicators.Reply.List` (struct)
- `WorkOSContracts2.ProtectedResources.Indicators.Reply.List.ListMetadata` (struct)
- `WorkOSContracts2.ProtectedResources.Indicators.Request` (enum)
- `WorkOSContracts2.ProtectedResources.Indicators.Request.ListQuery` (struct)
- `WorkOSContracts2.ProtectedResources.Indicators.Request.ListQuery.Order` (enum)
- `WorkOSContracts2.ProtectedResources.Interface` (protocol)
- `WorkOSContracts2.ProtectedResources.Permissions` (struct)
- `WorkOSContracts2.ProtectedResources.Permissions.Interface` (protocol)
- `WorkOSContracts2.ProtectedResources.Permissions.Request` (enum)
- `WorkOSContracts2.ProtectedResources.Permissions.Request.Create` (struct)
- `WorkOSContracts2.ProtectedResources.Permissions.Request.Create.Permissions` (struct)
- `WorkOSContracts2.ProtectedResources.Permissions.Request.Create.Permissions.Kind` (enum)
- `WorkOSContracts2.ProtectedResources.Permissions.Request.ListQuery` (struct)
- `WorkOSContracts2.ProtectedResources.Permissions.Request.ListQuery.Order` (enum)
- `WorkOSContracts2.ProtectedResources.Permissions.Request.Replace` (struct)
- `WorkOSContracts2.ProtectedResources.Permissions.Request.Replace.Kind` (enum)
- `WorkOSContracts2.ProtectedResources.Request` (enum)
- `WorkOSContracts2.ProtectedResources.Request.Create` (struct)
- `WorkOSContracts2.ProtectedResources.Request.Create.Kind` (enum)
- `WorkOSContracts2.ProtectedResources.Request.Create.Permissions` (struct)
- `WorkOSContracts2.ProtectedResources.Request.Create.Permissions.Kind` (enum)
- `WorkOSContracts2.ProtectedResources.Request.ListQuery` (struct)
- `WorkOSContracts2.ProtectedResources.Request.ListQuery.Order` (enum)
- `WorkOSContracts2.ProtectedResources.Request.Update` (struct)
- `WorkOSContracts2.Radar` (struct)
- `WorkOSContracts2.Radar.Attempts` (struct)
- `WorkOSContracts2.Radar.Attempts.Interface` (protocol)
- `WorkOSContracts2.Radar.Attempts.Request` (enum)
- `WorkOSContracts2.Radar.Attempts.Request.Create` (struct)
- `WorkOSContracts2.Radar.Attempts.Request.Create.Action` (enum)
- `WorkOSContracts2.Radar.Attempts.Request.Create.AuthMethod` (enum)
- `WorkOSContracts2.Radar.Attempts.Request.Update` (struct)
- `WorkOSContracts2.Radar.Detections` (struct)
- `WorkOSContracts2.Radar.Detections.Interface` (protocol)
- `WorkOSContracts2.Radar.Interface` (protocol)
- `WorkOSContracts2.Radar.Lists` (struct)
- `WorkOSContracts2.Radar.Lists.Interface` (protocol)
- `WorkOSContracts2.Radar.Lists.Reply` (enum)
- `WorkOSContracts2.Radar.Lists.Reply.UpdateReply` (enum)
- `WorkOSContracts2.Radar.Lists.Request` (enum)
- `WorkOSContracts2.Radar.Lists.Request.Delete` (struct)
- `WorkOSContracts2.Radar.Lists.Request.Update` (struct)
- `WorkOSContracts2.Sso` (struct)
- `WorkOSContracts2.Sso.Authorize` (struct)
- `WorkOSContracts2.Sso.Authorize.Interface` (protocol)
- `WorkOSContracts2.Sso.Authorize.Request` (enum)
- `WorkOSContracts2.Sso.Authorize.Request.GetQuery` (struct)
- `WorkOSContracts2.Sso.Authorize.Request.GetQuery.Provider` (enum)
- `WorkOSContracts2.Sso.Interface` (protocol)
- `WorkOSContracts2.Sso.Jwks` (struct)
- `WorkOSContracts2.Sso.Jwks.Interface` (protocol)
- `WorkOSContracts2.Sso.Logout` (struct)
- `WorkOSContracts2.Sso.Logout.Authorize` (struct)
- `WorkOSContracts2.Sso.Logout.Authorize.Interface` (protocol)
- `WorkOSContracts2.Sso.Logout.Authorize.Reply` (enum)
- `WorkOSContracts2.Sso.Logout.Authorize.Reply.CreateReply` (enum)
- `WorkOSContracts2.Sso.Logout.Authorize.Request` (enum)
- `WorkOSContracts2.Sso.Logout.Authorize.Request.Create` (struct)
- `WorkOSContracts2.Sso.Logout.Interface` (protocol)
- `WorkOSContracts2.Sso.Logout.Request` (enum)
- `WorkOSContracts2.Sso.Logout.Request.GetQuery` (struct)
- `WorkOSContracts2.Sso.Profile` (struct)
- `WorkOSContracts2.Sso.Profile.Interface` (protocol)
- `WorkOSContracts2.Sso.Token` (struct)
- `WorkOSContracts2.Sso.Token.Interface` (protocol)
- `WorkOSContracts2.Sso.Token.Reply` (enum)
- `WorkOSContracts2.Sso.Token.Reply.CreateReply` (enum)
- `WorkOSContracts2.Sso.Token.Request` (enum)
- `WorkOSContracts2.Sso.Token.Request.Create` (struct)
- `WorkOSContracts2.Sso.Token.Request.Create.GrantType` (enum)
- `WorkOSContracts2.Sso.Token.Request.CreateQuery` (struct)
- `WorkOSContracts2.Sso.Token.Request.CreateQuery.GrantType` (enum)

### WorkOS_Contracts_3

- `WorkOSContracts3` (enum)
- `WorkOSContracts3.UserManagement` (struct)
- `WorkOSContracts3.UserManagement.Authenticate` (struct)
- `WorkOSContracts3.UserManagement.Authenticate.Interface` (protocol)
- `WorkOSContracts3.UserManagement.Authenticate.Request` (enum)
- `WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody` (enum)
- `WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.AuthorizationCode` (struct)
- `WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.AuthorizationCode.GrantType` (enum)
- `WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.Password` (struct)
- `WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.Password.GrantType` (enum)
- `WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.RefreshToken` (struct)
- `WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.RefreshToken.GrantType` (enum)
- `WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnIetfParamsOauthGrantTypeDeviceCode` (struct)
- `WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnIetfParamsOauthGrantTypeDeviceCode.GrantType` (enum)
- `WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeEmailCompletion` (struct)
- `WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeEmailCompletion.GrantType` (enum)
- `WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeEmailVerificationCode` (struct)
- `WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeEmailVerificationCode.GrantType` (enum)
- `WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeMagicAuthCode` (struct)
- `WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeMagicAuthCode.GrantType` (enum)
- `WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeMfaTotp` (struct)
- `WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeMfaTotp.GrantType` (enum)
- `WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeOrganizationSelection` (struct)
- `WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeOrganizationSelection.GrantType` (enum)
- `WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeRadarEmailChallengeCode` (struct)
- `WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeRadarEmailChallengeCode.GrantType` (enum)
- `WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeRadarSmsChallengeCode` (struct)
- `WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeRadarSmsChallengeCode.GrantType` (enum)
- `WorkOSContracts3.UserManagement.AuthkitOauthResources` (struct)
- `WorkOSContracts3.UserManagement.AuthkitOauthResources.Interface` (protocol)
- `WorkOSContracts3.UserManagement.AuthkitOauthResources.Reply` (enum)
- `WorkOSContracts3.UserManagement.AuthkitOauthResources.Reply.List` (struct)
- `WorkOSContracts3.UserManagement.AuthkitOauthResources.Reply.List.ListMetadata` (struct)
- `WorkOSContracts3.UserManagement.AuthkitOauthResources.Request` (enum)
- `WorkOSContracts3.UserManagement.AuthkitOauthResources.Request.Create` (struct)
- `WorkOSContracts3.UserManagement.AuthkitOauthResources.Request.ListQuery` (struct)
- `WorkOSContracts3.UserManagement.AuthkitOauthResources.Request.ListQuery.Order` (enum)
- `WorkOSContracts3.UserManagement.Authorize` (struct)
- `WorkOSContracts3.UserManagement.Authorize.Device` (struct)
- `WorkOSContracts3.UserManagement.Authorize.Device.Interface` (protocol)
- `WorkOSContracts3.UserManagement.Authorize.Device.Request` (enum)
- `WorkOSContracts3.UserManagement.Authorize.Device.Request.Create` (struct)
- `WorkOSContracts3.UserManagement.Authorize.Interface` (protocol)
- `WorkOSContracts3.UserManagement.Authorize.Reply` (enum)
- `WorkOSContracts3.UserManagement.Authorize.Reply.GetHeaders` (struct)
- `WorkOSContracts3.UserManagement.Authorize.Reply.GetHeaders.Values` (struct)
- `WorkOSContracts3.UserManagement.Authorize.Request` (enum)
- `WorkOSContracts3.UserManagement.Authorize.Request.GetQuery` (struct)
- `WorkOSContracts3.UserManagement.Authorize.Request.GetQuery.Provider` (enum)
- `WorkOSContracts3.UserManagement.Authorize.Request.GetQuery.ScreenHint` (enum)
- `WorkOSContracts3.UserManagement.CorsOrigins` (struct)
- `WorkOSContracts3.UserManagement.CorsOrigins.Interface` (protocol)
- `WorkOSContracts3.UserManagement.CorsOrigins.Reply` (enum)
- `WorkOSContracts3.UserManagement.CorsOrigins.Reply.List` (struct)
- `WorkOSContracts3.UserManagement.CorsOrigins.Reply.List.ListMetadata` (struct)
- `WorkOSContracts3.UserManagement.CorsOrigins.Request` (enum)
- `WorkOSContracts3.UserManagement.CorsOrigins.Request.Create` (struct)
- `WorkOSContracts3.UserManagement.CorsOrigins.Request.ListQuery` (struct)
- `WorkOSContracts3.UserManagement.CorsOrigins.Request.ListQuery.Order` (enum)
- `WorkOSContracts3.UserManagement.EmailVerification` (struct)
- `WorkOSContracts3.UserManagement.EmailVerification.Interface` (protocol)
- `WorkOSContracts3.UserManagement.Interface` (protocol)
- `WorkOSContracts3.UserManagement.Invitations` (struct)
- `WorkOSContracts3.UserManagement.Invitations.ByToken` (struct)
- `WorkOSContracts3.UserManagement.Invitations.ByToken.Interface` (protocol)
- `WorkOSContracts3.UserManagement.Invitations.Interface` (protocol)
- `WorkOSContracts3.UserManagement.Invitations.Reply` (enum)
- `WorkOSContracts3.UserManagement.Invitations.Reply.Accept` (struct)
- `WorkOSContracts3.UserManagement.Invitations.Reply.Accept.Object` (enum)
- `WorkOSContracts3.UserManagement.Invitations.Reply.Accept.State` (enum)
- `WorkOSContracts3.UserManagement.Invitations.Reply.Revoke` (struct)
- `WorkOSContracts3.UserManagement.Invitations.Reply.Revoke.Object` (enum)
- `WorkOSContracts3.UserManagement.Invitations.Reply.Revoke.State` (enum)
- `WorkOSContracts3.UserManagement.Invitations.Request` (enum)
- `WorkOSContracts3.UserManagement.Invitations.Request.Create` (struct)
- `WorkOSContracts3.UserManagement.Invitations.Request.Create.Locale` (enum)
- `WorkOSContracts3.UserManagement.Invitations.Request.ListQuery` (struct)
- `WorkOSContracts3.UserManagement.Invitations.Request.ListQuery.Order` (enum)
- `WorkOSContracts3.UserManagement.Invitations.Request.Resend` (struct)
- `WorkOSContracts3.UserManagement.Invitations.Request.Resend.Locale` (enum)
- `WorkOSContracts3.UserManagement.JwtTemplate` (struct)
- `WorkOSContracts3.UserManagement.JwtTemplate.Interface` (protocol)
- `WorkOSContracts3.UserManagement.JwtTemplate.Request` (enum)
- `WorkOSContracts3.UserManagement.JwtTemplate.Request.Update` (struct)
- `WorkOSContracts3.UserManagement.LogoutUris` (struct)
- `WorkOSContracts3.UserManagement.LogoutUris.Interface` (protocol)
- `WorkOSContracts3.UserManagement.LogoutUris.Reply` (enum)
- `WorkOSContracts3.UserManagement.LogoutUris.Reply.List` (struct)
- `WorkOSContracts3.UserManagement.LogoutUris.Reply.List.ListMetadata` (struct)
- `WorkOSContracts3.UserManagement.LogoutUris.Request` (enum)
- `WorkOSContracts3.UserManagement.LogoutUris.Request.Create` (struct)
- `WorkOSContracts3.UserManagement.LogoutUris.Request.ListQuery` (struct)
- `WorkOSContracts3.UserManagement.LogoutUris.Request.ListQuery.Order` (enum)
- `WorkOSContracts3.UserManagement.MagicAuth` (struct)
- `WorkOSContracts3.UserManagement.MagicAuth.Interface` (protocol)
- `WorkOSContracts3.UserManagement.MagicAuth.Reply` (enum)
- `WorkOSContracts3.UserManagement.MagicAuth.Reply.Create` (struct)
- `WorkOSContracts3.UserManagement.MagicAuth.Reply.Create.Object` (enum)
- `WorkOSContracts3.UserManagement.MagicAuth.Request` (enum)
- `WorkOSContracts3.UserManagement.MagicAuth.Request.Create` (struct)
- `WorkOSContracts3.UserManagement.MagicAuth.Request.Create.Locale` (enum)
- `WorkOSContracts3.UserManagement.OrganizationMemberships` (struct)
- `WorkOSContracts3.UserManagement.OrganizationMemberships.Deactivate` (struct)
- `WorkOSContracts3.UserManagement.OrganizationMemberships.Deactivate.Interface` (protocol)
- `WorkOSContracts3.UserManagement.OrganizationMemberships.Deactivate.Reply` (enum)
- `WorkOSContracts3.UserManagement.OrganizationMemberships.Deactivate.Reply.Replace` (struct)
- `WorkOSContracts3.UserManagement.OrganizationMemberships.Deactivate.Reply.Replace.Object` (enum)
- `WorkOSContracts3.UserManagement.OrganizationMemberships.Deactivate.Reply.Replace.Status` (enum)
- `WorkOSContracts3.UserManagement.OrganizationMemberships.Groups` (struct)
- `WorkOSContracts3.UserManagement.OrganizationMemberships.Groups.Interface` (protocol)
- `WorkOSContracts3.UserManagement.OrganizationMemberships.Groups.Request` (enum)
- `WorkOSContracts3.UserManagement.OrganizationMemberships.Groups.Request.ListQuery` (struct)
- `WorkOSContracts3.UserManagement.OrganizationMemberships.Groups.Request.ListQuery.Order` (enum)
- `WorkOSContracts3.UserManagement.OrganizationMemberships.Interface` (protocol)
- `WorkOSContracts3.UserManagement.OrganizationMemberships.Reactivate` (struct)
- `WorkOSContracts3.UserManagement.OrganizationMemberships.Reactivate.Interface` (protocol)
- `WorkOSContracts3.UserManagement.OrganizationMemberships.Reply` (enum)
- `WorkOSContracts3.UserManagement.OrganizationMemberships.Reply.Create` (struct)
- `WorkOSContracts3.UserManagement.OrganizationMemberships.Reply.Create.Object` (enum)
- `WorkOSContracts3.UserManagement.OrganizationMemberships.Reply.Create.Status` (enum)
- `WorkOSContracts3.UserManagement.OrganizationMemberships.Request` (enum)
- `WorkOSContracts3.UserManagement.OrganizationMemberships.Request.Create` (struct)
- `WorkOSContracts3.UserManagement.OrganizationMemberships.Request.ListQuery` (struct)
- `WorkOSContracts3.UserManagement.OrganizationMemberships.Request.ListQuery.Order` (enum)
- `WorkOSContracts3.UserManagement.OrganizationMemberships.Request.ListQuery.Statuses` (enum)
- `WorkOSContracts3.UserManagement.OrganizationMemberships.Request.Update` (struct)
- `WorkOSContracts3.UserManagement.PasswordReset` (struct)
- `WorkOSContracts3.UserManagement.PasswordReset.Confirm` (struct)
- `WorkOSContracts3.UserManagement.PasswordReset.Confirm.Interface` (protocol)
- `WorkOSContracts3.UserManagement.PasswordReset.Confirm.Request` (enum)
- `WorkOSContracts3.UserManagement.PasswordReset.Confirm.Request.Create` (struct)
- `WorkOSContracts3.UserManagement.PasswordReset.Interface` (protocol)
- `WorkOSContracts3.UserManagement.PasswordReset.Request` (enum)
- `WorkOSContracts3.UserManagement.PasswordReset.Request.Create` (struct)
- `WorkOSContracts3.UserManagement.PasswordReset.Request.Create.Locale` (enum)
- `WorkOSContracts3.UserManagement.RadarChallenges` (struct)
- `WorkOSContracts3.UserManagement.RadarChallenges.Interface` (protocol)
- `WorkOSContracts3.UserManagement.RadarChallenges.Request` (enum)
- `WorkOSContracts3.UserManagement.RadarChallenges.Request.Create` (struct)
- `WorkOSContracts3.UserManagement.RedirectUris` (struct)
- `WorkOSContracts3.UserManagement.RedirectUris.Interface` (protocol)
- `WorkOSContracts3.UserManagement.RedirectUris.Reply` (enum)
- `WorkOSContracts3.UserManagement.RedirectUris.Reply.List` (struct)
- `WorkOSContracts3.UserManagement.RedirectUris.Reply.List.ListMetadata` (struct)
- `WorkOSContracts3.UserManagement.RedirectUris.Request` (enum)
- `WorkOSContracts3.UserManagement.RedirectUris.Request.Create` (struct)
- `WorkOSContracts3.UserManagement.RedirectUris.Request.ListQuery` (struct)
- `WorkOSContracts3.UserManagement.RedirectUris.Request.ListQuery.Order` (enum)
- `WorkOSContracts3.UserManagement.RedirectUris.Request.Update` (struct)
- `WorkOSContracts3.UserManagement.Sessions` (struct)
- `WorkOSContracts3.UserManagement.Sessions.Interface` (protocol)
- `WorkOSContracts3.UserManagement.Sessions.Logout` (struct)
- `WorkOSContracts3.UserManagement.Sessions.Logout.Interface` (protocol)
- `WorkOSContracts3.UserManagement.Sessions.Logout.Reply` (enum)
- `WorkOSContracts3.UserManagement.Sessions.Logout.Reply.GetHeaders` (struct)
- `WorkOSContracts3.UserManagement.Sessions.Logout.Reply.GetHeaders.Values` (struct)
- `WorkOSContracts3.UserManagement.Sessions.Logout.Request` (enum)
- `WorkOSContracts3.UserManagement.Sessions.Logout.Request.GetQuery` (struct)
- `WorkOSContracts3.UserManagement.Sessions.Revoke` (struct)
- `WorkOSContracts3.UserManagement.Sessions.Revoke.Interface` (protocol)
- `WorkOSContracts3.UserManagement.Sessions.Revoke.Request` (enum)
- `WorkOSContracts3.UserManagement.Sessions.Revoke.Request.Create` (struct)
- `WorkOSContracts3.UserManagement.Users` (struct)
- `WorkOSContracts3.UserManagement.Users.ApiKeys` (struct)
- `WorkOSContracts3.UserManagement.Users.ApiKeys.Interface` (protocol)
- `WorkOSContracts3.UserManagement.Users.ApiKeys.Request` (enum)
- `WorkOSContracts3.UserManagement.Users.ApiKeys.Request.Create` (struct)
- `WorkOSContracts3.UserManagement.Users.ApiKeys.Request.ListQuery` (struct)
- `WorkOSContracts3.UserManagement.Users.ApiKeys.Request.ListQuery.Order` (enum)
- `WorkOSContracts3.UserManagement.Users.AuthFactors` (struct)
- `WorkOSContracts3.UserManagement.Users.AuthFactors.Interface` (protocol)
- `WorkOSContracts3.UserManagement.Users.AuthFactors.Request` (enum)
- `WorkOSContracts3.UserManagement.Users.AuthFactors.Request.Create` (struct)
- `WorkOSContracts3.UserManagement.Users.AuthFactors.Request.Create.TypeValue` (enum)
- `WorkOSContracts3.UserManagement.Users.AuthFactors.Request.ListQuery` (struct)
- `WorkOSContracts3.UserManagement.Users.AuthFactors.Request.ListQuery.Order` (enum)
- `WorkOSContracts3.UserManagement.Users.AuthorizedApplications` (struct)
- `WorkOSContracts3.UserManagement.Users.AuthorizedApplications.Interface` (protocol)
- `WorkOSContracts3.UserManagement.Users.AuthorizedApplications.Request` (enum)
- `WorkOSContracts3.UserManagement.Users.AuthorizedApplications.Request.ListQuery` (struct)
- `WorkOSContracts3.UserManagement.Users.AuthorizedApplications.Request.ListQuery.Order` (enum)
- `WorkOSContracts3.UserManagement.Users.ConnectedAccounts` (struct)
- `WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Interface` (protocol)
- `WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request` (enum)
- `WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request.DeleteQuery` (struct)
- `WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request.GetQuery` (struct)
- `WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request.UpdateIdSlugQueryHeaders` (struct)
- `WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request.UpdateIdSlugQueryHeaders.State` (enum)
- `WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request.UpdateIdSlugQueryHeaders2` (struct)
- `WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request.UpdateIdSlugQueryHeaders2.Values` (struct)
- `WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request.UpdateIdSlugQueryHeadersQuery` (struct)
- `WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request.UpdateIdSlugQueryRequest` (struct)
- `WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request.UpdateIdSlugQueryRequest.State` (enum)
- `WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request.UpdateIdSlugQueryRequestQuery` (struct)
- `WorkOSContracts3.UserManagement.Users.DataProviders` (struct)
- `WorkOSContracts3.UserManagement.Users.DataProviders.Interface` (protocol)
- `WorkOSContracts3.UserManagement.Users.DataProviders.Request` (enum)
- `WorkOSContracts3.UserManagement.Users.DataProviders.Request.ListQuery` (struct)
- `WorkOSContracts3.UserManagement.Users.EmailChange` (struct)
- `WorkOSContracts3.UserManagement.Users.EmailChange.Confirm` (struct)
- `WorkOSContracts3.UserManagement.Users.EmailChange.Confirm.Interface` (protocol)
- `WorkOSContracts3.UserManagement.Users.EmailChange.Confirm.Reply` (enum)
- `WorkOSContracts3.UserManagement.Users.EmailChange.Confirm.Reply.Create` (struct)
- `WorkOSContracts3.UserManagement.Users.EmailChange.Confirm.Reply.Create.Object` (enum)
- `WorkOSContracts3.UserManagement.Users.EmailChange.Confirm.Reply.Create.User` (struct)
- `WorkOSContracts3.UserManagement.Users.EmailChange.Confirm.Reply.Create.User.Object` (enum)
- `WorkOSContracts3.UserManagement.Users.EmailChange.Confirm.Request` (enum)
- `WorkOSContracts3.UserManagement.Users.EmailChange.Confirm.Request.Create` (struct)
- `WorkOSContracts3.UserManagement.Users.EmailChange.Interface` (protocol)
- `WorkOSContracts3.UserManagement.Users.EmailChange.Send` (struct)
- `WorkOSContracts3.UserManagement.Users.EmailChange.Send.Interface` (protocol)
- `WorkOSContracts3.UserManagement.Users.EmailChange.Send.Request` (enum)
- `WorkOSContracts3.UserManagement.Users.EmailChange.Send.Request.Create` (struct)
- `WorkOSContracts3.UserManagement.Users.EmailChange.Send.Request.Create.Locale` (enum)
- `WorkOSContracts3.UserManagement.Users.EmailVerification` (struct)
- `WorkOSContracts3.UserManagement.Users.EmailVerification.Confirm` (struct)
- `WorkOSContracts3.UserManagement.Users.EmailVerification.Confirm.Interface` (protocol)
- `WorkOSContracts3.UserManagement.Users.EmailVerification.Confirm.Request` (enum)
- `WorkOSContracts3.UserManagement.Users.EmailVerification.Confirm.Request.Create` (struct)
- `WorkOSContracts3.UserManagement.Users.EmailVerification.Interface` (protocol)
- `WorkOSContracts3.UserManagement.Users.EmailVerification.Send` (struct)
- `WorkOSContracts3.UserManagement.Users.EmailVerification.Send.Interface` (protocol)
- `WorkOSContracts3.UserManagement.Users.EmailVerification.Send.Request` (enum)
- `WorkOSContracts3.UserManagement.Users.EmailVerification.Send.Request.Create` (struct)
- `WorkOSContracts3.UserManagement.Users.EmailVerification.Send.Request.Create.Locale` (enum)
- `WorkOSContracts3.UserManagement.Users.ExternalId` (struct)
- `WorkOSContracts3.UserManagement.Users.ExternalId.Interface` (protocol)
- `WorkOSContracts3.UserManagement.Users.FeatureFlags` (struct)
- `WorkOSContracts3.UserManagement.Users.FeatureFlags.Interface` (protocol)
- `WorkOSContracts3.UserManagement.Users.FeatureFlags.Request` (enum)
- `WorkOSContracts3.UserManagement.Users.FeatureFlags.Request.ListQuery` (struct)
- `WorkOSContracts3.UserManagement.Users.FeatureFlags.Request.ListQuery.Order` (enum)
- `WorkOSContracts3.UserManagement.Users.Identities` (struct)
- `WorkOSContracts3.UserManagement.Users.Identities.Interface` (protocol)
- `WorkOSContracts3.UserManagement.Users.Identities.Reply` (enum)
- `WorkOSContracts3.UserManagement.Users.Identities.Reply.List` (struct)
- `WorkOSContracts3.UserManagement.Users.Identities.Reply.List.Provider` (enum)
- `WorkOSContracts3.UserManagement.Users.Identities.Reply.List.TypeValue` (enum)
- `WorkOSContracts3.UserManagement.Users.Interface` (protocol)
- `WorkOSContracts3.UserManagement.Users.PendingAuths` (struct)
- `WorkOSContracts3.UserManagement.Users.PendingAuths.Interface` (protocol)
- `WorkOSContracts3.UserManagement.Users.PendingAuths.Revoke` (struct)
- `WorkOSContracts3.UserManagement.Users.PendingAuths.Revoke.Interface` (protocol)
- `WorkOSContracts3.UserManagement.Users.PendingAuths.Revoke.Request` (enum)
- `WorkOSContracts3.UserManagement.Users.PendingAuths.Revoke.Request.Create` (struct)
- `WorkOSContracts3.UserManagement.Users.Reply` (enum)
- `WorkOSContracts3.UserManagement.Users.Reply.Create` (struct)
- `WorkOSContracts3.UserManagement.Users.Reply.Create.Object` (enum)
- `WorkOSContracts3.UserManagement.Users.Request` (enum)
- `WorkOSContracts3.UserManagement.Users.Request.Create` (struct)
- `WorkOSContracts3.UserManagement.Users.Request.Create.PasswordHashType` (enum)
- `WorkOSContracts3.UserManagement.Users.Request.Create.PasswordSaltPosition` (enum)
- `WorkOSContracts3.UserManagement.Users.Request.ListQuery` (struct)
- `WorkOSContracts3.UserManagement.Users.Request.ListQuery.Order` (enum)
- `WorkOSContracts3.UserManagement.Users.Request.Update` (struct)
- `WorkOSContracts3.UserManagement.Users.Request.Update.PasswordHashType` (enum)
- `WorkOSContracts3.UserManagement.Users.Request.Update.PasswordSaltPosition` (enum)
- `WorkOSContracts3.UserManagement.Users.Sessions` (struct)
- `WorkOSContracts3.UserManagement.Users.Sessions.Interface` (protocol)
- `WorkOSContracts3.UserManagement.Users.Sessions.Reply` (enum)
- `WorkOSContracts3.UserManagement.Users.Sessions.Reply.List` (struct)
- `WorkOSContracts3.UserManagement.Users.Sessions.Reply.List.Data` (struct)
- `WorkOSContracts3.UserManagement.Users.Sessions.Reply.List.Data.AuthMethod` (enum)
- `WorkOSContracts3.UserManagement.Users.Sessions.Reply.List.Data.Impersonator` (struct)
- `WorkOSContracts3.UserManagement.Users.Sessions.Reply.List.Data.Object` (enum)
- `WorkOSContracts3.UserManagement.Users.Sessions.Reply.List.Data.Status` (enum)
- `WorkOSContracts3.UserManagement.Users.Sessions.Reply.List.ListMetadata` (struct)
- `WorkOSContracts3.UserManagement.Users.Sessions.Request` (enum)
- `WorkOSContracts3.UserManagement.Users.Sessions.Request.ListQuery` (struct)
- `WorkOSContracts3.UserManagement.Users.Sessions.Request.ListQuery.Order` (enum)
- `WorkOSContracts3.UserManagement.WaitlistEntries` (struct)
- `WorkOSContracts3.UserManagement.WaitlistEntries.Interface` (protocol)
- `WorkOSContracts3.UserManagement.WaitlistEntries.Reply` (enum)
- `WorkOSContracts3.UserManagement.WaitlistEntries.Reply.Approve` (struct)
- `WorkOSContracts3.UserManagement.WaitlistEntries.Reply.Approve.Object` (enum)
- `WorkOSContracts3.UserManagement.WaitlistEntries.Reply.Approve.State` (enum)
- `WorkOSContracts3.UserManagement.WaitlistEntries.Reply.Deny` (struct)
- `WorkOSContracts3.UserManagement.WaitlistEntries.Reply.Deny.Object` (enum)
- `WorkOSContracts3.UserManagement.WaitlistEntries.Reply.Deny.State` (enum)
- `WorkOSContracts3.UserManagement.Waitlists` (struct)
- `WorkOSContracts3.UserManagement.Waitlists.Entries` (struct)
- `WorkOSContracts3.UserManagement.Waitlists.Entries.Interface` (protocol)
- `WorkOSContracts3.UserManagement.Waitlists.Entries.Reply` (enum)
- `WorkOSContracts3.UserManagement.Waitlists.Entries.Reply.List` (struct)
- `WorkOSContracts3.UserManagement.Waitlists.Entries.Reply.List.ListMetadata` (struct)
- `WorkOSContracts3.UserManagement.Waitlists.Entries.Request` (enum)
- `WorkOSContracts3.UserManagement.Waitlists.Entries.Request.Create` (struct)
- `WorkOSContracts3.UserManagement.Waitlists.Entries.Request.ListQuery` (struct)
- `WorkOSContracts3.UserManagement.Waitlists.Entries.Request.ListQuery.Order` (enum)
- `WorkOSContracts3.UserManagement.Waitlists.Entries.Request.ListQuery.State` (enum)
- `WorkOSContracts3.UserManagement.Waitlists.Interface` (protocol)
- `WorkOSContracts3.UserManagement.Waitlists.Reply` (enum)
- `WorkOSContracts3.UserManagement.Waitlists.Reply.List` (struct)
- `WorkOSContracts3.UserManagement.Waitlists.Reply.List.ListMetadata` (struct)
- `WorkOSContracts3.UserManagement.Waitlists.Reply.List.Object` (enum)
- `WorkOSContracts3.Vault` (struct)
- `WorkOSContracts3.Vault.Interface` (protocol)
- `WorkOSContracts3.Vault.V1` (struct)
- `WorkOSContracts3.Vault.V1.Interface` (protocol)
- `WorkOSContracts3.Vault.V1.Keys` (struct)
- `WorkOSContracts3.Vault.V1.Keys.DataKey` (struct)
- `WorkOSContracts3.Vault.V1.Keys.DataKey.Interface` (protocol)
- `WorkOSContracts3.Vault.V1.Keys.DataKey.Request` (enum)
- `WorkOSContracts3.Vault.V1.Keys.DataKey.Request.Create` (struct)
- `WorkOSContracts3.Vault.V1.Keys.Decrypt` (struct)
- `WorkOSContracts3.Vault.V1.Keys.Decrypt.Interface` (protocol)
- `WorkOSContracts3.Vault.V1.Keys.Decrypt.Request` (enum)
- `WorkOSContracts3.Vault.V1.Keys.Decrypt.Request.Create` (struct)
- `WorkOSContracts3.Vault.V1.Keys.Interface` (protocol)
- `WorkOSContracts3.Vault.V1.Keys.Metadata` (struct)
- `WorkOSContracts3.Vault.V1.Keys.Metadata.Interface` (protocol)
- `WorkOSContracts3.Vault.V1.Keys.Metadata.Request` (enum)
- `WorkOSContracts3.Vault.V1.Keys.Metadata.Request.Replace` (struct)
- `WorkOSContracts3.Vault.V1.Keys.Rekey` (struct)
- `WorkOSContracts3.Vault.V1.Keys.Rekey.Interface` (protocol)
- `WorkOSContracts3.Vault.V1.Keys.Rekey.Request` (enum)
- `WorkOSContracts3.Vault.V1.Keys.Rekey.Request.Create` (struct)
- `WorkOSContracts3.Vault.V1.Keys.Request` (enum)
- `WorkOSContracts3.Vault.V1.Keys.Request.GetQuery` (struct)
- `WorkOSContracts3.Vault.V1.Keys.Request.Update` (struct)
- `WorkOSContracts3.Vault.V1.Kv` (struct)
- `WorkOSContracts3.Vault.V1.Kv.Interface` (protocol)
- `WorkOSContracts3.Vault.V1.Kv.Metadata` (struct)
- `WorkOSContracts3.Vault.V1.Kv.Metadata.Interface` (protocol)
- `WorkOSContracts3.Vault.V1.Kv.Name` (struct)
- `WorkOSContracts3.Vault.V1.Kv.Name.Interface` (protocol)
- `WorkOSContracts3.Vault.V1.Kv.Request` (enum)
- `WorkOSContracts3.Vault.V1.Kv.Request.Create` (struct)
- `WorkOSContracts3.Vault.V1.Kv.Request.DeleteQuery` (struct)
- `WorkOSContracts3.Vault.V1.Kv.Request.GetQuery` (struct)
- `WorkOSContracts3.Vault.V1.Kv.Request.GetQuery.Order` (enum)
- `WorkOSContracts3.Vault.V1.Kv.Request.Update` (struct)
- `WorkOSContracts3.Vault.V1.Kv.Versions` (struct)
- `WorkOSContracts3.Vault.V1.Kv.Versions.Interface` (protocol)
- `WorkOSContracts3.WebhookEndpoints` (struct)
- `WorkOSContracts3.WebhookEndpoints.Interface` (protocol)
- `WorkOSContracts3.WebhookEndpoints.Request` (enum)
- `WorkOSContracts3.WebhookEndpoints.Request.Create` (struct)
- `WorkOSContracts3.WebhookEndpoints.Request.Create.Events` (enum)
- `WorkOSContracts3.WebhookEndpoints.Request.ListQuery` (struct)
- `WorkOSContracts3.WebhookEndpoints.Request.ListQuery.Order` (enum)
- `WorkOSContracts3.WebhookEndpoints.Request.Update` (struct)
- `WorkOSContracts3.WebhookEndpoints.Request.Update.Events` (enum)
- `WorkOSContracts3.WebhookEndpoints.Request.Update.Status` (enum)

### WorkOS_Contracts_4

- `WorkOSContracts4` (enum)
- `WorkOSContracts4.Widgets` (struct)
- `WorkOSContracts4.Widgets.Interface` (protocol)
- `WorkOSContracts4.Widgets.Token` (struct)
- `WorkOSContracts4.Widgets.Token.Interface` (protocol)
- `WorkOSContracts4.Widgets.Token.Request` (enum)
- `WorkOSContracts4.Widgets.Token.Request.Create` (struct)
- `WorkOSContracts4.Widgets.Token.Request.Create.Scopes` (enum)

### WorkOS_Test_Support

- `WorkOSContracts.API.Laws` (enum)

### WorkOS_Types

- `WorkOS.EventList` (struct)
- `WorkOS.EventList.ListMetadata` (struct)
- `WorkOS.EventList.Object` (enum)
- `WorkOS.Failure` (enum)
- `WorkOS.Failure.Explanation` (struct)
- `WorkOS.Failure.Refusal` (struct)
- `WorkOS.Failure.Refusal.Body` (typealias)
- `WorkOS.Failure.Refusal.Buffer` (typealias)
- `WorkOS.Failure.Refusal.Failure` (typealias)
- `WorkOS.Failure.Refusal.Input` (typealias)
- `WorkOS.Failure.Refusal.Output` (typealias)
- `WorkOS.GroupRoleAssignmentList` (struct)
- `WorkOS.GroupRoleAssignmentList.ListMetadata` (struct)
- `WorkOS.GroupRoleAssignmentList.Object` (enum)
- `WorkOS.RadarDetection` (struct)
- `WorkOS.RadarDetection.Action` (enum)
- `WorkOS.RadarDetection.AuthMethod` (enum)
- `WorkOS.RadarDetection.ChallengeType` (enum)
- `WorkOS.RadarDetection.Control` (enum)
- `WorkOS.RadarDetection.Location` (struct)
- `WorkOS.RadarDetection.Object` (enum)
- `WorkOS.RadarDetection.Verdict` (enum)
- `WorkOS.RadarDetectionEvidence` (struct)
- `WorkOS.RadarDetectionEvidence.Control` (enum)
- `WorkOS.RadarDetectionEvidence.Details` (enum)
- `WorkOS.SsoTokenResponse` (struct)
- `WorkOS.SsoTokenResponse.OauthTokens` (struct)
- `WorkOS.SsoTokenResponse.TokenType` (enum)
- `WorkOS.UserOrganizationMembershipBaseWithUserList` (struct)
- `WorkOS.UserOrganizationMembershipBaseWithUserList.ListMetadata` (struct)
- `WorkOS.UserOrganizationMembershipBaseWithUserList.Object` (enum)
- `WorkOS.UserOrganizationMembershipList` (struct)
- `WorkOS.UserOrganizationMembershipList.ListMetadata` (struct)
- `WorkOS.UserOrganizationMembershipList.Object` (enum)
- `WorkOS.UserRoleAssignmentList` (struct)
- `WorkOS.UserRoleAssignmentList.ListMetadata` (struct)
- `WorkOS.UserRoleAssignmentList.Object` (enum)
- `WorkOS.VaultObject` (struct)
- `WorkOS.VaultObjectWithoutValue` (struct)

### WorkOS_Types_1

- `WorkOS` (enum)
- `WorkOS.Actor` (struct)
- `WorkOS.AgentBlueprint` (struct)
- `WorkOS.AgentBlueprint.AllowedAuthMethods` (enum)
- `WorkOS.AgentBlueprint.Connectors` (struct)
- `WorkOS.AgentBlueprint.Connectors.ConnectionOwner` (enum)
- `WorkOS.AgentBlueprint.InvocableAs` (struct)
- `WorkOS.AgentBlueprint.InvocableAs.InstanceTypes` (enum)
- `WorkOS.AgentBlueprint.InvocableBy` (struct)
- `WorkOS.AgentBlueprint.Object` (enum)
- `WorkOS.AgentBlueprint.PermissionsEnforcement` (enum)
- `WorkOS.AgentBlueprint.ScopedPermissions` (struct)
- `WorkOS.AgentBlueprint.ScopedPermissions.InstanceTypes` (enum)
- `WorkOS.AgentBlueprint.SessionSettings` (struct)
- `WorkOS.AgentCredentialValidation` (struct)
- `WorkOS.AgentInstance` (struct)
- `WorkOS.AgentInstance.Object` (enum)
- `WorkOS.AgentInstance.TypeValue` (enum)
- `WorkOS.AgentInstanceSession` (struct)
- `WorkOS.AgentInstanceSession.Object` (enum)
- `WorkOS.AgentInstanceSession.Status` (enum)
- `WorkOS.AgentRegistration` (struct)
- `WorkOS.AgentRegistration.AgentIdentity` (struct)
- `WorkOS.AgentRegistration.Claim` (struct)
- `WorkOS.AgentRegistration.Claim.ClaimCompletion` (struct)
- `WorkOS.AgentRegistration.Kind` (enum)
- `WorkOS.AgentRegistration.Status` (enum)
- `WorkOS.AgentToken` (struct)
- `WorkOS.AgentToken.TokenType` (enum)
- `WorkOS.AgentTokenValidation` (struct)
- `WorkOS.AgentTokenValidation.Valid` (enum)
- `WorkOS.Alternatives` (struct)
- `WorkOS.Alternatives.Buffer` (typealias)
- `WorkOS.Alternatives.Failure` (typealias)
- `WorkOS.Alternatives.Input` (typealias)
- `WorkOS.ApiKey` (struct)
- `WorkOS.ApiKey.Object` (enum)
- `WorkOS.ApiKey.Owner` (enum)
- `WorkOS.ApiKey.Owner.Organization` (struct)
- `WorkOS.ApiKey.Owner.Organization.TypeValue` (enum)
- `WorkOS.ApiKey.Owner.User` (struct)
- `WorkOS.ApiKey.Owner.User.TypeValue` (enum)
- `WorkOS.ApiKeyInstallation` (struct)
- `WorkOS.ApiKeyValidationResponse` (struct)
- `WorkOS.AuditLogAction` (struct)
- `WorkOS.AuditLogAction.Object` (enum)
- `WorkOS.AuditLogConfiguration` (struct)
- `WorkOS.AuditLogConfiguration.LogStream` (struct)
- `WorkOS.AuditLogConfiguration.LogStream.State` (enum)
- `WorkOS.AuditLogConfiguration.LogStream.TypeValue` (enum)
- `WorkOS.AuditLogConfiguration.State` (enum)
- `WorkOS.AuditLogEvent` (struct)
- `WorkOS.AuditLogEvent.Metadata` (enum)
- `WorkOS.AuditLogEventActor` (struct)
- `WorkOS.AuditLogEventActor.Metadata` (enum)
- `WorkOS.AuditLogEventContext` (struct)
- `WorkOS.AuditLogEventCreateResponse` (struct)
- `WorkOS.AuditLogEventTarget` (struct)
- `WorkOS.AuditLogEventTarget.Metadata` (enum)
- `WorkOS.AuditLogExport` (struct)
- `WorkOS.AuditLogExport.Object` (enum)
- `WorkOS.AuditLogExport.State` (enum)
- `WorkOS.AuditLogSchema` (struct)
- `WorkOS.AuditLogSchema.Actor` (struct)
- `WorkOS.AuditLogSchema.Object` (enum)
- `WorkOS.AuditLogSchema.Targets` (struct)
- `WorkOS.AuditLogSchemaActor` (struct)
- `WorkOS.AuditLogSchemaTarget` (struct)
- `WorkOS.AuditLogsRetention` (struct)
- `WorkOS.AuthenticateResponse` (struct)
- `WorkOS.AuthenticateResponse.AuthenticationMethod` (enum)
- `WorkOS.AuthenticateResponse.Impersonator` (struct)
- `WorkOS.AuthenticateResponse.OauthTokens` (struct)
- `WorkOS.AuthenticationChallenge` (struct)
- `WorkOS.AuthenticationChallenge.Object` (enum)
- `WorkOS.AuthenticationChallengeVerifyResponse` (struct)
- `WorkOS.AuthenticationFactor` (struct)
- `WorkOS.AuthenticationFactor.Object` (enum)
- `WorkOS.AuthenticationFactor.Sms` (struct)
- `WorkOS.AuthenticationFactor.Totp` (struct)
- `WorkOS.AuthenticationFactor.TypeValue` (enum)
- `WorkOS.AuthenticationFactorEnrolled` (struct)
- `WorkOS.AuthenticationFactorEnrolled.Object` (enum)
- `WorkOS.AuthenticationFactorEnrolled.Sms` (struct)
- `WorkOS.AuthenticationFactorEnrolled.Totp` (struct)
- `WorkOS.AuthenticationFactorEnrolled.TypeValue` (enum)
- `WorkOS.AuthkitOauthResource` (struct)
- `WorkOS.AuthkitOauthResource.Object` (enum)
- `WorkOS.AuthorizationCheck` (struct)
- `WorkOS.AuthorizationPermission` (struct)
- `WorkOS.AuthorizationPermission.Object` (enum)
- `WorkOS.AuthorizationPermissionList` (struct)
- `WorkOS.AuthorizationPermissionList.ListMetadata` (struct)
- `WorkOS.AuthorizationPermissionList.Object` (enum)
- `WorkOS.AuthorizationResource` (struct)
- `WorkOS.AuthorizationResource.Object` (enum)
- `WorkOS.AuthorizationResourceList` (struct)
- `WorkOS.AuthorizationResourceList.ListMetadata` (struct)
- `WorkOS.AuthorizationResourceList.Object` (enum)
- `WorkOS.AuthorizedConnectApplicationList` (struct)
- `WorkOS.AuthorizedConnectApplicationList.Data` (struct)
- `WorkOS.AuthorizedConnectApplicationList.Data.Object` (enum)
- `WorkOS.AuthorizedConnectApplicationList.ListMetadata` (struct)
- `WorkOS.AuthorizedConnectApplicationList.Object` (enum)
- `WorkOS.ClaimViewResponse` (struct)
- `WorkOS.ClaimViewResponse.AgentClient` (struct)
- `WorkOS.ClaimViewResponse.AgentProfiles` (struct)
- `WorkOS.ClaimViewResponse.AgentProfiles.PermissionsEnforcement` (enum)
- `WorkOS.ClaimViewResponse.Organization` (struct)
- `WorkOS.ClaimViewResponse.Organizations` (struct)
- `WorkOS.ClaimViewResponse.Resource` (struct)
- `WorkOS.ClaimViewResponse.Status` (enum)
- `WorkOS.ClientApiTokenResponse` (struct)
- `WorkOS.ConnectApplication` (struct)
- `WorkOS.ConnectApplication.ApplicationType` (enum)
- `WorkOS.ConnectApplication.Object` (enum)
- `WorkOS.ConnectApplication.RedirectUris` (struct)
- `WorkOS.ConnectApplicationList` (struct)
- `WorkOS.ConnectApplicationList.ListMetadata` (struct)
- `WorkOS.ConnectApplicationList.Object` (enum)
- `WorkOS.ConnectedAccount` (struct)
- `WorkOS.ConnectedAccount.AuthMethod` (enum)
- `WorkOS.ConnectedAccount.ConnectionRole` (enum)
- `WorkOS.ConnectedAccount.Object` (enum)
- `WorkOS.ConnectedAccount.State` (enum)
- `WorkOS.ConnectedAccount.StateReason` (enum)
- `WorkOS.ConnectedAccount.Warnings` (struct)
- `WorkOS.ConnectedAccount.Warnings.Code` (enum)
- `WorkOS.Connection` (struct)
- `WorkOS.Connection.ConnectionType` (enum)
- `WorkOS.Connection.Domains` (struct)
- `WorkOS.Connection.Domains.Object` (enum)
- `WorkOS.Connection.Object` (enum)
- `WorkOS.Connection.State` (enum)
- `WorkOS.Connection.Status` (enum)
- `WorkOS.ConnectionList` (struct)
- `WorkOS.ConnectionList.ListMetadata` (struct)
- `WorkOS.ConnectionList.Object` (enum)
- `WorkOS.CorsOriginResponse` (struct)
- `WorkOS.CorsOriginResponse.Object` (enum)
- `WorkOS.CreateConnectionAttributeMaps` (struct)
- `WorkOS.CreateConnectionKeyPair` (struct)
- `WorkOS.CreateConnectionOidcOptions` (struct)
- `WorkOS.CreateConnectionOidcOptions.IdTokenSignatureAlgorithm` (enum)
- `WorkOS.CreateConnectionOidcOptions.TokenAuthenticationMethod` (enum)
- `WorkOS.CreateConnectionSamlOptions` (struct)
- `WorkOS.CreateConnectionStandardAttributes` (struct)
- `WorkOS.CreateDataKeyResponse` (struct)
- `WorkOS.CreateM2MApplication` (struct)
- `WorkOS.CreateM2MApplication.ApplicationType` (enum)
- `WorkOS.CreateOAuthApplication` (struct)
- `WorkOS.CreateOAuthApplication.ApplicationType` (enum)
- `WorkOS.CustomProviderDefinition` (struct)
- `WorkOS.CustomProviderDefinition.AuthenticateVia` (enum)
- `WorkOS.DataIntegration` (struct)
- `WorkOS.DataIntegration.AuthMethods` (enum)
- `WorkOS.DataIntegration.Credentials` (struct)
- `WorkOS.DataIntegration.Credentials.TypeValue` (enum)
- `WorkOS.DataIntegration.CustomProvider` (struct)
- `WorkOS.DataIntegration.CustomProvider.AuthenticateVia` (enum)
- `WorkOS.DataIntegration.Installation` (struct)
- `WorkOS.DataIntegration.Installation.ConnectionRole` (enum)
- `WorkOS.DataIntegration.Object` (enum)
- `WorkOS.DataIntegration.Ownership` (enum)
- `WorkOS.DataIntegration.State` (enum)
- `WorkOS.DataIntegrationAccessTokenResponse` (enum)
- `WorkOS.DataIntegrationAccessTokenResponse.AccessToken` (struct)
- `WorkOS.DataIntegrationAccessTokenResponse.AccessToken.AccessTokenValue` (struct)
- `WorkOS.DataIntegrationAccessTokenResponse.AccessToken.AccessTokenValue.Object` (enum)
- `WorkOS.DataIntegrationAccessTokenResponse.AccessToken.Active` (enum)
- `WorkOS.DataIntegrationAccessTokenResponse.Error` (struct)
- `WorkOS.DataIntegrationAccessTokenResponse.Error.Active` (enum)
- `WorkOS.DataIntegrationAccessTokenResponse.Error.ErrorValue` (enum)
- `WorkOS.DataIntegrationAuthorizeUrlResponse` (struct)
- `WorkOS.DataIntegrationConfigurationListResponse` (struct)
- `WorkOS.DataIntegrationConfigurationListResponse.Object` (enum)
- `WorkOS.DataIntegrationConfigurationResponse` (struct)
- `WorkOS.DataIntegrationConfigurationResponse.Object` (enum)
- `WorkOS.DataIntegrationCredentials` (struct)
- `WorkOS.DataIntegrationCredentials.CredentialsType` (enum)
- `WorkOS.DataIntegrationCredentialsInput` (struct)
- `WorkOS.DataIntegrationCredentialsInput.TypeValue` (enum)
- `WorkOS.DataIntegrationCredentialsResponse` (enum)
- `WorkOS.DataIntegrationCredentialsResponse.Credential` (struct)
- `WorkOS.DataIntegrationCredentialsResponse.Credential.Active` (enum)
- `WorkOS.DataIntegrationCredentialsResponse.Error` (struct)
- `WorkOS.DataIntegrationCredentialsResponse.Error.Active` (enum)
- `WorkOS.DataIntegrationCredentialsResponse.Error.ErrorValue` (enum)
- `WorkOS.DataIntegrationFinishConnectionResponse` (struct)
- `WorkOS.DataIntegrationList` (struct)
- `WorkOS.DataIntegrationList.ListMetadata` (struct)
- `WorkOS.DataIntegrationList.Object` (enum)
- `WorkOS.DataIntegrationVendedCredential` (enum)
- `WorkOS.DataIntegrationVendedCredential.ApiKey` (struct)
- `WorkOS.DataIntegrationVendedCredential.ApiKey.AuthMethod` (enum)
- `WorkOS.DataIntegrationVendedCredential.ApiKey.Object` (enum)
- `WorkOS.DataIntegrationVendedCredential.ClientCredentials` (struct)
- `WorkOS.DataIntegrationVendedCredential.ClientCredentials.AuthMethod` (enum)
- `WorkOS.DataIntegrationVendedCredential.ClientCredentials.Object` (enum)
- `WorkOS.DataIntegrationVendedCredential.Oauth` (struct)
- `WorkOS.DataIntegrationVendedCredential.Oauth.AuthMethod` (enum)
- `WorkOS.DataIntegrationVendedCredential.Oauth.Object` (enum)
- `WorkOS.DataIntegrationsListResponse` (struct)
- `WorkOS.DataIntegrationsListResponse.Data` (struct)
- `WorkOS.DataIntegrationsListResponse.Data.AuthMethods` (enum)
- `WorkOS.DataIntegrationsListResponse.Data.ConnectedAccount` (struct)
- `WorkOS.DataIntegrationsListResponse.Data.ConnectedAccount.AuthMethod` (enum)
- `WorkOS.DataIntegrationsListResponse.Data.ConnectedAccount.ConnectionRole` (enum)
- `WorkOS.DataIntegrationsListResponse.Data.ConnectedAccount.Object` (enum)
- `WorkOS.DataIntegrationsListResponse.Data.ConnectedAccount.State` (enum)
- `WorkOS.DataIntegrationsListResponse.Data.ConnectedAccount.StateReason` (enum)
- `WorkOS.DataIntegrationsListResponse.Data.ConnectedAccount.Warnings` (struct)
- `WorkOS.DataIntegrationsListResponse.Data.ConnectedAccount.Warnings.Code` (enum)
- `WorkOS.DataIntegrationsListResponse.Data.ConnectedAccounts` (struct)
- `WorkOS.DataIntegrationsListResponse.Data.ConnectedAccounts.AuthMethod` (enum)
- `WorkOS.DataIntegrationsListResponse.Data.ConnectedAccounts.ConnectionRole` (enum)
- `WorkOS.DataIntegrationsListResponse.Data.ConnectedAccounts.Object` (enum)
- `WorkOS.DataIntegrationsListResponse.Data.ConnectedAccounts.State` (enum)
- `WorkOS.DataIntegrationsListResponse.Data.ConnectedAccounts.StateReason` (enum)
- `WorkOS.DataIntegrationsListResponse.Data.ConnectedAccounts.Warnings` (struct)
- `WorkOS.DataIntegrationsListResponse.Data.ConnectedAccounts.Warnings.Code` (enum)
- `WorkOS.DataIntegrationsListResponse.Data.ConnectionOwner` (enum)
- `WorkOS.DataIntegrationsListResponse.Data.Object` (enum)
- `WorkOS.DataIntegrationsListResponse.Data.Ownership` (enum)
- `WorkOS.DataIntegrationsListResponse.Object` (enum)
- `WorkOS.DecryptResponse` (struct)
- `WorkOS.DeleteVaultKeyResponse` (struct)
- `WorkOS.DeleteVaultObjectResponse` (struct)
- `WorkOS.DeviceAuthorizationResponse` (struct)
- `WorkOS.Directory` (struct)
- `WorkOS.Directory.Metadata` (struct)
- `WorkOS.Directory.Metadata.Users` (struct)
- `WorkOS.Directory.Object` (enum)
- `WorkOS.Directory.State` (enum)
- `WorkOS.Directory.TypeValue` (enum)
- `WorkOS.DirectoryGroup` (struct)
- `WorkOS.DirectoryGroup.Object` (enum)
- `WorkOS.DirectoryGroupList` (struct)
- `WorkOS.DirectoryGroupList.ListMetadata` (struct)
- `WorkOS.DirectoryGroupList.Object` (enum)
- `WorkOS.DirectoryList` (struct)
- `WorkOS.DirectoryList.ListMetadata` (struct)
- `WorkOS.DirectoryList.Object` (enum)
- `WorkOS.DirectorySyncResponse` (struct)
- `WorkOS.DirectorySyncResponse.Status` (enum)
- `WorkOS.DirectoryUser` (struct)
- `WorkOS.DirectoryUser.Emails` (struct)
- `WorkOS.DirectoryUser.Object` (enum)
- `WorkOS.DirectoryUser.State` (enum)
- `WorkOS.DirectoryUserList` (struct)
- `WorkOS.DirectoryUserList.ListMetadata` (struct)
- `WorkOS.DirectoryUserList.Object` (enum)
- `WorkOS.DirectoryUserWithGroups` (struct)
- `WorkOS.DirectoryUserWithGroups.Emails` (struct)
- `WorkOS.DirectoryUserWithGroups.Object` (enum)
- `WorkOS.DirectoryUserWithGroups.State` (enum)
- `WorkOS.EmailChange` (struct)
- `WorkOS.EmailChange.Object` (enum)
- `WorkOS.EmailVerification` (struct)
- `WorkOS.EmailVerification.Object` (enum)
- `WorkOS.EventContext` (struct)
- `WorkOS.EventContext.GoogleAnalyticsSessions` (struct)
- `WorkOS.EventContextActor` (struct)
- `WorkOS.EventContextActor.Source` (enum)
- `WorkOS.ExternalAuthCompleteResponse` (struct)
- `WorkOS.Flag` (struct)
- `WorkOS.Flag.Object` (enum)
- `WorkOS.Flag.Owner` (struct)
- `WorkOS.FlagList` (struct)
- `WorkOS.FlagList.ListMetadata` (struct)
- `WorkOS.FlagList.Object` (enum)
- `WorkOS.FlagRule` (struct)
- `WorkOS.FlagRule.Object` (enum)
- `WorkOS.FlagRule.ValueType` (enum)
- `WorkOS.FlagTarget` (enum)
- `WorkOS.FlagTarget.RuleId` (struct)
- `WorkOS.FlagTarget.RuleId.Object` (enum)
- `WorkOS.FlagTarget.ValueType` (struct)
- `WorkOS.FlagTarget.ValueType.Object` (enum)
- `WorkOS.FlagTarget.ValueType.ValueTypeValue` (enum)
- `WorkOS.Group` (struct)
- `WorkOS.Group.Object` (enum)
- `WorkOS.GroupList` (struct)
- `WorkOS.GroupList.ListMetadata` (struct)
- `WorkOS.GroupList.Object` (enum)
- `WorkOS.GroupRoleAssignment` (struct)
- `WorkOS.GroupRoleAssignment.Object` (enum)
- `WorkOS.GroupRoleAssignment.Resource` (struct)
- `WorkOS.IssuerTrust` (struct)
- `WorkOS.IssuerTrust.Object` (enum)
- `WorkOS.IssuerTrust.TypeValue` (enum)
- `WorkOS.IssuerTrustList` (struct)
- `WorkOS.IssuerTrustList.ListMetadata` (struct)
- `WorkOS.IssuerTrustList.Object` (enum)
- `WorkOS.ItContact` (struct)
- `WorkOS.ItContact.Object` (enum)
- `WorkOS.ItContactList` (struct)
- `WorkOS.ItContactList.ListMetadata` (struct)
- `WorkOS.ItContactList.Object` (enum)
- `WorkOS.Joined` (struct)
- `WorkOS.Joined.Fields` (struct)
- `WorkOS.Joined.Fields.Buffer` (typealias)
- `WorkOS.Joined.Fields.Failure` (typealias)
- `WorkOS.Joined.Fields.Input` (typealias)
- `WorkOS.Joined.Fields.Output` (typealias)
- `WorkOS.JwksResponse` (struct)
- `WorkOS.JwksResponse.Keys` (struct)
- `WorkOS.JwksResponse.Keys.Alg` (enum)
- `WorkOS.JwksResponse.Keys.Kty` (enum)
- `WorkOS.JwksResponse.Keys.Use` (enum)
- `WorkOS.JwtTemplate` (struct)
- `WorkOS.JwtTemplate.Object` (enum)
- `WorkOS.ListMetadata` (struct)
- `WorkOS.LogoutUri` (struct)
- `WorkOS.LogoutUri.Object` (enum)
- `WorkOS.MagicAuth` (struct)
- `WorkOS.MagicAuth.Object` (enum)
- `WorkOS.NewConnectApplicationSecret` (struct)
- `WorkOS.NewConnectApplicationSecret.Object` (enum)
- `WorkOS.Organization` (struct)
- `WorkOS.Organization.Domains` (struct)
- `WorkOS.Organization.Domains.Object` (enum)
- `WorkOS.Organization.Domains.State` (enum)
- `WorkOS.Organization.Domains.VerificationStrategy` (enum)
- `WorkOS.Organization.Object` (enum)
- `WorkOS.OrganizationApiKey` (struct)
- `WorkOS.OrganizationApiKey.Object` (enum)
- `WorkOS.OrganizationApiKey.Owner` (struct)
- `WorkOS.OrganizationApiKey.Owner.TypeValue` (enum)
- `WorkOS.OrganizationApiKeyList` (struct)
- `WorkOS.OrganizationApiKeyList.ListMetadata` (struct)
- `WorkOS.OrganizationApiKeyList.Object` (enum)
- `WorkOS.OrganizationApiKeyWithValue` (struct)
- `WorkOS.OrganizationApiKeyWithValue.Object` (enum)
- `WorkOS.OrganizationApiKeyWithValue.Owner` (struct)
- `WorkOS.OrganizationApiKeyWithValue.Owner.TypeValue` (enum)
- `WorkOS.OrganizationAuthorizedConnectApplicationList` (struct)
- `WorkOS.OrganizationAuthorizedConnectApplicationList.Data` (struct)
- `WorkOS.OrganizationAuthorizedConnectApplicationList.Data.Object` (enum)
- `WorkOS.OrganizationAuthorizedConnectApplicationList.ListMetadata` (struct)
- `WorkOS.OrganizationAuthorizedConnectApplicationList.Object` (enum)
- `WorkOS.OrganizationDomainData` (struct)
- `WorkOS.OrganizationDomainData.State` (enum)
- `WorkOS.OrganizationDomainStandAlone` (struct)
- `WorkOS.OrganizationDomainStandAlone.Object` (enum)
- `WorkOS.OrganizationDomainStandAlone.State` (enum)
- `WorkOS.OrganizationDomainStandAlone.VerificationStrategy` (enum)
- `WorkOS.OrganizationList` (struct)
- `WorkOS.OrganizationList.ListMetadata` (struct)
- `WorkOS.OrganizationList.Object` (enum)
- `WorkOS.PasswordReset` (struct)
- `WorkOS.PasswordReset.Object` (enum)
- `WorkOS.PatchConnectionAttributeMaps` (struct)
- `WorkOS.PatchConnectionOidcOptions` (struct)
- `WorkOS.PatchConnectionOidcOptions.IdTokenSignatureAlgorithm` (enum)
- `WorkOS.PatchConnectionOidcOptions.TokenAuthenticationMethod` (enum)
- `WorkOS.PatchConnectionSamlOptions` (struct)
- `WorkOS.PatchConnectionStandardAttributes` (struct)
- `WorkOS.PatchRoleAssignmentEntry` (struct)
- `WorkOS.PipesConnectedAccount` (struct)
- `WorkOS.PipesConnectedAccount.AuthMethod` (enum)
- `WorkOS.PipesConnectedAccount.ConnectionRole` (enum)
- `WorkOS.PipesConnectedAccount.Object` (enum)
- `WorkOS.PipesConnectedAccount.State` (enum)
- `WorkOS.PipesConnectedAccount.StateReason` (enum)
- `WorkOS.PortalLinkResponse` (struct)
- `WorkOS.Profile` (struct)
- `WorkOS.Profile.ConnectionType` (enum)
- `WorkOS.Profile.Object` (enum)
- `WorkOS.ProtectedResource` (struct)
- `WorkOS.ProtectedResource.Kind` (enum)
- `WorkOS.ProtectedResource.Object` (enum)
- `WorkOS.ProtectedResourceList` (struct)
- `WorkOS.ProtectedResourceList.ListMetadata` (struct)
- `WorkOS.ProtectedResourceList.Object` (enum)
- `WorkOS.ProtectedResourcePermission` (struct)
- `WorkOS.ProtectedResourcePermission.Kind` (enum)
- `WorkOS.ProtectedResourcePermission.Object` (enum)
- `WorkOS.ProtectedResourcePermissionList` (struct)
- `WorkOS.ProtectedResourcePermissionList.ListMetadata` (struct)
- `WorkOS.ProtectedResourcePermissionList.Object` (enum)
- `WorkOS.RadarChallenge` (struct)
- `WorkOS.RadarChallenge.Object` (enum)
- `WorkOS.RadarChallenge.TypeValue` (enum)
- `WorkOS.RadarDetectionAllowedBy` (struct)
- `WorkOS.RadarDetectionBotDetectionDetails` (struct)
- `WorkOS.RadarDetectionBotDetectionDetails.BrowserSignals` (enum)
- `WorkOS.RadarDetectionBotDetectionDetails.DecidedBy` (enum)
- `WorkOS.RadarDetectionBotDetectionDetails.EmailPattern` (enum)
- `WorkOS.RadarDetectionBotDetectionDetails.IpRisk` (enum)
- `WorkOS.RadarDetectionBotDetectionSignal` (struct)
- `WorkOS.RadarDetectionBotDetectionSignal.Action` (enum)
- `WorkOS.RadarDetectionBotDetectionSignal.Signal` (enum)
- `WorkOS.RadarDetectionBruteForceAttackDetails` (struct)
- `WorkOS.RadarDetectionBruteForceAttackDetails.MatchedOn` (enum)
- `WorkOS.RadarDetectionDomainProtectionsDetails` (struct)
- `WorkOS.RadarDetectionDomainSignUps` (struct)
- `WorkOS.RadarDetectionImpossibleTravelDetails` (struct)
- `WorkOS.RadarDetectionIpSignUps` (struct)
- `WorkOS.RadarDetectionList` (struct)
- `WorkOS.RadarDetectionList.Action` (enum)
- `WorkOS.RadarDetectionList.TypeValue` (enum)
- `WorkOS.RadarDetectionPreviousAttempt` (struct)
- `WorkOS.RadarDetectionPreviousAttempt.Location` (struct)
- `WorkOS.RadarDetectionRepeatSignUpDetails` (enum)
- `WorkOS.RadarDetectionRepeatSignUpDetails.Email` (struct)
- `WorkOS.RadarDetectionRepeatSignUpDetails.Email.MatchedOn` (enum)
- `WorkOS.RadarDetectionRepeatSignUpDetails.NormalizedEmail` (struct)
- `WorkOS.RadarDetectionRepeatSignUpDetails.NormalizedEmail.MatchedOn` (enum)
- `WorkOS.RadarDetectionRestrictionDetails` (enum)
- `WorkOS.RadarDetectionRestrictionDetails.BlockedTld` (struct)
- `WorkOS.RadarDetectionRestrictionDetails.BlockedTld.TypeValue` (enum)
- `WorkOS.RadarDetectionRestrictionDetails.List` (struct)
- `WorkOS.RadarDetectionRestrictionDetails.List.TypeValue` (enum)
- `WorkOS.RadarDetectionRestrictionDetails.SignUp` (struct)
- `WorkOS.RadarDetectionRestrictionDetails.SignUp.TypeValue` (enum)
- `WorkOS.RadarDetectionRestrictionDetails.SmsSignIn` (struct)
- `WorkOS.RadarDetectionRestrictionDetails.SmsSignIn.Trigger` (enum)
- `WorkOS.RadarDetectionRestrictionDetails.SmsSignIn.TypeValue` (enum)
- `WorkOS.RadarDetectionStaleAccountDetails` (struct)
- `WorkOS.RadarDetectionUnrecognizedDeviceDetails` (struct)
- `WorkOS.RadarListEntryAlreadyPresentResponse` (struct)
- `WorkOS.RadarStandaloneResponse` (struct)
- `WorkOS.RadarStandaloneResponse.BlocklistType` (enum)
- `WorkOS.RadarStandaloneResponse.Control` (enum)
- `WorkOS.RadarStandaloneResponse.Verdict` (enum)
- `WorkOS.RedirectUri` (struct)
- `WorkOS.RedirectUri.Object` (enum)
- `WorkOS.RedirectUriInput` (struct)
- `WorkOS.ReplaceGroupRoleAssignmentEntry` (struct)
- `WorkOS.ResetPasswordResponse` (struct)
- `WorkOS.Role` (struct)
- `WorkOS.Role.Object` (enum)
- `WorkOS.Role.TypeValue` (enum)
- `WorkOS.RoleList` (struct)
- `WorkOS.RoleList.Object` (enum)
- `WorkOS.SamlIdpSigningCertificate` (struct)
- `WorkOS.SamlIdpSigningCertificate.Object` (enum)
- `WorkOS.SamlIdpSigningCertificateList` (struct)
- `WorkOS.SamlIdpSigningCertificateList.Object` (enum)
- `WorkOS.SamlSpEncryptionCertificate` (struct)
- `WorkOS.SamlSpEncryptionCertificate.Object` (enum)
- `WorkOS.SamlSpEncryptionCertificateList` (struct)
- `WorkOS.SamlSpEncryptionCertificateList.Object` (enum)
- `WorkOS.SamlSpSigningCertificate` (struct)
- `WorkOS.SamlSpSigningCertificate.Object` (enum)
- `WorkOS.SendRadarSmsChallengeResponse` (struct)
- `WorkOS.SendVerificationEmailResponse` (struct)
- `WorkOS.SlimRole` (struct)
- `WorkOS.SsoAuthorizeUrlResponse` (struct)
- `WorkOS.SsoLogoutAuthorizeResponse` (struct)
- `WorkOS.Team` (struct)
- `WorkOS.Team.Object` (enum)
- `WorkOS.Team.ProductionState` (enum)
- `WorkOS.UpdateAuditLogsRetention` (enum)
- `WorkOS.UpdateAuditLogsRetention.RetentionPeriod` (struct)
- `WorkOS.UpdateAuditLogsRetention.RetentionPeriod.RetentionPeriodValue` (enum)
- `WorkOS.UpdateAuditLogsRetention.RetentionPeriodInDays` (struct)
- `WorkOS.UpdateCustomProviderDefinition` (struct)
- `WorkOS.UpdateCustomProviderDefinition.AuthenticateVia` (enum)
- `WorkOS.UpdateVaultKeyResponse` (struct)
- `WorkOS.User` (struct)
- `WorkOS.User.Object` (enum)
- `WorkOS.UserApiKey` (struct)
- `WorkOS.UserApiKey.Object` (enum)
- `WorkOS.UserApiKey.Owner` (struct)
- `WorkOS.UserApiKey.Owner.TypeValue` (enum)
- `WorkOS.UserApiKeyList` (struct)
- `WorkOS.UserApiKeyList.ListMetadata` (struct)
- `WorkOS.UserApiKeyList.Object` (enum)
- `WorkOS.UserApiKeyWithValue` (struct)
- `WorkOS.UserApiKeyWithValue.Object` (enum)
- `WorkOS.UserApiKeyWithValue.Owner` (struct)
- `WorkOS.UserApiKeyWithValue.Owner.TypeValue` (enum)
- `WorkOS.UserAuthenticationFactorEnrollResponse` (struct)
- `WorkOS.UserAuthenticationFactorList` (struct)
- `WorkOS.UserAuthenticationFactorList.ListMetadata` (struct)
- `WorkOS.UserAuthenticationFactorList.Object` (enum)
- `WorkOS.UserConsentOption` (struct)
- `WorkOS.UserConsentOption.Choices` (struct)
- `WorkOS.UserConsentOption.TypeValue` (enum)
- `WorkOS.UserInvite` (struct)
- `WorkOS.UserInvite.Object` (enum)
- `WorkOS.UserInvite.State` (enum)
- `WorkOS.UserInviteList` (struct)
- `WorkOS.UserInviteList.ListMetadata` (struct)
- `WorkOS.UserInviteList.Object` (enum)
- `WorkOS.UserList` (struct)
- `WorkOS.UserList.ListMetadata` (struct)
- `WorkOS.UserList.Object` (enum)
- `WorkOS.UserObject` (struct)
- `WorkOS.UserOrganizationMembership` (struct)
- `WorkOS.UserOrganizationMembership.Object` (enum)
- `WorkOS.UserOrganizationMembership.Status` (enum)
- `WorkOS.UserOrganizationMembershipBaseList` (struct)
- `WorkOS.UserOrganizationMembershipBaseList.Data` (struct)
- `WorkOS.UserOrganizationMembershipBaseList.Data.Object` (enum)
- `WorkOS.UserOrganizationMembershipBaseList.Data.Status` (enum)
- `WorkOS.UserOrganizationMembershipBaseList.ListMetadata` (struct)
- `WorkOS.UserOrganizationMembershipBaseList.Object` (enum)
- `WorkOS.UserOrganizationMembershipBaseWithUser` (struct)
- `WorkOS.UserOrganizationMembershipBaseWithUser.Object` (enum)
- `WorkOS.UserOrganizationMembershipBaseWithUser.Status` (enum)
- `WorkOS.UserRoleAssignment` (struct)
- `WorkOS.UserRoleAssignment.Object` (enum)
- `WorkOS.UserRoleAssignment.Resource` (struct)
- `WorkOS.UserRoleAssignment.Source` (struct)
- `WorkOS.UserRoleAssignment.Source.Group` (struct)
- `WorkOS.UserRoleAssignment.Source.TypeValue` (enum)
- `WorkOS.VaultKey` (struct)
- `WorkOS.VaultKey.Provider` (enum)
- `WorkOS.VaultKeyListResponse` (struct)
- `WorkOS.VaultKeyRotation` (struct)
- `WorkOS.VaultKeySummary` (struct)
- `WorkOS.VaultKeySummary.Provider` (enum)
- `WorkOS.VaultObjectList` (struct)
- `WorkOS.VaultObjectMetadata` (struct)
- `WorkOS.VaultObjectSummary` (struct)
- `WorkOS.VaultObjectVersion` (struct)
- `WorkOS.VerifyEmailResponse` (struct)
- `WorkOS.VersionListResponse` (struct)
- `WorkOS.Waitlist` (struct)
- `WorkOS.Waitlist.Object` (enum)
- `WorkOS.WaitlistEntry` (struct)
- `WorkOS.WaitlistEntry.Object` (enum)
- `WorkOS.WaitlistEntry.State` (enum)
- `WorkOS.WaitlistUser` (struct)
- `WorkOS.WaitlistUser.Object` (enum)
- `WorkOS.WaitlistUser.State` (enum)
- `WorkOS.WebhookEndpoint` (struct)
- `WorkOS.WebhookEndpoint.Object` (enum)
- `WorkOS.WebhookEndpoint.Status` (enum)
- `WorkOS.WebhookEndpointList` (struct)
- `WorkOS.WebhookEndpointList.ListMetadata` (struct)
- `WorkOS.WebhookEndpointList.Object` (enum)
- `WorkOS.WidgetSessionTokenResponse` (struct)

### WorkOS_Types_2

- `WorkOS.Event` (enum)
- `WorkOS.Event.ActionAuthenticationDenied` (struct)
- `WorkOS.Event.ActionAuthenticationDenied.Data` (struct)
- `WorkOS.Event.ActionAuthenticationDenied.Data.TypeValue` (enum)
- `WorkOS.Event.ActionAuthenticationDenied.Data.Verdict` (enum)
- `WorkOS.Event.ActionAuthenticationDenied.Event` (enum)
- `WorkOS.Event.ActionAuthenticationDenied.Object` (enum)
- `WorkOS.Event.ActionUserRegistrationDenied` (struct)
- `WorkOS.Event.ActionUserRegistrationDenied.Data` (struct)
- `WorkOS.Event.ActionUserRegistrationDenied.Data.TypeValue` (enum)
- `WorkOS.Event.ActionUserRegistrationDenied.Data.Verdict` (enum)
- `WorkOS.Event.ActionUserRegistrationDenied.Event` (enum)
- `WorkOS.Event.ActionUserRegistrationDenied.Object` (enum)
- `WorkOS.Event.AgentBlueprintCreated` (struct)
- `WorkOS.Event.AgentBlueprintCreated.Data` (struct)
- `WorkOS.Event.AgentBlueprintCreated.Data.AllowedAuthMethods` (enum)
- `WorkOS.Event.AgentBlueprintCreated.Data.Connectors` (struct)
- `WorkOS.Event.AgentBlueprintCreated.Data.Connectors.ConnectionOwner` (enum)
- `WorkOS.Event.AgentBlueprintCreated.Data.InvocableAs` (struct)
- `WorkOS.Event.AgentBlueprintCreated.Data.InvocableAs.InstanceTypes` (enum)
- `WorkOS.Event.AgentBlueprintCreated.Data.InvocableBy` (struct)
- `WorkOS.Event.AgentBlueprintCreated.Data.Object` (enum)
- `WorkOS.Event.AgentBlueprintCreated.Data.PermissionsEnforcement` (enum)
- `WorkOS.Event.AgentBlueprintCreated.Data.ScopedPermissions` (struct)
- `WorkOS.Event.AgentBlueprintCreated.Data.ScopedPermissions.InstanceTypes` (enum)
- `WorkOS.Event.AgentBlueprintCreated.Data.SessionSettings` (struct)
- `WorkOS.Event.AgentBlueprintCreated.Event` (enum)
- `WorkOS.Event.AgentBlueprintCreated.Object` (enum)
- `WorkOS.Event.AgentBlueprintDeleted` (struct)
- `WorkOS.Event.AgentBlueprintDeleted.Data` (struct)
- `WorkOS.Event.AgentBlueprintDeleted.Data.Object` (enum)
- `WorkOS.Event.AgentBlueprintDeleted.Event` (enum)
- `WorkOS.Event.AgentBlueprintDeleted.Object` (enum)
- `WorkOS.Event.AgentBlueprintUpdated` (struct)
- `WorkOS.Event.AgentBlueprintUpdated.Data` (struct)
- `WorkOS.Event.AgentBlueprintUpdated.Data.AllowedAuthMethods` (enum)
- `WorkOS.Event.AgentBlueprintUpdated.Data.Connectors` (struct)
- `WorkOS.Event.AgentBlueprintUpdated.Data.Connectors.ConnectionOwner` (enum)
- `WorkOS.Event.AgentBlueprintUpdated.Data.InvocableAs` (struct)
- `WorkOS.Event.AgentBlueprintUpdated.Data.InvocableAs.InstanceTypes` (enum)
- `WorkOS.Event.AgentBlueprintUpdated.Data.InvocableBy` (struct)
- `WorkOS.Event.AgentBlueprintUpdated.Data.Object` (enum)
- `WorkOS.Event.AgentBlueprintUpdated.Data.PermissionsEnforcement` (enum)
- `WorkOS.Event.AgentBlueprintUpdated.Data.ScopedPermissions` (struct)
- `WorkOS.Event.AgentBlueprintUpdated.Data.ScopedPermissions.InstanceTypes` (enum)
- `WorkOS.Event.AgentBlueprintUpdated.Data.SessionSettings` (struct)
- `WorkOS.Event.AgentBlueprintUpdated.Event` (enum)
- `WorkOS.Event.AgentBlueprintUpdated.Object` (enum)
- `WorkOS.Event.AgentIdentityDeleted` (struct)
- `WorkOS.Event.AgentIdentityDeleted.Data` (struct)
- `WorkOS.Event.AgentIdentityDeleted.Data.Object` (enum)
- `WorkOS.Event.AgentIdentityDeleted.Event` (enum)
- `WorkOS.Event.AgentIdentityDeleted.Object` (enum)
- `WorkOS.Event.AgentIdentityMerged` (struct)
- `WorkOS.Event.AgentIdentityMerged.Data` (struct)
- `WorkOS.Event.AgentIdentityMerged.Data.Object` (enum)
- `WorkOS.Event.AgentIdentityMerged.Event` (enum)
- `WorkOS.Event.AgentIdentityMerged.Object` (enum)
- `WorkOS.Event.AgentInstanceCreated` (struct)
- `WorkOS.Event.AgentInstanceCreated.Data` (struct)
- `WorkOS.Event.AgentInstanceCreated.Data.Object` (enum)
- `WorkOS.Event.AgentInstanceCreated.Data.TypeValue` (enum)
- `WorkOS.Event.AgentInstanceCreated.Event` (enum)
- `WorkOS.Event.AgentInstanceCreated.Object` (enum)
- `WorkOS.Event.AgentInstanceDeleted` (struct)
- `WorkOS.Event.AgentInstanceDeleted.Data` (struct)
- `WorkOS.Event.AgentInstanceDeleted.Data.Object` (enum)
- `WorkOS.Event.AgentInstanceDeleted.Data.TypeValue` (enum)
- `WorkOS.Event.AgentInstanceDeleted.Event` (enum)
- `WorkOS.Event.AgentInstanceDeleted.Object` (enum)
- `WorkOS.Event.AgentInstanceSessionCreated` (struct)
- `WorkOS.Event.AgentInstanceSessionCreated.Data` (struct)
- `WorkOS.Event.AgentInstanceSessionCreated.Data.Object` (enum)
- `WorkOS.Event.AgentInstanceSessionCreated.Event` (enum)
- `WorkOS.Event.AgentInstanceSessionCreated.Object` (enum)
- `WorkOS.Event.AgentInstanceSessionRevoked` (struct)
- `WorkOS.Event.AgentInstanceSessionRevoked.Data` (struct)
- `WorkOS.Event.AgentInstanceSessionRevoked.Data.Object` (enum)
- `WorkOS.Event.AgentInstanceSessionRevoked.Event` (enum)
- `WorkOS.Event.AgentInstanceSessionRevoked.Object` (enum)
- `WorkOS.Event.AgentRegistrationClaimAttemptCreated` (struct)
- `WorkOS.Event.AgentRegistrationClaimAttemptCreated.Data` (struct)
- `WorkOS.Event.AgentRegistrationClaimAttemptCreated.Data.Object` (enum)
- `WorkOS.Event.AgentRegistrationClaimAttemptCreated.Event` (enum)
- `WorkOS.Event.AgentRegistrationClaimAttemptCreated.Object` (enum)
- `WorkOS.Event.AgentRegistrationClaimCompleted` (struct)
- `WorkOS.Event.AgentRegistrationClaimCompleted.Data` (struct)
- `WorkOS.Event.AgentRegistrationClaimCompleted.Data.ClaimedBy` (struct)
- `WorkOS.Event.AgentRegistrationClaimCompleted.Data.ClaimedBy.OrganizationId` (enum)
- `WorkOS.Event.AgentRegistrationClaimCompleted.Data.Object` (enum)
- `WorkOS.Event.AgentRegistrationClaimCompleted.Event` (enum)
- `WorkOS.Event.AgentRegistrationClaimCompleted.Object` (enum)
- `WorkOS.Event.AgentRegistrationCreated` (struct)
- `WorkOS.Event.AgentRegistrationCreated.Data` (struct)
- `WorkOS.Event.AgentRegistrationCreated.Data.AgentIdentity` (struct)
- `WorkOS.Event.AgentRegistrationCreated.Data.AgentIdentity.Object` (enum)
- `WorkOS.Event.AgentRegistrationCreated.Data.AgentIdentity.UserlandUserId` (enum)
- `WorkOS.Event.AgentRegistrationCreated.Data.Kind` (enum)
- `WorkOS.Event.AgentRegistrationCreated.Data.Method` (enum)
- `WorkOS.Event.AgentRegistrationCreated.Data.Object` (enum)
- `WorkOS.Event.AgentRegistrationCreated.Data.Status` (enum)
- `WorkOS.Event.AgentRegistrationCreated.Event` (enum)
- `WorkOS.Event.AgentRegistrationCreated.Object` (enum)
- `WorkOS.Event.AgentRegistrationCredentialIssued` (struct)
- `WorkOS.Event.AgentRegistrationCredentialIssued.Data` (struct)
- `WorkOS.Event.AgentRegistrationCredentialIssued.Data.Detail` (enum)
- `WorkOS.Event.AgentRegistrationCredentialIssued.Data.Detail.AccessToken` (struct)
- `WorkOS.Event.AgentRegistrationCredentialIssued.Data.Detail.AccessToken.ExpiresAt` (enum)
- `WorkOS.Event.AgentRegistrationCredentialIssued.Data.Detail.AccessToken.Kind` (enum)
- `WorkOS.Event.AgentRegistrationCredentialIssued.Data.Detail.ApiKey` (struct)
- `WorkOS.Event.AgentRegistrationCredentialIssued.Data.Detail.ApiKey.Kind` (enum)
- `WorkOS.Event.AgentRegistrationCredentialIssued.Data.Object` (enum)
- `WorkOS.Event.AgentRegistrationCredentialIssued.Event` (enum)
- `WorkOS.Event.AgentRegistrationCredentialIssued.Object` (enum)
- `WorkOS.Event.AgentRegistrationDeleted` (struct)
- `WorkOS.Event.AgentRegistrationDeleted.Data` (struct)
- `WorkOS.Event.AgentRegistrationDeleted.Event` (enum)
- `WorkOS.Event.AgentRegistrationDeleted.Object` (enum)
- `WorkOS.Event.AgentRegistrationExpired` (struct)
- `WorkOS.Event.AgentRegistrationExpired.Data` (struct)
- `WorkOS.Event.AgentRegistrationExpired.Event` (enum)
- `WorkOS.Event.AgentRegistrationExpired.Object` (enum)
- `WorkOS.Event.AgentRegistrationOrganizationSwitched` (struct)
- `WorkOS.Event.AgentRegistrationOrganizationSwitched.Data` (struct)
- `WorkOS.Event.AgentRegistrationOrganizationSwitched.Event` (enum)
- `WorkOS.Event.AgentRegistrationOrganizationSwitched.Object` (enum)
- `WorkOS.Event.AgentRegistrationRefreshed` (struct)
- `WorkOS.Event.AgentRegistrationRefreshed.Data` (struct)
- `WorkOS.Event.AgentRegistrationRefreshed.Event` (enum)
- `WorkOS.Event.AgentRegistrationRefreshed.Object` (enum)
- `WorkOS.Event.AgentRegistrationRevoked` (struct)
- `WorkOS.Event.AgentRegistrationRevoked.Data` (struct)
- `WorkOS.Event.AgentRegistrationRevoked.Event` (enum)
- `WorkOS.Event.AgentRegistrationRevoked.Object` (enum)
- `WorkOS.Event.ApiKeyCreated` (struct)
- `WorkOS.Event.ApiKeyCreated.Data` (struct)
- `WorkOS.Event.ApiKeyCreated.Data.Object` (enum)
- `WorkOS.Event.ApiKeyCreated.Data.Owner` (enum)
- `WorkOS.Event.ApiKeyCreated.Data.Owner.Organization` (struct)
- `WorkOS.Event.ApiKeyCreated.Data.Owner.Organization.TypeValue` (enum)
- `WorkOS.Event.ApiKeyCreated.Data.Owner.User` (struct)
- `WorkOS.Event.ApiKeyCreated.Data.Owner.User.TypeValue` (enum)
- `WorkOS.Event.ApiKeyCreated.Event` (enum)
- `WorkOS.Event.ApiKeyCreated.Object` (enum)
- `WorkOS.Event.ApiKeyRevoked` (struct)
- `WorkOS.Event.ApiKeyRevoked.Data` (struct)
- `WorkOS.Event.ApiKeyRevoked.Data.Object` (enum)
- `WorkOS.Event.ApiKeyRevoked.Data.Owner` (enum)
- `WorkOS.Event.ApiKeyRevoked.Data.Owner.Organization` (struct)
- `WorkOS.Event.ApiKeyRevoked.Data.Owner.Organization.TypeValue` (enum)
- `WorkOS.Event.ApiKeyRevoked.Data.Owner.User` (struct)
- `WorkOS.Event.ApiKeyRevoked.Data.Owner.User.TypeValue` (enum)
- `WorkOS.Event.ApiKeyRevoked.Event` (enum)
- `WorkOS.Event.ApiKeyRevoked.Object` (enum)
- `WorkOS.Event.ApiKeyUpdated` (struct)
- `WorkOS.Event.ApiKeyUpdated.Data` (struct)
- `WorkOS.Event.ApiKeyUpdated.Data.Object` (enum)
- `WorkOS.Event.ApiKeyUpdated.Data.Owner` (enum)
- `WorkOS.Event.ApiKeyUpdated.Data.Owner.Organization` (struct)
- `WorkOS.Event.ApiKeyUpdated.Data.Owner.Organization.TypeValue` (enum)
- `WorkOS.Event.ApiKeyUpdated.Data.Owner.User` (struct)
- `WorkOS.Event.ApiKeyUpdated.Data.Owner.User.TypeValue` (enum)
- `WorkOS.Event.ApiKeyUpdated.Data.PreviousAttributes` (struct)
- `WorkOS.Event.ApiKeyUpdated.Event` (enum)
- `WorkOS.Event.ApiKeyUpdated.Object` (enum)
- `WorkOS.Event.ApplicationClientAccessDenied` (struct)
- `WorkOS.Event.ApplicationClientAccessDenied.Data` (struct)
- `WorkOS.Event.ApplicationClientAccessDenied.Event` (enum)
- `WorkOS.Event.ApplicationClientAccessDenied.Object` (enum)
- `WorkOS.Event.ApplicationGrantCreated` (struct)
- `WorkOS.Event.ApplicationGrantCreated.Data` (struct)
- `WorkOS.Event.ApplicationGrantCreated.Data.ApplicationActor` (struct)
- `WorkOS.Event.ApplicationGrantCreated.Data.ApplicationActor.Kind` (enum)
- `WorkOS.Event.ApplicationGrantCreated.Data.ApplicationAuthorization` (struct)
- `WorkOS.Event.ApplicationGrantCreated.Data.ApplicationAuthorization.Kind` (enum)
- `WorkOS.Event.ApplicationGrantCreated.Data.AuthkitOauthResource` (struct)
- `WorkOS.Event.ApplicationGrantCreated.Data.AuthkitOauthResource.Kind` (enum)
- `WorkOS.Event.ApplicationGrantCreated.Data.Kind` (enum)
- `WorkOS.Event.ApplicationGrantCreated.Data.Object` (enum)
- `WorkOS.Event.ApplicationGrantCreated.Event` (enum)
- `WorkOS.Event.ApplicationGrantCreated.Object` (enum)
- `WorkOS.Event.ApplicationGrantDownscoped` (struct)
- `WorkOS.Event.ApplicationGrantDownscoped.Data` (struct)
- `WorkOS.Event.ApplicationGrantDownscoped.Data.Kind` (enum)
- `WorkOS.Event.ApplicationGrantDownscoped.Data.Object` (enum)
- `WorkOS.Event.ApplicationGrantDownscoped.Event` (enum)
- `WorkOS.Event.ApplicationGrantDownscoped.Object` (enum)
- `WorkOS.Event.ApplicationGrantRevoked` (struct)
- `WorkOS.Event.ApplicationGrantRevoked.Data` (struct)
- `WorkOS.Event.ApplicationGrantRevoked.Data.Kind` (enum)
- `WorkOS.Event.ApplicationGrantRevoked.Data.Object` (enum)
- `WorkOS.Event.ApplicationGrantRevoked.Event` (enum)
- `WorkOS.Event.ApplicationGrantRevoked.Object` (enum)
- `WorkOS.Event.ApplicationTokenExchangeFailed` (struct)
- `WorkOS.Event.ApplicationTokenExchangeFailed.Data` (struct)
- `WorkOS.Event.ApplicationTokenExchangeFailed.Data.Error` (struct)
- `WorkOS.Event.ApplicationTokenExchangeFailed.Event` (enum)
- `WorkOS.Event.ApplicationTokenExchangeFailed.Object` (enum)
- `WorkOS.Event.ApplicationTokenExchangeSucceeded` (struct)
- `WorkOS.Event.ApplicationTokenExchangeSucceeded.Data` (struct)
- `WorkOS.Event.ApplicationTokenExchangeSucceeded.Event` (enum)
- `WorkOS.Event.ApplicationTokenExchangeSucceeded.Object` (enum)
- `WorkOS.Event.AuthenticationEmailVerificationFailed` (struct)
- `WorkOS.Event.AuthenticationEmailVerificationFailed.Data` (struct)
- `WorkOS.Event.AuthenticationEmailVerificationFailed.Data.Error` (struct)
- `WorkOS.Event.AuthenticationEmailVerificationFailed.Data.Status` (enum)
- `WorkOS.Event.AuthenticationEmailVerificationFailed.Data.TypeValue` (enum)
- `WorkOS.Event.AuthenticationEmailVerificationFailed.Event` (enum)
- `WorkOS.Event.AuthenticationEmailVerificationFailed.Object` (enum)
- `WorkOS.Event.AuthenticationEmailVerificationSucceeded` (struct)
- `WorkOS.Event.AuthenticationEmailVerificationSucceeded.Data` (struct)
- `WorkOS.Event.AuthenticationEmailVerificationSucceeded.Data.Status` (enum)
- `WorkOS.Event.AuthenticationEmailVerificationSucceeded.Data.TypeValue` (enum)
- `WorkOS.Event.AuthenticationEmailVerificationSucceeded.Event` (enum)
- `WorkOS.Event.AuthenticationEmailVerificationSucceeded.Object` (enum)
- `WorkOS.Event.AuthenticationFactorCreated` (struct)
- `WorkOS.Event.AuthenticationFactorCreated.Event` (enum)
- `WorkOS.Event.AuthenticationFactorCreated.Object` (enum)
- `WorkOS.Event.AuthenticationFactorDeleted` (struct)
- `WorkOS.Event.AuthenticationFactorDeleted.Event` (enum)
- `WorkOS.Event.AuthenticationFactorDeleted.Object` (enum)
- `WorkOS.Event.AuthenticationFactorVerified` (struct)
- `WorkOS.Event.AuthenticationFactorVerified.Event` (enum)
- `WorkOS.Event.AuthenticationFactorVerified.Object` (enum)
- `WorkOS.Event.AuthenticationMagicAuthFailed` (struct)
- `WorkOS.Event.AuthenticationMagicAuthFailed.Data` (struct)
- `WorkOS.Event.AuthenticationMagicAuthFailed.Data.Error` (struct)
- `WorkOS.Event.AuthenticationMagicAuthFailed.Data.Status` (enum)
- `WorkOS.Event.AuthenticationMagicAuthFailed.Data.TypeValue` (enum)
- `WorkOS.Event.AuthenticationMagicAuthFailed.Event` (enum)
- `WorkOS.Event.AuthenticationMagicAuthFailed.Object` (enum)
- `WorkOS.Event.AuthenticationMagicAuthSucceeded` (struct)
- `WorkOS.Event.AuthenticationMagicAuthSucceeded.Data` (struct)
- `WorkOS.Event.AuthenticationMagicAuthSucceeded.Data.Status` (enum)
- `WorkOS.Event.AuthenticationMagicAuthSucceeded.Data.TypeValue` (enum)
- `WorkOS.Event.AuthenticationMagicAuthSucceeded.Event` (enum)
- `WorkOS.Event.AuthenticationMagicAuthSucceeded.Object` (enum)
- `WorkOS.Event.AuthenticationMfaFailed` (struct)
- `WorkOS.Event.AuthenticationMfaFailed.Data` (struct)
- `WorkOS.Event.AuthenticationMfaFailed.Data.Error` (struct)
- `WorkOS.Event.AuthenticationMfaFailed.Data.Status` (enum)
- `WorkOS.Event.AuthenticationMfaFailed.Data.TypeValue` (enum)
- `WorkOS.Event.AuthenticationMfaFailed.Event` (enum)
- `WorkOS.Event.AuthenticationMfaFailed.Object` (enum)
- `WorkOS.Event.AuthenticationMfaSucceeded` (struct)
- `WorkOS.Event.AuthenticationMfaSucceeded.Data` (struct)
- `WorkOS.Event.AuthenticationMfaSucceeded.Data.Status` (enum)
- `WorkOS.Event.AuthenticationMfaSucceeded.Data.TypeValue` (enum)
- `WorkOS.Event.AuthenticationMfaSucceeded.Event` (enum)
- `WorkOS.Event.AuthenticationMfaSucceeded.Object` (enum)
- `WorkOS.Event.AuthenticationOauthFailed` (struct)
- `WorkOS.Event.AuthenticationOauthFailed.Data` (struct)
- `WorkOS.Event.AuthenticationOauthFailed.Data.Error` (struct)
- `WorkOS.Event.AuthenticationOauthFailed.Data.Status` (enum)
- `WorkOS.Event.AuthenticationOauthFailed.Data.TypeValue` (enum)
- `WorkOS.Event.AuthenticationOauthFailed.Event` (enum)
- `WorkOS.Event.AuthenticationOauthFailed.Object` (enum)
- `WorkOS.Event.AuthenticationOauthSucceeded` (struct)
- `WorkOS.Event.AuthenticationOauthSucceeded.Data` (struct)
- `WorkOS.Event.AuthenticationOauthSucceeded.Data.Status` (enum)
- `WorkOS.Event.AuthenticationOauthSucceeded.Data.TypeValue` (enum)
- `WorkOS.Event.AuthenticationOauthSucceeded.Event` (enum)
- `WorkOS.Event.AuthenticationOauthSucceeded.Object` (enum)
- `WorkOS.Event.AuthenticationPasskeyFailed` (struct)
- `WorkOS.Event.AuthenticationPasskeyFailed.Data` (struct)
- `WorkOS.Event.AuthenticationPasskeyFailed.Data.Error` (struct)
- `WorkOS.Event.AuthenticationPasskeyFailed.Data.Status` (enum)
- `WorkOS.Event.AuthenticationPasskeyFailed.Data.TypeValue` (enum)
- `WorkOS.Event.AuthenticationPasskeyFailed.Event` (enum)
- `WorkOS.Event.AuthenticationPasskeyFailed.Object` (enum)
- `WorkOS.Event.AuthenticationPasskeySucceeded` (struct)
- `WorkOS.Event.AuthenticationPasskeySucceeded.Data` (struct)
- `WorkOS.Event.AuthenticationPasskeySucceeded.Data.Status` (enum)
- `WorkOS.Event.AuthenticationPasskeySucceeded.Data.TypeValue` (enum)
- `WorkOS.Event.AuthenticationPasskeySucceeded.Event` (enum)
- `WorkOS.Event.AuthenticationPasskeySucceeded.Object` (enum)
- `WorkOS.Event.AuthenticationPasswordFailed` (struct)
- `WorkOS.Event.AuthenticationPasswordFailed.Data` (struct)
- `WorkOS.Event.AuthenticationPasswordFailed.Data.Error` (struct)
- `WorkOS.Event.AuthenticationPasswordFailed.Data.Status` (enum)
- `WorkOS.Event.AuthenticationPasswordFailed.Data.TypeValue` (enum)
- `WorkOS.Event.AuthenticationPasswordFailed.Event` (enum)
- `WorkOS.Event.AuthenticationPasswordFailed.Object` (enum)
- `WorkOS.Event.AuthenticationPasswordSucceeded` (struct)
- `WorkOS.Event.AuthenticationPasswordSucceeded.Data` (struct)
- `WorkOS.Event.AuthenticationPasswordSucceeded.Data.Status` (enum)
- `WorkOS.Event.AuthenticationPasswordSucceeded.Data.TypeValue` (enum)
- `WorkOS.Event.AuthenticationPasswordSucceeded.Event` (enum)
- `WorkOS.Event.AuthenticationPasswordSucceeded.Object` (enum)
- `WorkOS.Event.AuthenticationRadarRiskDetected` (struct)
- `WorkOS.Event.AuthenticationRadarRiskDetected.Data` (struct)
- `WorkOS.Event.AuthenticationRadarRiskDetected.Data.Action` (enum)
- `WorkOS.Event.AuthenticationRadarRiskDetected.Event` (enum)
- `WorkOS.Event.AuthenticationRadarRiskDetected.Object` (enum)
- `WorkOS.Event.AuthenticationReauthenticationSucceeded` (struct)
- `WorkOS.Event.AuthenticationReauthenticationSucceeded.Data` (struct)
- `WorkOS.Event.AuthenticationReauthenticationSucceeded.Data.Status` (enum)
- `WorkOS.Event.AuthenticationReauthenticationSucceeded.Data.TypeValue` (enum)
- `WorkOS.Event.AuthenticationReauthenticationSucceeded.Event` (enum)
- `WorkOS.Event.AuthenticationReauthenticationSucceeded.Object` (enum)
- `WorkOS.Event.AuthenticationSsoFailed` (struct)
- `WorkOS.Event.AuthenticationSsoFailed.Data` (struct)
- `WorkOS.Event.AuthenticationSsoFailed.Data.Error` (struct)
- `WorkOS.Event.AuthenticationSsoFailed.Data.Sso` (struct)
- `WorkOS.Event.AuthenticationSsoFailed.Data.Status` (enum)
- `WorkOS.Event.AuthenticationSsoFailed.Data.TypeValue` (enum)
- `WorkOS.Event.AuthenticationSsoFailed.Event` (enum)
- `WorkOS.Event.AuthenticationSsoFailed.Object` (enum)
- `WorkOS.Event.AuthenticationSsoStarted` (struct)
- `WorkOS.Event.AuthenticationSsoStarted.Data` (struct)
- `WorkOS.Event.AuthenticationSsoStarted.Data.Sso` (struct)
- `WorkOS.Event.AuthenticationSsoStarted.Data.Status` (enum)
- `WorkOS.Event.AuthenticationSsoStarted.Data.TypeValue` (enum)
- `WorkOS.Event.AuthenticationSsoStarted.Event` (enum)
- `WorkOS.Event.AuthenticationSsoStarted.Object` (enum)
- `WorkOS.Event.AuthenticationSsoSucceeded` (struct)
- `WorkOS.Event.AuthenticationSsoSucceeded.Data` (struct)
- `WorkOS.Event.AuthenticationSsoSucceeded.Data.Sso` (struct)
- `WorkOS.Event.AuthenticationSsoSucceeded.Data.Status` (enum)
- `WorkOS.Event.AuthenticationSsoSucceeded.Data.TypeValue` (enum)
- `WorkOS.Event.AuthenticationSsoSucceeded.Event` (enum)
- `WorkOS.Event.AuthenticationSsoSucceeded.Object` (enum)
- `WorkOS.Event.AuthenticationSsoTimedOut` (struct)
- `WorkOS.Event.AuthenticationSsoTimedOut.Data` (struct)
- `WorkOS.Event.AuthenticationSsoTimedOut.Data.Error` (struct)
- `WorkOS.Event.AuthenticationSsoTimedOut.Data.Sso` (struct)
- `WorkOS.Event.AuthenticationSsoTimedOut.Data.Status` (enum)
- `WorkOS.Event.AuthenticationSsoTimedOut.Data.TypeValue` (enum)
- `WorkOS.Event.AuthenticationSsoTimedOut.Event` (enum)
- `WorkOS.Event.AuthenticationSsoTimedOut.Object` (enum)
- `WorkOS.Event.ConnectionActivated` (struct)
- `WorkOS.Event.ConnectionActivated.Data` (struct)
- `WorkOS.Event.ConnectionActivated.Data.ConnectionType` (enum)
- `WorkOS.Event.ConnectionActivated.Data.Domains` (struct)
- `WorkOS.Event.ConnectionActivated.Data.Domains.Object` (enum)
- `WorkOS.Event.ConnectionActivated.Data.Object` (enum)
- `WorkOS.Event.ConnectionActivated.Data.State` (enum)
- `WorkOS.Event.ConnectionActivated.Data.Status` (enum)
- `WorkOS.Event.ConnectionActivated.Event` (enum)
- `WorkOS.Event.ConnectionActivated.Object` (enum)
- `WorkOS.Event.ConnectionDeactivated` (struct)
- `WorkOS.Event.ConnectionDeactivated.Data` (struct)
- `WorkOS.Event.ConnectionDeactivated.Data.ConnectionType` (enum)
- `WorkOS.Event.ConnectionDeactivated.Data.Domains` (struct)
- `WorkOS.Event.ConnectionDeactivated.Data.Domains.Object` (enum)
- `WorkOS.Event.ConnectionDeactivated.Data.Object` (enum)
- `WorkOS.Event.ConnectionDeactivated.Data.State` (enum)
- `WorkOS.Event.ConnectionDeactivated.Data.Status` (enum)
- `WorkOS.Event.ConnectionDeactivated.Event` (enum)
- `WorkOS.Event.ConnectionDeactivated.Object` (enum)
- `WorkOS.Event.ConnectionDeleted` (struct)
- `WorkOS.Event.ConnectionDeleted.Data` (struct)
- `WorkOS.Event.ConnectionDeleted.Data.ConnectionType` (enum)
- `WorkOS.Event.ConnectionDeleted.Data.Object` (enum)
- `WorkOS.Event.ConnectionDeleted.Data.State` (enum)
- `WorkOS.Event.ConnectionDeleted.Event` (enum)
- `WorkOS.Event.ConnectionDeleted.Object` (enum)
- `WorkOS.Event.ConnectionSamlCertificateRenewalRequired` (struct)
- `WorkOS.Event.ConnectionSamlCertificateRenewalRequired.Data` (struct)
- `WorkOS.Event.ConnectionSamlCertificateRenewalRequired.Data.Certificate` (struct)
- `WorkOS.Event.ConnectionSamlCertificateRenewalRequired.Data.Certificate.CertificateType` (enum)
- `WorkOS.Event.ConnectionSamlCertificateRenewalRequired.Data.Connection` (struct)
- `WorkOS.Event.ConnectionSamlCertificateRenewalRequired.Event` (enum)
- `WorkOS.Event.ConnectionSamlCertificateRenewalRequired.Object` (enum)
- `WorkOS.Event.ConnectionSamlCertificateRenewed` (struct)
- `WorkOS.Event.ConnectionSamlCertificateRenewed.Data` (struct)
- `WorkOS.Event.ConnectionSamlCertificateRenewed.Data.Certificate` (struct)
- `WorkOS.Event.ConnectionSamlCertificateRenewed.Data.Certificate.CertificateType` (enum)
- `WorkOS.Event.ConnectionSamlCertificateRenewed.Data.Connection` (struct)
- `WorkOS.Event.ConnectionSamlCertificateRenewed.Event` (enum)
- `WorkOS.Event.ConnectionSamlCertificateRenewed.Object` (enum)
- `WorkOS.Event.ConnectionSamlCertificateReplaced` (struct)
- `WorkOS.Event.ConnectionSamlCertificateReplaced.Data` (struct)
- `WorkOS.Event.ConnectionSamlCertificateReplaced.Data.Certificate` (struct)
- `WorkOS.Event.ConnectionSamlCertificateReplaced.Data.Certificate.CertificateType` (enum)
- `WorkOS.Event.ConnectionSamlCertificateReplaced.Data.Connection` (struct)
- `WorkOS.Event.ConnectionSamlCertificateReplaced.Event` (enum)
- `WorkOS.Event.ConnectionSamlCertificateReplaced.Object` (enum)
- `WorkOS.Event.ConnectionSamlCertificateRetired` (struct)
- `WorkOS.Event.ConnectionSamlCertificateRetired.Data` (struct)
- `WorkOS.Event.ConnectionSamlCertificateRetired.Data.Certificate` (struct)
- `WorkOS.Event.ConnectionSamlCertificateRetired.Data.Certificate.CertificateType` (enum)
- `WorkOS.Event.ConnectionSamlCertificateRetired.Data.Connection` (struct)
- `WorkOS.Event.ConnectionSamlCertificateRetired.Event` (enum)
- `WorkOS.Event.ConnectionSamlCertificateRetired.Object` (enum)
- `WorkOS.Event.DsyncActivated` (struct)
- `WorkOS.Event.DsyncActivated.Data` (struct)
- `WorkOS.Event.DsyncActivated.Data.Domains` (struct)
- `WorkOS.Event.DsyncActivated.Data.Domains.Object` (enum)
- `WorkOS.Event.DsyncActivated.Data.Object` (enum)
- `WorkOS.Event.DsyncActivated.Data.State` (enum)
- `WorkOS.Event.DsyncActivated.Data.TypeValue` (enum)
- `WorkOS.Event.DsyncActivated.Event` (enum)
- `WorkOS.Event.DsyncActivated.Object` (enum)
- `WorkOS.Event.DsyncDeleted` (struct)
- `WorkOS.Event.DsyncDeleted.Data` (struct)
- `WorkOS.Event.DsyncDeleted.Data.Object` (enum)
- `WorkOS.Event.DsyncDeleted.Data.State` (enum)
- `WorkOS.Event.DsyncDeleted.Data.TypeValue` (enum)
- `WorkOS.Event.DsyncDeleted.Event` (enum)
- `WorkOS.Event.DsyncDeleted.Object` (enum)
- `WorkOS.Event.DsyncGroupCreated` (struct)
- `WorkOS.Event.DsyncGroupCreated.Event` (enum)
- `WorkOS.Event.DsyncGroupCreated.Object` (enum)
- `WorkOS.Event.DsyncGroupDeleted` (struct)
- `WorkOS.Event.DsyncGroupDeleted.Event` (enum)
- `WorkOS.Event.DsyncGroupDeleted.Object` (enum)
- `WorkOS.Event.DsyncGroupUpdated` (struct)
- `WorkOS.Event.DsyncGroupUpdated.Data` (struct)
- `WorkOS.Event.DsyncGroupUpdated.Data.Object` (enum)
- `WorkOS.Event.DsyncGroupUpdated.Event` (enum)
- `WorkOS.Event.DsyncGroupUpdated.Object` (enum)
- `WorkOS.Event.DsyncGroupUserAdded` (struct)
- `WorkOS.Event.DsyncGroupUserAdded.Data` (struct)
- `WorkOS.Event.DsyncGroupUserAdded.Event` (enum)
- `WorkOS.Event.DsyncGroupUserAdded.Object` (enum)
- `WorkOS.Event.DsyncGroupUserRemoved` (struct)
- `WorkOS.Event.DsyncGroupUserRemoved.Data` (struct)
- `WorkOS.Event.DsyncGroupUserRemoved.Event` (enum)
- `WorkOS.Event.DsyncGroupUserRemoved.Object` (enum)
- `WorkOS.Event.DsyncTokenCreated` (struct)
- `WorkOS.Event.DsyncTokenCreated.Data` (struct)
- `WorkOS.Event.DsyncTokenCreated.Data.Object` (enum)
- `WorkOS.Event.DsyncTokenCreated.Event` (enum)
- `WorkOS.Event.DsyncTokenCreated.Object` (enum)
- `WorkOS.Event.DsyncTokenRevoked` (struct)
- `WorkOS.Event.DsyncTokenRevoked.Data` (struct)
- `WorkOS.Event.DsyncTokenRevoked.Data.Object` (enum)
- `WorkOS.Event.DsyncTokenRevoked.Event` (enum)
- `WorkOS.Event.DsyncTokenRevoked.Object` (enum)
- `WorkOS.Event.DsyncUserCreated` (struct)
- `WorkOS.Event.DsyncUserCreated.Event` (enum)
- `WorkOS.Event.DsyncUserCreated.Object` (enum)
- `WorkOS.Event.DsyncUserDeleted` (struct)
- `WorkOS.Event.DsyncUserDeleted.Event` (enum)
- `WorkOS.Event.DsyncUserDeleted.Object` (enum)
- `WorkOS.Event.DsyncUserUpdated` (struct)
- `WorkOS.Event.DsyncUserUpdated.Data` (struct)
- `WorkOS.Event.DsyncUserUpdated.Data.Emails` (struct)
- `WorkOS.Event.DsyncUserUpdated.Data.Object` (enum)
- `WorkOS.Event.DsyncUserUpdated.Data.State` (enum)
- `WorkOS.Event.DsyncUserUpdated.Event` (enum)
- `WorkOS.Event.DsyncUserUpdated.Object` (enum)
- `WorkOS.Event.EmailVerificationCreated` (struct)
- `WorkOS.Event.EmailVerificationCreated.Data` (struct)
- `WorkOS.Event.EmailVerificationCreated.Data.Object` (enum)
- `WorkOS.Event.EmailVerificationCreated.Event` (enum)
- `WorkOS.Event.EmailVerificationCreated.Object` (enum)
- `WorkOS.Event.FeatureFlagsFlagCreated` (struct)
- `WorkOS.Event.FeatureFlagsFlagCreated.Context` (struct)
- `WorkOS.Event.FeatureFlagsFlagCreated.Context.Actor` (struct)
- `WorkOS.Event.FeatureFlagsFlagCreated.Context.Actor.Source` (enum)
- `WorkOS.Event.FeatureFlagsFlagCreated.Data` (struct)
- `WorkOS.Event.FeatureFlagsFlagCreated.Data.Object` (enum)
- `WorkOS.Event.FeatureFlagsFlagCreated.Data.Owner` (struct)
- `WorkOS.Event.FeatureFlagsFlagCreated.Event` (enum)
- `WorkOS.Event.FeatureFlagsFlagCreated.Object` (enum)
- `WorkOS.Event.FeatureFlagsFlagDeleted` (struct)
- `WorkOS.Event.FeatureFlagsFlagDeleted.Context` (struct)
- `WorkOS.Event.FeatureFlagsFlagDeleted.Context.Actor` (struct)
- `WorkOS.Event.FeatureFlagsFlagDeleted.Context.Actor.Source` (enum)
- `WorkOS.Event.FeatureFlagsFlagDeleted.Data` (struct)
- `WorkOS.Event.FeatureFlagsFlagDeleted.Data.Object` (enum)
- `WorkOS.Event.FeatureFlagsFlagDeleted.Data.Owner` (struct)
- `WorkOS.Event.FeatureFlagsFlagDeleted.Event` (enum)
- `WorkOS.Event.FeatureFlagsFlagDeleted.Object` (enum)
- `WorkOS.Event.FeatureFlagsFlagRuleCreated` (struct)
- `WorkOS.Event.FeatureFlagsFlagRuleCreated.Context` (struct)
- `WorkOS.Event.FeatureFlagsFlagRuleCreated.Context.Actor` (struct)
- `WorkOS.Event.FeatureFlagsFlagRuleCreated.Context.Actor.Source` (enum)
- `WorkOS.Event.FeatureFlagsFlagRuleCreated.Event` (enum)
- `WorkOS.Event.FeatureFlagsFlagRuleCreated.Object` (enum)
- `WorkOS.Event.FeatureFlagsFlagRuleDeleted` (struct)
- `WorkOS.Event.FeatureFlagsFlagRuleDeleted.Context` (struct)
- `WorkOS.Event.FeatureFlagsFlagRuleDeleted.Context.Actor` (struct)
- `WorkOS.Event.FeatureFlagsFlagRuleDeleted.Context.Actor.Source` (enum)
- `WorkOS.Event.FeatureFlagsFlagRuleDeleted.Event` (enum)
- `WorkOS.Event.FeatureFlagsFlagRuleDeleted.Object` (enum)
- `WorkOS.Event.FeatureFlagsFlagRuleUpdated` (struct)
- `WorkOS.Event.FeatureFlagsFlagRuleUpdated.Context` (struct)
- `WorkOS.Event.FeatureFlagsFlagRuleUpdated.Context.Actor` (struct)
- `WorkOS.Event.FeatureFlagsFlagRuleUpdated.Context.Actor.Source` (enum)
- `WorkOS.Event.FeatureFlagsFlagRuleUpdated.Context.PreviousAttributes` (struct)
- `WorkOS.Event.FeatureFlagsFlagRuleUpdated.Context.PreviousAttributes.Data` (struct)
- `WorkOS.Event.FeatureFlagsFlagRuleUpdated.Event` (enum)
- `WorkOS.Event.FeatureFlagsFlagRuleUpdated.Object` (enum)
- `WorkOS.Event.FeatureFlagsFlagTargetCreated` (struct)
- `WorkOS.Event.FeatureFlagsFlagTargetCreated.Context` (struct)
- `WorkOS.Event.FeatureFlagsFlagTargetCreated.Context.Actor` (struct)
- `WorkOS.Event.FeatureFlagsFlagTargetCreated.Context.Actor.Source` (enum)
- `WorkOS.Event.FeatureFlagsFlagTargetCreated.Event` (enum)
- `WorkOS.Event.FeatureFlagsFlagTargetCreated.Object` (enum)
- `WorkOS.Event.FeatureFlagsFlagTargetDeleted` (struct)
- `WorkOS.Event.FeatureFlagsFlagTargetDeleted.Context` (struct)
- `WorkOS.Event.FeatureFlagsFlagTargetDeleted.Context.Actor` (struct)
- `WorkOS.Event.FeatureFlagsFlagTargetDeleted.Context.Actor.Source` (enum)
- `WorkOS.Event.FeatureFlagsFlagTargetDeleted.Event` (enum)
- `WorkOS.Event.FeatureFlagsFlagTargetDeleted.Object` (enum)
- `WorkOS.Event.FeatureFlagsFlagUpdated` (struct)
- `WorkOS.Event.FeatureFlagsFlagUpdated.Context` (struct)
- `WorkOS.Event.FeatureFlagsFlagUpdated.Context.Actor` (struct)
- `WorkOS.Event.FeatureFlagsFlagUpdated.Context.Actor.Source` (enum)
- `WorkOS.Event.FeatureFlagsFlagUpdated.Context.PreviousAttributes` (struct)
- `WorkOS.Event.FeatureFlagsFlagUpdated.Context.PreviousAttributes.Data` (struct)
- `WorkOS.Event.FeatureFlagsFlagUpdated.Context.PreviousAttributes.Data.Owner` (struct)
- `WorkOS.Event.FeatureFlagsFlagUpdated.Data` (struct)
- `WorkOS.Event.FeatureFlagsFlagUpdated.Data.Object` (enum)
- `WorkOS.Event.FeatureFlagsFlagUpdated.Data.Owner` (struct)
- `WorkOS.Event.FeatureFlagsFlagUpdated.Event` (enum)
- `WorkOS.Event.FeatureFlagsFlagUpdated.Object` (enum)
- `WorkOS.Event.FlagCreated` (struct)
- `WorkOS.Event.FlagCreated.Context` (struct)
- `WorkOS.Event.FlagCreated.Context.Actor` (struct)
- `WorkOS.Event.FlagCreated.Context.Actor.Source` (enum)
- `WorkOS.Event.FlagCreated.Data` (struct)
- `WorkOS.Event.FlagCreated.Data.Object` (enum)
- `WorkOS.Event.FlagCreated.Data.Owner` (struct)
- `WorkOS.Event.FlagCreated.Event` (enum)
- `WorkOS.Event.FlagCreated.Object` (enum)
- `WorkOS.Event.FlagDeleted` (struct)
- `WorkOS.Event.FlagDeleted.Context` (struct)
- `WorkOS.Event.FlagDeleted.Context.Actor` (struct)
- `WorkOS.Event.FlagDeleted.Context.Actor.Source` (enum)
- `WorkOS.Event.FlagDeleted.Data` (struct)
- `WorkOS.Event.FlagDeleted.Data.Object` (enum)
- `WorkOS.Event.FlagDeleted.Data.Owner` (struct)
- `WorkOS.Event.FlagDeleted.Event` (enum)
- `WorkOS.Event.FlagDeleted.Object` (enum)
- `WorkOS.Event.FlagRuleUpdated` (struct)
- `WorkOS.Event.FlagRuleUpdated.Context` (struct)
- `WorkOS.Event.FlagRuleUpdated.Context.AccessType` (enum)
- `WorkOS.Event.FlagRuleUpdated.Context.Actor` (struct)
- `WorkOS.Event.FlagRuleUpdated.Context.Actor.Source` (enum)
- `WorkOS.Event.FlagRuleUpdated.Context.ConfiguredTargets` (struct)
- `WorkOS.Event.FlagRuleUpdated.Context.ConfiguredTargets.Organizations` (struct)
- `WorkOS.Event.FlagRuleUpdated.Context.ConfiguredTargets.Users` (struct)
- `WorkOS.Event.FlagRuleUpdated.Context.PreviousAttributes` (struct)
- `WorkOS.Event.FlagRuleUpdated.Context.PreviousAttributes.Context` (struct)
- `WorkOS.Event.FlagRuleUpdated.Context.PreviousAttributes.Context.AccessType` (enum)
- `WorkOS.Event.FlagRuleUpdated.Context.PreviousAttributes.Context.ConfiguredTargets` (struct)
- `WorkOS.Event.FlagRuleUpdated.Context.PreviousAttributes.Context.ConfiguredTargets.Organizations` (struct)
- `WorkOS.Event.FlagRuleUpdated.Context.PreviousAttributes.Context.ConfiguredTargets.Users` (struct)
- `WorkOS.Event.FlagRuleUpdated.Context.PreviousAttributes.Data` (struct)
- `WorkOS.Event.FlagRuleUpdated.Data` (struct)
- `WorkOS.Event.FlagRuleUpdated.Data.Object` (enum)
- `WorkOS.Event.FlagRuleUpdated.Data.Owner` (struct)
- `WorkOS.Event.FlagRuleUpdated.Event` (enum)
- `WorkOS.Event.FlagRuleUpdated.Object` (enum)
- `WorkOS.Event.FlagUpdated` (struct)
- `WorkOS.Event.FlagUpdated.Context` (struct)
- `WorkOS.Event.FlagUpdated.Context.Actor` (struct)
- `WorkOS.Event.FlagUpdated.Context.Actor.Source` (enum)
- `WorkOS.Event.FlagUpdated.Context.PreviousAttributes` (struct)
- `WorkOS.Event.FlagUpdated.Context.PreviousAttributes.Data` (struct)
- `WorkOS.Event.FlagUpdated.Context.PreviousAttributes.Data.Owner` (struct)
- `WorkOS.Event.FlagUpdated.Data` (struct)
- `WorkOS.Event.FlagUpdated.Data.Object` (enum)
- `WorkOS.Event.FlagUpdated.Data.Owner` (struct)
- `WorkOS.Event.FlagUpdated.Event` (enum)
- `WorkOS.Event.FlagUpdated.Object` (enum)
- `WorkOS.Event.GroupCreated` (struct)
- `WorkOS.Event.GroupCreated.Event` (enum)
- `WorkOS.Event.GroupCreated.Object` (enum)
- `WorkOS.Event.GroupDeleted` (struct)
- `WorkOS.Event.GroupDeleted.Event` (enum)
- `WorkOS.Event.GroupDeleted.Object` (enum)
- `WorkOS.Event.GroupMemberAdded` (struct)
- `WorkOS.Event.GroupMemberAdded.Data` (struct)
- `WorkOS.Event.GroupMemberAdded.Event` (enum)
- `WorkOS.Event.GroupMemberAdded.Object` (enum)
- `WorkOS.Event.GroupMemberRemoved` (struct)
- `WorkOS.Event.GroupMemberRemoved.Data` (struct)
- `WorkOS.Event.GroupMemberRemoved.Event` (enum)
- `WorkOS.Event.GroupMemberRemoved.Object` (enum)
- `WorkOS.Event.GroupUpdated` (struct)
- `WorkOS.Event.GroupUpdated.Event` (enum)
- `WorkOS.Event.GroupUpdated.Object` (enum)
- `WorkOS.Event.InvitationAccepted` (struct)
- `WorkOS.Event.InvitationAccepted.Data` (struct)
- `WorkOS.Event.InvitationAccepted.Data.Object` (enum)
- `WorkOS.Event.InvitationAccepted.Data.State` (enum)
- `WorkOS.Event.InvitationAccepted.Event` (enum)
- `WorkOS.Event.InvitationAccepted.Object` (enum)
- `WorkOS.Event.InvitationCreated` (struct)
- `WorkOS.Event.InvitationCreated.Data` (struct)
- `WorkOS.Event.InvitationCreated.Data.Object` (enum)
- `WorkOS.Event.InvitationCreated.Data.State` (enum)
- `WorkOS.Event.InvitationCreated.Event` (enum)
- `WorkOS.Event.InvitationCreated.Object` (enum)
- `WorkOS.Event.InvitationResent` (struct)
- `WorkOS.Event.InvitationResent.Data` (struct)
- `WorkOS.Event.InvitationResent.Data.Object` (enum)
- `WorkOS.Event.InvitationResent.Data.State` (enum)
- `WorkOS.Event.InvitationResent.Event` (enum)
- `WorkOS.Event.InvitationResent.Object` (enum)
- `WorkOS.Event.InvitationRevoked` (struct)
- `WorkOS.Event.InvitationRevoked.Data` (struct)
- `WorkOS.Event.InvitationRevoked.Data.Object` (enum)
- `WorkOS.Event.InvitationRevoked.Data.State` (enum)
- `WorkOS.Event.InvitationRevoked.Event` (enum)
- `WorkOS.Event.InvitationRevoked.Object` (enum)
- `WorkOS.Event.IssuerTrustCreated` (struct)
- `WorkOS.Event.IssuerTrustCreated.Event` (enum)
- `WorkOS.Event.IssuerTrustCreated.Object` (enum)
- `WorkOS.Event.IssuerTrustDeleted` (struct)
- `WorkOS.Event.IssuerTrustDeleted.Event` (enum)
- `WorkOS.Event.IssuerTrustDeleted.Object` (enum)
- `WorkOS.Event.IssuerTrustUpdated` (struct)
- `WorkOS.Event.IssuerTrustUpdated.Event` (enum)
- `WorkOS.Event.IssuerTrustUpdated.Object` (enum)
- `WorkOS.Event.MagicAuthCreated` (struct)
- `WorkOS.Event.MagicAuthCreated.Data` (struct)
- `WorkOS.Event.MagicAuthCreated.Data.Object` (enum)
- `WorkOS.Event.MagicAuthCreated.Event` (enum)
- `WorkOS.Event.MagicAuthCreated.Object` (enum)
- `WorkOS.Event.OrganizationCreated` (struct)
- `WorkOS.Event.OrganizationCreated.Data` (struct)
- `WorkOS.Event.OrganizationCreated.Data.Domains` (struct)
- `WorkOS.Event.OrganizationCreated.Data.Domains.Object` (enum)
- `WorkOS.Event.OrganizationCreated.Data.Domains.State` (enum)
- `WorkOS.Event.OrganizationCreated.Data.Domains.VerificationStrategy` (enum)
- `WorkOS.Event.OrganizationCreated.Data.Object` (enum)
- `WorkOS.Event.OrganizationCreated.Event` (enum)
- `WorkOS.Event.OrganizationCreated.Object` (enum)
- `WorkOS.Event.OrganizationDeleted` (struct)
- `WorkOS.Event.OrganizationDeleted.Data` (struct)
- `WorkOS.Event.OrganizationDeleted.Data.Domains` (struct)
- `WorkOS.Event.OrganizationDeleted.Data.Domains.Object` (enum)
- `WorkOS.Event.OrganizationDeleted.Data.Domains.State` (enum)
- `WorkOS.Event.OrganizationDeleted.Data.Domains.VerificationStrategy` (enum)
- `WorkOS.Event.OrganizationDeleted.Data.Object` (enum)
- `WorkOS.Event.OrganizationDeleted.Event` (enum)
- `WorkOS.Event.OrganizationDeleted.Object` (enum)
- `WorkOS.Event.OrganizationDomainCreated` (struct)
- `WorkOS.Event.OrganizationDomainCreated.Data` (struct)
- `WorkOS.Event.OrganizationDomainCreated.Data.Object` (enum)
- `WorkOS.Event.OrganizationDomainCreated.Data.State` (enum)
- `WorkOS.Event.OrganizationDomainCreated.Data.VerificationStrategy` (enum)
- `WorkOS.Event.OrganizationDomainCreated.Event` (enum)
- `WorkOS.Event.OrganizationDomainCreated.Object` (enum)
- `WorkOS.Event.OrganizationDomainDeleted` (struct)
- `WorkOS.Event.OrganizationDomainDeleted.Data` (struct)
- `WorkOS.Event.OrganizationDomainDeleted.Data.Object` (enum)
- `WorkOS.Event.OrganizationDomainDeleted.Data.State` (enum)
- `WorkOS.Event.OrganizationDomainDeleted.Data.VerificationStrategy` (enum)
- `WorkOS.Event.OrganizationDomainDeleted.Event` (enum)
- `WorkOS.Event.OrganizationDomainDeleted.Object` (enum)
- `WorkOS.Event.OrganizationDomainUpdated` (struct)
- `WorkOS.Event.OrganizationDomainUpdated.Data` (struct)
- `WorkOS.Event.OrganizationDomainUpdated.Data.Object` (enum)
- `WorkOS.Event.OrganizationDomainUpdated.Data.State` (enum)
- `WorkOS.Event.OrganizationDomainUpdated.Data.VerificationStrategy` (enum)
- `WorkOS.Event.OrganizationDomainUpdated.Event` (enum)
- `WorkOS.Event.OrganizationDomainUpdated.Object` (enum)
- `WorkOS.Event.OrganizationDomainVerificationFailed` (struct)
- `WorkOS.Event.OrganizationDomainVerificationFailed.Data` (struct)
- `WorkOS.Event.OrganizationDomainVerificationFailed.Data.OrganizationDomain` (struct)
- `WorkOS.Event.OrganizationDomainVerificationFailed.Data.OrganizationDomain.Object` (enum)
- `WorkOS.Event.OrganizationDomainVerificationFailed.Data.OrganizationDomain.State` (enum)
- `WorkOS.Event.OrganizationDomainVerificationFailed.Data.OrganizationDomain.VerificationStrategy` (enum)
- `WorkOS.Event.OrganizationDomainVerificationFailed.Data.Reason` (enum)
- `WorkOS.Event.OrganizationDomainVerificationFailed.Event` (enum)
- `WorkOS.Event.OrganizationDomainVerificationFailed.Object` (enum)
- `WorkOS.Event.OrganizationDomainVerified` (struct)
- `WorkOS.Event.OrganizationDomainVerified.Data` (struct)
- `WorkOS.Event.OrganizationDomainVerified.Data.Object` (enum)
- `WorkOS.Event.OrganizationDomainVerified.Data.State` (enum)
- `WorkOS.Event.OrganizationDomainVerified.Data.VerificationStrategy` (enum)
- `WorkOS.Event.OrganizationDomainVerified.Event` (enum)
- `WorkOS.Event.OrganizationDomainVerified.Object` (enum)
- `WorkOS.Event.OrganizationMembershipCreated` (struct)
- `WorkOS.Event.OrganizationMembershipCreated.Data` (struct)
- `WorkOS.Event.OrganizationMembershipCreated.Data.Object` (enum)
- `WorkOS.Event.OrganizationMembershipCreated.Data.Status` (enum)
- `WorkOS.Event.OrganizationMembershipCreated.Event` (enum)
- `WorkOS.Event.OrganizationMembershipCreated.Object` (enum)
- `WorkOS.Event.OrganizationMembershipDeleted` (struct)
- `WorkOS.Event.OrganizationMembershipDeleted.Data` (struct)
- `WorkOS.Event.OrganizationMembershipDeleted.Data.Object` (enum)
- `WorkOS.Event.OrganizationMembershipDeleted.Data.Status` (enum)
- `WorkOS.Event.OrganizationMembershipDeleted.Event` (enum)
- `WorkOS.Event.OrganizationMembershipDeleted.Object` (enum)
- `WorkOS.Event.OrganizationMembershipUpdated` (struct)
- `WorkOS.Event.OrganizationMembershipUpdated.Data` (struct)
- `WorkOS.Event.OrganizationMembershipUpdated.Data.Object` (enum)
- `WorkOS.Event.OrganizationMembershipUpdated.Data.Status` (enum)
- `WorkOS.Event.OrganizationMembershipUpdated.Event` (enum)
- `WorkOS.Event.OrganizationMembershipUpdated.Object` (enum)
- `WorkOS.Event.OrganizationRoleCreated` (struct)
- `WorkOS.Event.OrganizationRoleCreated.Data` (struct)
- `WorkOS.Event.OrganizationRoleCreated.Data.Object` (enum)
- `WorkOS.Event.OrganizationRoleCreated.Event` (enum)
- `WorkOS.Event.OrganizationRoleCreated.Object` (enum)
- `WorkOS.Event.OrganizationRoleDeleted` (struct)
- `WorkOS.Event.OrganizationRoleDeleted.Data` (struct)
- `WorkOS.Event.OrganizationRoleDeleted.Data.Object` (enum)
- `WorkOS.Event.OrganizationRoleDeleted.Event` (enum)
- `WorkOS.Event.OrganizationRoleDeleted.Object` (enum)
- `WorkOS.Event.OrganizationRoleUpdated` (struct)
- `WorkOS.Event.OrganizationRoleUpdated.Data` (struct)
- `WorkOS.Event.OrganizationRoleUpdated.Data.Object` (enum)
- `WorkOS.Event.OrganizationRoleUpdated.Event` (enum)
- `WorkOS.Event.OrganizationRoleUpdated.Object` (enum)
- `WorkOS.Event.OrganizationUpdated` (struct)
- `WorkOS.Event.OrganizationUpdated.Data` (struct)
- `WorkOS.Event.OrganizationUpdated.Data.Domains` (struct)
- `WorkOS.Event.OrganizationUpdated.Data.Domains.Object` (enum)
- `WorkOS.Event.OrganizationUpdated.Data.Domains.State` (enum)
- `WorkOS.Event.OrganizationUpdated.Data.Domains.VerificationStrategy` (enum)
- `WorkOS.Event.OrganizationUpdated.Data.Object` (enum)
- `WorkOS.Event.OrganizationUpdated.Event` (enum)
- `WorkOS.Event.OrganizationUpdated.Object` (enum)
- `WorkOS.Event.PasswordResetCreated` (struct)
- `WorkOS.Event.PasswordResetCreated.Data` (struct)
- `WorkOS.Event.PasswordResetCreated.Data.Object` (enum)
- `WorkOS.Event.PasswordResetCreated.Event` (enum)
- `WorkOS.Event.PasswordResetCreated.Object` (enum)
- `WorkOS.Event.PasswordResetSucceeded` (struct)
- `WorkOS.Event.PasswordResetSucceeded.Data` (struct)
- `WorkOS.Event.PasswordResetSucceeded.Data.Object` (enum)
- `WorkOS.Event.PasswordResetSucceeded.Event` (enum)
- `WorkOS.Event.PasswordResetSucceeded.Object` (enum)
- `WorkOS.Event.PermissionCreated` (struct)
- `WorkOS.Event.PermissionCreated.Data` (struct)
- `WorkOS.Event.PermissionCreated.Data.Object` (enum)
- `WorkOS.Event.PermissionCreated.Event` (enum)
- `WorkOS.Event.PermissionCreated.Object` (enum)
- `WorkOS.Event.PermissionDeleted` (struct)
- `WorkOS.Event.PermissionDeleted.Data` (struct)
- `WorkOS.Event.PermissionDeleted.Data.Object` (enum)
- `WorkOS.Event.PermissionDeleted.Event` (enum)
- `WorkOS.Event.PermissionDeleted.Object` (enum)
- `WorkOS.Event.PermissionUpdated` (struct)
- `WorkOS.Event.PermissionUpdated.Data` (struct)
- `WorkOS.Event.PermissionUpdated.Data.Object` (enum)
- `WorkOS.Event.PermissionUpdated.Event` (enum)
- `WorkOS.Event.PermissionUpdated.Object` (enum)
- `WorkOS.Event.PipesAccountConnectionAddFailed` (struct)
- `WorkOS.Event.PipesAccountConnectionAddFailed.Data` (struct)
- `WorkOS.Event.PipesAccountConnectionAddFailed.Data.Object` (enum)
- `WorkOS.Event.PipesAccountConnectionAddFailed.Event` (enum)
- `WorkOS.Event.PipesAccountConnectionAddFailed.Object` (enum)
- `WorkOS.Event.PipesAccountConnectionConnected` (struct)
- `WorkOS.Event.PipesAccountConnectionConnected.Event` (enum)
- `WorkOS.Event.PipesAccountConnectionConnected.Object` (enum)
- `WorkOS.Event.PipesAccountConnectionConnectionFailed` (struct)
- `WorkOS.Event.PipesAccountConnectionConnectionFailed.Data` (struct)
- `WorkOS.Event.PipesAccountConnectionConnectionFailed.Data.Object` (enum)
- `WorkOS.Event.PipesAccountConnectionConnectionFailed.Event` (enum)
- `WorkOS.Event.PipesAccountConnectionConnectionFailed.Object` (enum)
- `WorkOS.Event.PipesAccountConnectionDisconnected` (struct)
- `WorkOS.Event.PipesAccountConnectionDisconnected.Event` (enum)
- `WorkOS.Event.PipesAccountConnectionDisconnected.Object` (enum)
- `WorkOS.Event.PipesAccountConnectionReauthorizationNeeded` (struct)
- `WorkOS.Event.PipesAccountConnectionReauthorizationNeeded.Event` (enum)
- `WorkOS.Event.PipesAccountConnectionReauthorizationNeeded.Object` (enum)
- `WorkOS.Event.PipesConnectedAccountConnected` (struct)
- `WorkOS.Event.PipesConnectedAccountConnected.Event` (enum)
- `WorkOS.Event.PipesConnectedAccountConnected.Object` (enum)
- `WorkOS.Event.PipesConnectedAccountConnectionFailed` (struct)
- `WorkOS.Event.PipesConnectedAccountConnectionFailed.Data` (struct)
- `WorkOS.Event.PipesConnectedAccountConnectionFailed.Data.Object` (enum)
- `WorkOS.Event.PipesConnectedAccountConnectionFailed.Event` (enum)
- `WorkOS.Event.PipesConnectedAccountConnectionFailed.Object` (enum)
- `WorkOS.Event.PipesConnectedAccountDisconnected` (struct)
- `WorkOS.Event.PipesConnectedAccountDisconnected.Event` (enum)
- `WorkOS.Event.PipesConnectedAccountDisconnected.Object` (enum)
- `WorkOS.Event.PipesConnectedAccountReauthorizationNeeded` (struct)
- `WorkOS.Event.PipesConnectedAccountReauthorizationNeeded.Event` (enum)
- `WorkOS.Event.PipesConnectedAccountReauthorizationNeeded.Object` (enum)
- `WorkOS.Event.ProtectedResourceCreated` (struct)
- `WorkOS.Event.ProtectedResourceCreated.Event` (enum)
- `WorkOS.Event.ProtectedResourceCreated.Object` (enum)
- `WorkOS.Event.ProtectedResourceDeleted` (struct)
- `WorkOS.Event.ProtectedResourceDeleted.Event` (enum)
- `WorkOS.Event.ProtectedResourceDeleted.Object` (enum)
- `WorkOS.Event.ProtectedResourceUpdated` (struct)
- `WorkOS.Event.ProtectedResourceUpdated.Event` (enum)
- `WorkOS.Event.ProtectedResourceUpdated.Object` (enum)
- `WorkOS.Event.RadarChallengeCreated` (struct)
- `WorkOS.Event.RadarChallengeCreated.Data` (struct)
- `WorkOS.Event.RadarChallengeCreated.Data.TypeValue` (enum)
- `WorkOS.Event.RadarChallengeCreated.Event` (enum)
- `WorkOS.Event.RadarChallengeCreated.Object` (enum)
- `WorkOS.Event.ResourceExportCompleted` (struct)
- `WorkOS.Event.ResourceExportCompleted.Data` (struct)
- `WorkOS.Event.ResourceExportCompleted.Data.ResourceType` (enum)
- `WorkOS.Event.ResourceExportCompleted.Event` (enum)
- `WorkOS.Event.ResourceExportCompleted.Object` (enum)
- `WorkOS.Event.ResourceExportCreated` (struct)
- `WorkOS.Event.ResourceExportCreated.Data` (struct)
- `WorkOS.Event.ResourceExportCreated.Data.ResourceType` (enum)
- `WorkOS.Event.ResourceExportCreated.Event` (enum)
- `WorkOS.Event.ResourceExportCreated.Object` (enum)
- `WorkOS.Event.ResourceExportDownloaded` (struct)
- `WorkOS.Event.ResourceExportDownloaded.Data` (struct)
- `WorkOS.Event.ResourceExportDownloaded.Data.ResourceType` (enum)
- `WorkOS.Event.ResourceExportDownloaded.Event` (enum)
- `WorkOS.Event.ResourceExportDownloaded.Object` (enum)
- `WorkOS.Event.ResourceExportFailed` (struct)
- `WorkOS.Event.ResourceExportFailed.Data` (struct)
- `WorkOS.Event.ResourceExportFailed.Data.ResourceType` (enum)
- `WorkOS.Event.ResourceExportFailed.Event` (enum)
- `WorkOS.Event.ResourceExportFailed.Object` (enum)
- `WorkOS.Event.RoleCreated` (struct)
- `WorkOS.Event.RoleCreated.Data` (struct)
- `WorkOS.Event.RoleCreated.Data.Object` (enum)
- `WorkOS.Event.RoleCreated.Event` (enum)
- `WorkOS.Event.RoleCreated.Object` (enum)
- `WorkOS.Event.RoleDeleted` (struct)
- `WorkOS.Event.RoleDeleted.Data` (struct)
- `WorkOS.Event.RoleDeleted.Data.Object` (enum)
- `WorkOS.Event.RoleDeleted.Event` (enum)
- `WorkOS.Event.RoleDeleted.Object` (enum)
- `WorkOS.Event.RoleUpdated` (struct)
- `WorkOS.Event.RoleUpdated.Data` (struct)
- `WorkOS.Event.RoleUpdated.Data.Object` (enum)
- `WorkOS.Event.RoleUpdated.Event` (enum)
- `WorkOS.Event.RoleUpdated.Object` (enum)
- `WorkOS.Event.SessionCreated` (struct)
- `WorkOS.Event.SessionCreated.Data` (struct)
- `WorkOS.Event.SessionCreated.Data.AuthMethod` (enum)
- `WorkOS.Event.SessionCreated.Data.Impersonator` (struct)
- `WorkOS.Event.SessionCreated.Data.Object` (enum)
- `WorkOS.Event.SessionCreated.Data.Status` (enum)
- `WorkOS.Event.SessionCreated.Event` (enum)
- `WorkOS.Event.SessionCreated.Object` (enum)
- `WorkOS.Event.SessionRevoked` (struct)
- `WorkOS.Event.SessionRevoked.Data` (struct)
- `WorkOS.Event.SessionRevoked.Data.AuthMethod` (enum)
- `WorkOS.Event.SessionRevoked.Data.Impersonator` (struct)
- `WorkOS.Event.SessionRevoked.Data.Object` (enum)
- `WorkOS.Event.SessionRevoked.Data.Status` (enum)
- `WorkOS.Event.SessionRevoked.Event` (enum)
- `WorkOS.Event.SessionRevoked.Object` (enum)
- `WorkOS.Event.UserCreated` (struct)
- `WorkOS.Event.UserCreated.Event` (enum)
- `WorkOS.Event.UserCreated.Object` (enum)
- `WorkOS.Event.UserDeleted` (struct)
- `WorkOS.Event.UserDeleted.Event` (enum)
- `WorkOS.Event.UserDeleted.Object` (enum)
- `WorkOS.Event.UserUpdated` (struct)
- `WorkOS.Event.UserUpdated.Event` (enum)
- `WorkOS.Event.UserUpdated.Object` (enum)
- `WorkOS.Event.VaultByokKeyDeleted` (struct)
- `WorkOS.Event.VaultByokKeyDeleted.Data` (struct)
- `WorkOS.Event.VaultByokKeyDeleted.Data.KeyProvider` (enum)
- `WorkOS.Event.VaultByokKeyDeleted.Event` (enum)
- `WorkOS.Event.VaultByokKeyDeleted.Object` (enum)
- `WorkOS.Event.VaultByokKeyVerificationCompleted` (struct)
- `WorkOS.Event.VaultByokKeyVerificationCompleted.Data` (struct)
- `WorkOS.Event.VaultByokKeyVerificationCompleted.Data.KeyProvider` (enum)
- `WorkOS.Event.VaultByokKeyVerificationCompleted.Event` (enum)
- `WorkOS.Event.VaultByokKeyVerificationCompleted.Object` (enum)
- `WorkOS.Event.VaultDataCreated` (struct)
- `WorkOS.Event.VaultDataCreated.Data` (struct)
- `WorkOS.Event.VaultDataCreated.Data.ActorSource` (enum)
- `WorkOS.Event.VaultDataCreated.Event` (enum)
- `WorkOS.Event.VaultDataCreated.Object` (enum)
- `WorkOS.Event.VaultDataDeleted` (struct)
- `WorkOS.Event.VaultDataDeleted.Data` (struct)
- `WorkOS.Event.VaultDataDeleted.Data.ActorSource` (enum)
- `WorkOS.Event.VaultDataDeleted.Event` (enum)
- `WorkOS.Event.VaultDataDeleted.Object` (enum)
- `WorkOS.Event.VaultDataRead` (struct)
- `WorkOS.Event.VaultDataRead.Data` (struct)
- `WorkOS.Event.VaultDataRead.Data.ActorSource` (enum)
- `WorkOS.Event.VaultDataRead.Event` (enum)
- `WorkOS.Event.VaultDataRead.Object` (enum)
- `WorkOS.Event.VaultDataUpdated` (struct)
- `WorkOS.Event.VaultDataUpdated.Data` (struct)
- `WorkOS.Event.VaultDataUpdated.Data.ActorSource` (enum)
- `WorkOS.Event.VaultDataUpdated.Event` (enum)
- `WorkOS.Event.VaultDataUpdated.Object` (enum)
- `WorkOS.Event.VaultDekDecrypted` (struct)
- `WorkOS.Event.VaultDekDecrypted.Data` (struct)
- `WorkOS.Event.VaultDekDecrypted.Data.ActorSource` (enum)
- `WorkOS.Event.VaultDekDecrypted.Event` (enum)
- `WorkOS.Event.VaultDekDecrypted.Object` (enum)
- `WorkOS.Event.VaultDekRead` (struct)
- `WorkOS.Event.VaultDekRead.Data` (struct)
- `WorkOS.Event.VaultDekRead.Data.ActorSource` (enum)
- `WorkOS.Event.VaultDekRead.Event` (enum)
- `WorkOS.Event.VaultDekRead.Object` (enum)
- `WorkOS.Event.VaultDekRekeyed` (struct)
- `WorkOS.Event.VaultDekRekeyed.Data` (struct)
- `WorkOS.Event.VaultDekRekeyed.Data.ActorSource` (enum)
- `WorkOS.Event.VaultDekRekeyed.Event` (enum)
- `WorkOS.Event.VaultDekRekeyed.Object` (enum)
- `WorkOS.Event.VaultKekCreated` (struct)
- `WorkOS.Event.VaultKekCreated.Data` (struct)
- `WorkOS.Event.VaultKekCreated.Data.ActorSource` (enum)
- `WorkOS.Event.VaultKekCreated.Event` (enum)
- `WorkOS.Event.VaultKekCreated.Object` (enum)
- `WorkOS.Event.VaultKekDeleted` (struct)
- `WorkOS.Event.VaultKekDeleted.Data` (struct)
- `WorkOS.Event.VaultKekDeleted.Data.ActorSource` (enum)
- `WorkOS.Event.VaultKekDeleted.Event` (enum)
- `WorkOS.Event.VaultKekDeleted.Object` (enum)
- `WorkOS.Event.VaultMetadataRead` (struct)
- `WorkOS.Event.VaultMetadataRead.Data` (struct)
- `WorkOS.Event.VaultMetadataRead.Data.ActorSource` (enum)
- `WorkOS.Event.VaultMetadataRead.Event` (enum)
- `WorkOS.Event.VaultMetadataRead.Object` (enum)
- `WorkOS.Event.VaultNamesListed` (struct)
- `WorkOS.Event.VaultNamesListed.Data` (struct)
- `WorkOS.Event.VaultNamesListed.Data.ActorSource` (enum)
- `WorkOS.Event.VaultNamesListed.Event` (enum)
- `WorkOS.Event.VaultNamesListed.Object` (enum)
- `WorkOS.Event.WaitlistUserApproved` (struct)
- `WorkOS.Event.WaitlistUserApproved.Event` (enum)
- `WorkOS.Event.WaitlistUserApproved.Object` (enum)
- `WorkOS.Event.WaitlistUserCreated` (struct)
- `WorkOS.Event.WaitlistUserCreated.Event` (enum)
- `WorkOS.Event.WaitlistUserCreated.Object` (enum)
- `WorkOS.Event.WaitlistUserDenied` (struct)
- `WorkOS.Event.WaitlistUserDenied.Event` (enum)
- `WorkOS.Event.WaitlistUserDenied.Object` (enum)

## Operations

### `WorkOSContracts1.Agents.Blueprints`

- `list(_:)`: `GET /agents/blueprints`
- `create(_:)`: `POST /agents/blueprints`
- `get(agentBlueprintId:)`: `GET /agents/blueprints/{agentBlueprintId}`
- `update(agentBlueprintId:_:)`: `PATCH /agents/blueprints/{agentBlueprintId}`
- `delete(agentBlueprintId:)`: `DELETE /agents/blueprints/{agentBlueprintId}`

### `WorkOSContracts1.Agents.Blueprints.Tokens`

- `callAsFunction(agentBlueprintId:_:)`: `POST /agents/blueprints/{agentBlueprintId}/tokens`

### `WorkOSContracts1.Agents.Blueprints.Tokens.Validate`

- `create(agentBlueprintId:_:)`: `POST /agents/blueprints/{agentBlueprintId}/tokens/validate`

### `WorkOSContracts1.Agents.Claims.Attempts`

- `update(_:)`: `PATCH /agents/claims/attempts`

### `WorkOSContracts1.Agents.Credentials.Validate`

- `create(_:)`: `POST /agents/credentials/validate`

### `WorkOSContracts1.Agents.Instances`

- `list(_:)`: `GET /agents/instances`
- `get(agentInstanceId:)`: `GET /agents/instances/{agentInstanceId}`
- `delete(agentInstanceId:)`: `DELETE /agents/instances/{agentInstanceId}`

### `WorkOSContracts1.Agents.Registrations`

- `list(_:)`: `GET /agents/registrations`
- `get(id:)`: `GET /agents/registrations/{id}`
- `revoke(id:)`: `POST /agents/registrations/{id}/revoke`

### `WorkOSContracts1.Agents.Sessions`

- `list(_:)`: `GET /agents/sessions`
- `get(agentInstanceSessionId:)`: `GET /agents/sessions/{agentInstanceSessionId}`
- `revoke(agentInstanceSessionId:)`: `POST /agents/sessions/{agentInstanceSessionId}/revoke`

### `WorkOSContracts1.ApiKeys`

- `delete(id:)`: `DELETE /api_keys/{id}`
- `expire(id:_:)`: `POST /api_keys/{id}/expire`

### `WorkOSContracts1.ApiKeys.Validations`

- `create(_:)`: `POST /api_keys/validations`

### `WorkOSContracts1.AuditLogs.Actions`

- `list(_:)`: `GET /audit_logs/actions`

### `WorkOSContracts1.AuditLogs.Actions.Schemas`

- `list(actionName:_:)`: `GET /audit_logs/actions/{actionName}/schemas`
- `create(actionName:_:)`: `POST /audit_logs/actions/{actionName}/schemas`

### `WorkOSContracts1.AuditLogs.Events`

- `create(_:_:)`: `POST /audit_logs/events`

### `WorkOSContracts1.AuditLogs.Exports`

- `create(_:)`: `POST /audit_logs/exports`
- `get(auditLogExportId:)`: `GET /audit_logs/exports/{auditLogExportId}`

### `WorkOSContracts1.Auth.Challenges`

- `verify(id:_:)`: `POST /auth/challenges/{id}/verify`

### `WorkOSContracts1.Auth.Factors`

- `get(id:)`: `GET /auth/factors/{id}`
- `delete(id:)`: `DELETE /auth/factors/{id}`
- `challenge(id:_:)`: `POST /auth/factors/{id}/challenge`

### `WorkOSContracts1.Auth.Factors.Enroll`

- `create(_:)`: `POST /auth/factors/enroll`

### `WorkOSContracts1.Authkit.Oauth2.Complete`

- `create(_:)`: `POST /authkit/oauth2/complete`

### `WorkOSContracts1.Authorization.Groups.RoleAssignments`

- `list(groupId:_:)`: `GET /authorization/groups/{groupId}/role_assignments`
- `create(groupId:_:)`: `POST /authorization/groups/{groupId}/role_assignments`
- `replace(groupId:_:)`: `PUT /authorization/groups/{groupId}/role_assignments`
- `update(groupId:_:)`: `PATCH /authorization/groups/{groupId}/role_assignments`
- `delete(groupId:_:)`: `DELETE /authorization/groups/{groupId}/role_assignments`
- `get(groupId:roleAssignmentId:)`: `GET /authorization/groups/{groupId}/role_assignments/{roleAssignmentId}`
- `delete(groupId:roleAssignmentId:)`: `DELETE /authorization/groups/{groupId}/role_assignments/{roleAssignmentId}`

### `WorkOSContracts1.Authorization.OrganizationMemberships`

- `check(organizationMembershipId:_:)`: `POST /authorization/organization_memberships/{organizationMembershipId}/check`

### `WorkOSContracts1.Authorization.OrganizationMemberships.Resources`

- `list(organizationMembershipId:_:)`: `GET /authorization/organization_memberships/{organizationMembershipId}/resources`

### `WorkOSContracts1.Authorization.OrganizationMemberships.Resources.Permissions`

- `list(organizationMembershipId:resourceId:_:)`: `GET /authorization/organization_memberships/{organizationMembershipId}/resources/{resourceId}/permissions`
- `list(organizationMembershipId:resourceTypeSlug:externalId:_:)`: `GET /authorization/organization_memberships/{organizationMembershipId}/resources/{resourceTypeSlug}/{externalId}/permissions`

### `WorkOSContracts1.Authorization.OrganizationMemberships.RoleAssignments`

- `list(organizationMembershipId:_:)`: `GET /authorization/organization_memberships/{organizationMembershipId}/role_assignments`
- `create(organizationMembershipId:_:)`: `POST /authorization/organization_memberships/{organizationMembershipId}/role_assignments`
- `update(organizationMembershipId:_:)`: `PATCH /authorization/organization_memberships/{organizationMembershipId}/role_assignments`
- `delete(organizationMembershipId:_:)`: `DELETE /authorization/organization_memberships/{organizationMembershipId}/role_assignments`
- `delete(organizationMembershipId:roleAssignmentId:)`: `DELETE /authorization/organization_memberships/{organizationMembershipId}/role_assignments/{roleAssignmentId}`

### `WorkOSContracts1.Authorization.Organizations.DefaultRole`

- `get(id:)`: `GET /authorization/organizations/{id}/default_role`
- `replace(id:_:)`: `PUT /authorization/organizations/{id}/default_role`

### `WorkOSContracts1.Authorization.Organizations.Resources`

- `get(id:resourceTypeSlug:externalId:)`: `GET /authorization/organizations/{id}/resources/{resourceTypeSlug}/{externalId}`
- `update(id:resourceTypeSlug:externalId:_:)`: `PATCH /authorization/organizations/{id}/resources/{resourceTypeSlug}/{externalId}`
- `delete(id:resourceTypeSlug:externalId:_:)`: `DELETE /authorization/organizations/{id}/resources/{resourceTypeSlug}/{externalId}`

### `WorkOSContracts1.Authorization.Organizations.Resources.OrganizationMemberships`

- `list(id:resourceTypeSlug:externalId:_:)`: `GET /authorization/organizations/{id}/resources/{resourceTypeSlug}/{externalId}/organization_memberships`

### `WorkOSContracts1.Authorization.Organizations.Resources.RoleAssignments`

- `list(id:resourceTypeSlug:externalId:_:)`: `GET /authorization/organizations/{id}/resources/{resourceTypeSlug}/{externalId}/role_assignments`

### `WorkOSContracts1.Authorization.Organizations.Roles`

- `list(id:)`: `GET /authorization/organizations/{id}/roles`
- `create(id:_:)`: `POST /authorization/organizations/{id}/roles`
- `get(id:slug:)`: `GET /authorization/organizations/{id}/roles/{slug}`
- `update(id:slug:_:)`: `PATCH /authorization/organizations/{id}/roles/{slug}`
- `delete(id:slug:)`: `DELETE /authorization/organizations/{id}/roles/{slug}`

### `WorkOSContracts1.Authorization.Organizations.Roles.Permissions`

- `create(id:slug:_:)`: `POST /authorization/organizations/{id}/roles/{slug}/permissions`
- `replace(id:slug:_:)`: `PUT /authorization/organizations/{id}/roles/{slug}/permissions`
- `delete(id:slug:permissionSlug:)`: `DELETE /authorization/organizations/{id}/roles/{slug}/permissions/{permissionSlug}`

### `WorkOSContracts1.Authorization.Permissions`

- `list(_:)`: `GET /authorization/permissions`
- `create(_:)`: `POST /authorization/permissions`
- `get(slug:)`: `GET /authorization/permissions/{slug}`
- `update(slug:_:)`: `PATCH /authorization/permissions/{slug}`
- `delete(slug:)`: `DELETE /authorization/permissions/{slug}`

### `WorkOSContracts1.Authorization.Resources`

- `list(_:)`: `GET /authorization/resources`
- `create(_:)`: `POST /authorization/resources`
- `get(resourceId:)`: `GET /authorization/resources/{resourceId}`
- `update(resourceId:_:)`: `PATCH /authorization/resources/{resourceId}`
- `delete(resourceId:_:)`: `DELETE /authorization/resources/{resourceId}`

### `WorkOSContracts1.Authorization.Resources.OrganizationMemberships`

- `list(resourceId:_:)`: `GET /authorization/resources/{resourceId}/organization_memberships`

### `WorkOSContracts1.Authorization.Resources.RoleAssignments`

- `list(resourceId:_:)`: `GET /authorization/resources/{resourceId}/role_assignments`

### `WorkOSContracts1.Authorization.Roles`

- `list()`: `GET /authorization/roles`
- `create(_:)`: `POST /authorization/roles`
- `get(slug:)`: `GET /authorization/roles/{slug}`
- `update(slug:_:)`: `PATCH /authorization/roles/{slug}`

### `WorkOSContracts1.Authorization.Roles.Permissions`

- `create(slug:_:)`: `POST /authorization/roles/{slug}/permissions`
- `replace(slug:_:)`: `PUT /authorization/roles/{slug}/permissions`

### `WorkOSContracts1.Client.Token`

- `create(_:)`: `POST /client/token`

### `WorkOSContracts1.Connect.Applications`

- `list(_:)`: `GET /connect/applications`
- `create(_:)`: `POST /connect/applications`
- `get(id:)`: `GET /connect/applications/{id}`
- `update(id:_:)`: `PUT /connect/applications/{id}`
- `delete(id:)`: `DELETE /connect/applications/{id}`

### `WorkOSContracts1.Connect.Applications.ClientSecrets`

- `list(id:)`: `GET /connect/applications/{id}/client_secrets`
- `create(id:_:)`: `POST /connect/applications/{id}/client_secrets`

### `WorkOSContracts1.Connect.ClientSecrets`

- `delete(id:)`: `DELETE /connect/client_secrets/{id}`

### `WorkOSContracts1.Connections`

- `list(_:)`: `GET /connections`
- `create(_:)`: `POST /connections`
- `get(id:)`: `GET /connections/{id}`
- `update(id:_:)`: `PATCH /connections/{id}`
- `delete(id:)`: `DELETE /connections/{id}`

### `WorkOSContracts1.Connections.SamlIdpSigningCerts`

- `list(id:)`: `GET /connections/{id}/saml_idp_signing_certs`
- `create(id:_:)`: `POST /connections/{id}/saml_idp_signing_certs`
- `delete(id:certificateId:)`: `DELETE /connections/{id}/saml_idp_signing_certs/{certificateId}`

### `WorkOSContracts1.Connections.SamlSpEncryptionCerts`

- `list(id:)`: `GET /connections/{id}/saml_sp_encryption_certs`
- `create(id:)`: `POST /connections/{id}/saml_sp_encryption_certs`
- `delete(id:certificateId:)`: `DELETE /connections/{id}/saml_sp_encryption_certs/{certificateId}`

### `WorkOSContracts1.Connections.SamlSpSigningCert`

- `get(id:)`: `GET /connections/{id}/saml_sp_signing_cert`
- `create(id:)`: `POST /connections/{id}/saml_sp_signing_cert`
- `delete(id:certificateId:)`: `DELETE /connections/{id}/saml_sp_signing_cert/{certificateId}`

### `WorkOSContracts2.DataIntegrations`

- `list(_:)`: `GET /data-integrations`
- `create(_:)`: `POST /data-integrations`
- `get(slug:_:)`: `GET /data-integrations/{slug}`
- `update(slug:_:_:)`: `PUT /data-integrations/{slug}`
- `delete(slug:_:)`: `DELETE /data-integrations/{slug}`
- `authorize(slug:_:)`: `POST /data-integrations/{slug}/authorize`
- `credentials(slug:_:)`: `POST /data-integrations/{slug}/credentials`
- `token(slug:_:)`: `POST /data-integrations/{slug}/token`

### `WorkOSContracts2.DataIntegrations.ApiKey`

- `create(slug:_:_:)`: `POST /data-integrations/{slug}/api-key`
- `replace(slug:_:)`: `PUT /data-integrations/{slug}/api-key`

### `WorkOSContracts2.DataIntegrations.ClientCredentials`

- `create(slug:_:_:)`: `POST /data-integrations/{slug}/client-credentials`
- `replace(slug:_:)`: `PUT /data-integrations/{slug}/client-credentials`

### `WorkOSContracts2.DataIntegrations.Finish`

- `create(_:)`: `POST /data-integrations/finish`

### `WorkOSContracts2.DataIntegrations.Organization`

- `get(slug:_:)`: `GET /data-integrations/{slug}/organization`
- `update(slug:_:_:)`: `PUT /data-integrations/{slug}/organization`
- `delete(slug:_:)`: `DELETE /data-integrations/{slug}/organization`

### `WorkOSContracts2.Directories`

- `list(_:)`: `GET /directories`
- `get(id:)`: `GET /directories/{id}`
- `delete(id:)`: `DELETE /directories/{id}`
- `sync(id:)`: `POST /directories/{id}/sync`

### `WorkOSContracts2.Directories.Groups`

- `list(id:_:)`: `GET /directories/{id}/groups`
- `get(id:groupId:)`: `GET /directories/{id}/groups/{groupId}`

### `WorkOSContracts2.Directories.Users`

- `list(id:_:)`: `GET /directories/{id}/users`
- `get(id:userId:)`: `GET /directories/{id}/users/{userId}`

### `WorkOSContracts2.DirectoryGroups`

- `list(_:)`: `GET /directory_groups`
- `get(id:)`: `GET /directory_groups/{id}`

### `WorkOSContracts2.DirectoryUsers`

- `list(_:)`: `GET /directory_users`
- `get(id:)`: `GET /directory_users/{id}`

### `WorkOSContracts2.Events`

- `list(_:)`: `GET /events`

### `WorkOSContracts2.FeatureFlags`

- `list(_:)`: `GET /feature-flags`
- `get(slug:)`: `GET /feature-flags/{slug}`

### `WorkOSContracts2.FeatureFlags.Disable`

- `replace(slug:)`: `PUT /feature-flags/{slug}/disable`

### `WorkOSContracts2.FeatureFlags.Enable`

- `replace(slug:)`: `PUT /feature-flags/{slug}/enable`

### `WorkOSContracts2.FeatureFlags.Targets`

- `update(slug:resourceId:)`: `POST /feature-flags/{slug}/targets/{resourceId}`
- `delete(slug:resourceId:)`: `DELETE /feature-flags/{slug}/targets/{resourceId}`

### `WorkOSContracts2.OrganizationDomains`

- `create(_:)`: `POST /organization_domains`
- `get(id:)`: `GET /organization_domains/{id}`
- `delete(id:)`: `DELETE /organization_domains/{id}`
- `verify(id:)`: `POST /organization_domains/{id}/verify`

### `WorkOSContracts2.Organizations`

- `list(_:)`: `GET /organizations`
- `create(_:)`: `POST /organizations`
- `get(id:)`: `GET /organizations/{id}`
- `update(id:_:)`: `PUT /organizations/{id}`
- `delete(id:)`: `DELETE /organizations/{id}`

### `WorkOSContracts2.Organizations.ApiKeys`

- `list(id:_:)`: `GET /organizations/{id}/api_keys`
- `create(id:_:)`: `POST /organizations/{id}/api_keys`

### `WorkOSContracts2.Organizations.AuditLogConfiguration`

- `get(id:)`: `GET /organizations/{id}/audit_log_configuration`

### `WorkOSContracts2.Organizations.AuditLogsRetention`

- `get(id:)`: `GET /organizations/{id}/audit_logs_retention`
- `replace(id:_:)`: `PUT /organizations/{id}/audit_logs_retention`

### `WorkOSContracts2.Organizations.AuthorizedApplications`

- `list(id:_:)`: `GET /organizations/{id}/authorized_applications`

### `WorkOSContracts2.Organizations.ConnectedAccounts`

- `get(id:slug:_:)`: `GET /organizations/{id}/connected_accounts/{slug}`
- `update(id:slug:_:_:)`: `POST /organizations/{id}/connected_accounts/{slug}`
- `update(id:slug:_:_:)`: `PUT /organizations/{id}/connected_accounts/{slug}`
- `delete(id:slug:_:)`: `DELETE /organizations/{id}/connected_accounts/{slug}`

### `WorkOSContracts2.Organizations.DataIntegrationConfigurations`

- `list(id:_:)`: `GET /organizations/{id}/data_integration_configurations`
- `replace(id:slug:_:_:)`: `PUT /organizations/{id}/data_integration_configurations/{slug}`

### `WorkOSContracts2.Organizations.DataProviders`

- `list(id:_:)`: `GET /organizations/{id}/data_providers`

### `WorkOSContracts2.Organizations.ExternalId`

- `get(externalId:)`: `GET /organizations/external_id/{externalId}`

### `WorkOSContracts2.Organizations.FeatureFlags`

- `list(id:_:)`: `GET /organizations/{id}/feature-flags`

### `WorkOSContracts2.Organizations.Groups`

- `list(id:_:)`: `GET /organizations/{id}/groups`
- `create(id:_:)`: `POST /organizations/{id}/groups`
- `get(id:groupId:)`: `GET /organizations/{id}/groups/{groupId}`
- `update(id:groupId:_:)`: `PATCH /organizations/{id}/groups/{groupId}`
- `delete(id:groupId:)`: `DELETE /organizations/{id}/groups/{groupId}`

### `WorkOSContracts2.Organizations.Groups.OrganizationMemberships`

- `list(id:groupId:_:)`: `GET /organizations/{id}/groups/{groupId}/organization-memberships`
- `create(id:groupId:_:)`: `POST /organizations/{id}/groups/{groupId}/organization-memberships`
- `update(id:groupId:_:)`: `PATCH /organizations/{id}/groups/{groupId}/organization-memberships`
- `delete(id:groupId:omId:)`: `DELETE /organizations/{id}/groups/{groupId}/organization-memberships/{omId}`

### `WorkOSContracts2.Organizations.IssuerTrusts`

- `list(id:)`: `GET /organizations/{id}/issuer_trusts`
- `create(id:_:)`: `POST /organizations/{id}/issuer_trusts`
- `get(id:issuerTrustId:)`: `GET /organizations/{id}/issuer_trusts/{issuerTrustId}`
- `update(id:issuerTrustId:_:)`: `PATCH /organizations/{id}/issuer_trusts/{issuerTrustId}`
- `delete(id:issuerTrustId:)`: `DELETE /organizations/{id}/issuer_trusts/{issuerTrustId}`

### `WorkOSContracts2.Organizations.ItContacts`

- `list(id:)`: `GET /organizations/{id}/it_contacts`
- `create(id:_:)`: `POST /organizations/{id}/it_contacts`
- `delete(id:contactId:)`: `DELETE /organizations/{id}/it_contacts/{contactId}`
- `invite(id:contactId:_:)`: `POST /organizations/{id}/it_contacts/{contactId}/invite`
- `revoke(id:contactId:)`: `POST /organizations/{id}/it_contacts/{contactId}/revoke`

### `WorkOSContracts2.Platform.Teams`

- `create(_:)`: `POST /platform/teams`
- `get(teamId:)`: `GET /platform/teams/{teamId}`

### `WorkOSContracts2.Portal.GenerateLink`

- `create(_:)`: `POST /portal/generate_link`

### `WorkOSContracts2.Portal.RevokeLink`

- `create(_:)`: `POST /portal/revoke_link`

### `WorkOSContracts2.ProtectedResources`

- `list(_:)`: `GET /protected_resources`
- `create(_:)`: `POST /protected_resources`
- `get(id:)`: `GET /protected_resources/{id}`
- `update(id:_:)`: `PATCH /protected_resources/{id}`
- `delete(id:)`: `DELETE /protected_resources/{id}`

### `WorkOSContracts2.ProtectedResources.AgentBlueprints`

- `replace(id:agentBlueprintId:)`: `PUT /protected_resources/{id}/agent_blueprints/{agentBlueprintId}`
- `delete(id:agentBlueprintId:)`: `DELETE /protected_resources/{id}/agent_blueprints/{agentBlueprintId}`

### `WorkOSContracts2.ProtectedResources.Indicators`

- `list(id:_:)`: `GET /protected_resources/{id}/indicators`
- `replace(id:indicatorId:)`: `PUT /protected_resources/{id}/indicators/{indicatorId}`
- `delete(id:indicatorId:)`: `DELETE /protected_resources/{id}/indicators/{indicatorId}`

### `WorkOSContracts2.ProtectedResources.Permissions`

- `list(id:_:)`: `GET /protected_resources/{id}/permissions`
- `create(id:_:)`: `POST /protected_resources/{id}/permissions`
- `replace(id:permissionSlug:_:)`: `PUT /protected_resources/{id}/permissions/{permissionSlug}`
- `delete(id:permissionSlug:)`: `DELETE /protected_resources/{id}/permissions/{permissionSlug}`

### `WorkOSContracts2.Radar.Attempts`

- `create(_:)`: `POST /radar/attempts`
- `update(id:_:)`: `PUT /radar/attempts/{id}`

### `WorkOSContracts2.Radar.Detections`

- `get(id:)`: `GET /radar/detections/{id}`

### `WorkOSContracts2.Radar.Lists`

- `update(type:action:_:)`: `POST /radar/lists/{type}/{action}`
- `delete(type:action:_:)`: `DELETE /radar/lists/{type}/{action}`

### `WorkOSContracts2.Sso.Authorize`

- `get(_:)`: `GET /sso/authorize?response_type=code`

### `WorkOSContracts2.Sso.Jwks`

- `get(clientId:)`: `GET /sso/jwks/{clientId}`

### `WorkOSContracts2.Sso.Logout`

- `get(_:)`: `GET https://auth.workos.com/sso/logout`

### `WorkOSContracts2.Sso.Logout.Authorize`

- `create(_:)`: `POST https://auth.workos.com/sso/logout/authorize`

### `WorkOSContracts2.Sso.Profile`

- `get()`: `GET /sso/profile`

### `WorkOSContracts2.Sso.Token`

- `create(_:_:)`: `POST /sso/token`

### `WorkOSContracts3.UserManagement.Authenticate`

- `create(_:)`: `POST /user_management/authenticate`

### `WorkOSContracts3.UserManagement.AuthkitOauthResources`

- `list(_:)`: `GET /user_management/authkit_oauth_resources`
- `create(_:)`: `POST /user_management/authkit_oauth_resources`
- `delete(id:)`: `DELETE /user_management/authkit_oauth_resources/{id}`

### `WorkOSContracts3.UserManagement.Authorize`

- `get(_:)`: `GET /user_management/authorize?response_type=code`

### `WorkOSContracts3.UserManagement.Authorize.Device`

- `create(_:)`: `POST /user_management/authorize/device`

### `WorkOSContracts3.UserManagement.CorsOrigins`

- `list(_:)`: `GET /user_management/cors_origins`
- `create(_:)`: `POST /user_management/cors_origins`
- `delete(id:)`: `DELETE /user_management/cors_origins/{id}`

### `WorkOSContracts3.UserManagement.EmailVerification`

- `get(id:)`: `GET /user_management/email_verification/{id}`

### `WorkOSContracts3.UserManagement.Invitations`

- `list(_:)`: `GET /user_management/invitations`
- `create(_:)`: `POST /user_management/invitations`
- `get(id:)`: `GET /user_management/invitations/{id}`
- `accept(id:)`: `POST /user_management/invitations/{id}/accept`
- `resend(id:_:)`: `POST /user_management/invitations/{id}/resend`
- `revoke(id:)`: `POST /user_management/invitations/{id}/revoke`

### `WorkOSContracts3.UserManagement.Invitations.ByToken`

- `get(token:)`: `GET /user_management/invitations/by_token/{token}`

### `WorkOSContracts3.UserManagement.JwtTemplate`

- `get()`: `GET /user_management/jwt_template`
- `update(_:)`: `PUT /user_management/jwt_template`

### `WorkOSContracts3.UserManagement.LogoutUris`

- `list(_:)`: `GET /user_management/logout_uris`
- `create(_:)`: `POST /user_management/logout_uris`
- `delete(id:)`: `DELETE /user_management/logout_uris/{id}`

### `WorkOSContracts3.UserManagement.MagicAuth`

- `create(_:)`: `POST /user_management/magic_auth`
- `get(id:)`: `GET /user_management/magic_auth/{id}`

### `WorkOSContracts3.UserManagement.OrganizationMemberships`

- `list(_:)`: `GET /user_management/organization_memberships`
- `create(_:)`: `POST /user_management/organization_memberships`
- `get(id:)`: `GET /user_management/organization_memberships/{id}`
- `update(id:_:)`: `PUT /user_management/organization_memberships/{id}`
- `delete(id:)`: `DELETE /user_management/organization_memberships/{id}`

### `WorkOSContracts3.UserManagement.OrganizationMemberships.Deactivate`

- `replace(id:)`: `PUT /user_management/organization_memberships/{id}/deactivate`

### `WorkOSContracts3.UserManagement.OrganizationMemberships.Groups`

- `list(id:_:)`: `GET /user_management/organization_memberships/{id}/groups`

### `WorkOSContracts3.UserManagement.OrganizationMemberships.Reactivate`

- `replace(id:)`: `PUT /user_management/organization_memberships/{id}/reactivate`

### `WorkOSContracts3.UserManagement.PasswordReset`

- `create(_:)`: `POST /user_management/password_reset`
- `get(id:)`: `GET /user_management/password_reset/{id}`

### `WorkOSContracts3.UserManagement.PasswordReset.Confirm`

- `create(_:)`: `POST /user_management/password_reset/confirm`

### `WorkOSContracts3.UserManagement.RadarChallenges`

- `create(_:)`: `POST /user_management/radar_challenges`
- `get(id:)`: `GET /user_management/radar_challenges/{id}`

### `WorkOSContracts3.UserManagement.RedirectUris`

- `list(_:)`: `GET /user_management/redirect_uris`
- `create(_:)`: `POST /user_management/redirect_uris`
- `get(id:)`: `GET /user_management/redirect_uris/{id}`
- `update(id:_:)`: `PATCH /user_management/redirect_uris/{id}`
- `delete(id:)`: `DELETE /user_management/redirect_uris/{id}`

### `WorkOSContracts3.UserManagement.Sessions.Logout`

- `get(_:)`: `GET /user_management/sessions/logout`

### `WorkOSContracts3.UserManagement.Sessions.Revoke`

- `create(_:)`: `POST /user_management/sessions/revoke`

### `WorkOSContracts3.UserManagement.Users`

- `list(_:)`: `GET /user_management/users`
- `create(_:)`: `POST /user_management/users`
- `get(id:)`: `GET /user_management/users/{id}`
- `update(id:_:)`: `PUT /user_management/users/{id}`
- `delete(id:)`: `DELETE /user_management/users/{id}`

### `WorkOSContracts3.UserManagement.Users.ApiKeys`

- `list(id:_:)`: `GET /user_management/users/{id}/api_keys`
- `create(id:_:)`: `POST /user_management/users/{id}/api_keys`

### `WorkOSContracts3.UserManagement.Users.AuthFactors`

- `list(id:_:)`: `GET /user_management/users/{id}/auth_factors`
- `create(id:_:)`: `POST /user_management/users/{id}/auth_factors`

### `WorkOSContracts3.UserManagement.Users.AuthorizedApplications`

- `list(id:_:)`: `GET /user_management/users/{id}/authorized_applications`
- `delete(id:applicationId:)`: `DELETE /user_management/users/{id}/authorized_applications/{applicationId}`

### `WorkOSContracts3.UserManagement.Users.ConnectedAccounts`

- `get(id:slug:_:)`: `GET /user_management/users/{id}/connected_accounts/{slug}`
- `update(id:slug:_:_:_:)`: `POST /user_management/users/{id}/connected_accounts/{slug}`
- `update(id:slug:_:_:)`: `PUT /user_management/users/{id}/connected_accounts/{slug}`
- `delete(id:slug:_:)`: `DELETE /user_management/users/{id}/connected_accounts/{slug}`

### `WorkOSContracts3.UserManagement.Users.DataProviders`

- `list(id:_:)`: `GET /user_management/users/{id}/data_providers`

### `WorkOSContracts3.UserManagement.Users.EmailChange.Confirm`

- `create(id:_:)`: `POST /user_management/users/{id}/email_change/confirm`

### `WorkOSContracts3.UserManagement.Users.EmailChange.Send`

- `create(id:_:)`: `POST /user_management/users/{id}/email_change/send`

### `WorkOSContracts3.UserManagement.Users.EmailVerification.Confirm`

- `create(id:_:)`: `POST /user_management/users/{id}/email_verification/confirm`

### `WorkOSContracts3.UserManagement.Users.EmailVerification.Send`

- `create(id:_:)`: `POST /user_management/users/{id}/email_verification/send`

### `WorkOSContracts3.UserManagement.Users.ExternalId`

- `get(externalId:)`: `GET /user_management/users/external_id/{externalId}`

### `WorkOSContracts3.UserManagement.Users.FeatureFlags`

- `list(id:_:)`: `GET /user_management/users/{id}/feature-flags`

### `WorkOSContracts3.UserManagement.Users.Identities`

- `get(provider:idpId:)`: `GET /user_management/users/identities/{provider}/{idpId}`
- `list(id:)`: `GET /user_management/users/{id}/identities`

### `WorkOSContracts3.UserManagement.Users.PendingAuths.Revoke`

- `create(id:_:)`: `POST /user_management/users/{id}/pending_auths/revoke`

### `WorkOSContracts3.UserManagement.Users.Sessions`

- `list(id:_:)`: `GET /user_management/users/{id}/sessions`

### `WorkOSContracts3.UserManagement.WaitlistEntries`

- `delete(id:)`: `DELETE /user_management/waitlist_entries/{id}`
- `approve(id:)`: `POST /user_management/waitlist_entries/{id}/approve`
- `deny(id:)`: `POST /user_management/waitlist_entries/{id}/deny`

### `WorkOSContracts3.UserManagement.Waitlists`

- `list()`: `GET /user_management/waitlists`
- `get(id:)`: `GET /user_management/waitlists/{id}`

### `WorkOSContracts3.UserManagement.Waitlists.Entries`

- `list(id:_:)`: `GET /user_management/waitlists/{id}/entries`
- `create(id:_:)`: `POST /user_management/waitlists/{id}/entries`

### `WorkOSContracts3.Vault.V1.Keys`

- `get(_:)`: `GET /vault/v1/keys`
- `get(id:)`: `GET /vault/v1/keys/{id}`
- `update(id:_:)`: `PUT /vault/v1/keys/{id}`
- `delete(id:)`: `DELETE /vault/v1/keys/{id}`

### `WorkOSContracts3.Vault.V1.Keys.DataKey`

- `create(_:)`: `POST /vault/v1/keys/data-key`

### `WorkOSContracts3.Vault.V1.Keys.Decrypt`

- `create(_:)`: `POST /vault/v1/keys/decrypt`

### `WorkOSContracts3.Vault.V1.Keys.Metadata`

- `replace(_:)`: `PUT /vault/v1/keys/metadata`

### `WorkOSContracts3.Vault.V1.Keys.Rekey`

- `create(_:)`: `POST /vault/v1/keys/rekey`

### `WorkOSContracts3.Vault.V1.Kv`

- `get(_:)`: `GET /vault/v1/kv`
- `create(_:)`: `POST /vault/v1/kv`
- `get(id:)`: `GET /vault/v1/kv/{id}`
- `update(id:_:)`: `PUT /vault/v1/kv/{id}`
- `delete(id:_:)`: `DELETE /vault/v1/kv/{id}`

### `WorkOSContracts3.Vault.V1.Kv.Metadata`

- `get(id:)`: `GET /vault/v1/kv/{id}/metadata`

### `WorkOSContracts3.Vault.V1.Kv.Name`

- `get(name:)`: `GET /vault/v1/kv/name/{name}`

### `WorkOSContracts3.Vault.V1.Kv.Versions`

- `get(id:)`: `GET /vault/v1/kv/{id}/versions`

### `WorkOSContracts3.WebhookEndpoints`

- `list(_:)`: `GET /webhook_endpoints`
- `create(_:)`: `POST /webhook_endpoints`
- `get(id:)`: `GET /webhook_endpoints/{id}`
- `update(id:_:)`: `PATCH /webhook_endpoints/{id}`
- `delete(id:)`: `DELETE /webhook_endpoints/{id}`

### `WorkOSContracts4.Widgets.Token`

- `create(_:)`: `POST /widgets/token`

## Laws

- `WorkOS.API.Laws.reads(_:)`

## Left out

- The check of a received webhook's signature: it is not part of the API that the description gives.

## Notice

`Tests/Fixtures/openapi.yaml` is WorkOS's, under the MIT licence in `Tests/Fixtures/LICENSE.txt`.
