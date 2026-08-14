# Sample Evidence Bundles

Product 2.0 - pilot candidate - **Go demo fixtures** - not paying-client deliveries.  
Same Bundle schema as Python / JavaScript operator contour.

## Browse without unpacking

| Folder | Intent |
|--------|--------|
| [`clean-bundle/`](clean-bundle/) | Passed - 0 findings - `result.json` + `report.pdf` |
| [`mid-findings/`](mid-findings/) | Failed - intentional finding(s) |
| [`heavy-findings/`](heavy-findings/) | Failed - multiple findings |

## Full sealed ZIPs

| File | Description |
|------|-------------|
| `sample-bundle-clean.zip` | Full clean pack |
| `sample-bundle-mid.zip` | Full mid pack |
| `sample-bundle-heavy.zip` | Full heavy pack |
| `sample-evidence-bundle.zip` | Combined / site sample pack (when present) |
| `sample-report.pdf` | Sample Trust Summary style PDF (when present) |

## Verify

1. Open a browse folder or unpack a ZIP  
2. https://securefix.pro/verify.html  
3. Or `securefix verify --dir <folder>` when you have the CLI  

## Not

- Compliance certification  
- Attestation of who pressed Run  
- Production / bank-ready / SIEM-product claims  
