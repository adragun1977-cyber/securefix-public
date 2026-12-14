# SecureFix public showcase (Product 2.0)

[![Stage](https://img.shields.io/badge/stage-pilot%20candidate-0A2540)](https://securefix.pro)
[![License](https://img.shields.io/badge/license-Apache%202.0-blue)](LICENSE)
[![Languages](https://img.shields.io/badge/languages-Go%20%7C%20Python%20%7C%20JS-00D4B2)](#operator-languages)
[![Schema](https://img.shields.io/badge/result.json-schema%20v1-informational)](schema/v1/result-schema.json)

**SecureFix** builds a portable **Audit Record / Evidence Bundle** for a bounded code handoff: human-readable report + machine-readable `result.json`, with **hash validation** of the sealed pack.

This repository is a **marketing and trust showcase** - schemas, sample fixtures, and short docs.  
It does **not** contain the proprietary orchestrator / scanner source.

> Integrity after seal is **not** cryptographic attestation of *who* pressed Run (roadmap).  
> Technical rule profile is **not** a compliance certificate (ISO / SOC2 / GDPR / NIS2 / CRA).

---

## Why it exists

CI logs alone are easy to lose, trim, or disagree about after delivery.

SecureFix is designed so vendor and customer can share **one sealed pack** outside either side's pipeline history:

1. Run a **tool-orchestrated** audit profile (stages + recorded tool versions).
2. Emit **report + `result.json`** under a stable schema.
3. Seal an **Evidence Bundle** and check hashes (browser helper or CLI when delivered in a pilot).

---

## 60-second path

1. [docs/WHAT-IT-IS.md](docs/WHAT-IT-IS.md) - is / is not  
2. [schema/v1/result-schema.json](schema/v1/result-schema.json) - machine contract  
3. Open [`samples/clean-bundle/`](samples/clean-bundle/) (`result.json` + `report.pdf`) or unpack a ZIP, then [securefix.pro/verify.html](https://securefix.pro/verify.html)

---

## Repository layout

| Path | Contents |
|------|----------|
| [`schema/v1/`](schema/v1/) | JSON Schema for `result.json` |
| [`schema/RESULT-SCHEMA.md`](schema/RESULT-SCHEMA.md) | Human field table |
| [`samples/clean-bundle/`](samples/clean-bundle/) | Browseable passed demo (`result.json` + PDF) |
| [`samples/mid-findings/`](samples/mid-findings/) | Browseable failed demo with findings |
| [`samples/heavy-findings/`](samples/heavy-findings/) | Browseable failed demo, more findings |
| [`samples/*.zip`](samples/) | Full sealed demo packs |
| [`docs/`](docs/) | Positioning, checklist, changelog, SBOM note |

### Sample mapping

| Path | Intent |
|------|--------|
| `samples/clean-bundle/` + `sample-bundle-clean.zip` | Passed demo, 0 findings |
| `samples/mid-findings/` + `sample-bundle-mid.zip` | Failed demo, intentional finding(s) |
| `samples/heavy-findings/` + `sample-bundle-heavy.zip` | Failed demo, multiple findings |
| `sample-report.pdf` | Sample Trust Summary style PDF |

Public fixtures are **Go**. Python / JavaScript and **mixed delivery** (one pack for multi-stack handoffs in the operator contour) use the **same** Bundle schema.

---

## Mixed delivery

When one bounded handoff contains **more than one stack** in the operator contour (Go + Python + JavaScript), SecureFix can seal **one** acceptance pack — autodetect, operator-confirmed languages, same `result.json` schema v1. Not a universal polyglot engine.

---

## Operator languages

Same `result.json` schema for **Go / Python / JavaScript**.

---

## Contact and pilots

Product **2.0 - pilot candidate** - design-partner / B2B pilots.

- Site: [securefix.pro](https://securefix.pro)  
- Email: **info@securefix.pro**  
- GitHub: [@adragun1977-cyber](https://github.com/adragun1977-cyber)

---

## License

Materials in **this repository** (schema, sample fixtures, docs) - [Apache License 2.0](LICENSE).  
See [NOTICE](NOTICE): product source (CLI / GUI / engines) is **not** published here and is **not** under Apache 2.0.
