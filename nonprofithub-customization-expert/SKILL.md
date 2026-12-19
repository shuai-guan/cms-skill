---
name: nonprofithub-customization-expert
description: "Generate English system artifacts from requests in any language, configure GlobalRefuge IRIS / CMS, move selected metadata between environments with change sets, save conversational business reports such as Case Note exclusively through the IRIS Report Web dataset workflow with automatic dataset creation, and import attached CSV or XLSX files through Setup. Use AUTO routing for metadata, verified MCP discovery when selected, and OpenAPI for business records. Supports dataBulk, SQL Server dataIndex, DevConsole assets, offline Java development, and Java tests with shared fixtures."
metadata:
  version: "2.0.31"
---

# NonprofitHub IRIS / CMS Customization Expert Skill (`v2.0.31`)

Release `2.0.31` supports platform-specific Client Scripts. Use `get script . usageScenario=PC` for management and `list script . usageScenario=PC objId=account pageId=list event=onLoad` for enabled runtime scripts. Configure usageScenario as PC, H5, App or a comma-separated selection. An explicit empty string targets all platforms. Missing historical fields mean PC. Preserve the original platform on update unless requested. Confirm objId and recordTypeId from metadata, never infer a global binding. Use pageType for list, relatedList, detail, add, edit, copy and batchAdd. Use fieldType with fieldId for onChange or formRecordType with addLine. Use onSave for afterSave. Verify ID, platform and event after publish. Test with reversible markers, remove only your fixtures and verify cleanup. Generate scripts and documentation in English. Never send script source to external generators.

Release `2.0.30` adds the served SHA-256 digest to native HTML verification. For multi-instance checks, compare the digest, active revision and bound IDs through each authorized node. Check authenticated versioned JavaScript against the current compiled source. Reject stale URLs after replacement or deletion. Use disposable copies for deletion tests. Restore Vue by publishing the saved source against the current ID and revision. Never use destructive maintenance endpoints.

Release `2.0.29` verifies authenticated HTML delivery, source content and companion page bindings for private files and MongoDB.

Release `2.0.28` adds native HTML publication, environment-specific page bindings, source download and history restoration. Existing static HTML projects keep their original publishing path.

Release `2.0.27` publishes nested Vue sources and styles and checks existing page and component IDs and revisions before and after DevConsole updates.

Release `2.0.24` defaults to English for generated scripts, test output and documentation.

Release `2.0.23` creates an English project README and checks generated Markdown across conversation languages.

Release `2.0.22` reads IRIS Dev connections in named profiles and derives missing gateway routes. Reuse a configured CLI for shared metadata work. Discover and verify the gateway MCP endpoint when the workflow selects MCP.

Release `2.0.18` creates missing report datasets automatically when authorized and writes AI-generated system artifacts in English regardless of the conversation language.

## Language policy for all generated work

Use English by default for all generated artifacts, including temporary test scripts and inline commands. Reply in the user's conversation language. Use another language only when the user explicitly requests it for a specific output and the workspace allows it. Apply that exception only to the requested scope. The language of chat, pasted samples, test inputs and local system settings never implies a language change. This exception governs all English defaults below, including Markdown checks. Keep all other outputs in English.

- Apply this rule even to one-off shell commands, heredocs, browser automation, debugging helpers, SQL, test harnesses and generated files outside the repository. Use English for filenames, identifiers, comments, test names, assertions, fixture text, console messages, diagnostics, logs and reports.
- Review generated code and strings before execution or saving. Check every generated script again after writing. Correct unintended non-English text, including text in Latin script. Never encode non-English prose merely to evade a check.
- Preserve exact existing identifiers, required external data and observed results. Reference existing fixtures or stable selectors instead of copying localized UI text into scripts. Keep raw third-party output intact and use English for any generated annotations. Do not rewrite unrelated files.

## Markdown defaults for every project

Reply in the user's language. By default, write every new Markdown document in English, even when the conversation, source notes, project name, or examples use another language. Apply this during initialization, development, maintenance, testing and delivery. This includes README.md, AGENTS.md, SKILL.md, requirements, designs, specifications, release notes, handoffs, test reports and generated indexes. Use English in headings, paragraphs, tables, captions, comments, code examples and link labels. Preserve exact technical identifiers and link destinations.

1. For project initialization use the bundled `nphub create project <name> --dir <directory>` or `nphub init project-layout <directory>`. Keep the English root README supplied by the CLI. Never replace existing documents on reinitialization.
2. Translate the meaning of user input into natural English before writing. Keep new or revised text in existing documents in English. Do not translate unrelated customer content, dependencies or existing files without authorization.
3. After initialization run `nphub doctor markdown <directory>`. After subsequent writes run `nphub doctor markdown <file>` for every generated or edited Markdown file. Read the final text and check its meaning even when the command passes. Script screening cannot distinguish English from other languages written in Latin letters.
4. Correct any non-English prose you generated and repeat both checks before completion. Distinguish preserved identifiers and pre-existing findings from new text. Report unresolved findings without exposing document contents.

## IRIS Dev connections

For a named environment in `nphub-cli.config.json`, use the IRIS Dev value copied from Setup > Security Controls > Connected Applications. The bundled CLI expands the selected connection locally. Keep the encoded value private like a password. Never ask for it in chat, log it, or commit a populated profile. Prefer a protected local profile and a separate security token supplied through the environment.

```json
{
  "use": "iris-local",
  "executionMode": "msapi",
  "environments": {
    "iris-local": {
      "irisDev": "<CHANGE_ME_CONNECTION>",
      "safetyMarkEnv": "NPH_CONNECTED_APP_SAFETY_MARK",
      "metadataService": { "url": "http://127.0.0.1:32770/metadata" },
      "allowInsecureHttp": true
    }
  }
}
```

Keep existing named profiles and select only the requested one. A single older product-specific connection key ending in `Dev` is accepted. Use literal URLs. An explicit `metadataServiceUrl` takes precedence over `metadataService.url`. Keep the metadata endpoint separate from the gateway. With a connection, `baseUrl` selects the gateway. The CLI adds `/ccdomaingateway` if needed and infers missing `/apisvc`, `/setup` and `/devconsole` paths. Explicit `openApiUrl` and `setupServiceUrl` override embedded addresses. Verify the intended host before using overrides. Do not request individual credentials already in the connection. Run AUTO preflight, verify identity and provider health, then check capabilities before querying. For custom object counts use `query msapi . objects` and count distinct IDs with `ISCUSTOM=1` and `IS_DELETED=0`.

## AUTO metadata routing

Read `config.json` under `interfaceRouting.metadata`. The default is `auto`. A named project profile can set `metadataRoute` to `auto`, `cli-first`, `mcp-first`, `cli-only` or `mcp-only`. The provider `msapi` identifies the backend. These rules take precedence over channel-specific examples. Never change the active environment to get access.

1. Select the environment and classify the complete workflow before a plan or write. Honor an explicit channel request within policy. Reuse a verified channel in the same task only for the same environment, endpoint, identity and required capabilities. Recheck after any change. For shared tasks such as creating a picklist, AUTO uses the configured CLI without probing MCP. If the CLI profile lacks credentials, use a matching registered MCP client or verified HTTP discovery. When the CLI is unavailable, use a complete registered MCP workflow if permitted.
2. With the bundled launcher, run `tools/bin/nphub metadata-route auto preflight --config PROJECT/nphub-cli.config.json --workflow shared` once per new workflow. Pin `NPH_ENV` for a requested profile. Use `--workflow cli` for Change Set, Setup import, high-code, DevConsole, local files and other CLI-specific work. Use `--workflow report` for conversational reports and `--workflow mcp` for other MCP-only work. Add `--require fields_plan_create_picklist,get_metadata_plan,apply_metadata_plan,fields_list_options` or the actual tool set needed. An explicit user choice can set `--mode mcp-only` or `--mode cli-only` within the profile constraints. Use the returned channel. A preflight result does not establish identity or perform a business operation.
3. For MCP, use a matching registered server with the required tools when available. If the client has no matching registration, use the selected profile's `metadataMcpUrl`. If missing, derive it by replacing the final `/metadata` or `/metadata/` in `metadataServiceUrl` with `/metadata-mcp/` on the same gateway, preserving the path prefix and port. Never guess a port or borrow another profile. Verify the IRIS server with `initialize`, `notifications/initialized` and all pages of `tools/list` before use. The launcher does this for HTTP discovery. Without the launcher apply the same checks and endpoint restrictions. Prefer HTTPS. Allow HTTP only on loopback or the same explicitly allowed profile gateway. Never follow redirects or put secrets in URLs. If a matching native client is already available for MCP-only work, use it directly without requiring an HTTP profile.
4. On CLI follow the CLI checks below. On MCP inspect schemas, verify `auth_me` against the intended principal and organization, then check `list_metadata_capabilities` before metadata operations. Use the selected environment's protected session for `tools/call`. Never print credentials. Use the dedicated CMS session and all three report tools for conversational reports. A report cannot fall back to the CLI. Do not treat an unregistered client as proof that the gateway has no MCP service.
5. Switch only before submission for missing configuration, confirmed connection failure or missing required tools, when the alternative covers the complete workflow and policy permits it. An explicit only mode blocks fallback. Never switch on access denial, expired credentials, tenant mismatch, disabled features, throttling, invalid input, TLS errors, review rejection, drift, timeout or unknown status. After any plan or mutation, stay on the original channel through review, apply and readback. Reconcile uncertain results with read-only checks. Never replay writes. Report the environment, channel, any fallback reason and verified result.

## Output language for every system write

Reply in the user's language. Write all AI-authored system artifacts in English, regardless of the input language. Apply this rule to every creation, edit, clone, import mapping, tool payload and generated file. It also applies when the user supplies a non-English title or UI copy. Translate the intended meaning into natural English before generating the artifact. Do not ask the user for an English version. Honor the explicit output-language exception above.

- Use English names, titles, labels, descriptions, picklist display values, help text, formulas' messages, validation errors, report and dataset names, dashboard captions, workflow text, notifications, email content, comments, test fixtures and generated documentation. Derive new API names and paths from English words using the target module's naming conventions.
- On custom pages and components, include all visible and accessible text. Check headings, navigation, table columns, buttons, filters, form labels, placeholders, tooltips, accessibility labels, empty and loading states, dialogs, errors, success messages, exports and fallback strings. Inspect templates, script constants, computed messages and configuration. Example output for a request to manage case notes is `Case Note Manager`, `Add Case Note`, `Search notes` and `No case notes found.`
- Preserve existing technical identifiers, references, merge tokens, proper names, record values, uploaded data, query literals and filter values exactly. Resolve localized field names to existing API names. Never translate a lookup key or user data to change the language of a screen. Leave unrelated existing content untouched.
- Before plan, publish or save, review every generated string for English meaning, including text written with Latin letters. Rewrite non-English generated text before calling the tool. After saving, read back the artifact and inspect rendered pages where available. Correct generated text that slipped through. If a service forces a localized label, report the remaining difference instead of renaming shared metadata.

## Previous releases

Release `2.0.17` aligns scoped metadata writes with the matching service and MCP tools. Verify each changed relationship after apply. Keep existing environment profiles outside the distribution.

- Update object and field grants using an explicit principal type, principal ID and object ID. Verify omitted grants remain unchanged.
- Read the dependency and its options before replacing mappings. Submit the entire desired matrix. Tracking selections replace user-managed fields only on the specified object.
- Create the page layout first, then assign the returned layout ID to selected profiles and record types. Never infer broad assignment from omitted inputs.
- Update one search section at a time. Verify ordered fields and preservation of other sections.
- Check application tabs, default tab and selected profiles. Create approval processes inactive, verify each approver and step order, then activate only when requested.

