# Schema v1

Machine-readable contract for SecureFix `result.json` (Evidence Bundle core record).

| File | Role |
|------|------|
| [`result-schema.json`](result-schema.json) | JSON Schema (draft 2020-12) |
| [`../RESULT-SCHEMA.md`](../RESULT-SCHEMA.md) | Human field table |

- **Schema id string in payloads:** `"schema": "1"`
- **Languages:** `go` | `python` | `javascript` (same contract)
- **Mixed delivery:** optional `languages[]`, `run_kind=mixed_delivery`, `language_scopes[]` (additive, schema still `"1"`)
- **Not:** compliance certificate, SIEM/SOAR product, or who-pressed-Run attestation

Validate samples against this file with any draft-2020-12 JSON Schema validator.