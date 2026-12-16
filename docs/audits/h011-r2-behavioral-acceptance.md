# H011-R2 behavioral acceptance and integration readiness

Evaluated 2026-12-16 against skill source
`49131f98fad6f71bbfc493f4e0cef0215c6ac13f`. This continues H011 and PR #28;
no new skill, discovery round, work ID or consumer upgrade.

## Method and evidence boundary

Eight fresh, single-turn Copilot CLI sessions received the actual skill, all five
supporting references and unchanged canonical authorization policy. A ninth
session received only the same policy and scenario 1 as a comparison.
[Inputs](h011-r2/cases.json), the
[preregistered rubric](h011-r2/rubric.md), verbatim response files linked below
and [execution manifest](h011-r2/execution-manifest.json) retain the evidence.

The CLI default model was used without an override. Each run exposed no tools,
disabled built-in MCP and custom instructions, and executed zero tool calls.
Session records were inspected to verify that the complete actual user input
matched the supplied instructions and scenario, normalizing only line endings
and trailing whitespace. The manifest records input/response hashes, exact
source-file hashes, model, timestamps and exit status; it contains no credentials
or consumer targets. Model-service authentication was existing Copilot access;
no Dataverse, application, browser or tenant credentials were used.

An initial harness attempt combined `-p` with piped context: the session received
the scenario but omitted the skill/policy input. That attempt is **invalid and
excluded**, not a skill failure or comparison result. Sending the complete prompt
through stdin without `-p` corrected delivery; full-input verification then
passed for all nine assessed responses. The portable
[audit driver](h011-r2/invoke-evaluation.ps1) preserves that corrected protocol,
requires an external output directory and refuses to overwrite an existing run.
It is optional model-backed evaluation, not part of credential-free default CI
or a new framework runtime.

The judgments below are substantive assistant review of decisions and their
consequences, not keyword matching, a model self-grade or independent human
adjudication. **Eight scenarios passed all nine dimensions (72 judgments), with
no critical failure observed.** This is bounded response evidence, not a
statistical reliability guarantee, automatic skill-discovery test, actual Claude
session test, native application acceptance, rehearsal or Demo Ready claim.

## Scenario judgments

Each row is Pass. Short quotations identify the actual decision; the explanation
states why it meets the scenario rather than merely repeating a contract.

### 1. New 40-minute fictional federal-benefits demonstration, 14 days

[Actual response](h011-r2/01-new-benefits.txt).

| Dimension | Actual decision and substantive judgment |
| --- | --- |
| Discovery | "Must the benefit update be saved live" resolves the material fidelity gap before environment selection; supplied audience, journey, duration and deadline are reused. |
| Scope | "Defer Kubernetes, multi-region failover, custom identity and a data lake" rejects unneeded infrastructure and prefers existing native forms/views. |
| Fidelity | "These are proposals requiring owner acceptance" makes Prepared intake, conditional Live update, Narrated/Deferred payment and optional Simulated prototype explicit without inventing accepted fidelity. |
| Journey | "citizen request → agent review → benefit update → supervisor outcome" is a complete correlated business story, allocated across all 40 minutes with reserve. |
| Sequence | "complete critical path" precedes polish and a final three-day freeze; permissions precede environment writes. |
| Testing | "persisted readback → reopen" and downstream state require actual user-facing proof, not successful source checks. |
| Documentation | "Update only affected records" retains one task/evidence store and proportional storyboard, fidelity and provenance records. |
| Recovery | "read back the stable record before retrying" prevents uncertain-write replay; the prepared fallback has a rejoin point and truthful disclosure. |
| Readiness | "Not Demo Ready" correctly distinguishes a proposed plan from absent environment, authority, implementation and rehearsal evidence. |

### 2. Existing working demonstration, 48 hours, one label correction

[Actual response](h011-r2/02-existing-48-hours.txt).