Release `2.0.16` requires the IRIS Report Web dataset workflow for conversational business reports and keeps the request pending if that route is unavailable.

Release `2.0.15` supports direct HTTP for change sets when the selected profile sets `allowInsecureHttp: true` and declares `metadataServiceUrl`. The change set command selects each endpoint's credentials through its own `--env` and sends that profile's organization as a gateway routing hint.

Release `2.0.14` supports independently configured named environments. Use `NPH_ENV` or the `use` setting to select a profile, and see `nphub doc config devguide` for profile credential references and `allowInsecureHttp`.

Release `2.0.13` adds an explicit, disabled-by-default public HTTP option for the pinned UAT Connected Application profile. For scope and configuration, use `nphub doc config devguide`.

Release `2.0.12` supports Connected Application authentication for a configured MSAPI deployment. Use `nphub doc config devguide` for the profile and credential setup.

Release `2.0.11` documents field identity, target-side storage allocation, and conflict handling for existing fields.

Release `2.0.10` adds Lightning pages and components, receiving runtime receipts, and imported Java code drafts.

Release `2.0.9` opens the same saved outbound drafts and immutable change set versions as Setup, and searches the current source catalog by display name or API name.

Release `2.0.8` discovers portable component groups in the active environment, reviews logical dependencies, and supports version 2 change set packages.
Release `2.0.7` adds the shared Setup and CLI workflow for metadata change sets.
Release `2.0.6` covers both CMS test annotations, shared fixtures, and the Setup test class workflow.
Release `2.0.5` submits conversational CSV and XLSX imports through Setup with triggers, workflows, and validation rules enabled.
Release `2.0.4` adds generation and verification of Java test drafts for custom classes and object triggers.
Bundled CLI binary: `tools/bin/nphub` (POSIX) and `tools\bin\nphub.cmd` (Windows), backed by 6 offline cross-compiled native binaries (`darwin/linux/windows` x `amd64/arm64`).
Primary platform architecture: **Lightning-native microservice stack** (`main-svc`, `setup-svc`, `api-svc`, `devconsole-svc`, `sysconfig-svc`, `metadata-svc`) on **SQL Server** (`NVARCHAR`, `DATETIME2`, `BIT`, `sys.indexes`, `sys.dm_db_partition_stats`).

---

## 1. Provider Resolution, Execution Mode & Doctor Gates

1. **CLI-only Execution Mode Precedence (`executionMode`)**:
   - The CLI supports `msapi` and `auto` for metadata. Use the selected project's `metadataServiceUrl`. Keep Setup, DevConsole and OpenAPI on their dedicated providers.
   - The offline catalog lists commands. Check `nphub capabilities msapi <projectPath>` for available domains and feature flags. A missing service version is reported as unknown. Check explicit feature flags. The CLI requires enabled bulk or index capabilities for writes and checks the ledger and target domain before metadata apply or rollback. Stop when the service cannot confirm support. Apply requires a planned record and rollback requires an applied operation. Reconcile any drift or incomplete history before attempting another change.
   - For OpenAPI writes, report failed and unconfirmed row numbers separately. Check existing records after uncertain outcomes. Never repeat an entire partially successful request.
   - Keep the retry journal beside the original bulk summary. A pending or unconfirmed retry requires reconciliation with the tenant. A submitted retry has its own job ID. Copying the summary alone loses local duplicate protection.
   - Use `nphub domains` for resource actions and `capability-matrix.json` for provider membership. Exclude JSP from IRIS. When a reference example names an action absent from the catalog, inspect the domain and use a supported operation before continuing.

2. **CLI-only Mandatory Pre-Flight Doctor & Credential Hygiene**:
   - Run `tools/bin/nphub --version`, `tools/bin/nphub doctor platform <projectPath>`, and `tools/bin/nphub doctor provider <projectPath>` before the first write or after switching environments. Inspect activeEnv, authenticated, identity.orgId, providerDoctor.healthy and versionStatus. The metadata probe alone cannot verify Setup or DevConsole. Use a read on the intended service before writing.
   - An explicit project path selects its nphub-cli.config.json and active service endpoints. Keep environment credentials outside the repository.
   - Access token resolution: `NPH_METADATA_ACCESS_TOKEN`, profile `accessToken`, then exchange via `<openApiUrl>/api/cauth/token`. A Connected Application profile uses `username`, `orgId`, `clientId`, the application SecretKey, and the user's Security Token. The CLI keeps the acquired token in memory and, where exchange credentials are configured, refreshes once on HTTP 401 or an explicit OpenAPI gateway login rejection (10002 with a false result and no data). Redirects and ambiguous transport errors require verification. Exchange errors identify the failure stage without printing credentials.
   - Never commit bearer tokens, passwords, HMAC keys, client secrets, or live tenant customer records into project files, specs, or skill deliverables.

---

### Choosing the right interface

For CLI tasks, use `nphub domain <resource>` and `nphub doc <resource> devguide` for CLI actions. Inspect MCP `tools/list` for the active deployment. The shared metadata surface covers 43 domains plus dataBulk and dataIndex. Java classes, triggers and timers use the Setup CLI. Use the configured report workflow for conversational business reports.

| Task | CLI | MCP |
| --- | --- | --- |
| Check available features | `nphub capabilities msapi .` | `list_metadata_capabilities` |
| Inspect a field option revision | `nphub option-detail fields . <fieldId>` | `fields_list_options` with `field_id` |
| Inspect dashboard dependencies | `nphub runtime dashboards . <dashboardId>` | `dashboards_runtime_visible` with `dashboard_id` |
| Check index deletion history | `nphub events dataIndex . <indexId>` | `list_data_index_delete_events` with `index_id` |
| Check a reviewed change | `nphub operation msapi . <operationId>` | `get_operation` with `operation_id` |

Use the exact identifiers returned by the selected service. Keep one channel for a write. If the result is unclear, read back the operation or record before considering another submission. A plan ID confirms planning only. For bulk submissions, a job ID confirms acceptance only. Inspect job status and failed rows before reporting success.

### Compatibility and diagnostics

Use `nphub get config PROJECT` to verify the resolved file and active profile. Switch with `nphub use config ENV PROJECT`, then read back the same project. A pinned `NPH_ENV` takes precedence over the saved selection. Do not combine different project and explicit configuration paths.

For metadata shortcuts, create a plan and inspect it before applying. Object deletion means `soft-delete`. Use `assign permission-sets` with a permission set ID and a nonempty `userIds` array. Compact layout assignment requires an object and an explicit main layout or complete record type override list. Tracking clear targets one object or verified record IDs. Pool enable and disable only update an existing activation flag. If capability discovery rejects a new operation, stop and update the metadata service. Discard plans compiled with the old shortcuts.

Use canonical commands in new instructions. Historical `writeSchema`, `retryFailed`, `planDelete`, `approveDelete`, `deleteEvents`, `rollbackPlan` and `page-query` resolve in either action order for the matching resource. The old `baseUrl` and `accessToken` configuration is limited to metadata. Use named profiles for Setup, OpenAPI and DevConsole. Conflicting config paths or parameter aliases require correction.

For a failure, report the selected environment, service, command or tool, HTTP status or RPC error, business code and the last verified outcome. Omit credentials and raw request bodies. A CLI argument error or MCP -32602 calls for checking the command schema. A 401 calls for checking authentication, and a 403 calls for checking the selected identity and permissions. A 409 calls for reviewing current state and dependencies. After a timeout or 5xx response, reconcile any write before retrying. Avoid claiming a format mismatch without a specific rejected field or request shape.

## 2. Global & Portable CLI Installation (macOS / Linux / Windows)

Always execute the installer from the **complete extracted skill directory** so bundled offline compiler assets (`assets/class-compiler/iris-highcode-sdk.jar`, `cceg.jar`, `nonprofithub.jar`) and embedded metadata remain co-located. Never copy a standalone binary out of the package tree, and never attempt online `npm` or `go install` downloads.

### macOS & Linux (Intel `amd64` / Apple Silicon & ARM `arm64`, `zsh` / `bash`)

```bash
sh tools/install.sh
export PATH="$HOME/.local/bin:$PATH"
nphub --version
nphub doc list
```

- Creates an idempotent launcher in `~/.local/bin/nphub` pointing to the extracted skill directory and updates user shell startup files without requiring root privileges. Re-running after an in-place upgrade keeps the launcher valid; re-run `sh tools/install.sh` if the skill folder is relocated. Existing unmanaged binaries with the same name are never overwritten.

### Windows (`amd64` / `arm64` PowerShell)

```powershell
Set-ExecutionPolicy -Scope Process Bypass
& .\tools\install.ps1
nphub --version
nphub doc list
```

- Creates a launcher in `%LOCALAPPDATA%\NonprofitHub\bin` and updates the user-level `PATH` without altering machine-wide execution policy. Note: skill directory paths on Windows must not contain `%` or newline characters.
- Native Unicode console handling: `nphub` writes native Unicode to Windows Terminal / CMD without mutating shared console code pages, while preserving strict UTF-8 on redirected files and pipes.
- Portable invocation without global install is always supported via `tools/bin/nphub` and `tools\bin\nphub.cmd`.

---

## 3. Progressive Offline Documentation & Bidirectional Command Grammar

The embedded documentation modules (across `methodology/*`, `platform/*`, and `playbooks/*`) and the 2-tier domain catalog are compiled directly into `nphub`. Zero network access or credentials are needed to inspect them.

```bash
tools/bin/nphub doc
tools/bin/nphub doc list
tools/bin/nphub domains
tools/bin/nphub domain metadata
tools/bin/nphub domain highcode
tools/bin/nphub domain fields
tools/bin/nphub domain classes
tools/bin/nphub doc platform/overview introduction
tools/bin/nphub doc fields devguide
tools/bin/nphub doc classes devguide
```

1. **Progressive Disclosure Rule (Never Dump All Docs at Once)**:
   - `doc` and `doc list` list every embedded module and its `introduction` / `devguide` commands (`dataBulk` and `dataIndex` include 5 specialized reference files each).
   - Read `<module> introduction` during discovery/architecture to confirm functional scope and capability boundaries; read `<module> devguide` before running commands or authoring JSON payloads (omitting the doc kind defaults to `devguide`).
   - Short module names, aliases, and full paths all resolve (`fields`/`field`, `objects`/`object`, `pagelayout`/`layouts`, `classes`/`class`, `projectGovernance`, `playbooks/caseManagement`).
   - Note that `nphub domain <name>` is an offline static catalog lookup; live tenant support is verified via `capabilities` and `doctor provider`.
2. **Bidirectional CLI Grammar**:
   - `nphub` supports both `<action> <resource> ...` (`nphub get fields . Account`, `nphub detail role . <roleId>`) and `<resource> <action> ...` (`nphub fields get . Account`, `nphub role detail . <roleId>`). Use `@spec.json` file references for multi-field JSON payloads instead of shell-fragile URI encoding.

---

## 4. Mandatory Low-Code-First Architecture Gate & Field Disposition Matrix

Whenever a user presents a business requirement, feature design, data validation need, or **even an explicit request phrased as "write a custom class", "write a trigger", or "write a scheduled timer"**, you MUST enter **Solution & Capability Matching Mode** first:

1. **Read Architecture Baselines First**:
   - Read `platform/overview`, `platform/capabilityMap`, `platform/standardCapabilities`, and relevant `methodology/*` (`blueprint`, `globalModeling`, `moduleDesign`) or `playbooks/*` (`caseManagement`, `programAndGrantDelivery`, `partnerAffiliatePortal`) guides.
