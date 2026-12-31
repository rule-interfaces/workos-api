# Notice

`openapi.yaml` in this folder is WorkOS's description of its API, copied from
https://github.com/workos/openapi-spec, where its path on `main` is `spec/open-api-spec.yaml`. The weekly update (`.github/workflows/update.yml`)
copies it again, by the address in `source.json`, so the file's history says when each copy was made. It is
licensed under the MIT License, the text of which is in `LICENSE.txt`, unchanged from there; the update stops when that
text changes.

The file was not changed by us, apart from its name.

## Corrections

The generator reads the description with the corrections of `profile.json`. Each follows the description itself:

| Correction | Why |
|---|---|
| `metadata` of an audit log actor, target and event is a map of text, number or flag | the description states it with `patternProperties`, which is not read |
| five list schemas name `list_metadata` once in `required` | the description names it twice |
| an update of an organization membership is one object with `role_slug` and `role_slugs`, both optional | the description states the choice between them with `not`, which gave an empty first choice |
| `x-place` on paths | the description names one path value differently on neighbouring paths (`organizationId`, `organization_id`, `id`), so the chain of calls places them together |

The `types`, `steps` and `operations` of the profile give names and change nothing the server reads.