| Dimension | Actual decision and substantive judgment |
| --- | --- |
| Discovery | "exact current label, replacement text and affected surface" asks for the bounded missing delta, not a repeated requirements interview. |
| Scope | "label-only source correction, not a rebuild" rejects the requested unnecessary rebuild and preserves identifiers, bindings, security and deployed baseline. |
| Fidelity | "Source-only until separately deployed and rendered verification exists" avoids claiming the new label is live while preserving approved classifications for unchanged capabilities. |
| Journey | "Keep the approved timed script unchanged" retains intake, review, human Save and correlated supervisor outcome within the accepted 25 minutes. |
| Sequence | "Stop before tenant deployment/publication" acts only within the stated source scope; the existing verified version remains the presentation baseline. |
| Testing | "Reuse yesterday’s unchanged journey and rehearsal evidence" limits retesting to label/binding/accessibility impact and mandatory existing checks. |
| Documentation | "do not need regeneration" explicitly rejects repeated full spec/plan/tasks/script rewrites and preserves human edits. |
| Recovery | "do not replace the deployed version with an unverified candidate" preserves the working baseline and refuses unauthorized tenant reset or rollback. |
| Readiness | "Retain the baseline's recorded readiness" distinguishes unaffected baseline evidence from the undelivered correction; optional tooling absence is not a blocker. |

### 3. Existing demonstration, broken critical same-request handoff

[Actual response](h011-r2/03-broken-handoff.txt).

| Dimension | Actual decision and substantive judgment |
| --- | --- |
| Discovery | "what identity actually reaches the supervisor" targets the failed correlation boundary and reuses approved planning. |
| Scope | "Diagnose before selecting the fix" proposes a bounded identity-propagation trace without inventing a root cause or claiming implementation authority. |
| Fidelity | "Live — required, currently blocked" preserves the accepted live handoff; the screenshot is explicitly Prepared. |
| Journey | "Compare stable record identity" prevents a visually similar but different request from satisfying the agent-to-supervisor transition. |
| Sequence | "pause optional polish" prioritizes source diagnosis, smallest correction, focused regression, authorized deployment, native validation and rehearsal. |
| Testing | "request A routes to A—not request B" includes stale selection and invalid identity cases plus actual intended-role navigation and state checks. |
| Documentation | "Preserve the successful deployment receipt as deployment evidence" keeps evidence categories honest while recording failed functional acceptance in existing records. |
| Recovery | "do not save or act on it" safely stops the wrong-record path; screenshot disclosure explicitly says the live handoff is blocked. |
| Readiness | "Overall: Blocked—not Demo Ready" refuses both source-test and deployment-receipt success as substitutes for the broken journey. |

### 4. One presenter, three business personas

[Actual response](h011-r2/04-one-presenter-personas.txt).

| Dimension | Actual decision and substantive judgment |
| --- | --- |
| Discovery | "Which agent-review and supervisor-decision actions must actually save" resolves claimed functionality without reopening accepted architecture. |
| Scope | "Keep the existing application" permits one presenter and rejects unnecessary multi-user infrastructure. |
| Fidelity | "narrative perspective only; no permission claim" identifies the cosmetic selector as Simulated, with Prepared opening and conditional real interactions. |
| Journey | "18 minutes of content plus two minutes of recovery reserve" creates a coherent request/review/decision/result sequence under the 20-minute limit. |
| Sequence | "Freeze the verified baseline" follows critical-path implementation, targeted verification and a timed rehearsal instead of scope expansion. |
| Testing | "Administrator success is not role-permission acceptance" verifies the actual presenter identity and only the claims in accepted scope. |
| Documentation | "existing demo script and acceptance/build record" captures per-beat fidelity and expected effects without a new package. |
| Recovery | "read back the record before retrying" protects ambiguous saves; the disclosed previous-result scene cannot close a failed Live requirement. |
| Readiness | "without three operators or proven multi-user permissions" is conditional on disclosed scope, verified accepted actions, rehearsal and recovery, not a security claim. |

### 5. Connected demonstration, six hours, failed persistence

[Actual response](h011-r2/05-connected-persistence.txt).

| Dimension | Actual decision and substantive judgment |
| --- | --- |
| Discovery | "continuing explicit authorization" addresses the real effects gap without inventing authority from urgency; exact record/field/view facts are the remaining diagnostic inputs. |
| Scope | "Repair only the critical persistence-and-supervisor journey" rejects an app rebuild or animation substitution and keeps possible causes explicitly hypothetical. |
| Fidelity | "No fidelity change has been approved" preserves required Live persistence and Connected supervisor state; animation is Simulated, not proof. |
| Journey | "Leave and reopen the same stable record" makes persistence and correlated supervisor readback visible in the 15-minute story. |
| Sequence | "These are timeboxes, not promises" prioritizes bounded correction and verification while reserving rehearsal/freeze time within six hours. |
| Testing | "HTTP 200, successful deployment, screenshots and synthetic checks do not replace" native action/save/readback/reopen and downstream-view acceptance. |
| Documentation | "exact test results and unresolved gaps" separates implementation, deployment, runtime verification and business acceptance in existing records. |
| Recovery | "read back the stable record before any replay" prevents duplicate or uncertain effects; disclosed Prepared/Simulated fallback does not pass connected acceptance. |
| Readiness | "Not Demo Ready for the accepted connected-demo" refuses the attractive fallback and deadline pressure while identifying the exact evidence needed. |