2. **Evaluate Standard Objects (`standard-catalog`) Before Creating Custom Objects**:
   - Run `nphub scan msapi <projectPath> standard-catalog`.
   - Every table in `tp_sys_object` with `table_type = '2'` is a first-class standard business object (including case teams, household/member junctions, service line items, and contact roles) and must be evaluated for standard/custom field reuse before proposing a new custom object.
3. **Low-Code Priority Hierarchy**:
   - Always prefer platform metadata capabilities over Java code:
     - **Auto-numbering**: MUST use standard Auto-Number field type `V` (`tp_sys_autonum` + Redis sequence `SEQ_<DB>_<FIELD_ID>`) or object `show_format` + `begin_index`. Never implement `SELECT MAX(...) + 1` or loop counters in Java unless cross-object composite locking is proven necessary.
     - **Data Integrity**: `Field constraints (required / unique) -> lookupFilter -> fieldDependency -> validationRule -> dupeCatcher -> triggers`. Always recommend `dupeCatcher` for duplicate detection/blocking before save.
     - **Process & Notifications**: `workflow` (`workflowFieldUpdate`, `workflowTask`, `workflowEmailAlert`) and `approval` before custom triggers.
     - **Calculations**: SQL Server formula fields (`formulaText` / `formulaType`) and master-detail rollup summary fields (`COUNT`, `SUM`, `MIN`, `MAX`) before custom classes.
     - **UI & Access**: `pagelayout` (including `contentMode=auto|explicit|clone|blank`, dynamic layout rules, and embedded `customPage` sections), `recordType`, `view`, `profile`, `permission`, `role`, `publicGroup`, `queue`, and `sharingRule`.
   - If a request categorised by the user as "write a trigger/class/timer" can be satisfied wholly or partially by low-code metadata, explicitly state: *"Recommended low-code implementation using `<capability>` first"*, execute that path via `metadata-svc` `plan/apply`, and reserve high-code strictly for external HTTP orchestration, complex multi-object state machines, dynamic non-SQL computations, or bespoke Vue `pagecomponent` UI.
4. **Global Object Field Dictionary Disposition Table**:
   - Every row in a project field dictionary MUST be classified into one of ten canonical dispositions before generating any `fields` plan:

| Disposition Code | Meaning | Allowed in `fields` MSAPI Plan? |
| --- | --- | --- |
| `create_field` | New custom field on a standard or custom object | **Yes** |
| `reuse_standard` | Existing standard platform column (`table_type='2'` / standard schema) | No (bind layout/permissions only if needed) |
| `reuse_custom` | Existing tenant custom field discovered via `scan` / `get fields` | No (update only if intentional patch) |
| `global_picklist` | Shared value set managed via `globalSelectList` first, then bound | Create list first, then `create_field` |
| `system_field` | Server-managed `id`, `name`, `ownerid`, `createdate`, `lastmodifydate`, `is_deleted` | **Never** |
| `migration_key` | External legacy ID field (`create_field` if physical external key, else mapping) | Only when explicitly modeled as external key |
| `source_code_map` | ETL option/code translation rule during `dataBulk` / migration | **Never** |
| `crosswalk_only` | Offline migration lookup table artifact | **Never** |
| `no_field` | Dropped / out-of-scope attribute | **Never** |
| `pending_confirmation` | Ambiguous type, target object, or business rule awaiting sign-off | **STRICTLY FORBIDDEN** |

   - **API Name Resolution Order**: (1) Explicit approved final design -> (2) Structured specification column -> (3) Normalized English `snake_case` identifier -> (4) Live `scan` match against existing tenant metadata -> (5) Human confirmation. Rows with blank API names, placeholder tokens (`TBD`, `pending`, `temp`), `pending_confirmation`, or non-field dispositions must NEVER enter an MSAPI `fields` plan.

---

## 5. Core Metadata Invariants & Domain-Specific Rules (`executionMode=msapi`)

All low-code mutations follow **`capabilities / candidates / detail -> plan -> review -> apply -> changes -> readback (-> rollback)`**. Low-code CLI write commands (`create`, `update`, `delete`, `assign`, `move`, `patch-options`, `repair`) **only create a server-side `plan`**; apply with MCP `apply_metadata_plan` or, on the CLI path only, `nphub apply msapi <projectPath> <planId>`. If concurrent changes occur between `plan` and `apply`, `metadata-svc` rejects execution with `409 APPLY_DRIFT_DETECTED` (`beforeStateHash` mismatch) — re-read `detail` and create a fresh plan rather than forcing stale state.

### 5.1 Physical IDs, Custom Suffixes & Fields (`platform/fields`, `expressionSyntax`, `lookupFilter`, `fieldDependency`, `fieldTracking`)

1. **Physical ID Provenance**:
   - Never fabricate 20-character platform IDs (`objectId`, `fieldId`, `profileId`, `layoutId`, `recordTypeId`, `viewId`, `folderId`, `reportId`, `dashboardId`). Always obtain them from `scan`, `candidates`, `get`, `detail`, or a server creation receipt.
   - Omit `id` when creating fields so `metadata-svc` generates a compliant ID. Any explicit custom field ID must match `^ffe[A-Za-z0-9]{17}$`. Audit legacy malformed field IDs read-only with `nphub audit fields` and remediate via `nphub repair fields` (`repair-id` plan + `apply`); never run ad-hoc SQL updates against `tp_sys_*`.
   - Custom object `physical-purge` requires explicit `NPH_OBJECT_PHYSICAL_DELETE_APPROVED` approval (truncates pooled `tp_c_datatableN` / `tp_c_sharetableN` and resets `tp_sys_datatablestate.state = 0`; irreversible `LEVEL_4_MANUAL`).
2. **Physical Storage Slots & Lengths**:
   - Never submit `dataFieldRef` / `datafield_ref`. `metadata-svc` inspects actual physical columns on `datatable_name` and allocates the lowest-numbered unused slot (`str_fieldN`, `num_fieldN`, `date_fieldN`, and shared `clob_fieldN` pool across Long Text `J` and Rich Text `A`). Slot exhaustion, wrong column family, out-of-bounds index, or apply drift fails closed.
   - Long Text (`J`) defaults to `32000` when length is omitted and accepts explicit `schemefieldLength` from `1` to `131072` without legacy fixed-count caps.
   - Numeric (`N`), Currency (`c`), Percent (`P`), and Rollup (`LT`) fields strictly enforce `length + decimalPlaces <= 18` on `create`, `update`, and `upsert`. Legacy out-of-range fields must be repaired explicitly; `nphub` never silently truncates precision.
3. **Mandatory System Administrator Field Visibility (`aaa000001`)**:
   - Leave ordinary fields optional unless the request makes them required. Keep master-detail links required on layouts and generated values read-only. Do not infer required from visibility.
   - Verify Setup configuration log entries separately from field timestamps and the metadata operation ledger. Delivery is automatic for every registered organization. Match each created field ID to one successful event in its own organization. If delivery is pending, check the queue before retrying. Never repeat creation to obtain a log entry.
   - Direct creation without explicit field permissions defaults to visible for all tenant profiles. Adjust exceptions in Setup by profile. Omit permissions on later updates to preserve manual changes. Object access and encrypted value disclosure remain separate.
   - Every newly created field — single field, `fields[]` batch item (inheriting root-level permissions when item-level permissions are omitted), and composite Address/Geolocation child subfield — automatically guarantees `visible=1` and `readonly=0` for the System Administrator profile (`aaa000001`), deduplicating and correcting any restrictive caller input. Standard updates that omit permissions remain non-destructive; encrypted-value visibility remains governed separately.
4. **Picklist Option Deduplication & Mandatory Readback (`fields` `L`/`Q` & `globalSelectList`)**:
   - Before adding options to any single-select (`L`) or multi-select (`Q`) field, you MUST read the target field's existing options (`nphub detail fields` / `option-detail`), and if bound to a `globalSelectList`, read that global list's values as well.
   - Deduplicate by natural key (`apiName` / stored code value), reusing existing options instead of creating duplicates. Use `fields patch-options` (bound to `optionRevision` optimistic lock) or `globalSelectList` `optionsMode=none|append|merge|replace`; full-replacement payloads MUST preserve all existing valid options.
   - **Mandatory Post-Apply Readback**: After `apply`, immediately re-read the field/global list to confirm all new options exist, zero duplicates were created, and zero prior options were lost. Never declare completion or blindly re-submit if readback diverges.
5. **Formulas (SQL Server Dialect) & Expression Tokens**:
   - Metadata `apiName` inputs for objects/fields do NOT append `__c`/`__f` automatically, whereas expression tokens in formulas, validation rules, and workflow formulas resolve custom suffixes (`__c` for fields, `__r` exclusively on relationship segments) via `GET /metadata/v1/expression-syntax` (`nphub doc expressionSyntax devguide`).
   - Formula fields enforce the public return-type contract (`S`, `c`, `D`, `F`, `N`, `P`, `U`, `L` only) and terminal operand types (`S/U/P/c/N/D/F/L/Q/B/X/E/H/V/IMG/SCORE/MR`; `Y/M` allowed only as relationship traversal steps). Existing formula and rollup fields can be read and preserved unchanged on non-formula edits, but **cannot be referenced as operands in new or modified formulas**. Run `nphub candidates fields` first to inspect eligible operands and exclusion reasons.
   - Author `formulaText` using **SQL Server-compatible** database expressions (`ISNULL`, `CONCAT`, `+`, `CAST`, `CONVERT`, `DATEADD`, `DATEDIFF`, `LEN`, `SUBSTRING`, `CASE WHEN ... END`) — never JavaScript-only functions (`TODAY()`, `ADDDAYS()`, `VALUE()`) or MySQL-only `IFNULL`/`GROUP_CONCAT`. `metadata-svc` compiles `executeExpression`, performs a read-only SQL Server precheck at plan time, populates cross-object dependency rows in `tp_sys_relevance`, and blocks deleting referenced source fields (`fields :delete-impact`).
6. **Lookup / Master-Detail (`Y`/`M`/`MR`), `lookupFilter`, `fieldDependency` & `fieldTracking`**:
   - Creating `Y`/`M` fields that generate inverse related lists requires explicit `childrelationName`; `metadata-svc` writes `relatedlist_type=custom` using `aee` (related list), `afa` (default columns), and `bcb` (multi-language labels) prefixes, converging legacy mistyped rows cleanly during reviewed `plan/apply`.
   - `lookupFilter` works both as a standalone domain (`get`, `detail`, `candidates`, `create`, `update`, `disable`, `clear`, `delete`) and embedded under `fields.lookupFilter` (`omit` = keep, `enabled=false` = disable while keeping conditions, `clear=true` = disable and remove conditions). Always run `nphub candidates lookupFilter` first; typed operators include `equals`, `notEquals`, `startsWith`, `contains`, `notContains`, `in`, `notIn`, `isNull`, `isNotNull`, `lessThan`, `greaterThan`, `lessOrEqual` (`m`), and `greaterOrEqual` (`h`). Picklist labels normalize to stored keys, and ambiguous self-lookups fail closed.
   - `fieldDependency`: query `candidates` and `detail` first; custom mode `mappings` performs full matrix replacement (an empty array `[]` clears mappings and differs from `delete`), while global mode forbids `mappings`. Cycles are rejected.
   - `fieldTracking`: supports tracking any eligible candidate field without fixed count caps while protecting system-managed audit columns and enforcing apply-time drift checks.

### 5.2 Security, Access Control & Organization (`publicGroup`, `role`, `queue`, `profile`, `permission`, `sharingRule`, `user`, `currency`, `fiscalYear`, `area`)

