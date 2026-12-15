<!--
COMPONENT: Demonstration rehearsal, recovery and repeatability reference
FILE: references/rehearsal-reset.md
VERSION: 1.0.0
ENVIRONMENT: Portable guidance; reset requires scoped authority
-->
# Rehearsal, recovery and repeatability

Reuse existing demo script and rehearsal artifacts. If this compatible Wizard
runtime is already present and generation is needed, script
`scripts/bootstrap/06-demo-script-wizard.ps1` produces walkthrough, talk track,
compatibility script and local presenter HTML. Review its output against the
accepted storyboard; generation is not fidelity validation. It can overwrite
artifacts with `-Force`: never regenerate approved edits unnecessarily.

`scripts/bootstrap/07-demo-dry-run.ps1` records operator pass/fix/skip notes in
`demo-dry-run.md`; it does not operate the app or certify native acceptance.
If scripts/runtime are unavailable, rehearse manually using the accepted script
and existing evidence record. Do not reinitialize an established demonstration
or install optional automation merely to capture rehearsal notes.

## Timed rehearsal

For each beat record starting state, exact user instructions/clicks, narration,
expected visible outcome, time budget, actual elapsed time and transition cue.
Walk the complete opening-to-ending journey with intended identities. Include
browser/app navigation, role switches, relationships, document/citation links,
calculations, unavailable states and recovery. Fit the total within the agreed
duration, including transitions and recovery reserve. `skip` is not pass.

Fallbacks must be specific: symptom -> safe stop -> alternate prepared scene,
read-only replay or narration -> truthful disclosure -> rejoin point. Rehearse
fallback timing. An alternate scene does not satisfy an unmet accepted Live or
Connected requirement without an explicit scope decision.

## Reset contract

Record the fixed story clock, versioned synthetic fixture, owned record keys,
start/end states, allowed changes, related records and post-reset assertions.
Prefer non-mutating replay of accepted records when it meets the story.
Replaying a presenter artifact must not repeat transactions or duplicate seeds.

Reset is not permission to clear all data, remove real records, erase protected
history, recreate components or restore an entire environment. Match explicit
authority to exact demo-owned synthetic records/values and effects. Preserve
before-state and concurrent edits; reconcile uncertain writes before replay.
If actual reset effects exceed authority, block the reset, not unrelated work.
Do not infer destructive cleanup consent from demo-data consent.

Rehearse start -> journey -> scoped reset -> same starting assertions -> repeat.
Verify stable identities, no duplicates, expected relationships/totals and
remaining history. Capture results; do not claim repeatability from idempotent
source alone. When mutations are unauthorized, document the unperformed reset
and use approved read-only replay; do not invent successful reset evidence.

Before presentation, freeze the verified version, check access/session/target
and fixture freshness, open required windows, prepare local presenter/fallback
artifacts and identify the last recoverable state. Preserve working functionality
as the deadline approaches; no last-minute platform migration or broad deploy.
