# Build / refresh securefix-public showcase layout (honest Product 2.0 claims).
# Usage:
#   powershell -ExecutionPolicy Bypass -File .\scripts\Apply-PublicShowcase.ps1
#   powershell -ExecutionPolicy Bypass -File .\scripts\Apply-PublicShowcase.ps1 -Push

param(
    [switch]$Push,
    [string]$Owner = "adragun1977-cyber",
    [string]$Repo = "securefix-public"
)

$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
Set-Location $Root

function Write-Utf8NoBom([string]$Path, [string]$Content) {
    $dir = Split-Path -Parent $Path
    if ($dir -and -not (Test-Path $dir)) {
        New-Item -ItemType Directory -Path $dir -Force | Out-Null
    }
    $utf8 = New-Object System.Text.UTF8Encoding $false
    [System.IO.File]::WriteAllText($Path, $Content, $utf8)
}

Write-Host "==> Root: $Root" -ForegroundColor Cyan

# --- schema/v1/result-schema.json (matches live result.json contract) ---
$schemaJson = @'
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "$id": "https://securefix.pro/schema/v1/result-schema.json",
  "title": "SecureFix result.json schema v1",
  "description": "Public contract for SecureFix Evidence Bundle machine record (Product 2.0 pilot candidate). Not a compliance standard. Hashes validate pack integrity after seal; they are not cryptographic attestation of who pressed Run.",
  "type": "object",
  "additionalProperties": true,
  "required": [
    "schema",
    "audit_run_id",
    "policy_pack",
    "report_locale",
    "product_version",
    "language",
    "status",
    "summary",
    "duration_sec",
    "audited_at",
    "exit_codes",
    "findings"
  ],
  "properties": {
    "schema": {
      "type": "string",
      "const": "1",
      "description": "Breaking changes bump this version string."
    },
    "audit_run_id": { "type": "string", "minLength": 1 },
    "submission_id": { "type": "string" },
    "tenant_id": { "type": "string" },
    "correlation_id": { "type": "string" },
    "code_fingerprint": {
      "type": "string",
      "description": "Typically sha256:<hex> of audited sources when set."
    },
    "policy_pack": {
      "type": "string",
      "description": "Technical rule profile (e.g. baseline). Not a certification claim."
    },
    "report_locale": {
      "type": "string",
      "enum": ["en", "ru", "es"]
    },
    "product_version": { "type": "string" },
    "language": {
      "type": "string",
      "enum": ["go", "python", "javascript"]
    },
    "status": {
      "type": "string",
      "enum": ["passed", "failed", "issues_found"]
    },
    "audit_score": {
      "type": "string",
      "enum": ["low_risk", "medium_risk", "high_risk"],
      "description": "Legacy alias of finding_severity_summary when present."
    },
    "finding_severity_summary": {
      "type": "string",
      "enum": ["low_risk", "medium_risk", "high_risk"]
    },
    "summary": { "type": "string" },
    "duration_sec": { "type": "number", "minimum": 0 },
    "audited_at": {
      "type": "string",
      "format": "date-time"
    },
    "requested_mode": { "type": "string" },
    "effective_mode": { "type": "string" },
    "termination_reason": { "type": "string" },
    "completed_stages": {
      "type": "array",
      "items": { "type": "string" }
    },
    "skipped_stages": {
      "type": "array",
      "items": {
        "type": "object",
        "required": ["stage", "reason"],
        "properties": {
          "stage": { "type": "string" },
          "reason": { "type": "string" }
        },
        "additionalProperties": true
      }
    },
    "exit_codes": {
      "type": "object",
      "description": "Stage name to exit code. null means skipped.",
      "additionalProperties": {
        "type": ["integer", "null"]
      }
    },
    "findings": {
      "type": "array",
      "items": { "$ref": "#/$defs/finding" }
    },
    "fix_snippets": {
      "type": "array",
      "items": { "$ref": "#/$defs/fix_snippet" }
    },
    "logs": {
      "type": "object",
      "additionalProperties": { "type": "string" }
    },
    "provenance": { "$ref": "#/$defs/provenance" }
  },
  "$defs": {
    "finding": {
      "type": "object",
      "required": ["id", "category", "title", "severity"],
      "additionalProperties": true,
      "properties": {
        "id": { "type": "string" },
        "category": {
          "type": "string",
          "enum": ["security", "compliance", "modernization"]
        },
        "title": { "type": "string" },
        "severity": {
          "type": "string",
          "enum": ["critical", "high", "medium", "low", "info"]
        },
        "rule_id": { "type": "string" },
        "message": { "type": "string" },
        "file": { "type": "string" },
        "line_start": { "type": "integer" },
        "line_end": { "type": "integer" },
        "column_start": { "type": "integer" },
        "cwe": { "type": "string" },
        "evidence": { "type": "string" },
        "recommendation": { "type": "string" },
        "source": { "type": "string" },
        "regulation_ref": { "type": "string" },
        "legacy_pattern": { "type": "string" },
        "fix_available": { "type": "boolean" },
        "raw_evidence_ref": { "type": "string" },
        "finding_fingerprint": { "type": "string" },
        "review_status": { "type": "string" },
        "review_note": { "type": "string" },
        "review_scope": { "type": "string" },
        "reviewed_by": { "type": "string" },
        "reviewed_at": { "type": "string" }
      }
    },
    "fix_snippet": {
      "type": "object",
      "additionalProperties": true,
      "properties": {
        "finding_id": { "type": "string" },
        "file": { "type": "string" },
        "line_start": { "type": "integer" },
        "line_end": { "type": "integer" },
        "language": { "type": "string" },
        "replacement": { "type": "string" },
        "diff": { "type": "string" },
        "validated": { "type": "boolean" },
        "optimized": { "type": "boolean" },
        "explanation": { "type": "string" }
      }
    },
    "provenance": {
      "type": "object",
      "additionalProperties": true,
      "properties": {
        "git_commit": { "type": "string" },
        "git_branch": { "type": "string" },
        "git_working_tree": {
          "type": "string",
          "enum": ["clean", "dirty", "unavailable"]
        },
        "git_capture": {
          "type": "string",
          "enum": ["live", "manifest", "none"]
        },
        "audited_by": {
          "type": "string",
          "description": "Operator label — not attestation."
        },
        "config_hash": { "type": "string" },
        "excluded_paths": {
          "type": "array",
          "items": { "type": "string" }
        },
        "scope_root": { "type": "string" },
        "scope_kind": { "type": "string" }
      }
    }
  }
}
'@
Write-Utf8NoBom (Join-Path $Root "schema\v1\result-schema.json") $schemaJson