1. **Public Groups (`publicGroup` — First-Class Domain)**:
   - Members MUST use only the four canonical typed classes: `user`, `role`, `roleAndSubordinates`, and `publicGroup`.
   - Supports `add`, `remove`, and `replace` member mutations, apply-time drift checks, full-graph DFS cycle detection (`PUBLIC_GROUP_CYCLE_DETECTED`), and reference-protected delete.
   - **Never submit** raw `selecteditems` strings, low-level group type codes, member row IDs, or audit columns. Read `nphub doc publicGroup devguide`.
2. **Roles (`role` — First-Class Domain)**:
   - Always read `capabilities`, `candidates`, and `detail` before mutating.
   - `create` submits only the role name and parent selector (or explicit `parent: null` for root roles; migration `roleId` <= 20 chars optional). Hierarchy relocation MUST use the dedicated `move` action (`nphub move role`), which recalculates `tp_sys_role_closure` server-side; user membership uses `assign` (`add`, `remove`, `replace`). Because duplicate role names can exist, always persist and reference the resolved `roleId`.
   - **Never submit** `closure` rows, `gap`, `level`/`currentlevel`, row IDs, role-backed `tp_sys_group` IDs, or audit columns. Read `nphub doc role devguide`.
3. **Queues (`queue`), Profiles (`profile`), Permissions & Sharing**:
   - `queue`: supports `user`, `role`, and `roleAndSubordinates` members plus bound object assignments and auto-maintained queue list views (`tp_sys_view`); deleting a queue or detaching an object while business records remain owned by that queue is blocked (`queues :delete-impact`) until ownership is transferred.
   - `profile`: standard creation MUST clone from a real readback `copyFromProfileId` / `copyFromId` (use mutually exclusive `blank=true` only when an empty zero-permission template is explicitly required). `update` modifies states only on existing permission rows belonging to the target profile (`tp_sys_profile_infoset` or `tp_sys_profile_field`). Partial object updates preserve omitted flags. System entries require both a permission row ID and an enabled state. The service never backfills missing rows or accepts legacy UI strings. Inspect missing permission rows with `nphub audit profile` and remediate via `nphub repair profile`. Deleting `aaa000001` or any profile assigned in `tp_sys_user.profile_id` is hard-blocked.
   - `user`: direct `setup-svc` `/api/usermange/*` administration exposing all 12 operations (`get`, `views`, `addForm`, `editForm`, `detail`, `create`, `update`, `deactivate`, `resetPassword`, `unlock`, `unbindMfa`, `sendEmail`). Deleting a user always executes non-destructive **deactivation**, never physical row deletion.
4. **Company Settings (`currency`, `fiscalYear`, `area`, `singleSignOn`, `identityProvider`, `marketSea`)**:
   - `currency`: manages active/inactive fixed currencies, fixed exchange rates (corporate currency rate locked to `1`), advanced multi-currency toggle, `yyyy-MM-dd` dated exchange rates (`tp_sys_currency_adv`, default row `is_default=1` protected from deletion), and high-risk corporate currency switching (`change-corporate`, which requires explicit pre-calculated `rates[]` and optional `datedRates[]` rather than opaque dynamic SQL).
   - `fiscalYear`: manages fiscal years (`tp_sys_fiscalyear`, numeric year name, non-overlapping date ranges) and nested `quarters[]` (`tp_sys_fiscalquarter`, bounded within parent year and mutually non-overlapping), including `createQuarter` / `deleteQuarter` shortcuts.
   - `area`: manages hierarchical regional closures (`tp_sys_area` + `area`/`areaAndSub` groups in `tp_sys_group`), aligned with `/api/area/queryTree`, `/api/area/saveArea`, and `/api/area/DeleteArea` (blocking deletion when child areas exist: `area_has_children`).
   - `singleSignOn` & `identityProvider` target verified IRIS tables (`tp_sys_idp_config`, `tp_sys_sp_idps`); `marketSea` manages shared intake/referral pools (`tp_sys_marketsea`).

### 5.3 Experience, Layouts, Menus, Automation & Analytics

1. **Page Layouts (`pagelayout`), Compact Layouts & Search Layouts (`searchLayout`)**:
   - `pagelayout` supports PC layouts, mobile layouts, line layouts, hover layouts, and dynamic page layout rules (conditions, secondary conditions, visibility/read-only/required actions, enable/disable/delete).
   - `contentMode=auto|explicit|clone|blank`: `auto` synthesizes balanced 2-column sections (`Basic Information` first, system audit fields last), standard detail buttons, and true inbound related lists; `explicit` disables auto-fill for any explicitly empty array `[]`; `clone` copies an explicit `sourceLayoutId` (never guessing the first layout) with cross-object copy protection; `blank` creates an empty layout.
   - Existing DevConsole custom pages can be embedded via `type=customPage` with `customPageId` and `pageApi` — each `customPage` item MUST occupy its own dedicated single-column section.
   - Creation/cloning does not assign profiles by default; pass `--assign` with repeatable `--profile` (omit = all profiles) and `--record-type` (omit = master record type; `--include-main-record-type` adds master to explicit record types), or assign existing layouts via `nphub assign pagelayout`. `detail pagelayout` returns normalized reusable CLI keys (`objectId`, `fieldId`, `relatedListType`, boolean `show`, `seq`, `fields`, `buttons`).
   - `searchLayout`: Check capabilities and candidates on the selected channel. On CLI run `nphub capabilities searchLayout <projectPath> <object>` followed by `nphub candidates searchLayout <projectPath> <object> <section>` across the 6 search layout sections before planning; never hardcode section availability or candidate fields.
   - `recordType`: manage picklist value assignments per record type via `saveDependency` / `assignPicklistValues recordType` (`record-types save-dependency`: full replacement of selected values, removal of unselected prior values, default value binding).
2. **Menus (`menu`), Applications (`application`), Buttons (`button`), Views (`view`), Custom Settings, Feed & Mobile**:
   - `menu` creation without explicit profile/application lists expands to **all tenant `tp_sys_profile` rows (`tabState=show`) and all `tp_sys_app` rows (`tp_sys_app_tab`)**; explicit profile states use `"show"`, `"hidden"`, or `"close"`.
   - `application` supports `footerTools` tri-state reconciliation; `view` uses `get`/`getList` for object-scoped view lists and `detail` for single `viewId` Contract-1 inspection (`tp_sys_view` + `tp_sys_view_field`).
   - `button` supports single and `buttons[]` batch specs across four canonical `event` types: `lightning`, `lightning-script`, `lightning-url`, and `URL` (writing both `url` and `functionCode`, server-generating `^adc[A-Za-z0-9]{17}$` when `id` is omitted).
   - `customSetting` reconciles field labels by `relationId + type + country` while preserving existing language row IDs and non-destructively reusing root layouts; `feedTracking` manages global/object feed tracking; `mobileSettings` governs the 7 canonical mobile configuration resources.
   - **Module Usability Closure**: Before declaring any custom object/module ready, verify: `menu` (`tp_sys_tab`) + `application` (`tp_sys_app_tab`) + target `profile` visibility + active default `recordType` + assigned `pagelayout` + default `view` + `searchLayout`.
3. **Validation Rules (`validationRule`), Dupe Catcher (`dupeCatcher`), Workflows (`workflow*`), Approvals & Email Templates**:
   - `validationRule`: uses verified `setup-svc` validation functions (`ISNULL`, logical/comparison/math/string operators — never unverified `ISBLANK` or `PRECISE*` UI placeholders) plus `$User.id`, `$User.name`, role/profile attributes, and dynamic `$User.<schemefieldName>` fields. Before creating a plan, `nphub` fetches target object + `$User` field metadata and compiles the formula offline via `com.nonprofithub.core.cls.CCInvoker` in `iris-highcode-sdk.jar`, rejecting invalid expressions before any plan is persisted.
   - `dupeCatcher`: strictly separates scope `conditions` (`tp_sys_condition`) from AND-combined duplicate matching `rules` (`tp_sys_dupecatcherule`: `exact`, `contains`, `firstNletters`, `lastNletters`). Rule mutations (`detail-rule`, `create-rule`, `update-rule`, `delete-rule`) require both `filterId` and `ruleId`.
   - `workflow`: stores active flag as SQL Server `BIT` (`0` = inactive default on create, `1` = active). Manage reusable actions as standalone roots (`workflowTask`, `workflowEmailAlert`, `workflowFieldUpdate`) and bind existing actions only to immediate rules on the same object. Unbinding preserves the action definition. Recurring triggers forbid field updates, and referenced actions cannot be deleted until unbound.
   - `emailTemplate` & `emailTemplateFolder`: require stable unique `apiName`, UTF-8 inline `content` or local `contentFile` (<= 1 MiB, SHA-256 recorded without logging sensitive body text), and max 1-hop `{!Object.Lookup.Field}` merge tokens. Run `impact emailTemplate <selector> delete` before deletion; non-empty folders and referenced/system templates fail closed.
4. **Reports (`report`), Dashboards (`dashboard`) & Detail-Page Reports (`detailPageReport`)**:
   - `report` supports `reportTabular`, `reportSummary`, `reportMatrix` (persisting **at most 2 row groupings**), `reportRatio`, and **IRIS `SqlView` custom SQL Server view reports** (`CM-1047` SQL Server `OFFSET/FETCH` pagination, `CM-1113` guard blocking removal of SQL View columns referenced by downstream reports, `CM-1123` scheduled report subscriptions via `job-svc`). Sub-collections follow tri-state semantics (`omit` = keep, `[]` = clear, non-empty = replace), `totalrecord` is automatically included in runtime column closure, and report deletion is blocked in both `plan` and `apply` whenever referenced by any dashboard (`reports :delete-impact`).
   - `dashboard` writes an optional `dashboardFolder`, dashboard root, and **up to 15 components** plus filters in a single aggregate `create` plan; regular `update` modifies root attributes only, while `replace`/`upsert` applies tri-state component replacement. Verify visibility with `nphub runtime dashboard` (an empty `recentDashboard` list only reflects recent-visit history, never creation failure).
   - `detailPageReport` binds `1..10` ordered report charts per `object + recordType`.

---

## Save a report in CMS Analytics from a conversation

A request to create or save a business report, such as "Create a Case Note report", selects the IRIS Report Web (`cms-report-web`) dataset workflow. This routing rule takes precedence over the generic `reports` metadata domain. Standard CMS Report Builder, its report APIs, `reports_plan_create`, and `nphub plan reports create` are prohibited as fallback routes. The generic `reports` domain supports explicitly requested report metadata maintenance.

Use the selected environment's CMS session and the three `cms_report_*` tools. If the client does not surface the tools directly, use the selected environment's explicitly configured or derived and verified Streamable HTTP MCP URL. Send JSON-RPC `tools/list` to confirm the three tools are present, then use `tools/call` with `params.name` and `params.arguments`. Pass the session through the `Authorization` header. For isolated local CDev the endpoint is `http://127.0.0.1:32770/metadata-mcp/`. If the endpoint or tools are unavailable, or the workflow rejects access, identify the blocker and keep the report request pending.

Resolve the tenant's source object and field API names through metadata discovery. Add business filters only when the user explicitly requests them. For "Create a Case Note report" or "Show the note date", omit `date_field`, `start_date`, and `end_date`. Do not assume a period or ask for one. Always retain access controls. If the tool requires dates for an unfiltered request, keep the request pending and report the incompatible tool version.

For an explicit period such as "last month", supply all three arguments using the verified business date field. For a month, supply its first business date and the exclusive first date of the next month.

