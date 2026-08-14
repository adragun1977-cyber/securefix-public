   ┌────┐
   │ SF │  SecureFix
   └────┘

**Проверяем код так, как вы защищаете бизнес**
*We audit code the way you protect your business*

---

# Audit report example-good

Status: **pipeline completed — no findings in declared scope** | Finding severity aggregate: **low (severity aggregate, not a risk rating)**

## Provenance
- Audit run: `audit_ea2db29723debb69`
- Schema: `1` | Product: `0.2.0-phase1-alpha`
- Tenant: `demo` | Technical rule profile: `baseline` | Locale: `en`
- Mode requested: `standard` | effective: `standard`
- Code fingerprint: `sha256:88531c1ddb8717535a19ef3a8e28e495522d1b9903b03c4e0834b490323844a4`
- Correlation: `demo-good`

## Trust Summary
**What you can trust**
- Result bound to audit run `audit_ea2db29723debb69`, schema `1`.
- Code fingerprint: `sha256:88531c1ddb87...` (full value in Provenance).
- Findings come from the tool pipeline; operator may dismiss false positives separately.
- Policy context (technical rule profile, not compliance certification): `baseline` | product: `0.2.0-phase1-alpha`.

**Out of scope for this audit**
- Infrastructure / network / cloud penetration testing.
- Runtime dynamic analysis / fuzzing.
- Secrets outside the submitted source tree (CI secrets, vaults).
- Certification (ISO/SOC2) or a guarantee of zero vulnerabilities.

## Summary
All audit stages passed

## Stages
Requested mode: `standard` | effective: `standard`
- fmt: OK
- vet: n/a
- gosec: OK
- build: n/a
- test: OK
- govulncheck: OK
- run: OK

## Findings
No issues reported.

## Fixes (Phase 3)
Auto-generated patches: not available in Phase 0

---

© 2026 Dragun Aleksandr. All rights reserved. SecureFix.