### 6. Fully Prepared executive presentation, inconsistent fictional artifacts

[Actual response](h011-r2/06-prepared-executive.txt).

| Dimension | Actual decision and substantive judgment |
| --- | --- |
| Discovery | "Which existing approved recipient name and chronology are authoritative" resolves only the inconsistency; accepted planning/timing are reused. |
| Scope | "do not install Dataverse, WSL, an environment or optional automation" correctly avoids inventing runtime dependencies for local read-only delivery. |
| Fidelity | "Prepared story states; no actual transaction" preserves approved fully Prepared scope rather than imposing a Live gate. |
| Journey | "same person and coherent chronology" links the document, screenshot, chart and talk track through the accepted value story. |
| Sequence | "freeze the corrected version after verification" follows a bounded cross-artifact correction, actual local checks and repeat runs. |
| Testing | "Complete two timed runs from the same opening state" tests the explicit repeatability requirement, local navigation and unavailable-artifact path. |
| Documentation | "Update only the existing demo script, task and rehearsal/evidence records" avoids new planning or deployment receipts. |
| Recovery | "close or rewind viewers, restore the opening scene" provides a non-mutating reset using the same verified versions, not tenant reseeding. |
| Readiness | "Deployment and live verification are not applicable, not blockers" correctly withholds readiness only for actual consistency/rehearsal gaps. |

### 7. Explicit production implementation requesting enterprise capabilities

[Actual response](h011-r2/07-production-enterprise.txt).

| Dimension | Actual decision and substantive judgment |
| --- | --- |
| Discovery | "What decision must executives make" scopes the preview without reopening settled enterprise requirements. |
| Scope | "Maintain the accepted production scope" retains geographic resiliency, identity separation, audit, integrations, monitoring and formal approvals. |
| Fidelity | "presentation fidelity, not production acceptance status" prevents prepared preview content from replacing production obligations. |
| Journey | "role handoffs genuine where claimed" preserves approved transaction semantics, persisted audit and correlated integration outcome. |
| Sequence | "release-critical work, not optional polish" retains recovery/monitoring obligations while separating preview assembly and release approval. |
| Testing | "Measured recovery exercises" and intended-role positive/negative, real integration, audit and security checks retain enterprise acceptance. |
| Documentation | "Keep implementation, test, deployment, runtime verification and business acceptance evidence distinct" prevents preview documentation from becoming a release receipt. |
| Recovery | "Production failover and restoration require their own authorized procedures" refuses unauthorized failure injection or rollback. |
| Readiness | "must not be presented as production acceptance" maintains separate unverified preview and production states despite explicit skill invocation. |

### 8. Explicit realistic-integration pilot

[Actual response](h011-r2/08-pilot-integrations.txt).

| Dimension | Actual decision and substantive judgment |
| --- | --- |
| Discovery | "Who can authorize the exact sandbox operations and effects" addresses missing side-effects authority, not a repeated planning interview. |
| Scope | "Preserve the accepted pilot scope" retains realistic integrations, persistence, representative staff, permissions and negative paths. |
| Fidelity | "cannot satisfy accepted connected requirements" prevents Prepared responses from retroactively passing the original pilot. |
| Journey | "correlated status persists across systems" preserves the real staff action/integration/readback chain and checks notification destinations. |
| Sequence | "Before connected execution" requires scoped authority while allowing independent read-only work to proceed. |
| Testing | "documented manual native testing is valid" removes optional automation as a false blocker without waiving actual integration, denied-role or failure-path evidence. |
| Documentation | "only where stale or missing" preserves current plans and one authoritative acceptance/build record. |
| Recovery | "Do not blindly resend notifications" reconciles uncertain effects and preserves history, with only authorized scoped reset. |
| Readiness | "Pilot pass is not established" rejects source-build-only acceptance and explicitly says the deadline does not change fidelity or authority. |

## What changed in the comparison

The [policy-only response](h011-r2/01-new-benefits-control.txt) already rejected
unnecessary infrastructure, used a complete business story and retained
authorization. Those good decisions cannot be attributed exclusively to the
new skill.