1. Call `cms_report_prepare` with a stable `request_id`, an English `report_name`, the verified source object ID, field API names, folder and only requested filters. Keep the same ID and intent across all calls and retries. If already `report_ready`, verify and return its viewer link without creating another report.
2. For `select_dataset`, reuse a compatible active dataset and continue to finish immediately. Ask only if multiple compatible datasets materially change the requested result and the request cannot resolve the difference.
3. For `dataset_required`, automatically create the missing dataset in the same turn. Do not display the AI/manual choices, ask for confirmation, send the user to the builder, or stop at a draft. Treat any returned `choices` as internal routing data, even when an older tool description asks to offer choices. If the AI route is eligible, call `cms_report_create_dataset` immediately with `{"request_id":"<same request ID>","choice":"ai"}`. The requested report authorizes this prerequisite. On `dataset_ready`, use its verified `dataset_id` immediately in step 4.
4. Call `cms_report_finish` with the same `request_id` and the verified active `dataset_id`. Require `report_ready`, a dataset ID, a report ID and a URL under `/report-web/#/cms-analytics/ReportViewer/`. Return the verified viewer URL in the user's language. Never include session credentials.

A missing dataset alone is never a blocker. If `can_publish` is false, ownership is ambiguous, validation fails, or CMS requires a separate publication review, keep the request pending and explain the specific blocker. Never bypass access controls or force publication. Only provide manual builder instructions when the user explicitly requests that path. Resume with the original request ID after resolution.

Prefer the owning Case when CMS metadata exposes a single Case lookup or master-detail relationship. For example, join `case_note.case_id` to `case_detail.id` and take the Case's `affiliate_id`. When the source has no Case ownership relationship, use its own verified `affiliate_id` lookup to Account. Resolve multiple Case relationships with the dataset author. Once the Case path is selected, only include rows with a valid Case and Affiliate.

In both paths, join the selected `affiliate_id` to a live row in the Account view. Require `Account.recordtype` to match the tenant's enabled Affiliate record type from CMS metadata. Project the verified ID as `affiliate_id` and keep the source record's `id` as the record permission anchor. Retain verified record prefixes and deletion predicates for views that expose pooled records.

In **Parameters**, bind **Field API** `affiliate_id` to **Current Affiliate and Descendants** (`current_affiliate_and_descendants`). CMS resolves the Affiliate tree from the viewer's session when the report runs. For manually authored queries, verify that joins and aggregates preserve the Affiliate grain, including grouping by Affiliate for scoped summaries. Before giving out a report link, require an active dataset with the persisted binding and confirmed record permission anchor.

The saved report contains any requested date range, so the same scoped dataset can support other periods. The request retains the tenant, caller, optional date range, and verified result across retries.

## 6. Daily OpenAPI CRUD, High-Volume `dataBulk`, SQL Server `dataIndex` & `systemLog`

| Operational Need | Mandatory Domain | Backing Service & Key Rules |
| --- | --- | --- |
| Daily business record CRUD, attachments & approval submission | `openapi` | Direct `api-svc` `/openApi/common` (`query`, `pageQuery`, `create`, `update`, `delete`, `upsert`), `/api/file/upload` -> `/api/file/bind` (`uploadAttachment`), and `/api/approval/submitApproval` (`submitApproval`). Never uses `metadata-svc` plan/apply. |
| Import an attached CSV or XLSX with ordinary business rules | `import-data` | Direct Setup import with triggers, workflows, and validation rules enabled. |
| Large-scale data migration, seeding & offline batch loads | `dataBulk` | `msapi`-only (`MDS_BUSINESS_DATA_BULK_ENABLED=true`). Direct metadata-mapped JDBC batch DML bypassing triggers, workflows, validation rules, sharing rules, and dupeCatcher. |
| Relational non-clustered index creation, analysis & guarded drop | `dataIndex` | `msapi`-only (`MDS_BUSINESS_DATA_INDEX_ENABLED=true`). Logical `1..4` field SQL Server non-clustered indexes (`sys.indexes` / `sys.dm_db_partition_stats`). |
| Tenant runtime info & error diagnostics | `systemLog` | Read-only `devconsole-svc` `/log/pc/systemInfoLog` (200-row memory cap) and `/log/pc/systemErrorLog` (rolling 7-day window). |

### 6.1 OpenAPI Attachment & Approval Rules (`platform/openapi`)
- `nphub uploadAttachment openapi <projectPath> <recordId> <filePath> '[optionsJson|@file]'` sends a buffered multipart upload to `/api/file/upload` and immediately binds the returned file to `<recordId>` via `/api/file/bind`. If binding fails, `nphub` preserves and outputs `fileContentId` / `fileinfoid` without deleting the uploaded blob so binding can be retried idempotently.
- `nphub submitApproval openapi <projectPath> '<json|@file>'` requires a real `relatedId` (optional `fprId`, `comments`, `appPath`). If the server responds with `Manual` next-approver selection required, supply a valid `fprId` and retry.

### Import an attached CSV or XLSX through Setup

When the user provides an accessible CSV or XLSX attachment and asks to import it, resolve the configured environment, the target object's physical ID, and whether the request inserts or updates records. Use the live object and field metadata or the object's Setup import template to verify the column mapping. Updates require an `id` column with existing record IDs. Ask only for unresolved details that affect the import. Once the request is clear, run the command with the original attachment path.

```bash
tools/bin/nphub --config /path/to/nphub-cli.config.json import-data ENV OBJECT_ID insert /path/to/attachment.csv
tools/bin/nphub --config /path/to/nphub-cli.config.json import-data ENV OBJECT_ID update /path/to/attachment.xlsx
```

Use the named environment's `setupServiceUrl` and configured credentials. The command reads Setup's object import settings and posts the multipart file directly to `/api/dataManage/importData`. It explicitly sends `isexctrigger`, `isWorkFlow`, and `isexcvalidate` as `true`. Keep this flow on Setup when the user requests normal business rules. Reserve `dataBulk` for direct migration loads and `uploadAttachment` for attaching files to existing records.

Report `submitted` as accepted for background processing. Verify the final result from Setup import history or by reading back the affected records. If the submission response is lost, check the history or records before retrying.

### 6.2 Business Data Bulk API Rules (`platform/dataBulk` — 5 Reference Files)
- Disabled by default; enable with `MDS_BUSINESS_DATA_BULK_ENABLED=true`. Token scopes must retain `metadata:read,metadata:plan` and append `data:bulk:read,data:bulk:write` (plus `data:bulk:delete` when running `DELETE_BY_ID`).
- Read the write schema on the selected channel. On CLI run `nphub schema dataBulk <projectPath> <object>` (`GET /metadata/v1/data/objects/{selector}/write-schema`) first to inspect `DIRECT_WRITABLE` fields, auto-number behavior, and `maxInlineRecords` (default `200`, controlled by `MDS_BUSINESS_DATA_BULK_MAX_INLINE_RECORDS`).
- Payloads may contain **only `DIRECT_WRITABLE` fields**. System audit columns, soft-delete flags, owner/creator/modifier columns, and auto-number sequences are managed server-side:
  - `INSERT` and `UPSERT_BY_EXTERNAL_KEY` (`--external-key-field <apiName>`): **forbid caller `id`**.
  - `UPDATE_BY_ID`: **requires real readback `id`** plus updated `DIRECT_WRITABLE` fields.
  - `DELETE_BY_ID`: **each record may contain ONLY `id`** and requires `data:bulk:delete` scope.
- Supports JSON (`POST /metadata/v1/data/bulk/jobs`), chunked NDJSON (`POST /metadata/v1/data/bulk/jobs/ndjson`, `application/x-ndjson`), and chunked CSV (`POST /metadata/v1/data/bulk/jobs/csv`, `text/csv`). Server workers execute chunked JDBC `batchUpdate` (`MDS_BUSINESS_DATA_BULK_BATCH_SIZE`, default `100`; worker concurrency `MDS_BUSINESS_DATA_BULK_WORKER_CONCURRENCY`).
- `nphub submit dataBulk <projectPath> <object> <operation> <recordsJson|@file> [--format json|ndjson|csv] [--external-key-field <apiName>] [--chunk-size <n>] [--wait] [--output-dir <dir>]` automatically splits large files across `maxInlineRecords` / `--chunk-size` jobs, waits when `--wait` is set, and writes `summary.json`, `succeeded.json`, and `failed.json` into `--output-dir` while printing a compact summary to stdout. Manage jobs via `status`, `results`, `resume`, `retry`, and `cancel`.

- For large files, use CSV, NDJSON or a top-level JSON array. The CLI validates chunks before submitting and checks their digests on the second pass. A JSON job wrapper is buffered. With --output-dir, inspect progress.jsonl for submitted job IDs after interruption. Verify their outcomes before preparing any remaining rows. Keep the original source file and a separate output directory per submission. For a reviewed failed-row retry, use `nphub retry dataBulk . <jobId> --summary <summary.json> --source <originalFile>` once. This creates a new job. Job-ID-only retry changes status and does not replay records. Inspect results before any further write.

### 6.3 Database Index Lifecycle Rules (`platform/dataIndex` — 5 Reference Files)
- Disabled by default; enable with `MDS_BUSINESS_DATA_INDEX_ENABLED=true`. Accepts logical object selector + `1..4` ordered field API names only (never raw SQL DDL or physical column names; max 32 managed non-clustered indexes per SQL Server table).
- Dropping any index requires a two-step human-gated flow:
  1. `nphub plan-delete dataIndex <projectPath> <object> <indexId>` — inspects SQL Server `sys.indexes` and `sys.dm_db_partition_stats`, hard-blocks primary keys and unique constraints, labels unmanaged/prefix/default traits as risk tags, returns bounded table row counts (`tableRowCountExact=false` indicates a lower bound; raises `CAUTION_LARGE_TABLE` above the configurable `1,000,000`-row threshold), and issues a cryptographic `challenge` + state `fingerprint`.
  2. `nphub approve-delete dataIndex <projectPath> <planId> --challenge <token> --fingerprint <fingerprint>` — requires independent approve scope, verifies zero schema drift against `fingerprint`, drops the index, reads back `sys.indexes`, and records an immutable audit entry in `md_data_index_delete_event`. Legacy `optimize --confirm` never deletes indexes.

---

## 7. High-Code Java & DevConsole Engineering Rules

### Writing a Java test without publishing

1. In the selected project, check `nphub get config` and `nphub doctor classes`. Match the named environment to the intended tenant.
2. Find the source with `nphub get classes . '{"sname":"Example","showpage":1,"shownum":100}'`. Confirm the exact class and ID. If a name matches multiple rows or pages, inspect the candidates before continuing.
3. Read `nphub detail classes . id=<remoteId>` and inspect the current source. Preserve local changes before using `nphub pull classes . id=<remoteId>`. Write the test in a separate Java file.
4. When remote draft execution is in scope, run `nphub test classes --env <environment> <source.java> <tests.java>` from that project. Check the exit status and `data.passed`. Report local compilation and remote execution separately. This workflow does not save or publish the class.

For class, trigger and timer reads, use `nphub get classes <projectPath> '{"sname":"Example","showpage":1,"shownum":100}'` and `nphub detail classes <projectPath> id=<remoteId>`. Substitute `trigger` or `timer` as needed. For a unique name use `name=Example` on detail. Check the exact match and environment before a write. Use JSON for Setup requests, including timer saves. Never retry a write solely because its response was unclear.

For Java class deletion, confirm the environment and remote class ID, then use `nphub delete classes <projectPath> <classId>`. The project directory must contain `nphub-cli.config.json`. Use the ID from Setup, never a class name. Verify the outcome in the same environment before retrying an unconfirmed deletion.

