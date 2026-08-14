   ┌────┐
   │ SF │  SecureFix
   └────┘

**Проверяем код так, как вы защищаете бизнес**
*We audit code the way you protect your business*

---

# Audit report trial-chi-pg

Status: **pipeline finished with findings (failed)** | Finding severity aggregate: **high (severity aggregate, not a risk rating)**

## Provenance
- Audit run: `audit_0c050297b97e882e`
- Schema: `1` | Product: `0.1.4-phase0`
- Tenant: `local` | Technical rule profile: `baseline` | Locale: `en`

## Trust Summary
**What you can trust**
- Result bound to audit run `audit_0c050297b97e882e`, schema `1`.
- Findings come from the tool pipeline; operator may dismiss false positives separately.
- Policy context (technical rule profile, not compliance certification): `baseline` | product: `0.1.4-phase0`.

**Out of scope for this audit**
- Infrastructure / network / cloud penetration testing.
- Runtime dynamic analysis / fuzzing.
- Secrets outside the submitted source tree (CI secrets, vaults).
- Certification (ISO/SOC2) or a guarantee of zero vulnerabilities.

## Summary
7 finding(s) (high: 7, medium: 0, low: 0)

## Stages
- fmt: OK
- vet: OK
- gosec: OK
- build: OK
- test: FAIL
- govulncheck: FAIL
- run: SKIP

## Findings

### [HIGH] TEST — Tests failed (security)

```
?   	github.com/yourusername/go-chi-postgres-starter/cmd/api	[no test files]
?   	github.com/yourusername/go-chi-postgres-starter/cmd/api/database	[no test files]
?   	github.com/yourusername/go-chi-postgres-starter/cmd/api/errors	[no test files]
?   	github.com/yourusername/go-chi-postgres-starter/cmd/api/handlers	[no test files]
ok  	github.com/yourusername/go-chi-postgres-starter/cmd/api/middleware	0.499s
?   	github.com/yourusername/go-chi-postgres-starter/cmd/api/models	[no test files]
ok  	github.com/yourusername/go-chi-postgres-starter/cmd/api/queue	8.530s
?   	github.com/yourusername/go-chi-postgres-starter/cmd/api/repository	[no test files]
?   	github.com/yourusername/go-chi-postgres-starter/cmd/api/services	[no test files]
ok  	github.com/yourusername/go-chi-postgres-starter/cmd/api/utils	3.122s
?   	github.com/yourusername/go-chi-postgres-starter/cmd/queue-monitor	[no test files]
?   	github.com/yourusername/go-chi-postgres-starter/cmd/test-queue	[no test files]
?   	github.com/yourusername/go-chi-postgres-starter/docs	[no test files]
--- FAIL: TestHealthEndpoint (0.10s)
    api_test.go:55: 
        	Error Trace:	Desktop/Репо на анализ/go-chi-postgres-starter-main/go-chi-postgres-starter-main/tests/api_test.go:55
        	            				Desktop/Репо на анализ/go-chi-postgres-starter-main/go-chi-postgres-starter-main/tests/api_test.go:118
        	Error:      	Received unexpected error:
        	            	failed to ping database: failed to connect to `user=postgres database=go_api_starter_test`:
        	            		[::1]:5434 (localhost): dial error: dial tcp [::1]:5434: connectex: No connection could be made because the target machine actively refused it.
        	            		127.0.0.1:5434 (localhost): dial error: dial tcp 127.0.0.1:5434: connectex: No connection could be made because the target machine actively refused it.
        	Test:       	TestHealthEndpoint
        	Messages:   	Failed 
...(truncated)
```

Recommendation: Fix failing tests before delivery

### [HIGH] GOVULN-MOD-golang-org-x-net-v0-46-0 — 7 known CVEs in golang.org/x/net@v0.46.0 (security)
File: go.mod

```
Module: golang.org/x/net@v0.46.0
OSVs (7): GO-2026-4918, GO-2026-5025, GO-2026-5026, GO-2026-5027, GO-2026-5028, GO-2026-5029, GO-2026-5030
CVEs: CVE-2026-25680, CVE-2026-25681, CVE-2026-27136, CVE-2026-33814, CVE-2026-39821, CVE-2026-42502, CVE-2026-42506
Fixed in: v0.53.0, v0.55.0
```

Recommendation: Upgrade to one of: v0.53.0, v0.55.0

### [HIGH] GOVULN-MOD-golang-org-x-crypto-v0-43-0 — 15 known CVEs in golang.org/x/crypto@v0.43.0 (security)
File: go.mod

```
Module: golang.org/x/crypto@v0.43.0
OSVs (15): GO-2025-4134, GO-2025-4135, GO-2026-5005, GO-2026-5006, GO-2026-5013, GO-2026-5014, GO-2026-5015, GO-2026-5016, GO-2026-5017, GO-2026-5018, GO-2026-5019, GO-2026-5020, GO-2026-5021, GO-2026-5023, GO-2026-5033
CVEs: CVE-2025-47914, CVE-2025-58181, CVE-2026-39827, CVE-2026-39828, CVE-2026-39829, CVE-2026-39830, CVE-2026-39831, CVE-2026-39832, CVE-2026-39833, CVE-2026-39834, CVE-2026-39835, CVE-2026-42508, CVE-2026-46595, CVE-2026-46597, CVE-2026-46598
Fixed in: v0.45.0, v0.52.0
```

Recommendation: Upgrade to one of: v0.45.0, v0.52.0

### [HIGH] GOVULN-GO-2026-5024 — Invoking integer overflow in NewNTUnicodeString in golang.org/x/sys/windows (security)
File: go.mod

```
OSV: GO-2026-5024
CVE: CVE-2026-39824
Fixed in: v0.44.0
Module: golang.org/x/sys@v0.37.0
```

Recommendation: Upgrade to v0.44.0 or newer

### [HIGH] GOVULN-MOD-github-com-yourusername-go-chi-postgres-starter — 2 known CVEs in github.com/yourusername/go-chi-postgres-starter (security)
File: health_handler.go

```
Module: github.com/yourusername/go-chi-postgres-starter
OSVs (2): GO-2026-5037, GO-2026-5039
CVEs: CVE-2026-27145, CVE-2026-42507
Fixed in: v1.26.4
```

Recommendation: Upgrade to v1.26.4 or newer

### [HIGH] GOVULN-MOD-github-com-jackc-pgx-v5-v5-7-4 — 2 known CVEs in github.com/jackc/pgx/v5@v5.7.4 (security)
File: user_repository.go

```
Module: github.com/jackc/pgx/v5@v5.7.4
OSVs (2): GO-2026-4771, GO-2026-4772
CVEs: CVE-2026-33815, CVE-2026-33816
Fixed in: v5.9.0
```

Recommendation: Upgrade to v5.9.0 or newer

### [HIGH] GOVULN-GO-2025-3553 — Excessive memory allocation during header parsing in github.com/golang-jwt/jwt (security)
File: user_service.go

```
OSV: GO-2025-3553
CVE: CVE-2025-30204
Fixed in: v5.2.2
Module: github.com/golang-jwt/jwt/v5@v5.2.1
```

Recommendation: Upgrade to v5.2.2 or newer

## Fixes (Phase 3)
Auto-generated patches: not available in Phase 0

---

© 2026 Dragun Aleksandr. All rights reserved. SecureFix.
