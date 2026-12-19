# NonprofitHub Customization Expert Skill (`2.0.31`)

Industrial-grade offline AI coding-agent skill and cross-platform `nphub` CLI distribution for **GlobalRefuge IRIS / CMS (`nonprofithub`)**.

Release `2.0.31` supports platform-specific Client Scripts. Use `get script . usageScenario=PC` for management and `list script . usageScenario=PC objId=account pageId=list event=onLoad` for enabled runtime scripts. Configure usageScenario as PC, H5, App or a comma-separated selection. An explicit empty string targets all platforms. Missing historical fields mean PC. Preserve the original platform on update unless requested. Confirm objId and recordTypeId from metadata, never infer a global binding. Use pageType for list, relatedList, detail, add, edit, copy and batchAdd. Use fieldType with fieldId for onChange or formRecordType with addLine. Use onSave for afterSave. Verify ID, platform and event after publish. Test with reversible markers, remove only your fixtures and verify cleanup. Generate scripts and documentation in English. Never send script source to external generators.

Release `2.0.30` adds the served SHA-256 digest to native HTML verification. For multi-instance checks, compare the digest, active revision and bound IDs through each authorized node. Check authenticated versioned JavaScript against the current compiled source. Reject stale URLs after replacement or deletion. Use disposable copies for deletion tests. Restore Vue by publishing the saved source against the current ID and revision. Never use destructive maintenance endpoints.

Release `2.0.29` verifies authenticated HTML delivery, source content and companion page bindings for private files and MongoDB.

Release `2.0.28` adds native HTML publication, environment-specific page bindings, source download and history restoration. Existing static HTML projects keep their original publishing path.

Release `2.0.27` publishes nested Vue sources and styles and checks existing page and component IDs and revisions before and after DevConsole updates.

Release `2.0.24` defaults to English for generated scripts, test output and documentation.

Release `2.0.23` creates an English project README and checks generated Markdown across conversation languages.

Release `2.0.22` reads IRIS Dev connections in named profiles and derives missing gateway routes. Reuse a configured CLI for shared metadata work. Discover and verify the gateway MCP endpoint when the workflow selects MCP.

Release `2.0.18` creates missing report datasets automatically when authorized and writes AI-generated system artifacts in English regardless of the conversation language.

Release `2.0.17` aligns scoped metadata writes with the matching service and MCP tools. Verify each changed relationship after apply. Keep existing environment profiles outside the distribution.

- Update object and field grants using an explicit principal type, principal ID and object ID. Verify omitted grants remain unchanged.
- Read the dependency and its options before replacing mappings. Submit the entire desired matrix. Tracking selections replace user-managed fields only on the specified object.
- Create the page layout first, then assign the returned layout ID to selected profiles and record types. Never infer broad assignment from omitted inputs.
- Update one search section at a time. Verify ordered fields and preservation of other sections.
- Check application tabs, default tab and selected profiles. Create approval processes inactive, verify each approver and step order, then activate only when requested.

Release `2.0.16` requires the [IRIS Report Web dataset workflow](SKILL.md#save-a-report-in-cms-analytics-from-a-conversation) for conversational business reports, including Case Note.

Release `2.0.15` lets the change set CLI use the selected profile's explicit public HTTP endpoint when `allowInsecureHttp` is enabled. The CLI routes source and receiving requests by their own profile organization and credentials. Preserve the existing local JSON when replacing the skill.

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

## AUTO routing for metadata

Use the skill launcher with `metadata-route auto preflight --config PROJECT/nphub-cli.config.json`. The optional named-profile fields are `metadataRoute` and `metadataMcpUrl`. Existing profiles continue to work. AUTO prefers configured CLI credentials for shared work. The modes are `auto`, `cli-first`, `mcp-first`, `cli-only` and `mcp-only`. Use `--workflow report` for CMS reports and `--workflow cli` for CLI-specific operations. Use `--workflow mcp --require fields_plan_create_picklist,apply_metadata_plan` to test tool discovery without executing a business operation.

When MCP is selected, an explicit endpoint takes precedence over derivation. For example, `https://gateway.example.org/cms/metadata` resolves to `https://gateway.example.org/cms/metadata-mcp/`. Discovery checks the server identity, protocol and full paginated tool list without sending credentials. It rejects redirects. HTTP is limited to loopback or the same gateway explicitly authorized by the profile. Authenticate separately and confirm tenant and principal before any business call. Never change channels after submission.