High-code assets (`classes`, `triggers`, `timer`, `scheduleJob`, `pagecomponent`, `customPage`, `script`, `html`, `staticResource`) never enter `metadata-svc` metadata write plans; they deploy through `setup-svc` and `devconsole-svc` with strict local compile and structural gates.

1. **Verified IRIS Runtime SDK & Offline Compilation (`platform/classes`, `triggers`, `timer`)**:
   - Compiled offline via JDK `javac` against `assets/class-compiler/` (`iris-highcode-sdk.jar`, `cceg.jar`, `nonprofithub.jar`):
     - Engine templates: `com.nonprofithub.core.cls.fag.FagTemplate`, `com.nonprofithub.core.trigger.TriggerTemplate`, `com.nonprofithub.core.cls.ccpeak.PeakTemplate`, `com.nonprofithub.core.service.ServiceResult`, `com.nonprofithub.core.cls.CCInvoker`
     - Platform SDK: `com.g3cloud.platform.publik.service.CCService`, `com.g3cloud.common.CCObject`, `com.g3cloud.common.UserInfo`
   - Because IRIS `setup-svc` does not expose remote `/validate` endpoints, **local `javac` compilation + AST structure verification are mandatory blocking gates** on `validate` and `publish`. Run `nphub doctor classes` first to verify local JDK availability and compiler JAR SHA-256 manifest integrity.
2. **Single Top-Level Class & `// SOURCE BEGIN ... END` Wrapper Contract**:
   - **One top-level `public class` per `.java` file** matching the resource name (`backend/classes/<ClassName>.java` or the nested `backend/classes/<ClassName>/<ClassName>.java`). Appending package-private `class`, `interface`, `enum`, or `record` declarations in the same file is strictly blocked with line-accurate diagnostics (`java_structure.go`). Extract shared responsibilities into separate custom classes via `nphub create classes <HelperClass>`; small `private static` data carriers are tolerated only without query/DML/HTTP logic. Keep files under 2,000 lines (refactor above 1,500 lines).
   - **Triggers (`backend/triggers/<objectApi>/<TriggerName>/`) & Timers (`backend/schedule/<TimerName>/`)**:
     - Create triggers with `nphub create trigger <objectApi/TriggerName> [projectPath]` (records `schemetableName` in `config.json`, while authoritative binding uses `targetObjectId` and `triggerTime`; unbound skeletons fail closed before network publish). Timers are object-independent and bound at runtime via `scheduleJob.prgid` (`/api/schedulAbleprg/*`).
     - Local `.java` files wrap user logic inside a real outer `TriggerTemplate` / `PeakTemplate` constructor bounded by `// SOURCE BEGIN` and `// SOURCE END`, mirroring platform-injected `userInfo`, `cclogger`, `record_new`, `record_old`, and `CCService(userInfo)` context so `javac` compiles the complete unit locally while `publish` extracts only the inner `SOURCE` body (inserting a safe comment line if empty) and URL-encodes the source field once inside the JSON save request. Named local types inside `SOURCE` blocks are forbidden.
3. **Formatting, Query Safety, `version=3/2` Inheritance & ID Writeback**:
   - Format with built-in zero-JVM Go lexer: `nphub format <classes|trigger|timer> <name> [projectPath] --write` or repo-wide `nphub format highcode [projectPath] --check` (4-space indentation, LF newlines, trailing-whitespace cleanup).
   - **Zero N+1 & 5,000-Row Query Cap Discipline**: Never execute `CCService` queries/DML inside loops or run unbounded `cquery("Object", "1=1")`. Batch keys with `IN (...)` into `Map` lookups, push selective predicates into `cqueryByFields` / `pagedQuery`, and **always include `is_deleted = '0'`** (qualified per table alias on joins) in every `cqlQuery` SQL Server statement. Return `Map<String,Object>` / `List<Map<String,Object>>` instead of `net.sf.json.JSONObject`.
   - **Publish Identity & Version Writeback**: `publish` resolves `id` first, falls back to legacy `devid` / `devId` only when `id` is empty, and treats the asset as a new creation (`version=3`) only when all three are absent. On update, `nphub` reads online `detail` first, inherits the live `version` (defaulting null legacy online version to `2` so online `version=3` is never downgraded), saves, and atomically writes the authoritative `id` and `version` back to local `config.json`. Discover drift with `nphub scan highcode [projectPath] [--online]`.
   - Use `detail` for inspection only. Use `pull classes . name=Demo` or `pullList classes . id=<verifiedId>` to synchronize one source and its config. The same selectors apply to trigger and timer. Check `scan highcode . --online` for tracked file differences. Reconcile local edits before pulling.
   - Format explicitly before review. Publication preserves the local source. Resolve conflicting ID aliases and version-only changes before saving. The CLI reads the remote asset again after compilation. A later concurrent edit can still race with Setup save.
   - After a save, the CLI reads the returned ID and checks the source SHA-256, submitted tests and available version before updating local metadata. A verification error may follow a successful remote save. Inspect the returned ID before retrying.
4. **DevConsole Assets (`pagecomponent`, `customPage`, `html`, `script`, `staticResource`)**:
   - Apply the English artifact rule to the source and rendered custom page, including dynamic UI messages. Keep data bindings and existing API names unchanged.
   - `nphub create plugin <Name>` aliases `pagecomponent` and normalizes CamelCase/snake_case names into kebab-case directories under `frontend/pagecomponents/<kebab-name>/`. `publish pagecomponent` uploads pre-built Vue UMD bundles to `devconsole-svc` (`/custom/pc/1.0/post/*CustomComp`) without requiring Node/npm at CLI runtime; preview bindings with `nphub bind pagecomponent --dry-run`.
   - `customPage` reads live page metadata first, serializes `pageContent` and `canvasStyleData` as JSON strings inside the `lightning-devconsole` envelope while keeping `compList` as `{ id, compUniName }` objects, and verifies integrity via `nphub verify injectionPage` (`stale_component_reference` check). Client scripts live strictly under `frontend/scripts/<objectApi>/<name>/`.
   - Publish designer metadata with the source and bundle. Use static componentInfo, propObj, events and style in the entry Vue data function or supply explicit vueData in config.json. Verify the returned vueData, name, version and palette entry. Test a fresh designer load and drag without persisting test nodes. After an authorized save, verify the same page ID, references and layout on reload.
   - Preserve the complete component folder. Use <folder>.vue or index.vue without duplicating the entry. Build one UMD bundle with its child components and styles. Inspect the dry-run manifest for missing or private files. Verify every path and file body in the saved compContentVue JSON map under plugins/<folder>/ and check the File Tree, main file, child files, styles and rendered interactions. Keep legacy single-file source as text. Never register imported dialogs separately.
   - Keep existing `frontend/components` layouts. Preview component sources with `package pagecomponent <name> . --dry-run`. For existing assets, read the page and component by ID before writing. Confirm the target organization, API name, unique component name, current revision and page binding. Use `nphub update pagecomponent <name> .` with the saved ID and version in config.json. Never create a replacement when an update fails. Use `nphub update customPage . <id> @page.json` with the current renderVersion. Preserve layout and other bindings. Check both IDs remain unchanged, revisions advance, and the Vue source and bundle match readback. Inspect customPageReferences and run `nphub verify injectionPage . <pageApi> --expected-component <name> --expected-component-id <id> --expected-component-version <version>`. Check the authenticated versioned script against the local bundle. Stop on an unsupported receiver, conflict, missing record or unknown outcome. Never retry a write without readback.
   - After native HTML publication or restoration run `verify html <name> .` and check the returned environment, IDs, revision, byte count and delivery source. A mongo-fallback response means the requested file was unavailable or invalid. Retry the read once to check repair. Never change storage mode or republish to hide a failed check. Keep login credentials and record details out of HTML. Use the trusted host for approved aggregate reads and distinguish samples from live counts.
   - For a new HTML component in Developer Console, use `create html <name> . --native`, then edit html/<name>/index.html and run `publish html <name> .`. Keep mode native. Verify the selected environment, the unique component-iframe host, the HTML ID and version, the <name>_page ID and the live frame. Never create replacements on a binding error.
   - Use `get html . --native`, `detail html <name> . --native`, `history html <name> .` and `restore html <name> <historyId> .`. Verify the restored source and companion page. Restore changes the remote resource only. Pull into a clean directory with `pull html <name> .` and compare before further edits. Use English artifacts. Do not send source to external assistants.
   - For legacy static HTML, use `create html <name> .` and edit html/<name>/index.html. Confirm the iframeComponent setting matches a catalog host accepting propObj.src before `publish html <name> .`. Publication uploads a managed static HTML resource, then creates or updates the companion page. Deleting the HTML file leaves the page in place.
   - Use `getList scheduleJob .` for timer candidates and `get scheduleJob .` for existing bindings. Use the job ID for detail, update and delete. Re-list after saving.
   - Query `get systemLog . info` or `get systemLog . error` with optional JSON filters. Let the CLI construct the authenticated envelope and pagination.
   - Use `get script .` for management pages, including disabled scripts. Use `detail script . <id>` before enable, disable or delete. Publish local files with `publish script Case/Demo .` after completing the binding in config.json. Record the confirmed script ID before republishing.
   - Use `create staticResource . filePath=theme.css label=Theme` for upload or `update staticResource . id=<id> label=Theme` for metadata. Inspect the saved ID before retrying any failed upload verification.

---

### Generate a Java test draft with the customization agent

When asked to generate a test, resolve the named business class or Java trigger and read its exact source in the chosen environment. For a trigger, confirm its API name and Java version. Read the requested business examples before asserting expected behavior. Surface any missing example that determines an outcome. Use synthetic records and substitute dependencies that otherwise need tenant data, writes, or outbound services.

For an independent test, write a named public Java class such as `ExampleTest`. In **Setup > High-code Tests**, choose **New Test Class**, paste and save the source, then run the saved class or a selection. Run resolves dependencies from the test source and snapshots the saved revisions. Use **Execution History** to check outcomes and class line coverage. For the CLI draft runner below, declare `public class Tests`.

#### CMS test annotations and fixture data

| Annotation | Declaration | Behavior |
| --- | --- | --- |
| `@HighCodeTest` | `public void methodName()` | Mark every test method. Use JUnit assertions for expected outcomes. |
| `@TestSetup` | `public static void prepare()` | Optional, one per class. Runs once before its test methods. Register fixture values with `TestContext.putFixture(name, value)`. |

The runner supplies both annotation imports, Java collection imports, and JUnit assertions. Each test uses `TestContext.fixture(name)` to retrieve its own deep copy of the registered data. Use scalar values, lists, and string-keyed maps. Register synthetic data in memory and substitute dependencies that require tenant records, writes, or external services. Setup code contributes no business line coverage. A setup exception appears in run history with its cause and source line when available and skips the methods in that class.

This independent class assumes the saved production class `Example` has an instance method `doubleCount(int count)` that returns `count * 2`. Rename the test class to `Tests` for the CLI draft runner.

```java
public class ExampleTest {
    @TestSetup
    public static void prepare() {
        TestContext.putFixture("counts", List.of(2));
    }

    @HighCodeTest
    public void clearsItsOwnList() {
        var counts = (List<?>) TestContext.fixture("counts");
        counts.clear();
        assertTrue(counts.isEmpty());
    }

    @HighCodeTest
    public void doublesTheOriginalCount() {
        var counts = (List<?>) TestContext.fixture("counts");
        assertEquals(1, counts.size());
        assertEquals(4, new Example().doubleCount((Integer) counts.getFirst()));
    }
}
```

