   ┌────┐
   │ SF │  SecureFix
   └────┘

**Проверяем код так, как вы защищаете бизнес**
*We audit code the way you protect your business*

---

# Audit report example-bad

Status: **pipeline finished with findings (failed)** | Finding severity aggregate: **high (severity aggregate, not a risk rating)**

## Provenance
- Audit run: `audit_9acdef68639113f5`
- Schema: `1` | Product: `0.2.0-phase1-alpha`
- Tenant: `demo` | Technical rule profile: `baseline` | Locale: `en`
- Mode requested: `standard` | effective: `standard-fail-fast` | stopped after: `gosec`
- Code fingerprint: `sha256:31cb72254c3f8889437d9533159347ba9810374c5de7ba1ae47fcaebb6c46914`
- Git: `unavailable` (capture `none`)
- Config hash: `sha256:8055ba39cfc75681a896abbb7751daca1b417fd6ebd90bc496648fdc685b85bc`
- Operator label: `securefix-demo` (not cryptographic attestation)
- Scope: `.` (directory)
- Excluded paths: 42 patterns (see `provenance.excluded_paths` in result.json)
- Correlation: `demo-bad-case`

## Trust Summary
**What you can trust**
- Result bound to audit run `audit_9acdef68639113f5`, schema `1`.
- Code fingerprint: `sha256:31cb72254c3f...` (full value in Provenance).
- Findings come from the tool pipeline; operator may dismiss false positives separately.
- Policy context (technical rule profile, not compliance certification): `baseline` | product: `0.2.0-phase1-alpha`.

**Out of scope for this audit**
- Infrastructure / network / cloud penetration testing.
- Runtime dynamic analysis / fuzzing.
- Secrets outside the submitted source tree (CI secrets, vaults).
- Certification (ISO/SOC2) or a guarantee of zero vulnerabilities.

## Summary
1 finding(s) (high: 1, medium: 0, low: 0)

## Stages
Requested mode: `standard` | effective: `standard-fail-fast` | termination: `gosec`
- fmt: OK
- vet: n/a
- gosec: FAIL
- build: n/a
- test: SKIP
- govulncheck: OK
- run: SKIP

## Findings
No open issues for the executive report (operator decisions may be listed below).

## Operator decisions
Scanner finding preserved; decision recorded separately (who / when / rationale / scope).

### [HIGH] GOSEC-G101 — Potential hardcoded credentials (security)
File: main.go

```
7: // Intentional demo finding (gosec G101).
8: const apiKey = "sk-live-hardcoded-secret-key"
9:
```

Recommendation: Review gosec rule and remediate the reported pattern
Decision: `accepted` | scope: `finding` | by: `operator-demo` | at: `2026-07-17T12:00:00Z`
Rationale: Confirmed true positive: intentional demo hardcoded secret (gosec G101).

## Fixes (Phase 3)
Auto-generated patches: not available in Phase 0

---

© 2026 Dragun Aleksandr. All rights reserved. SecureFix.
