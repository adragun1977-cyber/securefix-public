# Owner-run / Acceptance — public checklist

**Product 2.0 · pilot candidate.** Procedure outline for Evidence Bundle delivery.  
Not a compliance certification. Not attestation of who ran the job.

## Mode A — Owner-run (preferred early pilot)

**Who runs:** code owner on a machine or CI they control.

1. Install SecureFix CLI or GUI (pilot / Owner-run delivery).
2. Prefer a **clean git checkout** of the delivery commit (or deliberately capture a dirty tree).
3. Run audit for the agreed language scope (`go` | `python` | `javascript`) and technical policy profile.
4. Review findings; record false positives / accepted risk when agreed.
5. Seal / export the Evidence Bundle (`result.json`, reports, `scanner_versions.json`, `environment.json`, `validation.json`, …).
6. Owner sign-off:
   - [ ] `provenance.git_commit` matches the delivery commit (or dirty is acknowledged)
   - [ ] `provenance.config_hash` and `policy_pack` match the agreed technical profile
   - [ ] `provenance.scope_root` / `excluded_paths` match the agreed boundary
   - [ ] Bundle hashes verify on the recipient side (`validation.json` / browser verify / CLI verify)

**Does not require** sending source code to an external SecureFix operator.

## Mode B — Acceptance (contractor → customer)

**Who controls the run:** accepting party. Contractor alone sending “passed” without acceptor control is **out of scope** for acceptance use.

Working variants:

1. Customer CI runs SecureFix on an artifact/repo already transferred under contract.
2. Joint session; provenance fields fixed in the Bundle.
3. Neutral runner under customer control; customer sets scope and accepts the Bundle.

Acceptor sign-off:

- [ ] Run under acceptor control (or jointly observed)
- [ ] Provenance: commit / branch / working tree + config hash + scope
- [ ] Operator decisions (if any) have rationale in the Bundle
- [ ] Integrity check of the Evidence Bundle succeeds

## Today vs later

| Today | Not yet (roadmap) |
|-------|-------------------|
| Bundle file hashes after seal | Cryptographic attestation of *who* ran the job |
| Git commit/branch/dirty when available | Trusted timestamp authority |
| Config hash + scope / exclusions | Hardware-backed runner identity |

Hashes prove the Bundle was not altered after seal. They do **not** alone prove who pressed Run.

Site verify helper: https://securefix.pro/verify.html  
Contact: info@securefix.pro
