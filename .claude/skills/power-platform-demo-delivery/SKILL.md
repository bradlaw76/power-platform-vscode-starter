---
name: power-platform-demo-delivery
description: 'Deliver reliable Power Platform and Dynamics 365 demonstrations under presentation deadlines. Use for presentation-demo or connected-demo goals, new demos, existing app enhancements and previously deployed demos. Not a pilot or production delivery profile.'
argument-hint: 'Optional: scenario=<slug> goal=presentation-demo|connected-demo'
---

<!--
COMPONENT: Dedicated demonstration delivery methodology
FILE: power-platform-demo-delivery/SKILL.md
VERSION: 1.0.0 (instruction contract, not a release)
ENVIRONMENT: Copilot or Claude; no execution authority granted
-->
# Power Platform Demo Delivery

Invoke explicitly with `/power-platform-demo-delivery`. Automatically apply this
methodology when the confirmed delivery goal is `presentation-demo` or
`connected-demo`, whether the demonstration is new, existing, being enhanced or
previously deployed. This is an overlay, not a fourth discovery mode.

## Authority and continuity first

Load project-local `docs/policies/authorization-and-execution.md`, otherwise
[the bundled policy](references/authorization-and-execution.md) when installed.
If neither exists, block mutating work until applicable constraints are known;
independent read-only work can continue. Preserve stricter project safeguards.
Do not grant authorization, fabricate approvals or silently downgrade an
accepted live requirement. Deadlines do not weaken security, privacy, access,
recovery, data-integrity, semantic-field, report, publication or export gates.

For `pilot` or `production`, retain the project's existing delivery and acceptance
workflow; do not select demo routing or reduce its checks even after explicit
invocation. If the goal is unknown, reuse accepted records or resolve it before
selecting this methodology.

Inspect the confirmed application repository, accepted spec/plan/tasks, existing
demo scripts, deployed inventory, current evidence and deadline first. Ask only
material missing questions, one at a time; never repeat a requirements interview.
Existing enhancements use an affected-scope delta, not reinitialization,
regeneration or rebuilding accepted components. Maintain one authoritative task
store. New/material implementation retains the relevant planning gates;
`docs/onboarding.md` is the authoritative bootstrap sequence when using Wizard.

## Delivery loop

1. Establish or reuse audience, business objective, demonstration duration and
   deadline, including timezone and presentation window. Fold missing details into
   existing discovery/confirmation; do not add a mandatory questionnaire.
2. Read [discovery, storyboard and fidelity](references/delivery-method.md).
   Agree the complete business journey and minimum implementation before
   expanding technical scope. Classify every capability as Live, Connected,
   Prepared, Simulated, Narrated or Deferred and confirm accepted fidelity.
3. Use [hero records and synthetic data](references/hero-data.md) across all
   experiences. Keep customer-specific material in its application repository.
4. Deliver the complete critical journey before optional enhancements. Near the
   deadline, preserve the last verified working baseline, fix journey blockers
   and defer unapproved expansion; never trade away an accepted live action.
5. Apply [native validation and readiness](references/validation-readiness.md).
   Source checks alone cannot prove actual user-facing functionality.
6. Prepare [rehearsal, recovery and reset](references/rehearsal-reset.md) and
   [presenter integration](references/presenter-integration.md). Rehearse the
   timed journey and fallback before claiming Demo Ready.

## Keep engineering proportional

Prevent unnecessary production engineering, excessive documentation, repeated
requirements interviews, unnecessary infrastructure, unapproved scope expansion,
premature optimization, rebuilding accepted components, source-only success
claims and excessive testing unrelated to the demonstrated journey. Preserve
required CI and all applicable safety gates. Reuse valid unchanged evidence;
test affected journey steps and actual risks, not an automatic full second pass.

Automation, WSL, browser adapters and Demo Presenter are optional dependencies.
Missing optional automation must not block supported guided delivery. Use existing
project tools; stop only an operation whose required dependency is missing.
Propose automation only after setup + verification + recovery cost is lower than
expected time saved and the owner explicitly opts in. Do not install a runtime,
create a second queue or start a scheduler. Skill availability is not runtime
installation, deployment, native verification or permission to write.

Report Planned, Implemented, Deployed, Verified, Rehearsed, Demo Ready, Blocked
and Deferred separately using the evidence rules. Finish with the current
journey status, evidence, remaining blockers, fallback and next action, not an
unqualified success statement.
