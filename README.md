# wingxu-skills

Reusable personal agent skills and tools for cross-session context handoff.

## Current skills

- [`session-continuity`](.github/skills/session-continuity/SKILL.md) helps resume work across conversations and maintain concise handoff notes.

## Install for VS Code Copilot

From the repository root, run this once in PowerShell:

```powershell
.\install.ps1
```

The installer copies the skill to the personal Copilot skills directory and adds a managed section to the personal Copilot instructions file. Those personal files apply across workspaces. It also initializes a private, local context index and a starter summary for this repository under `~\.copilot\session-context`.

The context index and workspace summaries stay outside this public repository. They should contain only useful project state, decisions, checks, and next steps—not raw chat transcripts, credentials, or API keys.

The automatic handoff behavior is designed for the GitHub Copilot harness in VS Code. Skills are loaded when relevant; the personal instructions tell Copilot to consult the matching local summary when a new task starts. Verify the behavior in a fresh chat after installation.

## Repository layout

```text
.github/skills/session-continuity/  Portable skill source
templates/                          Managed instruction and context templates
install.ps1                         One-time personal installation
```

This repository currently has no license. Public visibility does not grant others permission to reuse or redistribute its contents.
