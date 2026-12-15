# Implementation plan

## Reconciliation

Base: Wizard PR #27, `7494925ebbe328b139c5924c06eaba240478b41f`,
including current main `058897d2cab1e0a69026aa5316e11b90b971e7d7`.
Review paired Automation Pipeline PR #38,
`26a29967bdaefc25341931e2392519379455d5a3`; do not merge either PR.
Preserve consolidated policy, bounded recovery and proportional closeout.

## Design

Add a portable skill with focused references, not an orchestration engine.
Route from the existing accepted delivery goal in profile/intake and instruction
entrypoints; do not add a question, discovery mode or build stage. Terminal
routing records guidance, not an executable agent invocation.

Use the existing installer, instruction initializer, explicit migration allowlist
and distribution ownership catalog. Preserve customized consumers and existing
pins; no automatic adoption. Reuse scripts 06/07 only when compatible and needed;
retain existing scripts and rehearsal records otherwise.

## Validation and release boundary

Exercise real credential-free intake, temporary-home installation and instruction
initialization/migration. Contract checks cover portable methodology and fictional
fixtures; they are not native/agent acceptance. Run affected existing policy,
parity, documentation, contract, distribution and update tests.

Commit source/policy first, then regenerate inventory against that immutable
commit. Verify committed inventory and an external final-head inventory. Push
the dedicated branch and create a review PR; do not publish a release.
