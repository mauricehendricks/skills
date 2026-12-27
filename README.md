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

The script looks for a SKILL.md directly inside each top-level skill folder in this checkout. It skips linked source folders. It creates a junction per skill in `~\.agents\skills`. Use `-Destination` to target another skills directory. Only this checkout supplies skills. The installer never downloads them.

Existing links to the same folder are skipped. A same-name copy or different link stays untouched and produces a warning and a nonzero exit after the remaining skills are processed. Unrelated entries stay in place.

Use the interactive picker to choose multiple destinations. This replaces the old `-All` option.

```powershell
.\install.ps1 -Select -WhatIf
.\install.ps1 -Select
```

The shared directory is checked by default. The picker also lists existing `~/.*/skills` directories one level below your Windows home folder. These are candidates only. A folder may belong to an unrelated tool or a removed agent. Check the paths before continuing.

Type numbers such as `2,4` and press Enter to toggle those boxes. Press Enter on an empty line to apply the checked choices or type `Q` to cancel. An empty selection does nothing. Unchecking a folder leaves existing links in place. Use `-Destination` separately for a path outside the list.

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