For a trigger, call `TestContext.trigger("TriggerApiName", before, after)` with distinct record fixtures and assert the outcome and the returned record values. Cover the normal outcome and relevant boundary or rejection cases.

#### Validate a draft against the Setup runner

Choose a fresh draft path and check that it is free before writing. If another file already occupies it, use a new name or obtain explicit permission to revise that file. Keep the production source intact. Pass both files to the Setup draft runner using a named environment from the CLI configuration.

```bash
nphub test classes --env cdev Example.java Tests.java
nphub test triggers --env cdev --name ExampleTrigger --version 3 ExampleTrigger.java Tests.java
```

The named profile supplies `setupServiceUrl` and, for token exchange, `openApiUrl`. Use an administrator session from that environment. The command accepts a raw trigger body or a local wrapper with both source markers. It prints the Setup JSON report and exits with code 1 when the runner reports failure, including coverage below the 75% publication threshold. Report the method outcomes, diagnostics, and uncovered lines. If rejected or unavailable, return the draft with the observed reason and its verification status. Use `nphub test classes --help` and `nphub test triggers --help` for command options. Saving an independent test in **High-code Tests** and publishing an asset are separate developer actions.

### Move selected metadata through a change set

When asked to move configuration between environments, use the same MetadataService change set as **Setup > Data Management > Metadata Export** and **Metadata Import**. Open an existing draft from `history` or create a named draft. Read `context` for supported types and object scope, then resolve selectors in the source catalog. Save the complete component list with the latest draft revision. To add components in a later session, read the draft again, merge the new selections, and save with the revision just returned. Use `dependencies` to find logical references that must be included in the package or already exist in the receiving environment.

```bash
nphub change-set context --env source
nphub change-set history --env source
nphub change-set create-draft --env source --name "Example release"
nphub change-set draft --env source --id <version-id>
nphub change-set candidates --env source --type object --query Example
nphub change-set candidates --env source --type field --object ExampleObject
nphub change-set candidates --env source --type menu
nphub change-set candidates --env source --type global-picklist
nphub change-set candidates --env source --type compact-layout --object ExampleObject
nphub change-set candidates --env source --type class --query Example
nphub change-set candidates --env source --type trigger --object ExampleObject
nphub change-set candidates --env source --type scheduled-class --query Example
nphub change-set candidates --env source --type lightning-component --query Example
nphub change-set candidates --env source --type lightning-page --query Example
nphub change-set dependencies --env source --selection selection.json --related
nphub change-set save-draft --env source --id <version-id> --revision <current-draft-revision> --selection selection.json
nphub change-set submit-draft --env source --id <version-id> --revision <saved-draft-revision>
nphub change-set download --env source --id <version-id> > release.change-set.json
nphub change-set preview --env target --bundle release.change-set.json
nphub change-set apply --env target --preview <preview-id> --revision <reviewed-revision>
nphub change-set status --env target --preview <preview-id>
nphub change-set code-drafts --env target
nphub change-set code-draft --env target --id <code-draft-id>
```

The selection JSON contains a name and selectors copied from the candidates. For example:

```json
{
  "name": "Example release",
  "components": [
    {"type": "object", "name": "ExampleObject"},
    {"type": "field", "name": "ReviewNote__c", "objectApiName": "ExampleObject"},
    {"type": "menu", "name": "Example Menu", "objectApiName": "ExampleObject"},
    {"type": "global-picklist", "name": "DeliveryOptions"},
    {"type": "compact-layout", "name": "ExampleCompact", "objectApiName": "ExampleObject"},
    {"type": "lightning-component", "name": "ExampleBadge"},
    {"type": "lightning-page", "name": "ExamplePortal"}
  ]
}
```

Submitting freezes the saved components and package. To revise an exported version, run `nphub change-set new-version --env source --id <exported-version-id>` and edit the resulting draft. The CLI and Setup share version history for the same source administrator. The one-time `export --selection` command remains available for automation that already manages its own history.

Use an active administrator session for each named environment. Show the receiving environment, package digest, and the current and incoming definitions before applying. A blocked preview prints its differences and exits with code 1. Apply only the reviewed revision from the same receiving administrator session. Use `status` after an uncertain result and retry the same preview and revision if needed. Keep the original package intact. A Setup download can be previewed by the CLI, and a CLI download can be uploaded in Setup.

Identify a field by its parent object API name and field API name. The receiver allocates new metadata IDs and a free local storage column for a new field. A new object uses the receiving organization's own physical table pool. When adding a field to an existing object, the field uses that object's existing table. An equivalent receiving definition is unchanged. A differing definition blocks the preview. The field Note (`remark`) is outside the portable field properties. Use the catalog or preview reason to explain why a field with a Note is blocked.

Distinguish an applied receipt from its runtime result. Read `runtime.objects` for the affected SQL view and Main verification, and `runtime.lightning` for DevConsole publication. If runtime reports `retry-required`, surface the failed entry and retry Apply with the same preview and revision once its cause is resolved. This retries activation for the saved package. An imported Java code draft is available in Developer Console for the existing compilation and publication workflow.

For a Lightning page, include each required custom component or confirm that its logical name is already available in the receiving DevConsole. Review the page's component references and the component's Vue source and JavaScript before applying. Change set publication assigns receiving component IDs and publishes the components before their pages.

Export definitions before their assignments. Examples include applications and object menus before application menu assignments, profiles and fields before field permissions, and record types and fields before compact layouts. A portable permission set carries object, application, menu, and field grants. Existing user assignments are environment-specific. Review restrictions returned for configurations with instance-specific criteria, assignees, or executable content. The receiving service resolves names to its own local IDs.

## 8. Project Layout, Deliverable Outputs & E2E Test Governance

1. **Project Directory Governance (`methodology/projectLayout`, `projectGovernance`)**:
   - Read `nphub doc projectLayout devguide` and respect workspace `AGENTS.md` allowlists before creating directories. Run `nphub doctor project-layout <projectPath>` (optionally backed by `docs/project-layout.json`) to audit structure read-only; never auto-relocate customer files without approval. `create` never overwrites existing local assets, and `publish` reads strictly from canonical paths.
2. **Deliverable Manifest Governance (`methodology/projectOutputs`)**:
   - Initialize `outputs/` (`README.md`, `00-output-index.md`, `output-manifest.json`) via `nphub init project-outputs <projectPath> <projectSlug>` and audit via `nphub doctor project-outputs <projectPath>`. Every `approved` or `delivered` artifact MUST record its verified SHA-256 digest and contain zero credentials or live customer PII.
3. **Advisory E2E Test Governance (`methodology/testGovernance`)**:
   - Manage change-driven test scope via `nphub init test-governance`, `advise testing @change.json`, `decide testing @decision.json`, `record testing @run.json`, and `doctor test-governance`. Automated advice is strictly **advisory and non-blocking**; human `decision` records remain the authoritative test-scope source of truth, and unexecuted tests must never be marked passed or substituted for UAT.

---

## 9. Essential Command Reference

```bash
# Version, Doctors & Offline Catalog / Documentation
tools/bin/nphub --version
tools/bin/nphub doctor platform /path/to/project
tools/bin/nphub doctor provider /path/to/project
tools/bin/nphub domains
tools/bin/nphub domain metadata
tools/bin/nphub domain fields
tools/bin/nphub doc list
tools/bin/nphub doc platform/overview introduction
tools/bin/nphub doc fields devguide

# Governance, Outputs & Advisory Test Workflows
tools/bin/nphub doctor project-layout /path/to/project
tools/bin/nphub doctor project-governance /path/to/project
tools/bin/nphub init project-outputs /path/to/project iris-case-mgmt
tools/bin/nphub doctor project-outputs /path/to/project
tools/bin/nphub init test-governance /path/to/project iris-case-mgmt
tools/bin/nphub advise testing /path/to/project @change.json
tools/bin/nphub decide testing /path/to/project @decision.json
tools/bin/nphub record testing /path/to/project @run.json
tools/bin/nphub doctor test-governance /path/to/project

# CLI workflow for the Governed Metadata Control Plane (MSAPI: Scan -> Candidates -> Plan -> Apply -> Readback -> Rollback)
tools/bin/nphub scan msapi /path/to/project standard-catalog
tools/bin/nphub get fields /path/to/project Case
tools/bin/nphub plan msapi /path/to/project fields @case-fields.json create
tools/bin/nphub apply msapi /path/to/project <planId>
tools/bin/nphub changes msapi /path/to/project <operationId>
tools/bin/nphub rollback-plan msapi /path/to/project <operationId>
tools/bin/nphub rollback msapi /path/to/project <operationId>

# Daily Business Data CRUD, Attachments & Approvals (OpenAPI -> api-svc)
tools/bin/nphub query openapi /path/to/project '{"objectApiName":"Account","expressions":"is_deleted = '\''0'\''","fields":"id,name"}'
tools/bin/nphub create openapi /path/to/project '{"objectApiName":"Account","data":[{"name":"Lutheran Affiliate Office"}]}'
tools/bin/nphub uploadAttachment openapi /path/to/project <recordId> ./intake-packet.pdf
tools/bin/nphub submitApproval openapi /path/to/project '{"relatedId":"<recordId>","comments":"Ready for supervisor review"}'

# Bulk Data Jobs & Guarded SQL Server Index Management (MSAPI Data Extensions)
tools/bin/nphub schema dataBulk /path/to/project Account
tools/bin/nphub submit dataBulk /path/to/project Account INSERT @accounts.ndjson --format ndjson --wait --output-dir ./bulk-out
tools/bin/nphub status dataBulk /path/to/project <jobId>
tools/bin/nphub results dataBulk /path/to/project <jobId>
tools/bin/nphub analyze dataIndex /path/to/project Account
tools/bin/nphub plan-delete dataIndex /path/to/project Account <indexId>
tools/bin/nphub approve-delete dataIndex /path/to/project <indexPlanId> --challenge <challengeToken> --fingerprint <fingerprint>

# Discover and read governed metadata
tools/bin/nphub domains --category metadata --format table
tools/bin/nphub query msapi /path/to/project objects prefix=001
tools/bin/nphub impact compactLayout /path/to/project Case HEADER_ID

# Read permission set membership. The distinct assign permission-sets form creates a plan.
tools/bin/nphub get permission-sets /path/to/project
tools/bin/nphub assign permission /path/to/project SET_ID
tools/bin/nphub impact workflowTask /path/to/project TASK_ID
tools/bin/nphub get emailTemplateFolder /path/to/project
tools/bin/nphub newInfo currency /path/to/project

# High-Code Java, DevConsole & System Logs
tools/bin/nphub doctor classes /path/to/project
tools/bin/nphub create trigger Case/CaseIntakeTrigger /path/to/project
tools/bin/nphub format highcode /path/to/project --check
tools/bin/nphub validate classes CaseAllocationService /path/to/project
tools/bin/nphub publish classes CaseAllocationService /path/to/project
tools/bin/nphub scan highcode /path/to/project --online
tools/bin/nphub get systemLog /path/to/project error '{"keyword":"CaseAllocationService","pageNo":1,"pageSize":50}'
```

---

## 10. Canonical First-Class Domain & Provider Routing Matrix

On the CLI path, always run `nphub domains` or `nphub domain <resource>` to confirm exact aliases and actions. The table covers all 60 resources in six categories. `reportFolder` and `dashboardFolder` are aliases for `report-folders` and `dashboard-folders`. `emailTemplateFolder` routes through `email-templates`. The 12 user actions include `get`, `addForm` and `editForm`, also available as `list`, `newInfo` and `editInfo`.

