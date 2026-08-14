# SecureFix — sample Evidence Bundle (demo)

Product 2.0 · pilot candidate · anonymized Go demo fixtures · not a paid client delivery.
Same Bundle schema as Python / JavaScript operator contour.

## Contents (typical)

- `result.json` — Audit Record (schema v1), including `provenance`
- `result.md` / `отчёт.md` — human-readable report
- `result.pdf` / `result.ru.pdf` / `result.es.pdf` — EN / RU / ES PDF
- `acceptance_criteria.json` — technical policy profile used for pass/fail (not a certificate)
- `sbom.cdx.json` — CycloneDX lite from `go list -m` when go.mod is in scope
- `scanner_versions.json` — tool versions for comparable re-runs
- `environment.json` — OS/arch/Go + mirrored provenance
- `validation.json` / `bundle_manifest.json` — integrity hashes after seal
- `evidence/` — raw scanner outputs
- `finding-reviews.json` / `review.json` — operator decisions (if any)

## What this demonstrates

- Portable acceptance / audit-record pack for a Go delivery
- Hash validation of the sealed Bundle
- Provenance fields: git (when available), `config_hash`, `excluded_paths`, `scope_root`, optional `audited_by` label

## What this is not

- Not a compliance certification (ISO/SOC2/CRA)
- Not cryptographic attestation of who pressed Run (Phase 3)
- Not production / bank-ready claims
- SBOM is operator-generated module list — not third-party attested

## Note on git fields

This demo fixture is a small folder (not always a live git checkout). `git_working_tree` may be `unavailable` here. On Owner-run against a real repository, `git_commit` / `git_branch` / clean|dirty are filled from live git (or from import-time capture).

```text
securefix verify --dir <unpacked-folder>
```

Or browser check: https://securefix.pro/verify.html

Product site: https://securefix.pro
