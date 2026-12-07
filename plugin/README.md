# Attritect skills for Claude

Skills that teach Claude to build .NET 10 apps on [Attritect](https://attritect.io), an open-source engine where one
C# class per screen becomes a full CRUD API, with permissions, tenant isolation and validation enforced by the engine.
With these skills, Claude writes page models and business rules instead of controllers, DTOs and repositories, and
proves each change with the build's compile-time checks and the project's tests.

## Skills

| Skill | Use it to |
|---|---|
| `attritect-add-feature` | Add one or more complete CRUD features: entities, EF Core configuration, page models, lookups, rules, translations and tests |
| `attritect-crud-page` | Write or change a page model: columns, search, form fields, validation, sorting, enums |
| `attritect-relations` | Link pages: lookups, master-detail pages, row actions, computed values |
| `attritect-rules` | Add business logic: page events, handlers for many pages, behaviors, transactions |
| `attritect-security` | Decide who may see or change a page, a field or a row: permissions, roles, multi-tenancy, row rules |
| `attritect-localization` | Translate titles, labels and messages, Arabic and English, right to left, Hijri dates |
| `attritect-install` | Add Attritect to an existing .NET 10 project |

## Getting the most from them

The skills work best in a project that also has the kit's `AGENTS.md`, which records the project's folders, tenant
column and translation files. Every Attritect project template already includes it, and the full kit (for Claude
Code, Cursor, GitHub Copilot, Windsurf, Codex and Gemini) is at
[github.com/khaledkamara/attritect-ai-kit](https://github.com/khaledkamara/attritect-ai-kit).

The skills hold instructions only: no scripts, hooks or servers, and they send no data anywhere.

## What they change

The skills edit your project's source files when you ask for a feature (entities, page models, rules, translations,
tests) and run `dotnet build` and `dotnet test`. `attritect-install` adds package references and edits the DbContext
and `Program.cs`; it lists those files and waits for your go-ahead first. They never change anything outside the
project, and never install tools, plugins or other skills.

## License

MIT. Attritect and these skills are free and open source.
