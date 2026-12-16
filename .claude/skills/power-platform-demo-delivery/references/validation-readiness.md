<!--
COMPONENT: Native demonstration acceptance and readiness reference
FILE: references/validation-readiness.md
VERSION: 1.0.0
ENVIRONMENT: Portable guidance; evidence required, no approval grant
-->
# Native functional validation and completion states

Use the canonical authorization policy's principal, target, publication, record
and form-eligibility preflight. Verify the actual intended user's path through
the selected app, form, view and record. Prefer supported native forms, lookups
and Save. A direct URL, administrator API session or cosmetic persona selector
does not prove intended-role access.

For each changed critical beat, observe action -> visible result -> persisted
readback -> reopen -> downstream state when claimed. Validate relationships,
ownership/permissions, lifecycle, chronology, metrics, cancellation or concurrency
only where applicable to the accepted journey or required by policy. Check an
expected failure/unavailable path and its safe fallback. Reuse unchanged valid
evidence; broaden regression only for actual impact, failure or mandatory checks.

Record sanitized target/component/version, observed principal/role, fictional
record key, timestamp, expected and actual effects, result and evidence reference
in the existing acceptance/build record. Never store credentials. Distinguish
synthetic contract checks from browser/native receipts. Source lint, HTTP 200,
seeded records, a deployment receipt or a screenshot alone cannot prove a working
live journey.

## Evidence-gated states

Track state per capability and for the overall critical journey. These are
delivery labels, not replacements for canonical runtime task statuses.

| State | Minimum evidence before claiming it |
| --- | --- |
| Planned | Accepted outcome, journey, fidelity, minimum scope and remaining tasks |
| Implemented | Persistent source/configuration at identified version; targeted checks and unresolved gaps recorded |
| Deployed | Actual authorized target, scoped deployment/publication and readback receipt; source commit is not deployment |
| Verified | Intended-user functional evidence for every claimed critical action and connected boundary, matching current inputs/version |
| Rehearsed | Timed end-to-end run with operator/role transitions, expected outcomes, fallback and reset results recorded |
| Demo Ready | All critical beats meet accepted fidelity; current verification and timed rehearsal pass within duration; presenter, recovery and repeatability are ready; no unresolved critical blocker |
| Blocked | Affected capability, unmet requirement/dependency, impact, last safe state and resolution/owner are explicit |
| Deferred | Explicit scope decision with rationale, impact and owner; not silently relabeled success |

A Prepared/Simulated/Narrated beat may be verified as that disclosed experience;
never call it a live deployment or native transaction. A wholly prepared story
does not require a fictitious deployment receipt. Demo Ready is always qualified
by the accepted fidelity and scope, never production readiness.

Do not advance because a file exists or a task checkbox is checked. A changed
critical input, version, actor/role, target or fixture invalidates affected proof;
downgrade the affected readiness claim until retested. An optional deferred
enhancement need not block the agreed critical journey. An unmet accepted live
requirement does block Demo Ready even when an attractive fallback exists.
