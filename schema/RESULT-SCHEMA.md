# result.json — schema v1 (public)

Stable contract for SecureFix CLI / GUI / Evidence Bundle consumers.

**Schema version:** `"1"`  
**JSON Schema:** [`v1/result-schema.json`](v1/result-schema.json)  
**Product line:** Product 2.0 · pilot candidate (`2.0.0-pilot-candidate`)  
**Languages:** `go` | `python` | `javascript` (same schema). Public samples often `go`.

Not a compliance standard. Demo fixtures only when shipped as samples.

## Top-level fields

| Field | Type | Required | Description |
|-------|------|----------|-------------|
| `schema` | string | yes | Always `"1"` until a breaking bump |
| `audit_run_id` | string | yes | Unique ID for this audit execution |
| `submission_id` | string | yes | Submission / intake ID |
| `code_fingerprint` | string | no* | `sha256:<hex>` of audited sources when set |
| `tenant_id` | string | yes | Org ID; often `"local"` in demos |
| `correlation_id` | string | no | Links related audits |
| `policy_pack` | string | yes | Technical rule profile (e.g. `baseline`) — **not** a certification claim |
| `report_locale` | string | yes | `en` \| `ru` \| `es` |
| `product_version` | string | yes | SecureFix product version string |
| `language` | string | yes | `go` \| `python` \| `javascript` (dominant in mixed runs) |
| `languages` | string[] | no | Mixed delivery contour list |
| `run_kind` | string | no | `single` \| `mixed_delivery` |
| `language_scopes` | array | no | Per-language scope in mixed runs |
| `status` | string | yes | `passed` \| `failed` \| `issues_found` |
| `audit_score` | string | no | `low_risk` \| `medium_risk` \| `high_risk` |
| `summary` | string | yes | Executive summary |
| `duration_sec` | number | yes | Wall-clock duration |
| `exit_codes` | object | yes | Stage → exit code (`null` = skipped) |
| `findings` | array | yes | May be empty |
| `logs` | object | no | Truncated stage output |
| `provenance` | object | no* | Git / config / scope context when set |

### `provenance` (additive)

| Field | Type | Description |
|-------|------|-------------|
| `git_commit` | string | HEAD SHA when available |
| `git_branch` | string | Branch (or `HEAD` if detached) |
| `git_working_tree` | string | `clean` \| `dirty` \| `unavailable` |
| `git_capture` | string | `live` \| `manifest` \| `none` |
| `audited_by` | string | Operator label — **not** attestation |
| `config_hash` | string | `sha256:<hex>` of config snapshot |
| `excluded_paths` | string[] | Out-of-scope patterns |
| `scope_root` | string | Relative scope root (`.` = whole submission) |
| `scope_kind` | string | e.g. `directory` |

## Finding object

| Field | Type | Required |
|-------|------|----------|
| `id` | string | yes |
| `category` | string | yes — `security` \| `compliance` \| `modernization` |
| `title` | string | yes |
| `severity` | string | yes — `critical` \| `high` \| `medium` \| `low` \| `info` |
| `file` | string | no |
| `line_start` / `line_end` | int | no |
| `evidence` | string | no |
| `recommendation` | string | no |
| `source` | string | no — typically `tool` |
| `language` | string | no — `go` \| `python` \| `javascript` (set in mixed delivery) |
| `fix_available` | bool | no |

## Bundle companions

- `scanner_versions.json` — tool versions  
- `environment.json` — runtime + mirrored provenance  
- `validation.json` / manifest hashes — integrity after seal  
- Human PDF / markdown report  
- Optional: `sbom.cdx.json`, review records, SARIF export when present  

Hashes prove pack integrity after seal — **not** cryptographic attestation of who pressed Run (roadmap).

## Versioning

- **Additive** optional fields → stay on schema `"1"`  
- **Breaking** rename/remove/type change → bump schema version  

## Links

- Site: https://securefix.pro  
- Schema page: https://securefix.pro/schema-v1.html  
- Verify helper: https://securefix.pro/verify.html  
- Samples: [`../samples/`](../samples/)
