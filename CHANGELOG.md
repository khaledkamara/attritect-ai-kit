# Changelog

The kit's version follows the Attritect packages it describes: kit 0.2.x is written for Attritect 0.2.x.

## 0.2.0 (2026-12-05)

The first release of the kit as its own repository, for Attritect 0.2.0.

- Rules for Claude Code, Cursor, GitHub Copilot, Windsurf and every `AGENTS.md` reader (Codex, Gemini, ...).
- Seven skills: `attritect-add-feature`, `attritect-crud-page`, `attritect-relations`, `attritect-rules`,
  `attritect-security`, `attritect-localization`, and the new `attritect-install` (adds Attritect to an existing
  .NET project).
- One-line installers for PowerShell and bash, per assistant or all at once. They never overwrite your own
  `AGENTS.md`, `CLAUDE.md` or `copilot-instructions.md`, and running them again updates the kit.
