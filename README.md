# workos-api

An unofficial interface for the WorkOS API. Not affiliated with WorkOS.

The WorkOS API as Swift types and calls, generated from the vendor's OpenAPI description.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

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

Module `Lazy` here has the same name as the one of guillermomuntaner/Burritos; to use both, write:

`.product(name: "Burritos", package: "Burritos", moduleAliases: ["Lazy": "BurritosLazy"])`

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
