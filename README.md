# SecureFix — public pack (schema + samples)

**Not the product source.** This repo is what you can show a partner, customer, or grant reviewer without opening the engine.

| | |
|--|--|
| **Product** | SecureFix **2.0 · pilot candidate** |
| **Site** | [securefix.pro](https://securefix.pro) |
| **Contact** | info@securefix.pro |
| **What ships here** | `result.json` schema v1, demo Evidence Bundles, sample PDF, short docs |

## 60-second path

1. Read [docs/WHAT-IT-IS.md](docs/WHAT-IT-IS.md) — is / is not.
2. Open [schema/RESULT-SCHEMA.md](schema/RESULT-SCHEMA.md) — the public contract.
3. Download a ZIP from [`samples/`](samples/), unpack, check hashes in the browser:  
   **[securefix.pro/verify.html](https://securefix.pro/verify.html)**

That is the trust story: a portable **Audit Record / Evidence Bundle** you can hand across the table — not a chat transcript and not a compliance stamp.

## Operator languages

Same Bundle schema for **Go · Python · JavaScript**.  
Public demo fixtures in this repo are **Go** (honest about what is published).

## Contents

| Path | Use |
|------|-----|
| [`schema/`](schema/) | Public `result.json` schema v1 |
| [`samples/`](samples/) | Demo Evidence Bundles + sample Trust Summary PDF |
| [`docs/WHAT-IT-IS.md`](docs/WHAT-IT-IS.md) | Positioning without maximalist claims |
| [`docs/OWNER-RUN-CHECKLIST.md`](docs/OWNER-RUN-CHECKLIST.md) | Acceptance checklist (no secrets) |
| [`docs/CHANGELOG.md`](docs/CHANGELOG.md) | Product-line notes |
| [`docs/SBOM-NOTE.md`](docs/SBOM-NOTE.md) | How to read SBOM-related sample fields |

## What this is not

- Not SecureFix CLI / GUI / scanner source
- Not a certificate (ISO / SOC2 / GDPR / NIS2 / CRA)
- Not “AI audits your code” as a sold capability
- Not a promise of zero vulnerabilities or bank-ready status

## License

Materials in **this repository** (schema text, sample fixtures, docs) are under **Apache License 2.0** — see [LICENSE](LICENSE).

The **product implementation** (CLI, GUI, engines, private client packs) is **not** published here and is **not** licensed under Apache 2.0. Contact for pilots: **info@securefix.pro**.
