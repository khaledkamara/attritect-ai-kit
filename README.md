# Attritect AI kit

Rules and skills that teach AI coding assistants how to build with [Attritect](https://attritect.io): **Claude
Code, Cursor, GitHub Copilot, Windsurf, Codex and Gemini**.

Attritect is one pattern in four languages: each screen is one annotated class, and the engine runs the secure CRUD
API for it (list, search, validation, permissions and multi-tenancy). Your assistant writes that class instead of a
controller, DTOs, queries and validators: far less code to generate, and fewer places to make mistakes. This kit
makes sure it knows how, in whichever language the project uses.

| Language | Library | Guide in the kit |
|---|---|---|
| C# (.NET 10) | [Attritect](https://github.com/khaledkamara/Attritect) | `.attritect/dotnet.md` and the skills |
| TypeScript | [Attritect.TypeScript](https://github.com/khaledkamara/Attritect.TypeScript) | `.attritect/typescript.md` |
| PHP 8.2+ | [Attritect.PHP](https://github.com/khaledkamara/Attritect.PHP) | `.attritect/php.md` |
| Python 3.11+ | [Attritect.Python](https://github.com/khaledkamara/Attritect.Python) | `.attritect/python.md` |

`AGENTS.md` looks at the project file nearest the code being changed (`.csproj`, `package.json`, `composer.json`,
`pyproject.toml` or `requirements.txt`) and sends the assistant to that language's guide only. A repository with more
than one (say, a .NET API and a Python service) is decided per folder.

## Install

Run in your repository's root folder.

**PowerShell** (Windows, or `pwsh` anywhere):

```powershell
irm https://raw.githubusercontent.com/khaledkamara/attritect-ai-kit/main/install.ps1 | iex
```

**macOS / Linux:**

```bash
curl -fsSL https://raw.githubusercontent.com/khaledkamara/attritect-ai-kit/main/install.sh | bash
```

That installs the kit for every assistant. For one assistant only:

| Assistant | PowerShell | bash |
|---|---|---|
| Claude Code | `& ([scriptblock]::Create((irm https://raw.githubusercontent.com/khaledkamara/attritect-ai-kit/main/install.ps1))) -Tool claude` | `curl -fsSL https://raw.githubusercontent.com/khaledkamara/attritect-ai-kit/main/install.sh \| bash -s -- --tool claude` |
| Cursor | `... -Tool cursor` | `... --tool cursor` |
| GitHub Copilot | `... -Tool copilot` | `... --tool copilot` |
| Windsurf | `... -Tool windsurf` | `... --tool windsurf` |
| Codex, Gemini, other `AGENTS.md` readers | `... -Tool agents` | `... --tool agents` |

Other options: `-Version 0.2.0` / `--version 0.2.0` (default: the latest release), `-Path` / `--path` (default:
the current folder), `-Force` / `--force` (see below).

**Your files are safe.** `AGENTS.md`, `CLAUDE.md` and `.github/copilot-instructions.md` are never overwritten: if
you already have one that differs, the kit's version is saved next to it as `*.attritect-new` for you to merge.
The kit's own files (skills, tool rules) are replaced, so **running the installer again updates the kit**.

**Claude Code plugin** (skills only, kept up to date by Claude Code):

```bash
claude plugin marketplace add khaledkamara/attritect-ai-kit
claude plugin install attritect@attritect
```

The skills then show as `/attritect:attritect-add-feature` and so on, in every project. `AGENTS.md` isn't part of
the plugin: install it with the script above, or copy it from `kit/`, so the project's rules and names are there too.

Prefer to look first? Download `attritect-ai-kit.zip` from the [latest release](https://github.com/khaledkamara/attritect-ai-kit/releases/latest)
and copy its contents (including the dot-folders) into your repository.

### After installing

1. Open `AGENTS.md` and fill in the **This project** table: your project folders, tenant column, translation files
   and build command. Leave out the rows of languages you don't use.
2. Commit. Every developer's assistant now follows the same rules.
3. Project not on Attritect yet? Ask your assistant: *"Add Attritect to this project using the attritect-install
   skill."*
4. Starting a .NET project from scratch? `dotnet new install Attritect.Templates` then
   `dotnet new attritect-cleanarch -n MyApp`: every template already includes this kit.

## What's inside

| File | Used by |
|---|---|
| `AGENTS.md` | Which guide to read for which project, and the **This project** table. Read by most assistants. |
| `.attritect/dotnet.md` | Attritect for .NET: how it works, do's and don'ts, where the engine's guarantees end, fixes for `CRUDxxx` build errors |
| `.attritect/typescript.md`, `.attritect/php.md`, `.attritect/python.md` | The same for TypeScript, PHP and Python, with each language's attributes, events, tests and `CRUDxxx` codes |
| `CLAUDE.md` | Claude Code (imports `AGENTS.md`) |
| `.cursor/rules/attritect.mdc` | Cursor |
| `.github/copilot-instructions.md`, `.github/prompts/add-crud-feature.prompt.md` | GitHub Copilot, and its `/add-crud-feature` prompt |
| `.windsurf/rules/attritect.md` | Windsurf |
| `.claude/skills/attritect-*/SKILL.md` | The .NET skills. Claude Code loads them as skills; other assistants read them as instructions. |

The skills are for .NET (C#) projects:

| Skill | What it does |
|---|---|
| `attritect-add-feature` | A complete feature end to end: entity, EF configuration, migration, page, rules, translations, tests |
| `attritect-crud-page` | Write or change a page model: columns, search, form fields, validation |
| `attritect-relations` | Lookups, master-detail pages, row actions, computed values |
| `attritect-rules` | Business rules: page events, handlers, behaviors |
| `attritect-security` | Permissions, roles, multi-tenancy, restricted fields, row rules |
| `attritect-localization` | Translations, Arabic/English, right to left, Hijri dates |
| `attritect-install` | Add Attritect to an existing .NET project: packages, wiring, permissions, a first page |

## Versions

The kit's version follows the Attritect packages it describes (kit 0.3.x for Attritect 0.3.x). See
[CHANGELOG.md](CHANGELOG.md).

Releasing: `VERSION` and `version` in `plugin/.claude-plugin/plugin.json` change together (Claude Code users get an update only when the plugin version changes); `claude plugin validate . --strict` and `claude plugin validate ./plugin --strict` must pass. `plugin/` holds only the skills (copied by `scripts/sync.ps1`), so Anthropic's plugin directory accepts it.

## Contributing

The kit is written in the engine repository ([`ai/kit`](https://github.com/khaledkamara/Attritect/tree/main/ai/kit)),
next to the API it describes, so a skill changes in the same commit as the feature. Open issues and pull requests
there. This repository receives the kit with `scripts/sync.ps1`; CI checks that `kit/` matches.

## License

[MIT](LICENSE)
