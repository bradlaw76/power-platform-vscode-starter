# AI-neutral instruction and implementation handoff

## H011-R2 - behavioral acceptance and integration (2026-12-16)

- Continued H011/PR28 without restarting discovery or creating another skill.
  [Detailed judgments and raw evidence](h011-r2-behavioral-acceptance.md):
  eight actual isolated Copilot responses passed nine substantive dimensions
  each; one policy-only comparison showed methodology-specific differences, not
  proof of general reliability. Complete model-input delivery, unchanged skill
  bytes and zero tool calls were verified from session evidence.
- The first `-p` plus stdin attempt omitted the instructions and was excluded.
  Corrected the harness and verified full inputs before judging responses.
  No demonstrated loaded-skill policy defect required speculative skill changes.
  Automatic skill discovery, actual Claude execution and native acceptance remain
  unproven; byte parity is not cross-assistant behavior evidence.
- Strengthened real install/initializer reference resolution and guarded
  existing-consumer migration. Custom instructions and approved fictional
  spec/plan/tasks/script survive apply/rollback. Affected Pester: **49 passed**;
  instruction migration: **eight passed**; Python AST parse passed. Pylance MCP
  initialization remained unavailable; no editor-diagnostics claim.
- An old retained validation clone failed Git pack-index lookup before testing.
  Used a fresh independent HTTPS clone on a supported non-reparse path; did not
  alter shared source objects, protections or path guards.
