# Skills Registry

Canonical list of ready-to-use skills shipped in this repo. Update this file when adding or renaming a skill; link here from `README.md` and `AGENTS.md` instead of duplicating the table.

These skills are portable: copy into any project under `.grok/skills/`. Each includes YAML frontmatter (`name`, `description`, `version`, `author`), Plan Mode guidance, subagent/Arena-style workflows, human approval checkpoints, lint/test verification, and git hygiene.

| Skill | What it does | Best first prompt |
| --- | --- | --- |
| [`repo-health-check`](../.grok/skills/repo-health-check/SKILL.md) | Audits an unfamiliar repo and finds the smallest safe first PR. | `Use repo-health-check. Propose the smallest safe PR. Do not edit yet.` |
| [`agentic-code-review`](../.grok/skills/agentic-code-review/SKILL.md) | Reviews diffs for correctness, security, tests, perf, and regression risk. | `Use agentic-code-review on the current diff. Findings first.` |
| [`python-expert`](../.grok/skills/python-expert/SKILL.md) | Python, FastAPI, Django, Flask, pytest, typing, async, packaging. | `Use python-expert. Add a failing pytest first, then fix.` |
| [`refactor-master`](../.grok/skills/refactor-master/SKILL.md) | Behavior-preserving refactors with characterization tests and small diffs. | `Use refactor-master. Plan before editing.` |
| [`git-github-flow`](../.grok/skills/git-github-flow/SKILL.md) | Clean commits, PR descriptions, review response, merge readiness. | `Use git-github-flow. Prepare commit and PR text. Do not push.` |
| [`research-agent`](../.grok/skills/research-agent/SKILL.md) | Current web/X research, source-backed docs, ecosystem scanning. | `Use research-agent. Verify current facts and cite sources.` |
| [`tdd-test-engineer`](../.grok/skills/tdd-test-engineer/SKILL.md) | Test-first implementation, regression tests, flaky test debugging. | `Use tdd-test-engineer. Write the failing test first.` |
| [`architecture-review`](../.grok/skills/architecture-review/SKILL.md) | Clean/hexagonal/modular architecture, ADRs, data flow, boundaries. | `Use architecture-review. Compare options and recommend the smallest reversible plan.` |
| [`security-audit`](../.grok/skills/security-audit/SKILL.md) | Auth, permissions, injection, secrets, dependencies, hook safety. | `Use security-audit. Review this diff for exploitable paths.` |
| [`performance-optimizer`](../.grok/skills/performance-optimizer/SKILL.md) | p95/p99 latency, DB queries, frontend performance, profiling, caching. | `Use performance-optimizer. Measure first, then propose fixes.` |
| [`frontend-ux-engineer`](../.grok/skills/frontend-ux-engineer/SKILL.md) | Product UI, accessibility, responsive layout, states, visual QA. | `Use frontend-ux-engineer. Build the actual workflow, not a landing page.` |
| [`nextjs-fullstack`](../.grok/skills/nextjs-fullstack/SKILL.md) | Next.js App Router, RSC, server actions, auth, caching, full-stack features. | `Use nextjs-fullstack. Plan server/client boundaries before edits.` |
| [`hooksmith`](../.grok/skills/hooksmith/SKILL.md) | Safe hooks for lint, tests, notifications, command guards, trust review. | `Use hooksmith. Design a read-only post-edit lint hook.` |

## Adding a skill

1. Create `.grok/skills/<skill-name>/SKILL.md` with the required frontmatter.
2. Add a row to this table.
3. Run `scripts/validate-skills.sh` before opening a PR.

See [`CONTRIBUTING.md`](../CONTRIBUTING.md) for the full skill checklist.