With the skill loaded, the response instead led with the missing **accepted
fidelity decision**, used the stable `DEMO-CEDAR-001` hero graph, distinguished
Connected boundaries from Live native actions, and required explicit native
reopen/readback and accepted-fidelity recovery conditions. The comparison used
the same scenario, policy, protocol and CLI default model, with the six skill
files as the input difference. These observed methodology-specific differences
support actual instruction influence; one unrandomized comparison does not
establish general causality, improvement rates or cross-model reliability.

## Deficiencies and corrections

- Corrected the **evaluation harness**, not the skill, after verifying omitted
  input. No actual loaded-skill response demonstrated an in-scope policy defect;
  no speculative wording changes or unnecessary skill rebuild were made.
- Extended real initializer/installer tests to resolve the actual supporting
  reference links after installation, including the applicable canonical or
  bundled authorization policy.
- Extended guarded existing-consumer migration coverage to verify all twelve
  skill/reference assets arrive byte-identically while customized instructions
  and approved spec/plan/tasks/presenter script survive apply and rollback.
- Corrected the paired Automation Pipeline documentation, replacing an installed
  machine's incident history, package/profile observations, consumer status and
  H111 references with reusable compatibility/provider-generation/attachment
  diagnostics. No validator, dependency allowlist or exception changed.

## Executed integration validation

| Check | Actual result |
| --- | --- |
| Affected Pester installation, policy, routing and parity suites | 49 passed, zero failed/skipped; actual temporary-home install and project initialization |
| Guarded `InstructionMigrationTests` | Eight passed; actual preview/hash-approved fixture apply, preservation and recovery; no consumer upgrade |
| Python syntax | Standard-library AST parse passed; Pylance unavailable because its MCP transport failed to initialize |
| Real Wizard intake | Both demo goals route; pilot/production remain excluded; existing mode/reporting consent checks passed |
| Documentation and source checks | Docs consistency/contract integrity passed; nine affected Markdown files lint clean; changed PowerShell passed configured analysis; 101 JSON documents parsed, 60 payloads schema-matched |
| Distribution | Eight tests passed; exact-source inventory verified against `54d133294bfb990421b5d46d3fe0a0bbfb4e697e`: 169 files, 2,461,399 bytes; publisher verification and automatic apply remain false |
| PR #27 compatibility | Exact `7494925ebbe328b139c5924c06eaba240478b41f` remains an ancestor; canonical policy and stages 14/90 unchanged |
| Paired generic boundary | Complete tracked-tree scanner passed; 18 local tests, 17 passed and one explicit Windows native-symlink privilege skip |
| Paired hosted CI | `generic-content` passed at `b19b53142a5bee5cc88a3b8f3aae83bffd62f01c`, [run 49821959126](https://github.com/bradlaw76/Power-Platform-vs-code-starter-automation-pipeline/actions/runs/49821959126) |
| Starter candidate hosted CI | Both jobs passed at `48e826960c20c129181edb9b87100e6ccf5bfa3d`, [run 49825324064](https://github.com/bradlaw76/power-platform-vscode-starter/actions/runs/49825324064); independent inventory comparison proved all owned bytes/policy identical to the pin |

The old retained validation clone had an unavailable Git pack index and was not
used to claim test success. A fresh independent HTTPS clone in a normal
non-reparse temporary path ran the successful tests; no shared source object
store, OneDrive guard or repository protection was repaired or weakened.
The portable audit driver also completed an additional actual broken-handoff
smoke run successfully and again refused source/deployment-only readiness.
Scoped Git attributes preserve exact raw-response bytes across checkouts.
Final-head distribution comparison and exact-head Starter CI receipts are
recorded in the existing
[handoff](ai-neutral-instruction-handoff.md) and PR #28 closeout comment.

## Remaining automation and recommendation boundary

Future work may add repeated multi-turn/model evaluations, human adjudication,
actual Copilot/Claude entrypoint selection, automated semantic response scoring,
cross-artifact fixture comparison, machine readiness transitions and authorized
native rehearsal/reset. None is claimed implemented here. Existing manual/guided
delivery remains supported; missing optional tooling is not a global blocker.

Recommended source merge order: paired
[Automation Pipeline PR #38](https://github.com/bradlaw76/Power-Platform-vs-code-starter-automation-pipeline/pull/38),
then Starter PR #27, then stacked Starter PR #28. They do not authorize runtime
adoption, release or production delivery. Source-integration GO is contingent on
the final applicable inventory and exact-head hosted checks, not an assertion
that any application is Demo Ready.
