# Skills

A growing collection of reusable agent skills for a wide range of tasks and workflows. Each skill lives in its own directory with a `SKILL.md` entry point and any supporting references, scripts, or assets.

## Available skills

| Skill | Purpose |
| --- | --- |
| [3D Asset Pipeline](3d-asset-pipeline/SKILL.md) | Plan, build, and review game-ready 3D assets from the first concept through in-engine testing. |
| [Content Story Architect](content-story-architect/SKILL.md) | Develop content ideas, expand seeds into distinct Idea Clusters, and create hooks, scripts, and revisions using storytelling frameworks and progression mechanics. |

## Using a skill

Install with the universal skills installer:

```bash
npx skills@latest add mauricehendricks/skills
```

Choose the skills and supported agents you want during installation.

Open a skill's directory for its instructions and supporting documentation. To install manually, copy that directory into the skills directory supported by your agent.

## Windows development install

From a local clone, run these commands in PowerShell at the repository root.

```powershell
.\install.ps1 -WhatIf
.\install.ps1
```

The script looks for a SKILL.md directly inside each top-level skill folder in this checkout. It skips linked source folders. It creates a junction per skill in `~\.agents\skills`. Use `-Destination` to target another skills directory. It never scans other installations or downloads skills.

Existing links to the same folder are skipped. A same-name copy or different link stays untouched and produces a warning and a nonzero exit after the remaining skills are processed. Unrelated entries stay in place.

To link both Codex and Claude Code, use the optional `-All` flag. This creates both skills directories if missing, even when an agent is uninstalled. Omit the flag for Codex alone. Choose either `-All` or `-Destination` per run.

```powershell
.\install.ps1 -All -WhatIf
.\install.ps1 -All
```

For [Claude Code personal skills](https://code.claude.com/docs/en/skills) alone, target its directory directly.

```powershell
.\install.ps1 -Destination "$HOME\.claude\skills" -WhatIf
.\install.ps1 -Destination "$HOME\.claude\skills"
```

Keep the clone at a stable path. Edits and pulled updates are visible through existing links. Rerun the installer after adding new skills. It does not prune links for renamed or removed skills.

## 3D Asset Pipeline

Start with a concept or bring an existing model for a topology audit. The skill covers multiview generation in Tripo, mesh cleanup, rigging, and animation in Blender, and import and testing in Unity or Unreal Engine.

## Content Story Architect

Includes Idea Cluster mode, a bundled storytelling playbook, progression mechanics, a generic scriptwriting system, workspace setup, and support for private custom frameworks.

The installed skill remains separate from the user's private `content-storytelling-kit` workspace. Personal content, custom frameworks, references, and session files are not stored in this repository.

Requires an Agent Skills-compatible client and Python 3.10 or newer for the optional workspace and framework utilities.

## License

This repository is licensed under the [MIT License](LICENSE).
