# Notice

`openapi.yaml` in this folder is WorkOS's description of its API, copied from
https://github.com/workos/openapi-spec at commit `990687a2bd2340f47cc671535b6fe6a0bb5409f0` (committed 23 December
2026), where it is `spec/open-api-spec.yaml`. It was copied on 27 December 2026; the file was then still the same on
the repository's newest commit. It is licensed under the MIT License, the text of which is in `LICENSE.txt`,
unchanged from that commit.

The file was not changed: it is byte-identical to the one at that commit, apart from its name.

## Corrections

The generator reads the description with the corrections of `profile.json`. Each follows the description itself:

| Correction | Why |
|---|---|
| `metadata` of an audit log actor, target and event is a map of text, number or flag | the description states it with `patternProperties`, which is not read |
| five list schemas name `list_metadata` once in `required` | the description names it twice |
| an update of an organization membership is one object with `role_slug` and `role_slugs`, both optional | the description states the choice between them with `not`, which gave an empty first choice |
| `x-place` on paths | the description names one path value differently on neighbouring paths (`organizationId`, `organization_id`, `id`), so the chain of calls places them together |

The `types`, `steps` and `operations` of the profile give names and change nothing the server reads.