- Paired Automation Pipeline PR38 correction:
  `b19b53142a5bee5cc88a3b8f3aae83bffd62f01c`. Replaced machine/project incident
  history, H111 status and unapproved origins with generic technical lessons.
  Boundary rules/allowlists unchanged. Complete-tree scanner passed; local
  boundary tests **18 run, 17 passed, one explicit Windows symlink-privilege
  skip**. Exact-head hosted `generic-content` passed in
  [run 49821959126](https://github.com/bradlaw76/Power-Platform-vs-code-starter-automation-pipeline/actions/runs/49821959126).
- Starter PR27 remains ancestor `7494925ebbe328b139c5924c06eaba240478b41f`;
  canonical authorization policy and stages 14/90 are byte-unchanged.
  Real Wizard intake/mode exclusions, docs consistency and contract integrity
  passed. Affected Markdown lint: nine files, zero errors; changed PowerShell
  passed configured analysis. JSON: 101 parsed, 60 payloads schema-matched.
- Exact source checkpoint `54d133294bfb990421b5d46d3fe0a0bbfb4e697e` generated
  the refreshed inventory externally: **169 files, 2,461,399 bytes**.
  Distribution suite **eight passed** and exact-source verification passed;
  `publisherVerified` and `automaticApply` remain false. Raw response artifacts
  disable text conversion locally so their recorded byte hashes survive checkout.
  Candidate head `48e826960c20c129181edb9b87100e6ccf5bfa3d` independently
  reproduced every owned hash/path/mode/category/action and policy digest.
  All nine committed raw-response hashes and six paired skill/reference Git
  blobs verified. Both exact-head Starter jobs passed in
  [run 49825324064](https://github.com/bradlaw76/power-platform-vscode-starter/actions/runs/49825324064).
  Final documentation-only head SHA, repeated external owned-byte comparison
  and exact-head hosted receipts are recorded on PR28.
  No merges, release/publication, live modifications or consumer upgrades.

## H011 - dedicated demonstration delivery (2026-12-15)

- Dedicated branch `feature/power-platform-demo-delivery` starts at Wizard PR27
  `7494925ebbe328b139c5924c06eaba240478b41f`; current main is its ancestor.
  Existing dirty worktree and all consolidated changes are preserved. No PR merge.
- Paired Automation Pipeline PR38
  `26a29967bdaefc25341931e2392519379455d5a3` changes five policy/guidance Markdown
  files, not runtime code. Reuse existing tasks/recovery/conditional regression;
  no second queue, scheduler or automatic runtime adoption.
- Reviewed delivery-pacing, both Wizard families/prompt, scripts 06/07, upstream
  hero-record and proposed automation-pattern guides, generalized SSA lessons and
  Demo Presenter standards. Immutable provenance is in the portable
  [presenter reference](../../.github/skills/power-platform-demo-delivery/references/presenter-integration.md).
  No application/customer artifacts are copied.
- Added paired skill/five references, explicit/automatic goal routing, portable
  installation, initializer and explicit migration ownership. No new discovery
  question/mode, build stage or verification-profile change. Canonical execution
  policy and existing live approval gates are unchanged.
- Added fictional conceptual benefit-service regressions, actual routing checks,
  real intake demo/pilot/production assertions and full-reference install/
  initialization checks. Instruction contracts are not agent or native acceptance.
- Initial focused run: 112 passed, five failed. Two new wording expectations
  corrected; three initializer tests and real intake hit the existing reparse-point
  guard on this OneDrive source path. Do not weaken that guard. Validate the exact
  committed candidate from a separate supported non-reparse source checkout.
- Validated implementation commit:
  `dc71bb0fbe359f1248aaf482e479104c013f6ebe`. The full local validation clone
  uses a normal non-reparse Windows temporary path; guards were not altered.
  Final status of that tested checkout was clean.

| Executed credential-free check | Actual result |
| --- | --- |
| Full Pester discovery under `scripts/ci` | 156 passed, zero failed/skipped; includes 15 new demo cases, actual temporary-home install/rerun, full-reference initialization, policy and parity |
| `test-wizard-modes.ps1` | Passed; real presentation/connected-demo intake, pilot/production exclusion, retained three discovery modes and existing H010 consent cases |
| Python `test_wizard_update.py` | 33 run: 32 passed, one explicit POSIX-permission skip on Windows; actual migration, rollback, customizations, writer/ownership and fail-closed release tests |
| Python `test_wizard_distribution.py` | Eight passed; canonical archive, ownership, tamper and no-overwrite checks |
| `test-verification-profiles.ps1` | 176 assertions passed; stage bodies stubbed, no live validation |
| `test-wizard-source-control-acceptance.ps1` / `test-preview-nonmutation.ps1` | Both passed |
| `test-docs-consistency.ps1` / `test-contract-integrity.ps1` | Both passed |
| `test-json-schema.ps1` | 99 documents parsed, 60 payloads schema-matched |
| All PowerShell parse / configured repository PSScriptAnalyzer | Passed, zero findings |
| Pinned Markdown lint at repository root | 125 files passed; explicit hidden Copilot/Claude patterns: 21 files passed |
| Python syntax | Standard-library AST parse passed; Pylance MCP unavailable (transport initialization failure), no editor-diagnostics claim |
| Canonical policy, stages 14/90 versus PR27 | Byte-identical in Git; no authorization/build-verification changes |

Inventory generated externally with the existing no-overwrite generator from
the exact committed implementation above, then deliberately refreshed in the
tracked historical inventory: **169 files, 2,459,027 bytes**. Exact-source
verification passed; `publisherVerified` and `automaticApply` remain false.
The first direct generation correctly refused to overwrite an existing output.
A concurrent wrapper initially saw the old inventory and rejected policy drift;
the completed refreshed inventory was then verified sequentially. Neither
failure changed a guard. The complete distribution wrapper then passed: all eight
tests plus verification of the refreshed committed-source inventory.

Submission: [PR #28](https://github.com/bradlaw76/power-platform-vscode-starter/pull/28),
stacked on PR27's integration branch rather than duplicating its changes against
main. Source checkpoint `dc71bb0` and inventory/evidence checkpoint `6f4d672` are
pushed. Exact final-head verification and hosted-check receipts belong on the PR;
no merge, release or existing consumer pin was changed.

The initial missing local Markdown package was resolved using the repository's
pinned `markdownlint-cli2@0.18.1`; an exploratory subdirectory invocation lacked
the root lint configuration and is not the applicable result. Root-configured
ordinary and hidden-source lint passed as recorded above.
- Native demo, consumer adoption, Presenter publication, deployment, merge and
  release remain unperformed and unauthorized. See
  [implementation gaps](../demo-delivery.md#implementation-gap-assessment).

## Q10 - isolated distribution compatibility

H009 PR16 is an ancestor of the selected Q02-Q06 candidate. Existing isolated
consumer tests exercised version/availability, impact preview, exact authorized
apply, customized instruction preservation, compatibility rejection, rollback,
crash recovery and repeated-update safety. Final native Windows execution:
32 cases, 31 passed and one explicit POSIX-permission skip.
The first full run had one bounded-local-subprocess unavailability; the affected
crash-recovery case passed alone, then the complete suite passed. Its underlying
OS/timeout cause is unproven; no timeout, trust or ownership guard was relaxed.

The absent cached advisor belongs to a different source lineage. Supported
H009 status reports an unknown development release and `offline-unknown`,
not remote freshness. [Supported path and distribution limits](../wizard-updates.md#external-skills-candidate-compatibility)
document the finding. No second updater, instruction engine or runtime payload
was created. Official runtime distribution still requires existing publisher,
attestation, version and supported-ownership gates; fixture success is not an
official-release receipt. No customer demonstration was updated.

## Q02-Q06 - owner-preserving status compatibility

The Q37 candidates were preserved and independently restored from incremental
centralized backups before this isolated downstream correction. No Q37 lane,
standard allocation, consumer project, tenant, merge or release was changed.

Installed-candidate integration exposed a stale assumption: the coordinator
retains expired owners as `running`, while the status adapter only flagged
reconciliation after a status transition. The false flag was reproduced
against both unchanged Q37 and the new candidate. The existing read-only
projection now also recognizes canonical `lease_expired` observations. Its
regression asserts the retained owner, ineligibility and unchanged task bytes;
malformed graph/history checks remain intact.

All 25 real installed-candidate handoff tests passed after correction, including
synthetic construction, Windows PowerShell forwarding, UTF-8, recovery and
lease/dependency projection. The existing policy/skill suites passed 100 tests.
No new instruction bundle, distribution engine, scheduler or Dataverse permission
is introduced. Candidate source/review and live acceptance remain distinct.
The coordinated Automation/Starter PRs and consolidated external campaign report
retain exact commits, recovery references and test receipts.

## Q15-Q16 instruction inheritance and migration

Continues PROPOSED-DEVELOPMENT-EXECUTION-SIMPLIFICATION; no H allocation or
Q01-Q14 restart. H009 PR16 `c9ad4ca`, H010 PR18 `cd816b7` and campaign PR17
`e086d83` remain intact. The dependent lane is based on exact H010, with the
seven accepted PR17 changes reconciled rather than rewritten. Coordination was
recorded on PR16/PR18; session-message delivery was unavailable, not consent.
No other worktree, branch, tenant, merge or release was changed.

Submitted as [dependent PR #19](https://github.com/bradlaw76/power-platform-vscode-starter/pull/19).
Implementation `b76fcc95a953458dd46a7ae34b49355010687c6e`;
inventory receipt `3e8010423a9839c48acdad1e1f6b2378f888cfb9` independently
matched its remote ref. The existing generator verified 133 owned candidate
files against the implementation source. Publisher trust and automatic Apply
remain false. Final hosted-check receipts are maintained on PR19; PR17's
continuation link is [recorded separately](https://github.com/bradlaw76/power-platform-vscode-starter/pull/17#issuecomment-7147987682).

New projects receive actual local AGENTS, Copilot, canonical policy, both skill
families, prompt/progress reference and queue guidance. Chat uses the same
wizard's instruction-only initialization; ordinary startup remains Python-free.
Existing or partially customized instructions are retained. The local H009
instruction adapter uses the existing preview, approved hash, lock, backups,
metadata, conditional writes and recovery journal, not another update manager.
Exact prior bodies are replaced in place with customized surrounding bytes
preserved; unknown/edited/ambiguous bodies and conflicting writers are held.
Accepted specifications and unrelated files are untouched.

Local Windows evidence: shared updater suite **30 passed / one POSIX skip**
(31 cases), plus the added actual initializer-to-migration case passed.
The seven migration cases also passed against final distributed bodies.
Focused Pester **108 passed**, distribution **5 passed**; actual wizard-mode/
H010 consent transitions, contract integrity, documentation consistency,
source-control acceptance, configured analyzer and JSON validation passed.
JSON validation parsed 91 documents and matched 60 payloads.
Changed Markdown passed; final submitted-head CI is recorded on the dependent PR.

Recoverable verification defects were corrected: the Git conversion fixture
now invalidates its stat cache explicitly rather than relying on timing;
Windows fixture cleanup reuses the existing writable cleanup routine;
warning capture uses a proper advanced function; the instruction-only
initializer does not load an unrelated table-detection dependency.
No security or live/native acceptance campaign was repeated.

Limitations: previous-source selection and diffs require actual review; byte
integrity is not semantic agent compliance or installed-runtime compatibility.
Whole-workspace snapshotting conservatively holds unrelated concurrent changes.
Recovery is guarded compensation, not power-loss atomicity; new-file removal
requires the original approved hash and unchanged bytes/metadata. Later edits
are held, not overwritten. NTFS ACL/owner portability is not certified.
Official runtime Apply remains fail-closed; no release/publisher or native
tenant verification is inferred from external fictional project tests.

## Q13-Q14 reconciliation and classification - current continuation

Continues the same campaign and PRs, not Q01-Q12 reinvestigation. The three
campaign branches were clean at Starter `0034864`, Automation `31506d4` and
Standards `c521fb8`; their open PR heads matched. No intervening campaign-source
mutation or overlapping writer was observed in the available process/session
view. Repository labels on application sessions are not evidence of actual
framework writes; visibility is bounded, not proof that every writer is absent.
The dirty original checkout, its nested standards clone and H010 worktrees were
preserved. Do not infer authorship or revert them from routing metadata.

Fixed purpose-based classification was applied to both exact retained baselines:
Starter `56442b0`, Automation `55e95e5`, Standards `d84f507`. The inventory includes
all tracked Markdown and the executable lesson catalog. A is active instructions
and operator references; B is functional/design/scenario contracts; C is
operational evidence, indexes and record templates (some manually curated, not
claimed automatically generated); D is historical reference/proposals. The
non-default-loaded lesson register is B; executable catalog instructions are A.
Whole mixed A documents are counted conservatively, including necessary
functional/security/recovery content and markup. Roles do not change to inflate
the reduction. Consumer source content is not exported by the inventory.

| Repository | A documents before / after | A words before / after |
| --- | ---: | ---: |
| Starter | 31 / 31 | 58,592 / 53,935 |
| Automation | 16 / 16 | 24,369 / 21,697 |
| Standards | 3 / 3 | 1,265 / 804 |
| Total | 50 / 50 | 84,226 / 76,436 |

The complete mixed active/reference set decreased **9.25%**, not 60%. The six
governing policy/loader entry points below achieved **69.36%**. Physical loader
files remain necessary. Cutting functional bootstrap, native security, worker
protocol or recovery references to force a broader percentage is not authorized.
Per-file A/B/C/D classifications and both word/hash snapshots are retained in
external campaign evidence; this handoff is an evidence index, not another policy.

Remaining source gaps were closed in existing files: contributor maintenance
uses only affected prerequisites/contracts; migration counts are explicitly
historical; Automation operator references point to its canonical AGENTS policy;
legacy H001-AUTO provenance is quoted as history, not current allocation or
component ownership. The H identity standard names execution continuity as the
execution policy. Historical H assignments, URLs and registry bytes are retained.
No application/tenant writes, merge, release or new H allocation are authorized.

Focused validation: **30 canonical-policy/installation tests passed**, including
the newly covered migration entry point; seven changed Markdown files passed.
The changed test passes existing CI analyzer settings; two warnings from a
broader ad hoc analyzer profile also occur in the identical file-based baseline.
The requested cached repository-update script is absent on this candidate;
advice is unavailable, not assumed current. PR-head reads are separate evidence.
Unchanged runtime/security/synthetic acceptance evidence below is reused.

## Development-first consolidation - current continuation

Originating initiative: H109-Q09; no new repository-specific H allocation.
Continues the existing PR #17 from
`56442b0e4f1a5a84a94fece79cfc7961e6703e2d`. The current owner authorizes
implementation, commit and synchronization through that PR, not merge,
release or tenant writes. Earlier sections below are historical evidence,
not active instructions or continuing parent-only push restrictions.
The [canonical execution policy](../policies/authorization-and-execution.md)
governs; accepted functional contracts remain applicable.

- Consolidated active Copilot, prompt, skills, requirements and generated-task
  procedures into references to the existing canonical policy. Routine accepted
  corrections proceed through implementation, scoped deployment where authorized,
  verification, correction, independent continuation and incremental documentation.
  Material features and actual safety approvals retain their functional gates.
- Six named Starter/Automation policy entry points total **9,393 -> 2,878 words
  (69.36% reduction)**; this is not a claim about all functional documentation.
  Starter Copilot: 2,123 -> 409; canonical policy: 3,037 -> 1,286.
- Supported Automation instruction migration preserves surrounding customization
  bytes and rejects edited framework sections or unreconciled running generations.
  Migration does not upgrade runtime, expand authority or prove tenant rollback.
- Focused Pester: **96 passed**; generated wizard modes and contract integrity
  passed. Changed PowerShell analyzer checks and fourteen changed Markdown files
  passed. Existing H009/H010 branches and the original operator checkout were
  untouched; prior exact-head campaign/installation evidence is retained.
- Fresh external installed-package acceptance passed: current policy and custom
  security text reached real local worker subprocesses; accepted source repair,
  bounded correction, disjoint progress, migration recovery, blocked optional
  document projection and retrospective reconciliation were exercised. This is
  fictional **source preparation**, not native intended-user or tenant acceptance.

Remaining integration work is coordinated PR review/protection resolution;
Automation runtime precedes dependent Starter guidance. No application-specific
implementation, automatic editor/updater acceptance, merge or release is claimed.
Exact synchronized source identities and hosted checks belong to the PR evidence.

## Q09–Q12 native safety continuation — 2026-11-24

Same authorized **PROPOSED-DEVELOPMENT-EXECUTION-SIMPLIFICATION** campaign,
continued from Starter `a0e7d6743cb5120104531e517253c142ac73fc3d` in the clean
isolated `D:\GitRepos\starter-execution-simplification` worktree, existing PR #17.
No Q01–Q08 restart, H allocation, central standards mutation or H009/H010 branch
change. Local implementation/tests/commit only; no push until the parent asks.

The existing canonical authorization policy now requires six generic native
safety obligations: actual observed browser principal rather than a declared
session/API-admin identity (mismatch stops), publication blast-radius validation
preserving unrelated drafts, unexpected native record modification detection and
retained evidence without blind rollback, application/security/platform/unknown
restriction classification without bypass, form eligibility in intended app/user
context rather than direct URL access, and independent browser process/checkpoint/
resource recovery with renewed principal preflight.

Directly applicable Copilot/prompt/four skills, portable policy distribution,
generated task template, README registry/checklist, queue/framework handoff and
existing planning artifacts are aligned. No competing policy, browser driver,
runtime feature, live pilot or native acceptance run is installed/claimed here.
Automation runtime and external synthetic end-to-end implementation/evidence
remain the parent's separate scope; synthetic results do not prove a native pilot.

### Focused evidence

- Pester 5.7.1:
  `Invoke-Pester -Path '.\scripts\ci\AuthorizationExecution.Tests.ps1','.\scripts\ci\SkillParity.Tests.ps1' -Output Normal -PassThru`:
  **96 passed / 0 failed / 0 skipped / 0 not-run**. Includes AUTH-15–AUTH-20,
  native safety evidence/stop rules, all six distributed entry-point parity cases,
  and real worktree-local fixture policy installer byte equality/rerun/rejection.
- `pwsh -NoProfile -File .\scripts\ci\test-wizard-modes.ps1`,
  `pwsh -NoProfile -File .\scripts\ci\test-wizard-source-control-acceptance.ps1`,
  `pwsh -NoProfile -File .\scripts\ci\test-contract-integrity.ps1`: all passed.
- Changed PowerShell parser/PSScriptAnalyzer 1.24.0 with repository settings:
  four files passed, no findings. Changed Markdown:
  `npx --yes markdownlint-cli2@0.18.1` with explicit changed paths, zero errors.
- Initial focused run exposed a newly nested Pester `It` declaration; corrected
  its scope before the final 96/0 run. No safety gate was weakened to pass tests.
- Fixtures used process-local `TEMP`/`TMP` under the isolated worktree; no operator
  home or tenant was used. Full publication CI remains required.

**SOURCE COMPLETE / TESTED locally**, not DEPLOYED or LIVE VERIFIED. These checks
cover instructions, distribution and generated tasks, not actual browser identity,
native publication/record readback, live form eligibility or browser-process
recovery. No live calls, authentication or native pilot were performed.

## Continuation: development execution simplification — 2026-11-24

Temporary identifier: **PROPOSED-DEVELOPMENT-EXECUTION-SIMPLIFICATION**.
Owner Q01-R1 supersedes the campaign's read-only allocation block and authorizes
implementation before H allocation. ChatGPT remains the designated allocator.
This section is additive; all earlier snapshots and H008/H009/H010 evidence
remain historical, unchanged and distinct from this work.

- Isolated Starter worktree: `D:\GitRepos\starter-execution-simplification`.
- Branch / existing review: `campaign/development-execution-simplification`,
  [PR #17](https://github.com/bradlaw76/power-platform-vscode-starter/pull/17).
- Starting head: `6a5e7de9331299e24480d2f5751e4a3ed045b97e`.
- Local scope: Q02/Q05/Q07 Starter implementation, credential-free validation
  and commit. Parent coordinates both repositories' push/PR-body updates; this
  execution does not push, alter the PR body, merge, release or deploy.
- No original OneDrive checkout, original worktree, Automation runtime helper
  or central standards repository was inspected or modified for this change.
- [Separate STARTER and AUTO mapping proposal](development-execution-simplification-registration-proposal.md):
  prepared for allocator review, not registered/allocated outcomes.

### Implemented surfaces

Extended the existing canonical `docs/policies/authorization-and-execution.md`,
not a competing policy: standing scoped nonproduction authority, accepted
requirements reuse, proportional planning/checks, mandatory controls versus
recoverable administration, and retrospective narrative documentation for
routine authorized existing-component repairs before closure. Semantic/report/
hash/FAST/security approvals and enforced repository controls remain mandatory.

Registration, H numbering and documentation do not block independently
authorized implementation absent real authority, enforced policy or conflicting
writers. H IDs track outcomes, not permanent component ownership. Writer release
requires current process/session, checkpoint and actual resource/in-flight-write
evidence; lease expiry alone is insufficient. Recover before restart, bound
repairs, reconcile uncertain writes and continue independent dependency-ready
work. This is guidance, not a new fencing or authorization runtime.

Aligned Copilot instructions, prompt, all four shipped skill files, generated
task template, README enhancement registry/checklist, onboarding, wizard contract,
engineering/distribution/impact/delivery/recovery guides and existing scenario
planning artifacts. The existing queue guide recommends dependency-aware queues
for explicitly autonomous multi-change work, includes independently copyable
prompts and https://code.visualstudio.com/docs/agents/overview, and distinguishes
installed queue controls from durable unattended execution.

### Local validation and limitations

All fixture scratch paths were placed under the isolated worktree using
process-local `TEMP`/`TMP`; no operator home or tenant was used.

| Command/check | Result / scope |
| --- | --- |
| Pester 5.7.1: `Invoke-Pester -Path .\scripts\ci\AuthorizationExecution.Tests.ps1, .\scripts\ci\SkillParity.Tests.ps1 -PassThru` | 83 passed, 0 failed/skipped. Includes AUTH-01 through AUTH-14, distribution/gate/queue contracts and real fixture installer byte equality, refresh and missing-policy rejection. |
| `pwsh -NoProfile -File .\scripts\ci\test-wizard-modes.ps1` | Passed; real scripted intake emits repair/authority/recovery/queue instructions without introducing another intake question. |
| `pwsh -NoProfile -File .\scripts\ci\test-wizard-source-control-acceptance.ps1` | Passed; generated source-control guidance preserves non-mutation during intake. |
| `pwsh -NoProfile -File .\scripts\ci\test-contract-integrity.ps1` | Passed; existing module/link/profile/sequence contracts. |
| PowerShell parser and PSScriptAnalyzer 1.24.0 with repository settings, changed `.ps1` files | Passed, 3 files, no findings. |
| `npx --yes markdownlint-cli2@0.18.1` with changed Markdown paths and new registration proposal | Passed, 0 errors. |

Two initial focused runs found documentation propagation gaps (accepted
requirements wording and the distribution guide's queue link); corrected before
the final 83/0 run. Existing installer implementation is unchanged and its copied
canonical policy remains byte-identical.

**SOURCE COMPLETE / TESTED (local)**, not DEPLOYED or LIVE VERIFIED. These are
behavioral instruction/distribution contracts and local fixture regressions,
not proof of agent compliance, native VS Code queue execution, runtime lease
recovery, hosted CI or live Dataverse acceptance. No native/live acceptance run,
production action or tenant authentication was performed. Full repository CI
remains required at publication; only affected local checks were run here.

Cached repository-update advice was unavailable: this baseline has no
`scripts\bootstrap\check-repository-updates.ps1`. No network fetch/update or
remote-freshness claim was made. Existing historical release/updater
limitations remain unchanged.

## Review snapshot: 2026-11-10 UTC

This document is for a person or any AI helping generate instructions, implement
changes, or review the Power Platform VS Code starter. It follows the existing
review-handoff model: exact context, authorization, implementation inventory,
evidence, limitations, findings, and next decisions. It does not depend on a
particular chat product, model, IDE assistant, or access to an earlier conversation.

Start with the current repository and this document, not assumptions from its
filename. Reverify branch heads and links before acting. A handoff conveys context;
it does not grant new permissions or make a proposed capability implemented.

- Repository: `bradlaw76/power-platform-vscode-starter`.
- Baseline: `4c9d2bfac675812a8fbe100b94c05ebe4c4bed1e` (`main`).
- Isolated branch: `test/ai-neutral-handoff-20261110`.
- Purpose: test a streamlined, explicit demo delivery verification profile and
  prepare reusable instruction-generation guidance for owner review.
- Excluded: merge, release, deployment, authentication, live tenant changes,
  application development, existing PR edits, history cleanup, and SSA changes.
- This repository is public. Keep tenant identities, customer data, secrets,
  private application requirements, and access-bearing URLs out of this handoff.

## Executive assessment

The starter already has substantial API-driven construction, solution isolation,
scoped publishing, payload validation, reporting/data/role stages, retry helpers,
run state, idempotency evidence, and unmanaged export inspection. Reuse these
instead of designing another pipeline or making every demo a framework audit.

At the reviewed baseline, discovery modes change intake depth, not execution.
The build runner independently uses `Preview` or `Apply`. Reporting, data, or
security-role payloads enable a second pass; unmanaged export is always enabled.
Consequently, selecting Demo Builder at intake does not make delivery lightweight.
This update introduces an explicit verification policy without changing the
meaning of either intake mode or mutation mode.

## Implemented isolated update

Changed `scripts/bootstrap/90-run-build.ps1` and added
`scripts/ci/test-verification-profiles.ps1` plus this document. Existing workflow
auto-discovers `test-*.ps1`; no new CI workflow or live integration trigger is added.

### Three independent decisions

1. Intake: existing `demo-builder`, `advanced-builder`, or `framework-acceptance`.
2. Execution: existing `Preview` (default) or explicitly authorized `Apply`.
3. Delivery verification: new `Legacy` (default), `Demo`, or `Acceptance`.

`Legacy` and `Acceptance` retain existing payload-dependent second-pass checks
and export. Acceptance is not a new exhaustive testing engine. Its existing
second pass still requires reporting, data, or role payloads; it does not rerun
every stage or prove every component type is idempotent.

`Demo` retains validation, first-pass construction, optional components selected
by the scenario, security-role construction, final membership enforcement and
post-build analysis. It skips the optional second-pass group and unmanaged
export unless separately selected:

```powershell
# Safe preview; no tenant authentication is needed for this command.
pwsh ./scripts/bootstrap/90-run-build.ps1 -ScenarioSlug contoso-case-tracker -Mode Preview -VerificationProfile Demo

# Independently request both additional deliverables, still in preview.
pwsh ./scripts/bootstrap/90-run-build.ps1 -ScenarioSlug contoso-case-tracker -Mode Preview -VerificationProfile Demo -VerifyIdempotency -ExportSolution
```

`-VerifyIdempotency` retains the existing supported-payload prerequisite. It does
not invent baseline coverage for scenarios without reporting/data/roles.
`-ExportSolution` does not bypass the final membership gate, package inspection,
or existing export restrictions. Neither switch authorizes a live operation.
Changing to Apply requires the existing explicit environment, solution, publisher,
and authentication context plus the owner's actual authorization.

The effective profile, rerun/export decisions, and execution mode now participate
in resume identity. Cross-policy or Preview-to-Apply resume is rejected. Older
saved state must start fresh without `-Resume`; do not delete evidence to force a
match. Same-policy resume remains available. Payload content hashes and freshness
checks are not added by this change.

### Deliberately not claimed

- No automatic mapping from intake Demo Builder to runtime Demo. Callers must
  select the new profile explicitly. Entrypoint mapping is a later integration.
- No new browser journey, role impersonation, live smoke test or usability proof.
- No new universal dependency validator or stricter publishing failure policy.
- No changes to component matching, scoped publishing, security, duplicates,
  approval logic, API retry rules, or export implementation.
- No claim that a successful summary means all live behavior was demonstrated.
  The existing post-build invocation remains `PreviewOnly = $true`.
- No proof that unsupported component categories are covered by membership or
  export checks. Examine their actual inventory contracts.

## Validation and reproducibility

The new suite executes a copied, unmodified candidate runner and its real path
and state helpers in a unique temporary directory. Only stage bodies are replaced
with recording stubs. Synthetic values use an invalid network destination; no
stub performs network, authentication, PAC, or Dataverse calls. Cleanup removes
only that suite's temporary fixture and restores its token environment variable.

It checks Preview/Apply across all profiles, preserved first-pass/security gates,
independent opt-ins, summary metadata, incompatible resume rejection,
same-policy resume, and fail-fast export suppression on membership failure.
This is orchestration evidence, not proof of live stage correctness. Existing
stage-specific regressions remain required.

Run from the isolated checkout with PowerShell 7 and repository prerequisites:

```powershell
pwsh -NoProfile -File scripts/ci/test-verification-profiles.ps1
pwsh -NoProfile -File scripts/ci/test-idempotency-and-export-stages.ps1
pwsh -NoProfile -File scripts/ci/test-preview-nonmutation.ps1
pwsh -NoProfile -File scripts/ci/test-run-state-persistence.ps1
```

Run the complete `Wizard Quality` workflow before any approved merge: pinned
Markdown lint, PowerShell parsing, PSScriptAnalyzer, JSON/schema validation,
contract checks, every standalone script, and pinned Pester. Record actual
results against the final commit, distinguishing passed, failed, blocked,
skipped and never run. Do not reuse another branch's CI as candidate evidence.

### Actual local validation before publication

On Linux with PowerShell 7.4.6, the candidate passed:

- All 25 standalone suites, including JSON validation (84 documents, 60 schema
  matches), existing export/idempotency, preview and run-state suites.
- New profile suite: 154 assertions, including positional-call compatibility,
  absent-payload handling, preview opt-ins and old-format resume rejection.
- Pester 5.7.1: 90 passed, zero failed/skipped/inconclusive/not run.
- PSScriptAnalyzer 1.24.0: zero findings under repository settings.
- All 66 PowerShell files parsed; Markdown lint 0.18.1: 86 files, zero errors.
- `git diff --check`: passed. Independent code review's positional compatibility
  finding was fixed by appending parameters and adding a regression test.

Validated runtime SHA-256:
`7a8df978d70ebc8c8e44c7deb004d3cd828ad2f845d80e71660bd7ce8d39564e`.
Validated profile test SHA-256:
`8d81e215d7e910760c786528f31d686bc9357d49218e6c405daa258aae21bddb`.
The final documentation-only evidence addition was linted again before publishing.
See the draft PR for published commit and remote CI results; local results do
not establish remote CI completion. Windows execution and live Dataverse/app
journey validation were not run. No claim of production or merge readiness.

## Existing work and integration order

Reviewed open work before editing; all remains untouched:

- [PR #5](https://github.com/bradlaw76/power-platform-vscode-starter/pull/5):
  Skills 1–4 and framework safeguards. Its runner adds mandatory application
  root isolation. Reconcile the small profile patch onto that architecture;
  do not revert its root routing to this older main implementation.
- [PR #3](https://github.com/bradlaw76/power-platform-vscode-starter/pull/3):
  Dynamics workload and requirements intake. Coordinate intake-to-profile
  mapping after its scope and conflicts with #5 are resolved.
- [PR #4](https://github.com/bradlaw76/power-platform-vscode-starter/pull/4):
  earlier skills/preflight vehicle on an intermediate base. It is not a reason
  to duplicate or cherry-pick all predecessor changes again.
- [PR #6](https://github.com/bradlaw76/power-platform-vscode-starter/pull/6):
  repository ownership containment. Preserve historical artifacts and keep
  application work in its designated application repository.

No order here authorizes a merge. Prefer reviewing the tested safeguards in #5,
then reconciling the isolated profile change and intake work, while retaining #6
containment. Recheck all current heads, merge results, conflicts and effective
protections. Historical successful CI or expired artifacts are not current proof.

## Exhaustive lesson and improvement checklist for this review scope

This is exhaustive for the reviewed themes, not a certification of every file.
Each item separates observed baseline behavior from proposed future work.

### A. Scope and instruction quality

- [ ] Specify the outcome, user journey, audience, and definition of done first.
- [ ] Identify framework maintenance versus application work and the correct repo.
- [ ] Pin baseline, branch, expected HEAD, owner and approved paths before edits.
- [ ] Inspect AGENTS/skills and active PRs; preserve concurrent uncommitted work.
- [ ] Distinguish discovery depth, live mutation authorization and verification
  cost. Never infer Apply or tenant permission from the word "demo".
- [ ] List implemented, proposed, unsupported and externally blocked capabilities.
- [ ] Use actual schema fields and supported stage arguments, not plausible
  invented JSON keys, commands or UI controls.
- [ ] Preserve requirements-to-design-to-payload-to-test traceability without
  duplicating entire requirement sets into every handoff.
- [ ] Ask only material unanswered questions; propose reversible defaults for
  review and make consequential assumptions explicit.

### B. Mode-sensitive verification

- [x] Expose an explicit lightweight delivery profile, preserving legacy default.
- [x] Make demo reruns and export independent opt-ins while keeping gates.
- [x] Identify mode and policy in saved state and reject incompatible resume.
- [ ] Map confirmed intake choice to explicit runtime profile in each entrypoint,
  retaining advanced/framework acceptance semantics and caller compatibility.
- [ ] Add focused smoke plans for the intended demo journey: app opens, required
  navigation works, form saves, lookup resolves, view filters correctly, expected
  chart appears, and appropriate user role can perform the intended task.
- [ ] Record results per step, account/role class and environment without secrets;
  failure must stay failure, not disappear into a successful build summary.
- [ ] Keep full offline framework CI mandatory regardless of demo delivery cost.
- [ ] Broaden acceptance coverage only from measured gaps, not blanket repeated
  builds that cost time without testing a new risk.
- [ ] Bind resumed evidence to payload/design content hashes and relevant tool
  versions; invalidate changed stages and their downstream dependents.

### C. API-first authoring and actual usability

- [ ] Prefer supported Dataverse APIs and existing payload stages for repeatable
  authoring; reserve designer/UI work for unsupported semantics or visual review.
- [ ] Check actual API/schema support for forms, views, app navigation, charts,
  dashboards, processes, roles and web resources before promising automation.
- [ ] Preserve native semantic types, choice values, relationship targets,
  requiredness, formats, and alternate keys rather than text-only substitutes.
- [ ] Distinguish a created component from a component included in the intended
  solution, available to the app, published, authorized, and usable by a user.
- [ ] Test generated form population and view business columns, not merely IDs.
- [ ] Validate app dependency closure and expected navigation; explicitly report
  unsupported/unresolved dependencies instead of silently broadening scope.
- [ ] Keep scoped `PublishXml`; baseline forms/views uses scenario entity names.
  It currently warns on some publish failures. Evaluate a fail-closed readiness
  outcome so published usability is not inferred from construction success.
- [ ] Add direct links to approved app/component targets only after verification;
  avoid guessing organization URLs, IDs or access rights.

### D. Solution membership and export

- [x] Keep final `InventoryOnly` plus `EnforceExportGate` even without demo export.
- [ ] Preserve explicit and inherited membership distinctions; a table root can
  account for inherited components without every component having an explicit ID.
- [ ] Test missing, failed, unauthorized and unrelated components independently.
- [ ] Distinguish intended dependency components from accidental contamination.
- [ ] Require fresh membership evidence for the same scenario/solution/run.
- [ ] Retain exact unmanaged export/unpack and expected-root inspection; export
  is a deliverable decision, not evidence that an app journey works.
- [ ] Never import, deploy, delete foreign components, or publish everything as an
  incidental response to an export or membership failure.
- [ ] Keep package provenance and artifact retention guidance with evidence.

### E. Uncertain writes and safe recovery

Observed `helpers/dataverse-runtime.ps1` retries HTTP 429/5xx and selected
connection/timeout errors for requests, including mutations. General retries are
not a universal exactly-once guarantee. This update does not change that helper.

- [ ] Classify operations as reads, deterministic updates, idempotent upserts,
  non-idempotent creates, and long-running operations before choosing retries.
- [ ] If a write response is lost, first query by stable unique identity or
  operation ID. Distinguish absent, applied, mismatched and indeterminate state.
- [ ] Adopt only an exact expected result; do not overwrite a similar object.
- [ ] Retry a create only after absence is established, or use supported unique
  constraints/upsert semantics. Bound retries and honor throttling.
- [ ] Persist correlation IDs, intended stable identity and verification outcome
  without tokens. Keep uncertain operations visible and stop downstream writes.
- [ ] Poll asynchronous jobs with deadline/cancellation handling; accepted is not
  completed and completed is not yet inspected.
- [ ] Test lost response after successful create, stale reads, duplicate names,
  401 refresh, 429 backoff, 5xx, partial batches and rerun after interruption.
- [ ] Use operation-specific recovery; do not imply local atomic JSON writes make
  multiple Dataverse mutations transactional or provide automatic rollback.

### F. Scoped safety and ownership

- [ ] Preserve approval boundaries, exact environment/solution/publisher checks,
  synthetic-data opt-in, security least privilege, and duplicate prevention.
- [ ] Separate proposing a cleanup from executing it. Show affected identities,
  ownership evidence and consequences; require applicable approval.
- [ ] Do not treat a naming prefix alone as ownership or deletion permission.
- [ ] Preserve source-control/application isolation when integrating #5/#6.
- [ ] Keep framework distributions read-only and route application outputs only
  into the authorized application root after that architecture is integrated.
- [ ] Never copy production records to create realistic demo data. Generate
  synthetic, relationally coherent scenarios and bounded record counts.
- [ ] Validate access as the intended user, not just an administrator.
- [ ] Keep credentials out of traces, artifacts, docs, test fixtures and commits.

### G. Evidence and documentation efficiency

- [ ] Maintain one concise current status and a linked detailed evidence index.
- [ ] Append dated corrections without rewriting historical results as current.
- [ ] Separate static/source inspection, stubbed execution, offline stage tests,
  genuine platform tests and live user journeys in every report.
- [ ] Include exact command, tool version, implementation SHA, tested merge SHA,
  outcome, log/artifact link and retention limits when applicable.
- [ ] State skipped or blocked checks and the smallest next action; do not say
  "all tests passed" after running only the new focused suite.
- [ ] Avoid one document per tiny phase; use checklists and links to stable
  contracts rather than duplicating implementation prose.
- [ ] Keep AI-neutral language and full context so another person or assistant
  can continue without the originating conversation.

## Reusable instruction-generation packet

Copy and complete this packet for the next task. Replace placeholders rather
than assuming the next assistant can resolve conversational references.

```text
Outcome and audience:
Repository / application repository:
Baseline SHA / branch / expected HEAD:
Authorized files and operations:
Explicit exclusions and approval boundaries:
Known active PRs and coordination constraints:
Discovery mode / Preview or Apply / verification profile:
Confirmed environment, solution and publisher (no secrets):
Requirement and schema sources:
Implemented capabilities and known unsupported cases:
Proposed plan with per-step success evidence:
Uncertain-write recovery and stop conditions:
Required focused tests, full checks and live checks:
Evidence locations, version information and retention:
Deliverables and owner review questions:
Resume instructions and remaining work:
```

The implementing assistant should inspect first, make the smallest coherent
change, test the final candidate, report findings early, and return a handoff with
actual outcomes. The reviewing assistant should independently check changes,
permission boundaries, negative cases, compatibility and claims. Neither should
merge, deploy, expand access or retry uncertain external writes solely because
this template asks for a complete result.

## Proposed next implementation: persistent scenario handoffs and lean tasks

### Status and how to use this proposal

Added for owner review on 2026-11-10. **Everything in this section is a proposal,
not implemented by PR #7.** The current document is a manually supplied review
reference. It is not automatically loaded, maintained, or enforced by the wizard
or an AI entrypoint. Only the verification-profile runtime change and its tests
in the implementation section are operative.

Give this document to Copilot, another assistant, or a developer with this request:

> Read this handoff and inspect the current repository and open PRs. Produce a
> read-only implementation plan for the proposed persistent scenario handoff,
> conditional tasks, and optional outputs. Identify exact files, contracts,
> compatibility risks, approval boundaries and tests. Do not implement, merge,
> deploy or modify a live environment until the plan is approved.

The plan should reconcile PR #5's application-root isolation and PR #3's intake
changes before selecting an implementation base. The following paths refer to
this reviewed codebase; reverify them on that base. An application scenario's
`specs/<scenario>/handoff.md` must live under its authorized application root,
not in the distributed framework source after root isolation is integrated.

### 1. Automatically maintained scenario handoff

- Initialize `specs/<scenario>/handoff.md` from
  `scripts/bootstrap/05-start-wizard.ps1` alongside `answers.md`, `spec.md`,
  `plan.md`, and `tasks.md`. Show its location at the end of intake.
- Define a versioned handoff contract in `docs/wizard-contract-v1.md`. Include
  scenario identity, repository and current source revision, discovery mode,
  execution mode, verification profile, confirmed scope, latest run ID, completed
  and remaining stages, failed/uncertain operations, evidence links, limitations,
  approval references, next permitted action, and separately owned human notes.
- Treat `.wizard-metrics/runs/<scenario>/current-run.json` and `run-summary.json`
  as execution evidence sources, not Markdown checkboxes. Project their actual
  statuses into the handoff; never infer completion from a generated plan.
- Add a narrowly scoped projection helper, proposed location
  `scripts/bootstrap/helpers/wizard-scenario-handoff.ps1`. This helper does not
  exist yet. Invoke it from `90-run-build.ps1` after durable stage checkpoints,
  resume transitions, handled failures and final summary creation. Initialize
  from intake separately; refresh stale handoffs on the next controlled entry.
- Keep generated content in explicit owned sections and preserve all human notes
  and unrecognized content. Use version checks, atomic file replacement and a
  concurrent-edit check. If preservation cannot be guaranteed, report a conflict
  without overwriting. Never replace the whole document on every checkpoint.
- Do not mask the original build failure if handoff projection fails. Record
  projection failure separately; recover from authoritative run state later.
  A hard process termination cannot guarantee a final projection, so show source
  run ID/timestamp and detect stale content rather than promising perfect sync.
- Record approval provenance and scope without treating an old approval record
  as authority for new actions. Exclude secrets and private customer records.
- Update `.github/copilot-instructions.md`,
  `.github/prompts/power-platform-demo-wizard.prompt.md`,
  `.github/skills/power-platform-wizard-init/SKILL.md`, and
  `.claude/skills/power-platform-vscode-wizard/SKILL.md` to discover and read the
  selected scenario handoff before proposing continuation. Coordinate `CLAUDE.md`
  and planning skills supplied by #5. Do not imply every third-party AI will
  automatically obey repository guidance; manual users still supply the file.
- Add projection tests for initialization, successful and failed stages, resume,
  stale state, missing state, interrupted writes, concurrent edits, human-note
  preservation, output-root isolation and secret redaction. Extend
  `test-run-state-persistence.ps1` and add a dedicated handoff suite; verify
  entrypoint guidance/parity through existing mode/skill checks.

### 2. Generate only the tasks and approvals the scenario needs

The current `05-start-wizard.ps1` templates include unconditional export/unpack
and pack/import tasks, import validation, report reviews, and several separate
approval items. Some generated instructions also name `70-build-web-resources.ps1`
while the runner uses `65-build-web-resources.ps1`. Inspect and reconcile these
actual templates rather than making the new handoff another conflicting list.

- Generate `plan.md` workstreams, validation and `tasks.md` from confirmed
  capabilities, profile, requested outputs and authorization, using stable task
  identifiers and explicit dependencies. Keep these artifacts consistent with
  the runner and handoff; changing only the Markdown checklist is insufficient.
- Include export/unpack only when requested by policy or as a deliverable.
  Include pack/import only for a separately requested deployment workflow with
  an explicit target and approval. Export never implies permission to import.
- For Demo, omit unselected second-pass/acceptance chores from the active task
  list. Retain a short explanation of omitted optional work so a reader can see
  the coverage boundary. Do not remove required framework CI or security checks.
- Combine related approvals into a clear review checkpoint when policy allows,
  and reuse valid approval for unchanged scope instead of repeatedly asking.
  Retain separate approvals when target, data, cost, access, destructive impact
  or other consequential scope changes. Never interpret "lean" as no approval.
- Include data, roles, BPF, reporting and extended artifacts only when applicable;
  preserve required dependency validation and explicitly selected deliverables.
- Regenerate only owned task sections; preserve human tasks, annotations and
  completion evidence. Do not mark a task complete because an AI claims it ran.
- Extend `test-wizard-modes.ps1`, `test-docs-consistency.ps1` and
  `test-script-order.ps1` with mode/capability/output combinations, command-path
  accuracy, no implicit import and approval-boundary regressions.

### 3. Make mind maps and extended reports optional outputs

`80-post-build-analysis.ps1` currently generates mind-map artifacts tested by
`test-post-build-analysis.ps1`. The repository also contains
`81-build-progress-matrix.ps1`, `82-build-progress-report.ps1`,
`08-report-wizard.ps1`, and `helpers/reporting-wizard.ps1`. These have different
purposes; distinguish diagnostic outputs from application-facing report features.

- Propose explicit output choices for mind maps and extended diagnostic reports,
  separate from requested app charts, dashboards and report web resources.
- Preserve minimal run status, errors, scope, safety evidence and the scenario
  handoff even when decorative or extended outputs are disabled.
- Demo should not generate every optional artifact automatically; preserve
  legacy defaults for existing callers and document any deliberate migration.
- Pass choices through intake, plan, runner and post-build analysis without
  changing core validation. Add enabled/disabled output tests and ensure disabled
  artifacts cannot be mistaken for fresh output from the current run.
- Update `test-post-build-analysis.ps1`, reporting tests and contract/docs checks
  only alongside the approved implementation; do not weaken tests merely to
  remove inconvenient output requirements.

### 4. Connect the experience and deepen meaningful verification

- Map a confirmed Demo Builder choice in `05-start-wizard.ps1` and AI entrypoints
  to an explicit Demo verification recommendation/invocation. Keep Preview as
  default. Preserve a conscious Acceptance choice and legacy caller compatibility.
  Do not silently select Apply from intake answers.
- Keep API-first component authoring in existing stages (`20`, `30`, `40`, `50`,
  `60`, `62`, `64`, `65`, `66`, `68`) with capability-specific validation and
  membership evidence. Do not introduce a second competing authoring pipeline.
- Design operation-aware, bounded recovery in
  `helpers/dataverse-runtime.ps1` and affected component stages. Require exact
  identity reconciliation before retrying uncertain creates; extend
  `DataverseRuntime.Tests.ps1` and component rerun tests with lost-response cases.
- Add separately authorized real journey checks informed by
  `07-demo-dry-run.ps1`, app/form/view contracts and intended user roles. Verify
  actual app opening, navigation, record save, lookups and required outputs.
  A proposed new live-smoke harness needs its own contract and explicit failure
  semantics; no existing dry-run document proves those live interactions ran.
- Report focused live results in the scenario handoff separately from stubbed
  CI, static checks and planned steps. Never upgrade a demo to "ready" while
  required journey or publish checks are failed, unknown or unperformed.

### Suggested implementation order after approval

1. Reconcile the selected base with active PRs and define the handoff/task/output
   contracts, ownership, migration and acceptance criteria in a read-only plan.
2. Implement persistent handoff initialization/projection and preservation tests.
3. Align conditional task generation and AI discovery with that contract.
4. Connect confirmed intake to verification profile; add optional output controls
   while preserving minimal evidence and legacy compatibility.
5. Implement bounded recovery and real journey validation as separately reviewed
   changes with suitable non-production authorization.
6. Run focused and full framework CI on every final candidate and the actual
   combined tree. Perform authorized live checks separately; update the handoff
   with actual results. Merge/deployment remain separate decisions.

## Owner review decisions and next steps

1. Review whether Demo's explicit opt-ins and unchanged default match the desired
   workflow; decide how intake should expose the separate profile later.
2. Reconcile with PR #5 application-root routing before integration. Re-run all
   checks on the actual combined tree, including Windows path behavior.
3. Prioritize operation-aware uncertain-write recovery and real journey smoke
   as separate, bounded changes, with explicit non-production authorization.
4. Decide how publish warnings, stale evidence and incomplete live validation
   affect a future "demo ready" outcome. Avoid a new label until it is measured.
5. Require independent review and current full CI before any separately approved
   merge. No live execution or release follows automatically.
