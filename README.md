# SecureFix public showcase (Product 2.0)

[![Stage](https://img.shields.io/badge/stage-pilot%20candidate-0A2540)](https://securefix.pro)
[![License](https://img.shields.io/badge/license-Apache%202.0-blue)](LICENSE)
[![Languages](https://img.shields.io/badge/languages-Go%20%7C%20Python%20%7C%20JS-00D4B2)](#operator-languages)
[![Schema](https://img.shields.io/badge/result.json-schema%20v1-informational)](schema/v1/result-schema.json)

**SecureFix** builds a portable **Audit Record / Evidence Bundle** for a bounded code handoff: human-readable report + machine-readable `result.json`, with **hash validation** of the sealed pack.

This repository is a **marketing and trust showcase** вЂ” schemas, sample fixtures, and short docs.  
It does **not** contain the proprietary orchestrator / scanner source.

> Integrity after seal в‰  cryptographic attestation of *who* pressed Run (roadmap).  
> Technical rule profile в‰  compliance certificate (ISO / SOC2 / GDPR / NIS2 / CRA).

---

## Why it exists

CI logs alone are easy to lose, trim, or disagree about after delivery.

SecureFix is designed so vendor and customer can share **one sealed pack** outside either sideвЂ™s pipeline history:

1. Run a **tool-orchestrated** audit profile (stages + recorded tool versions).
2. Emit **report + `result.json`** under a stable schema.
3. Seal an **Evidence Bundle** and check hashes (browser helper or CLI when delivered in a pilot).

---

## 60-second path

1. [docs/WHAT-IT-IS.md](docs/WHAT-IT-IS.md) вЂ” is / is not  
2. [schema/v1/result-schema.json](schema/v1/result-schema.json) вЂ” machine contract  
3. Unpack a ZIP from [`samples/`](samples/) в†’ [securefix.pro/verify.html](https://securefix.pro/verify.html)

---

## Repository layout

| Path | Contents |
|------|----------|
| [`schema/v1/`](schema/v1/) | JSON Schema for `result.json` |
| [`schema/RESULT-SCHEMA.md`](schema/RESULT-SCHEMA.md) | Human field table |
| [`samples/`](samples/) | Demo Evidence Bundle ZIPs + sample PDF (Go fixtures) |
| [`docs/`](docs/) | Positioning, checklist, changelog, SBOM note |

### Sample mapping

| File | Intent |
|------|--------|
| `sample-bundle-clean.zip` | Passed demo В· 0 findings |
| `sample-bundle-mid.zip` | Failed demo В· intentional finding(s) |
| `sample-bundle-heavy.zip` | Failed demo В· multiple findings |
| `sample-report.pdf` | Sample Trust Summary style PDF |

Public fixtures are **Go**. Python / JavaScript use the **same** Bundle schema in the operator contour.

---

## Operator languages

Same `result.json` schema for **Go В· Python В· JavaScript**.

---

## Contact & pilots

Product **2.0 В· pilot candidate** вЂ” design-partner / B2B pilots.

- Site: [securefix.pro](https://securefix.pro)  
- Email: **info@securefix.pro**  
- GitHub: [@adragun1977-cyber](https://github.com/adragun1977-cyber)

---

## License

Materials in **this repository** (schema, sample fixtures, docs) вЂ” [Apache License 2.0](LICENSE).  
See [NOTICE](NOTICE): product source (CLI / GUI / engines) is **not** published here and is **not** under Apache 2.0.