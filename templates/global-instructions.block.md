<!-- wingxu-skills:session-continuity:start -->
## Session continuity

At the start of a new task or when the user asks to resume prior work:

1. Identify the active workspace root and repository.
2. Read `~/.copilot/session-context/index.md` if it exists. Use an exact workspace-path match and read only the corresponding summary under `~/.copilot/session-context/projects/`.
3. If there is no matching summary, do not mix in notes from another project. Continue from the current workspace and create a concise summary after meaningful work.
4. Update the matching summary after important decisions, implementation milestones, validation results, blockers, or when the user asks for a handoff. Keep it concise and actionable.
5. Never store raw chat transcripts, passwords, tokens, private keys, or exchange credentials. Keep summaries outside source repositories, and do not commit or push them without explicit user approval.

Use the `session-continuity` skill when summarizing, resuming, or updating handoff context. Verify historical claims against the current workspace before acting.
<!-- wingxu-skills:session-continuity:end -->