$schemaV1Readme = @'
# Schema v1

Machine-readable contract for SecureFix `result.json` (Evidence Bundle core record).

| File | Role |
|------|------|
| [`result-schema.json`](result-schema.json) | JSON Schema (draft 2020-12) |
| [`../RESULT-SCHEMA.md`](../RESULT-SCHEMA.md) | Human field table |

- **Schema id string in payloads:** `"schema": "1"`
- **Languages:** `go` | `python` | `javascript` (same contract)
- **Not:** compliance certificate, SIEM/SOAR product, or who-pressed-Run attestation

Validate samples against this file with any draft-2020-12 JSON Schema validator.
'@
Write-Utf8NoBom (Join-Path $Root "schema\v1\README.md") $schemaV1Readme

# Keep human doc; add pointer at schema/README.md
$schemaIndex = @'
# SecureFix public schema

- **v1 JSON Schema:** [`v1/result-schema.json`](v1/result-schema.json)
- **Field notes:** [`RESULT-SCHEMA.md`](RESULT-SCHEMA.md)

Site mirror: https://securefix.pro/schema-v1.html
'@
Write-Utf8NoBom (Join-Path $Root "schema\README.md") $schemaIndex

# --- Honest English README ---
$readme = @'
# SecureFix public showcase (Product 2.0)

