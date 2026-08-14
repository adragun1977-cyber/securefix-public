# What SecureFix is (and is not)

**Product 2.0 · pilot candidate** · `2.0.0-pilot-candidate`  
Site: https://securefix.pro

## Is

- A portable **acceptance / audit-record pack** for a bounded code handoff
- Deliverables: PDF / markdown report + `result.json` + Evidence Bundle with hash validation
- Same Bundle schema for **Go**, **Python**, and **JavaScript** (operator contour)
- Tool-orchestrated stages with recorded tool versions; operator review can be recorded in the pack
- Designed so the pack can live **outside** either party’s CI logs alone

## Is not

- An IDE scanner or “better gosec / Bandit / eslint”
- A compliance certificate (ISO / SOC2 / CRA / GDPR / NIS2 stamp)
- Cryptographic attestation of *who* pressed Run (roadmap)
- An AI black box — AI assist is an **engineering scaffold only** and is **not sold** today; tools stay the audit record
- Production-ready / bank-ready / enterprise-ready claims
- A promise of zero vulnerabilities or full risk assessment

## Public samples

Demo Evidence Bundles and PDFs on this site / in this repo are **anonymized Go fixtures**, not paying-client deliveries.  
Python/JS use the same schema in the operator contour; public fixtures remain Go for honesty.

## Contact

info@securefix.pro · https://securefix.pro
