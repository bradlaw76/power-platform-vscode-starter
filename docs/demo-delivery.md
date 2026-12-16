# Dedicated demonstration delivery

Use `/power-platform-demo-delivery` for reliable Power Platform and Dynamics 365
presentations, including enhancements and previously deployed demos. Confirmed
`presentation-demo` and `connected-demo` goals automatically route to this
methodology from chat and are recorded in terminal-generated planning.
Terminal output names the skill; it does not launch an agent or operate an app.
Pilot, production, prototype and unconfirmed goals do not auto-route.

Start with the existing scenario and accepted script, not a new interview.
Reuse audience, objective, duration and deadline; settle only material gaps.
Agree the complete critical journey and minimum implementation. Classify each
capability as Live, Connected, Prepared, Simulated, Narrated or Deferred, then
implement, verify, rehearse and reset only the affected scope. An unmet accepted
live requirement blocks Demo Ready; a fallback never silently changes acceptance.

## Portable skill references

The [Copilot skill](../.github/skills/power-platform-demo-delivery/SKILL.md) and
[Claude skill](../.claude/skills/power-platform-demo-delivery/SKILL.md) have identical
portable contents:

- [Discovery, storyboard, fidelity, priorities and presentation quality](../.github/skills/power-platform-demo-delivery/references/delivery-method.md).
- [Hero records and synthetic-data consistency](../.github/skills/power-platform-demo-delivery/references/hero-data.md).
- [Native functional validation and evidence-gated readiness](../.github/skills/power-platform-demo-delivery/references/validation-readiness.md).
- [Rehearsal, recovery, reset and repeatability](../.github/skills/power-platform-demo-delivery/references/rehearsal-reset.md).
- [Optional presenter integration and immutable research provenance](../.github/skills/power-platform-demo-delivery/references/presenter-integration.md).

Keep concise storyboard/evidence rows in existing demo-script, rehearsal and
build records. No new mandatory documentation package, question, discovery mode,
verification profile or build stage is introduced. Existing approved Spec Kit
artifacts remain authoritative; routine enhancements update only affected scope.

## Existing capabilities reused

| Need | Existing mechanism and boundary |
| --- | --- |
| Delivery goal/timeframe | [Delivery pacing](delivery-pacing-and-tooling.md); guided default, measured opt-in automation, WSL optional |
| Planning and implementation | Existing three discovery modes, [impact gate](scenario-change-impact-gate.md), [onboarding](onboarding.md) and [canonical policy](policies/authorization-and-execution.md); no gate waiver |
| Local script/presenter generation | Script 06, reviewed against accepted storyboard; preserve manually approved artifacts |
| Rehearsal notes | Script 07 or supported manual rehearsal; notes are not native acceptance |
| Optional runtime automation | Existing [framework handoff](framework-handoff.md), capability preflight, canonical tasks, replay/reset and bounded recovery where actually installed and authorized |
| Distribution | [Managed skills](skill-distribution.md), explicit ownership/migration and exact-commit inventory; no consumer upgrade or release |

## Implementation gap assessment

| Capability | Delivered here | Remaining automation / acceptance |
| --- | --- | --- |
| Goal routing | Executable terminal guidance and generated planning; chat loading instructions; eight actual loaded-instruction scenario evaluations | Automatic session selection and Claude execution are not established by loaded-instruction evaluations |
| Journey/fidelity/readiness | Portable instructions and regression contracts | No automatic storyboard compiler, fidelity validator or machine readiness state engine |
| Hero consistency | Versioned fixture/artifact-graph methodology and sanitized conceptual fixture | No new fixture generator, cross-experience comparator or native component compiler |
| Native functionality | Required intended-user/save/reopen/downstream evidence methodology | No live app operated; selected executor/browser and actual authorized acceptance still required |
| Rehearsal/reset | Timed manual/script workflow and scoped reset contract | No new reset executor, scheduler or automated recovery driver; existing installed capabilities remain conditional |
| Presenter | Local artifacts and separately scoped repository-standard handoff | No P identifier allocation, Presenter repository writes or public publication |
| Proposed hero automation | Reviewed upstream proposal; reuse selected installed primitives | Eleven proposed upstream patterns are not claimed implemented by this skill |

These are future implementation opportunities, not blockers to supported guided
delivery and not authorization to install or run anything.

## Validation boundary

`DemoDelivery.Tests.ps1` exercises the actual terminal routing block against
sanitized fictional benefit-service cases and checks paired instruction contracts,
ownership, chat references, fidelity and readiness requirements. Existing
`test-wizard-modes.ps1` executes real intake for both demo goals plus pilot and
production exclusion. `AuthorizationExecution.Tests.ps1` uses a temporary home
and project for actual full-reference installation, rerun and initialization.
The existing updater suite exercises guarded migration/rollback.

These credential-free checks establish source behavior and instruction contracts.
[H011-R2 behavioral review in PR #28](https://github.com/bradlaw76/power-platform-vscode-starter/pull/28) separately
records eight actual isolated Copilot responses across nine decision dimensions,
a policy-only comparison and verified complete instruction delivery. This is
bounded response evidence, not guaranteed agent obedience, automatic skill
selection, actual Claude execution, consumer adoption, tenant deployment, native
verification, rehearsal or Demo Ready status. Actual results belong in the
[implementation handoff](audits/ai-neutral-instruction-handoff.md).