[![Stage](https://img.shields.io/badge/stage-pilot%20candidate-0A2540)](https://securefix.pro)
[![License](https://img.shields.io/badge/license-Apache%202.0-blue)](LICENSE)
[![Languages](https://img.shields.io/badge/languages-Go%20%7C%20Python%20%7C%20JS-00D4B2)](#operator-languages)
[![Schema](https://img.shields.io/badge/result.json-schema%20v1-informational)](schema/v1/result-schema.json)

**SecureFix** builds a portable **Audit Record / Evidence Bundle** for a bounded code handoff: human-readable report + machine-readable `result.json`, with **hash validation** of the sealed pack.

This repository is a **marketing and trust showcase** — schemas, sample fixtures, and short docs.  
It does **not** contain the proprietary orchestrator / scanner source.

> Integrity after seal ≠ cryptographic attestation of *who* pressed Run (roadmap).  
> Technical rule profile ≠ compliance certificate (ISO / SOC2 / GDPR / NIS2 / CRA).

---

## Why it exists

CI logs alone are easy to lose, trim, or disagree about after delivery.

SecureFix is designed so vendor and customer can share **one sealed pack** outside either side’s pipeline history:

1. Run a **tool-orchestrated** audit profile (stages + recorded tool versions).
2. Emit **report + `result.json`** under a stable schema.
3. Seal an **Evidence Bundle** and check hashes (browser helper or CLI when delivered in a pilot).

---

## 60-second path

1. [docs/WHAT-IT-IS.md](docs/WHAT-IT-IS.md) — is / is not  
2. [schema/v1/result-schema.json](schema/v1/result-schema.json) — machine contract  
3. Unpack a ZIP from [`samples/`](samples/) → [securefix.pro/verify.html](https://securefix.pro/verify.html)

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
| `sample-bundle-clean.zip` | Passed demo · 0 findings |
| `sample-bundle-mid.zip` | Failed demo · intentional finding(s) |
| `sample-bundle-heavy.zip` | Failed demo · multiple findings |
| `sample-report.pdf` | Sample Trust Summary style PDF |

Public fixtures are **Go**. Python / JavaScript use the **same** Bundle schema in the operator contour.

---

## Operator languages

Same `result.json` schema for **Go · Python · JavaScript**.

---

## Contact & pilots

Product **2.0 · pilot candidate** — design-partner / B2B pilots.

- Site: [securefix.pro](https://securefix.pro)  
- Email: **info@securefix.pro**  
- GitHub: [@adragun1977-cyber](https://github.com/adragun1977-cyber)

---

## License

Materials in **this repository** (schema, sample fixtures, docs) — [Apache License 2.0](LICENSE).  
See [NOTICE](NOTICE): product source (CLI / GUI / engines) is **not** published here and is **not** under Apache 2.0.
'@
Write-Utf8NoBom (Join-Path $Root "README.md") $readme

# Touch samples README (keep honest)
$samplesReadme = @'
# Sample Evidence Bundles

Product 2.0 · pilot candidate · **Go demo fixtures** · not paying-client deliveries.  
Same Bundle schema as Python / JavaScript operator contour.

## Files

| File | Description |
|------|-------------|
| `sample-bundle-clean.zip` | Passed demo · 0 findings · fixture |
| `sample-bundle-mid.zip` | Failed demo · intentional finding(s) · fixture |
| `sample-bundle-heavy.zip` | Failed demo · multiple findings · fixture |
| `sample-evidence-bundle.zip` | Combined / site sample pack (when present) |
| `sample-report.pdf` | Sample Trust Summary style PDF (when present) |
| `README.txt` | Bundle contents legend |

If a ZIP is missing in a shallow clone, download from https://securefix.pro/samples.html

## Verify

1. Unpack a ZIP  
2. https://securefix.pro/verify.html  
3. Or `securefix verify --dir <folder>` when you have the CLI  

## Not

- Compliance certification  
- Attestation of who pressed Run  
- Production / bank-ready / SIEM-product claims  
'@
Write-Utf8NoBom (Join-Path $Root "samples\README.md") $samplesReadme

# Refresh sample PDF from site tree if available
$sitePdf = Join-Path (Split-Path $Root -Parent) "demo\site\securefix-ru\sample-report.pdf"
$dstPdf = Join-Path $Root "samples\sample-report.pdf"
if (Test-Path $sitePdf) {
    Copy-Item $sitePdf $dstPdf -Force
    Write-Host "Refreshed samples/sample-report.pdf from site tree"
}

# Browseable sample folders from ZIPs (result.json + PDF)
Add-Type -AssemblyName System.IO.Compression.FileSystem
function Expand-BrowseBundle([string]$ZipName, [string]$DestName) {
    $samplesDir = Join-Path $Root "samples"
    $zipPath = Join-Path $samplesDir $ZipName
    if (-not (Test-Path $zipPath)) {
        Write-Warning "Skip browse extract: missing $ZipName"
        return
    }
    $dest = Join-Path $samplesDir $DestName
    $tmp = Join-Path $samplesDir ("_extract_" + $DestName)
    if (Test-Path $tmp) { Remove-Item $tmp -Recurse -Force }
    if (-not (Test-Path $dest)) { New-Item -ItemType Directory -Path $dest | Out-Null }
    [IO.Compression.ZipFile]::ExtractToDirectory($zipPath, $tmp)
    $extractRoot = $tmp
    $kids = @(Get-ChildItem $tmp)
    if ($kids.Count -eq 1 -and $kids[0].PSIsContainer) { $extractRoot = $kids[0].FullName }
    foreach ($name in @("result.json", "result.pdf", "result.md", "validation.json", "bundle_manifest.json", "scanner_versions.json")) {
        $src = Get-ChildItem -Path $extractRoot -Recurse -Filter $name -File -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($src) { Copy-Item $src.FullName (Join-Path $dest $name) -Force }
    }
    $pdf = Join-Path $dest "result.pdf"
    if (Test-Path $pdf) { Copy-Item $pdf (Join-Path $dest "report.pdf") -Force }
    Remove-Item $tmp -Recurse -Force
    Write-Host "Browse folder refreshed: samples/$DestName"
}
Expand-BrowseBundle "sample-bundle-clean.zip" "clean-bundle"
Expand-BrowseBundle "sample-bundle-mid.zip" "mid-findings"
Expand-BrowseBundle "sample-bundle-heavy.zip" "heavy-findings"

Write-Host "==> Showcase files written"
Get-ChildItem -Recurse -File schema, samples\README.md, README.md |
    Where-Object { $_.FullName -notmatch '\\.git\\' } |
    ForEach-Object { Write-Host ("  " + $_.FullName.Substring($Root.Length + 1)) }

if ($Push) {
    Write-Host "==> git commit + push" -ForegroundColor Cyan
    git add -A
    $status = git status --porcelain
    if (-not $status) {
        Write-Host "Nothing to commit."
    } else {
        git -c user.name="$Owner" -c user.email="info@securefix.pro" commit -m "Refresh public showcase: honest README + schema/v1 JSON Schema."
        if ($LASTEXITCODE -ne 0) { throw "git commit failed" }
        git push origin HEAD
        if ($LASTEXITCODE -ne 0) { throw "git push failed" }
        Write-Host "Pushed to https://github.com/$Owner/$Repo"
    }
} else {
    Write-Host "Done (local). Re-run with -Push to publish."
}
