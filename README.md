# SecureFix — public materials

**Product 2.0 · pilot candidate** · https://securefix.pro

Portable **acceptance / audit-record** pack (Evidence Bundle): human-readable report + machine-readable `result.json` with integrity checks — for handoffs between vendor and customer.

This repository is a **marketing and trust showcase**, not the product source tree.

| Language contour | Same Bundle schema |
|------------------|-------------------|
| Go · Python · JavaScript | `result.json` schema **v1** |

Public samples here are **Go fixtures**. Python/JS use the same schema in the operator contour.

## Contents

| Path | What |
|------|------|
| [`schema/`](schema/) | `result.json` schema v1 (public summary) |
| [`samples/`](samples/) | Demo Evidence Bundles + sample PDF |
| [`docs/WHAT-IT-IS.md`](docs/WHAT-IT-IS.md) | What SecureFix is / is not |
| [`docs/OWNER-RUN-CHECKLIST.md`](docs/OWNER-RUN-CHECKLIST.md) | Owner-run / acceptance checklist (no secrets) |
| [`docs/CHANGELOG.md`](docs/CHANGELOG.md) | Product line notes |
| [`docs/SBOM-NOTE.md`](docs/SBOM-NOTE.md) | How to read sample SBOM fields |

## Verify a Bundle

Unpack a sample ZIP, then use the browser helper:

https://securefix.pro/verify.html

Or, if you have the SecureFix CLI from a pilot / Owner-run delivery:

```text
securefix verify --dir <unpacked-folder>
```

## Contact

Pilots and partner intros: **info@securefix.pro**

## License / IP

Sample fixtures and schema text in this repo are provided for evaluation and documentation.  
**Product source code is not published here** and remains with the Product Owner.
