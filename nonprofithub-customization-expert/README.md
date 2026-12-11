# NonprofitHub Customization Expert Skill (`2.0.14`)

Industrial-grade offline AI coding-agent skill and cross-platform `nphub` CLI distribution for **GlobalRefuge IRIS / CMS (`nonprofithub`)**.

Release `2.0.14` selects arbitrary named environment profiles using `use` or `NPH_ENV`. Each profile owns its OpenAPI URL, credential references, and optional `allowInsecureHttp` setting.

Release `2.0.13` adds the disabled-by-default `allowInsecureUatHttp` profile option for the pinned IRIS UAT Connected Application exchange. See `nphub doc config devguide` for its scope and setup.

Release `2.0.12` lets `nphub` exchange Connected Application credentials for an IRIS session and refresh it on authentication failure. See `nphub doc config devguide` for profile configuration.

Release `2.0.11` documents receiving IDs and storage allocation, field conflict behavior, and the field Note restriction in the [change set workflow](SKILL.md#move-selected-metadata-through-a-change-set). It adds command examples for Java code selection and draft readback.

Release `2.0.10` supports Lightning components and pages through the shared change set API. Receiving receipts include object and field visibility in Main, SQL view maintenance, and Lightning publication. The CLI preserves the receipt and reports a failed exit status when runtime activation needs a retry. The release also exposes imported Java code drafts.

Release `2.0.9` adds shared Setup and CLI draft history, repeatable component selection, immutable exported versions, and source catalog search.

Release `2.0.8` expands [metadata change sets](SKILL.md#move-selected-metadata-through-a-change-set) with type discovery, dependency review, and version 2 packages.

Release `2.0.7` adds [metadata change sets](SKILL.md#move-selected-metadata-through-a-change-set) for selected objects, fields, and menus using the same package and preview as Setup.

Release `2.0.6` documents `@HighCodeTest`, `@TestSetup`, and independent fixtures for [Java test classes and triggers](SKILL.md#cms-test-annotations-and-fixture-data).

Release `2.0.5` added [CSV and XLSX import through Setup](SKILL.md#import-an-attached-csv-or-xlsx-through-setup) with triggers, workflows, and validation rules enabled.

## Global Installation (macOS / Linux / Windows)

macOS / Linux:

```bash
sh tools/install.sh
export PATH="$HOME/.local/bin:$PATH"
nphub --version
nphub doc list
nphub doctor classes
```

Windows PowerShell:

```powershell
Set-ExecutionPolicy -Scope Process Bypass
& .\tools\install.ps1
nphub --version
nphub doc list
```

You can also invoke `tools/bin/nphub` (POSIX) or `tools\bin\nphub.cmd` (Windows) directly without global installation.

## Package Contents

- `SKILL.md` — Operational contract, low-code-first routing, field disposition rules, and safety gates.
- `config.json` & `capability-matrix.json` — Package metadata and minimum server compatibility matrix.
- `nphub-cli.config.json` — Default Lightning environment configuration template.
- `assets/class-compiler/` — Clean Java 8 SDK (`iris-highcode-sdk.jar` with `CCInvoker`) and SHA-256 `manifest.json`.
- `tools/bin-*` — Prebuilt standalone binaries (`darwin/linux/windows` × `amd64/arm64`) with 84 embedded documentation modules.
