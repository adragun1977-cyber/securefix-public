# SBOM note (sample Bundles)

Demo Evidence Bundles may include `sbom.cdx.json` (CycloneDX-style lite).

## How to read it

- Generated in the **operator contour** from the audited project’s dependency view (e.g. Go modules when `go.mod` is in scope; language-specific pins for Python/JS when present).
- Useful for **reproducibility context** alongside `scanner_versions.json` and `environment.json`.
- **Not** a third-party attested SBOM, not a compliance certificate, not a supply-chain attestation product claim.

## Related files in a sealed Bundle

| File | Role |
|------|------|
| `sbom.cdx.json` | Dependency / pin snapshot when produced |
| `scanner_versions.json` | Tool versions used in the run |
| `environment.json` | Runtime / OS / language / mirrored provenance |
| `validation.json` | Integrity hashes after seal |

Product 2.0 · pilot candidate · https://securefix.pro