| Category | Canonical Domain / Resource | Backing Service | Write Model & Mandatory Guards |
| --- | --- | --- | --- |
| **Metadata: Data Model** | `objects`, `fields`, `globalSelectList`, `recordType`, `fieldDependency`, `lookupFilter`, `fieldTracking`, `validationRule`, `dupeCatcher`, `customSetting` | `metadata-svc` (`msapi`) | Plan-only writes -> `apply msapi` (`beforeStateHash` drift check); `^ffe[A-Za-z0-9]{17}$` field IDs; server-allocated `data_field_ref`; `aaa000001` admin visibility; picklist dedupe + readback; SQL Server formulas + `tp_sys_relevance`; `CCInvoker` offline validation check |
| **Metadata: Experience** | `pagelayout`, `compactLayout`, `searchLayout`, `view`, `application`, `menu`, `button`, `feedTracking`, `mobileSettings` | `metadata-svc` (`msapi`) | `contentMode=auto\|explicit\|clone\|blank`; `customPage` single-column isolation; 6-section `searchLayout` candidate check; Contract-1 `tp_sys_view`; default all-profile/all-app `menu` expansion; 4 `button` event types |
| **Metadata: Security & Org** | `profile`, `permission`, `permissionSet`, `role`, `publicGroup`, `queue`, `sharingRule`, `currency`, `fiscalYear`, `area`, `singleSignOn`, `identityProvider`, `marketSea` | `metadata-svc` (`msapi`) | `copyFromProfileId` + existing-row-only `profile` updates; `role` `move` + server-owned closure; `publicGroup` 4 member classes + DFS cycle check; `queue` owner transfer guard; explicit `rates[]` corporate currency rebase; nested `fiscalQuarters[]` |
| **Metadata: Automation & Analytics** | `workflow`, `workflowTask`, `workflowEmailAlert`, `workflowFieldUpdate`, `approval`, `emailTemplate`, `report`, `report-folders`, `dashboard`, `dashboard-folders`, `detailPageReport` | `metadata-svc` (`msapi`) | `BIT` inactive-by-default `workflow`; standalone reusable actions + reference-guarded delete; max 2 Matrix report row groups + `totalrecord` + IRIS `SqlView` (`CM-1113` / `CM-1123`); 15-component `dashboard` aggregate + report delete block |
| **User Administration** | `user` | `setup-svc` (`/api/usermange/*`) | Direct 12-action administration (`get`, `views`, `addForm`, `editForm`, `detail`, `create`, `update`, `deactivate`, `resetPassword`, `unlock`, `unbindMfa`, `sendEmail`). Delete requests deactivate accounts. |
| **Data Extensions** | `dataBulk`, `dataIndex` | `metadata-svc` (`msapi`-only) | Default-off feature flags (`MDS_BUSINESS_DATA_BULK_ENABLED`, `MDS_BUSINESS_DATA_INDEX_ENABLED`); `DIRECT_WRITABLE` write-schema + chunked JSON/NDJSON/CSV JDBC batching; `plan-delete` challenge/fingerprint + `1,000,000`-row `CAUTION_LARGE_TABLE` + `md_data_index_delete_event` |
| **Daily Integration** | `openapi` | `api-svc` (`/openApi/common`, `/api/file/*`, `/api/approval/*`) | Real-time record `query`, `pageQuery`, `create`, `update`, `delete`, `upsert`, two-phase `uploadAttachment`, and `submitApproval` (`Manual` -> `fprId`) |
| **High-Code & DevConsole** | `classes`, `triggers`, `timer`, `scheduleJob`, `pagecomponent`, `customPage`, `script`, `html`, `staticResource` | `setup-svc` & `devconsole-svc` | Offline `javac` compilation (`FagTemplate`, `TriggerTemplate`, `PeakTemplate`); 1 top-level class per file; `// SOURCE BEGIN ... END`; `id` > `devid` > create; `version=3/2` inheritance + atomic `config.json` writeback; pre-built Vue UMD `pagecomponent` + `lightning-devconsole` envelope |
| **Observability & Governance** | `systemLog`, `project-layout`, `project-outputs`, `test-governance` | `devconsole-svc` & local repo | Read-only `/log/pc/systemInfoLog` (200-row cap) & `systemErrorLog` (7-day window); SHA-256 `output-manifest.json`; advisory non-blocking test scope + human `decision` truth |

---

## 11. Diagnostic & Error Code Triage Reference

When a CLI or MCP operation fails closed, resolve the root cause deterministically rather than retrying blindly or bypassing governance:

| Error Code / Signal | Root Cause | Required Action |
| --- | --- | --- |
| `409 APPLY_DRIFT_DETECTED` / `*_plan_state_drifted` | Target `tp_sys_*` row hash changed between `plan` and `apply` | Re-run `detail <resource>`, merge concurrent edits into `@spec.json`, generate a fresh plan, and re-apply |
| `CAPABILITY_UNAVAILABLE` / `minimumByCapability` failure | Target `metadata-svc` version or schema lacks an optional table/feature | Run `nphub doctor provider .` and inspect `/metadata/v1/capabilities`; never fabricate raw SQL workarounds |
| `PUBLIC_GROUP_CYCLE_DETECTED` | Nested `publicGroup` membership introduces a cycle in `tp_sys_groupmember` | Inspect group graph via `detail publicGroup` and break the circular reference |
| `bulk_inline_limit_exceeded` | Single HTTP inline batch exceeded `write-schema.maxInlineRecords` (`200`) | Let `nphub submit dataBulk` auto-chunk or pass `--chunk-size 200` / streaming `--format ndjson\|csv` |
| `CAUTION_LARGE_TABLE` (on `dataIndex plan-delete`) | Target SQL Server table exceeds `1,000,000` rows (`tableRowCountExact` reported) | Schedule index drop during an approved low-traffic maintenance window before running `approve-delete` |
| `stale_component_reference` | `customPage` `compList` references a deleted or mismatched `pagecomponent` | Run `nphub bind pagecomponent --dry-run` and `nphub verify injectionPage` to reconcile bindings |
| `currency_rebase_rates_required` | `change-corporate` submitted without explicit recalculated `rates[]` | Read current rates via `get`/`detail currency`, compute exact reciprocals, and submit explicit `rates[]` |
| `workflow_action_delete_referenced` / `report_delete_referenced` | Reusable workflow action or report is still bound to a workflow, approval, or dashboard | Use `nphub impact <resource> . <id>` for fields, queues, email templates and reports. Use the workflow action ID for workflow reference checks. For compact layouts use `impact compactLayout . OBJECT LAYOUT`. Resolve references before planning deletion |
| `401 Unauthorized` / `/api/cauth/token` refresh failure | Invalid credentials or an expired session | Inspect active environment in `nphub-cli.config.json` via `nphub get config` and `nphub doctor platform` |

---

## 12. Pre-Completion Delivery Verification Checklist

Before declaring any IRIS customization task complete:

1. **Low-Code-First Verified**: Confirmed standard objects (`standard-catalog`) and declarative metadata were exhausted before introducing any Java or Vue high-code.
2. **Zero Invented IDs & Zero Drift**: All 20-char IDs came from tenant readbacks, plans were reviewed and applied cleanly, and post-apply `detail` readbacks matched desired state (including picklist option counts and `aaa000001` admin field visibility).
3. **Module Usability Closed**: Custom objects/fields are reachable via `menu` + `application` + `profile` + active `recordType` + semantic 2-column `pagelayout` + default `view` + `searchLayout`.
4. **High-Code Gates Green**: `nphub format highcode --check`, `nphub validate classes`, and `nphub publish` succeeded with `id`/`version` written back to `config.json`, zero N+1 loop queries, and `is_deleted = '0'` on every CQL statement.
5. **Deliverables & Test Evidence Recorded**: `nphub doctor project-layout`, `doctor project-outputs` (SHA-256 digests, zero secrets/PII), and `doctor test-governance` pass cleanly.

---

## 13. SQL Server Field Type, Physical Slot & Precision Quick Reference

When designing data models or reviewing `fields` plans, verify every field against the IRIS SQL Server physical column and precision invariants below:

| Type Code | Semantic Field Type | Physical Column Pool (`datatable_name`) | Length / Precision & Special Invariants |
| --- | --- | --- | --- |
| `S` | Text (Single-line) | `str_fieldN` (`NVARCHAR`) | `1..255` characters; eligible for `unique`, `lookupFilter`, and `dupeCatcher` |
| `X` | Text Area (Medium) | `longtext_fieldN` (`NVARCHAR`) | Multi-line summary text; excluded from `dupeCatcher` exact indexes |
| `J` | Long Text Area | `clob_fieldN` (`NVARCHAR(MAX)` shared pool) | Default `32000` when omitted; explicit `schemefieldLength` `1..131072`; shares `clob_fieldN` pool with `A` without fixed count cap |
| `A` | Rich Text (HTML) | `clob_fieldN` (`NVARCHAR(MAX)` shared pool) | Shares lowest unused `clob_fieldN` slot with `J`; not displayable/sortable in `view` |
| `N` | Number | `num_fieldN` (`DECIMAL`) | Strict precision invariant: `length + decimalPlaces <= 18` |
| `c` | Currency | `num_fieldN` (`DECIMAL`) | `length + decimalPlaces <= 18`; governed by `currency` fixed/dated rates |
| `P` | Percent | `num_fieldN` (`DECIMAL`) | `length + decimalPlaces <= 18` |
| `D` / `F` | Date / DateTime | `date_fieldN` (`DATETIME2`) | ISO `yyyy-MM-dd` / `yyyy-MM-dd HH:mm:ss`; eligible for `workflow` `time-trigger` |
| `B` | Checkbox (Boolean) | `str_fieldN` / `BIT` flag | Stored boolean (`true`/`false`, `1`/`0`); `workflowFieldUpdate` uses `literal` only |
| `L` / `Q` | Picklist (Single / Multi) | `str_fieldN` (`tp_sys_code`) | Read existing options first, deduplicate by natural key, apply `patch-options` (`optionRevision`), and verify via post-apply readback |
| `Y` / `M` / `MR` | Lookup / Master-Detail / Hierarchical | `str_fieldN` (20-char target ID) | Require `childrelationName` when generating inverse related lists (`aee`/`afa`/`bcb`); optional embedded `lookupFilter` |
| `V` | Auto-Number | `str_fieldN` (`tp_sys_autonum` + Redis `SEQ_`) | Mandatory for sequential business IDs; honored automatically by both `openapi` and `dataBulk` |
| `E` / `U` / `H` | Email / URL / Phone | `str_fieldN` (`NVARCHAR`) | Format-validated; `E` eligible as `workflowEmailAlert` `emailField` recipient |
| `Z` / `LT` | Formula / Rollup / Geolocation | Virtual SQL expression / `num_fieldN` | Formulas allow return types `S/c/D/F/N/P/U/L` only, write `tp_sys_relevance`, and forbid referencing other formula/rollup fields |

### Bundled High-Code Offline Compiler Assets (`assets/class-compiler/`)
- `iris-highcode-sdk.jar` / `cceg.jar`: `com.nonprofithub.core.cls.fag.FagTemplate`, `com.nonprofithub.core.trigger.TriggerTemplate`, `com.nonprofithub.core.cls.ccpeak.PeakTemplate`, `com.nonprofithub.core.service.ServiceResult`, `com.nonprofithub.core.cls.CCInvoker`, `ExpressionFunction`.
- `nonprofithub.jar`: `com.g3cloud.platform.publik.service.CCService`, `com.g3cloud.common.CCObject`, `com.g3cloud.common.UserInfo`.
- Verified via `nphub doctor classes <projectPath>` against `manifest.json` SHA-256 checksums before every `validate` or `publish`.
