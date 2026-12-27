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

For live development, run the following in PowerShell at the root of a local clone. Each junction points directly into the checkout so edits are immediately visible.

```powershell
.\install.ps1
```

The checklist opens automatically. Only the shared folder `~/.agents/skills` starts checked. You can uncheck it like any other folder. Other choices come from existing `~/.*/skills` directories in your home folder. Review the paths since old installations can leave directories behind.

| Key | Action |
| --- | --- |
| Up / Down | Move the pointer |
| Space | Toggle the current folder |
| Enter | Apply the checked destinations |
| Esc or Q | Cancel without changes |

An empty selection does nothing. Unchecking a folder leaves its existing links in place. The previous `-Select` flag remains optional.

Each selected directory gets a junction for each unlinked top-level folder in this checkout containing a SKILL.md. Existing links to the same location are skipped. Conflicts are left untouched and reported after processing. No skills are downloaded.

For unattended use, bypass the checklist with an explicit destination such as the shared folder or [Claude Code personal skills](https://code.claude.com/docs/en/skills).

```powershell
.\install.ps1 -Destination "$HOME\.agents\skills"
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
