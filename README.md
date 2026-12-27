# Skills

A growing collection of reusable agent skills for a wide range of tasks and workflows. Each skill lives in its own directory with a `SKILL.md` entry point and any supporting references, scripts, or assets.

## Available skills

| Skill | Purpose |
| --- | --- |
| [3D Asset Pipeline](3d-asset-pipeline/SKILL.md) | Plan, build, and review game-ready 3D assets from the first concept through in-engine testing. |
| [Content Story Architect](content-story-architect/SKILL.md) | Develop content ideas, expand seeds into distinct idea clusters, and create hooks, scripts, and revisions using storytelling frameworks and progression mechanics. |

## Using a skill

Install with the universal skills installer:

```bash
npx skills@latest add mauricehendricks/skills
```

Choose the skills and supported agents you want during installation.

Open a skill's directory for its instructions and supporting documentation. To install manually, copy that directory into the skills directory supported by your agent.

## Windows development install

Keep the Git checkout in a stable development folder outside the directories your agents scan. Run the installer from the checkout. The script creates one Windows directory junction per skill in each selected destination.

| Location | Purpose |
| --- | --- |
| `~/Repos/Skills/` | Example working directory. Edit, commit and pull here. Any stable local path works. |
| `~/.agents/skills/` | Shared discovery directory for compatible agents. Each linked skill points into the checkout. |
| `~/.claude/skills/` | Example agent-specific destination. Choose it if needed. |

Here `~` means your home directory. For a new checkout, run these commands in PowerShell. If you already have a clone, open PowerShell in that folder and run just the last command.

```powershell
git clone https://github.com/mauricehendricks/skills.git "$HOME\Repos\Skills"
Set-Location "$HOME\Repos\Skills"
.\install-dev.ps1
```

### Command usage

| PowerShell command | Action |
| --- | --- |
| `.\install-dev.ps1` | Open the interactive folder checklist. |
| `.\install-dev.ps1 -Destination "$HOME\.agents\skills"` | Link skills directly into the shared folder. |
| `.\install-dev.ps1 -Destination "$HOME\.claude\skills"` | Link skills directly into the Claude Code folder. |
| `.\install-dev.ps1 -Destination "D:\Tools\My Agent\skills"` | Use a custom folder. Replace the example path with your own. |

`-Destination` skips the checklist and creates the specified directory if needed.

### Checklist controls

Only the shared folder `~/.agents/skills` starts checked. You can uncheck it like any other folder. Other choices come from existing `~/.*/skills` directories in your home folder. Review the paths since old installations can leave directories behind.

| Key | Action |
| --- | --- |
| Up / Down | Move the pointer |
| Space | Toggle the current folder |
| Enter | Apply the checked destinations |
| Esc or Q | Cancel without changes |

An empty selection does nothing. Unchecking a folder leaves its existing links in place.

Each selected directory gets a junction for each unlinked top-level folder in this checkout containing a SKILL.md. Existing links to the same location are skipped. Conflicts are left untouched and reported after processing. No skills are downloaded.

Keep the clone at a stable path. Edits and pulled updates are visible through existing links. Rerun the installer after adding new skills. It does not prune links for renamed or removed skills.

## 3D Asset Pipeline

<table>
  <tr>
    <th scope="row">name</th>
    <td><a href="3d-asset-pipeline/SKILL.md">3d-asset-pipeline</a></td>
  </tr>
  <tr>
    <th scope="row">description</th>
    <td>Direct and produce game-ready 3D assets from original concepts through modeling, rigging, engine integration and review. Use for concept-to-game asset planning, Tripo multiview workflows, Blender cleanup and animation, topology audits, Unity or Unreal handoffs, and adapting the pipeline to other engines.</td>
  </tr>
</table>

### Learning resources

- [Animation fundamentals](3d-asset-pipeline/Resources/ANIMATION.md) covers the 12 principles in 2D and 3D with a bouncing-ball exercise.
- [Rendering fundamentals](3d-asset-pipeline/Resources/RENDERING.md) diagrams how meshes, UVs, textures, materials and shaders work together and includes an opacity mask exercise.

## Content Story Architect

<table>
  <tr>
    <th scope="row">name</th>
    <td><a href="content-story-architect/SKILL.md">content-story-architect</a></td>
  </tr>
  <tr>
    <th scope="row">description</th>
    <td>Develop content ideas into recommended formats and storytelling strategies, expand seed ideas into distinct content clusters, craft hooks, write or review scripts, and audit or revise content using bundled storytelling frameworks and progression mechanics. Use for content concepts, video ideas, idea batching, multiple perspectives or framings, hooks, outlines, scripts, story structure, content audits, revision, workspace setup, or creation and management of custom storytelling frameworks.</td>
  </tr>
</table>

The installed skill remains separate from the user's private `content-storytelling-kit` workspace. Personal content, custom frameworks, references, and session files are not stored in this repository.

Requires an Agent Skills-compatible client and Python 3.10 or newer for the optional workspace and framework utilities.

## License

This repository is licensed under the [MIT License](LICENSE).
