# Changelog

The kit's version follows the Attritect packages it describes: kit 0.2.x is written for Attritect 0.2.x.

## 0.3.1 (2026-12-06)

- Build when you need the compiler's answer; run the tests once, when the whole change is written, and again only to
  confirm a fix (`AGENTS.md`, `attritect-add-feature`, `attritect-crud-page`, `attritect-relations`). Before, the
  kit said to build and test after any change, which cost an assistant many extra turns.

## 0.3.0 (2026-12-06)

For Attritect 0.3.0: the skills use the engine's new features instead of the 0.2.x workarounds.

- `attritect-rules`: read other pages with `ICrudReader<T>` (Abstractions, so strict DDD layers can too) and
  `FindAsync`, which returns null instead of throwing; rule messages are translation keys with values
  (`e.AddError(field, "Only {0} on hand.", onHand)`), no `CrudText` needed; values only rules set are `[ServerSet]`.
- `attritect-security`: child pages follow their parent's row rules (CRUD019 when the navigation is missing);
  row rules through a navigation work on create and update.
- `attritect-crud-page`: `[Unique(Within = ...)]`, `[ServerSet]`, and no `Sortable` on computed columns.
- `AGENTS.md`: CRUD018 and CRUD019 in the build-fix table; CRUD003's new cases.

## 0.2.1 (2026-12-05)

Lessons from building five apps with the kit (the prompt cookbook on attritect.io).

- `attritect-rules`: reading other pages from a rule (`ICrudService<T>` needs `Attritect.Core`, filters use JSON
  names), and catching `CrudNotFoundException` so a lookup to an unknown or hidden row stays a 400 on the field.
- `attritect-rules`: translate `AddError` / `Cancel` messages with `CrudText` (`Format` fills in values), or
  `IStringLocalizer` in strict layers; values only a rule sets must be hidden `[Field]`s.
- `attritect-security`: child pages don't inherit the parent's row rules, with the rule and test that close the gap;
  row rules through a navigation must allow it to be null.

## 0.2.0 (2026-12-05)

The first release of the kit as its own repository, for Attritect 0.2.0.

- Rules for Claude Code, Cursor, GitHub Copilot, Windsurf and every `AGENTS.md` reader (Codex, Gemini, ...).
- Seven skills: `attritect-add-feature`, `attritect-crud-page`, `attritect-relations`, `attritect-rules`,
  `attritect-security`, `attritect-localization`, and the new `attritect-install` (adds Attritect to an existing
  .NET project).
- One-line installers for PowerShell and bash, per assistant or all at once. They never overwrite your own
  `AGENTS.md`, `CLAUDE.md` or `copilot-instructions.md`, and running them again updates the kit.
