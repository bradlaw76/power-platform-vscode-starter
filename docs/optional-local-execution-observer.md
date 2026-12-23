# Optional local execution observation

The Starter remains agent-neutral and does not install, start, configure, or require an observer, external AI service, account, remote tunnel, or automation pipeline. This extension boundary is for a developer who independently elects to use a private monitoring tool. It is not a new released capability or default consumer requirement.

## Owner opt-in only

- The developer must explicitly select an external configuration, project worktrees, and task IDs. No enabled configuration is distributed by Starter. Do not write private paths, credentials, account identities, customer data, or session information into shared source control.
- The tool may inspect selected local Git facts without mutation. It must not infer an active worker, acceptance, or percentage completion from Git activity. An optional explicit worker/owner checkpoint includes task ID, timestamp, state, concise non-sensitive summary, and optional validated completed/total steps. Stale running checkpoints must be shown as stale.
- Existing instructions, task ownership, authority, validation, and release gates remain canonical. The monitoring tool must not grant runtime permissions, execute deployments, send agent prompts, open PRs, trigger CI, or affect a normal working session.
- Any local UI must bind only to loopback. Remote access is separately authorized and must stay private. A browser tunnel is not required. No telemetry leaves the workstation by default.
- A developer may select a compatible independently reviewed private observer. Users who do not opt in keep exactly the same workflow. Do not make the observer part of the default setup, generated application, agent instructions, release packaging, or CI.

## Shared contract

Report on material transitions and at a reasonable heartbeat cadence during authorized work, when explicitly enabled. Use states queued, running, blocked, hold, completed, or failed. Report completion only after applicable acceptance gates pass. Preserve the existing canonical ledger, and treat reporting failures as non-blocking. Never collect or publish actual user transcripts, private environment identifiers, or raw secret-bearing logs.

This document is source guidance only; no worker hook, installer or consumer release is enabled by it.
