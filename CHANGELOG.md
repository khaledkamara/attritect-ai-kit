# Changelog

The kit's version follows the Attritect packages it describes: kit 0.2.x is written for Attritect 0.2.x.

## 0.3.8 (2026-12-17)

From the first full benchmark (3 apps, 18 runs):

- `attritect-add-feature`: tests group a page's refusals into one test (test code fell about 29%, the isolation and rule tests stayed).
- `attritect-add-feature` and `attritect-relations` give the namespace of `PageMapper` (`Attritect.Core.Mapping`) and a computed-value example. In the inventory runs the AI spent turns searching the NuGet cache for it.
- `AGENTS.md` and `attritect-add-feature`: write a feature's files in one message, and build and test in one command (turns were the weakest benchmark ratio).

## 0.3.7 (2026-12-15)

One kit for all four Attritect libraries: C#, TypeScript, PHP and Python.

- `AGENTS.md` is now a router: it looks at the project file nearest the code (`.csproj`, `package.json`,
  `composer.json`, `pyproject.toml` or `requirements.txt`) and sends the assistant to that language's guide only. A
  repository with more than one language is decided per folder. The **This project** table stays in `AGENTS.md`.
- The .NET rules moved unchanged to `.attritect/dotnet.md`. New guides: `.attritect/typescript.md`,
  `.attritect/php.md` and `.attritect/python.md`, from the Attritect.TypeScript, Attritect.PHP and Attritect.Python
  repositories.
- The skills say they are for .NET only. The Cursor, Copilot and Windsurf rules and `CLAUDE.md` name all four guides.
- Both installers always install `.attritect/`, whichever assistant you pick.

## 0.3.6 (2026-12-13)

From the transcript of benchmark pilot 4 (fewer turns, fewer wasted runs):

- `AGENTS.md`: in a project from an Attritect template, run plain `dotnet test` (`--no-build` after a build, `--filter` for one failing test). `--nologo`, `--logger` and `--output` fail or run no tests with that test runner; other projects use the options their runner accepts. Prefer the edit tool to `sed -i` and scripts.
- `attritect-add-feature` now has the master-detail (`[Parent]`) example, the search operators, a rule between two fields and a rule that needs another page's rows, so a typical feature needs no other skill.
- `attritect-add-feature` shows the tests with `PageApi` (one page's API as one signed-in client, in the clean architecture, DDD and N-tier templates), so the AI no longer writes its own HTTP test helpers.
- `attritect-add-feature` lists the event hooks with their event types (`Validating<T>`, `Creating<T>` and so on) and `FieldType.TextArea`, the only things the AI went to other skills for in pilot 5.

## 0.3.5 (2026-12-12)

- The six feature skills no longer show a `dotnet new install` command when there is no project yet. They point the user to https://attritect.io/templates.html instead. (Anthropic's plugin directory refused 0.3.4 as needing a person's approval; this was the only text added in 0.3.4, so we removed it.)

## 0.3.4 (2026-12-07)

- The six feature skills say what to do when there is no Attritect project yet: tell the user to create one with
  `dotnet new install Attritect.Templates` and `dotnet new attritect-minimal` (or another template), or use
  `attritect-install` for an existing .NET project. This helps when a skill is installed on its own from a skill
  directory.

## 0.3.3 (2026-12-07)

- `attritect-install` asks before changing the project's files, changes nothing outside the project, and no longer
  tells the assistant to install the rest of the kit: it suggests it to the user instead. It names the other skills
  instead of `.claude/skills/...` paths, which don't exist in the plugin. (Anthropic's plugin directory refuses
  plugins that make lasting changes or install skills without asking.)
- Claude Code plugin: `claude plugin marketplace add khaledkamara/attritect-ai-kit`, then
  `claude plugin install attritect@attritect`.
- Every skill has `license` and `compatibility` in its frontmatter (Agent Skills spec), for skill directories.

## 0.3.2 (2026-12-06)

For Attritect 0.3.2.

- `attritect-add-feature` now has what a typical feature needs (entities, page models, lookups, rules, translations,
  tests), so an assistant reads one skill for a whole feature instead of all six; it names the skill to open for
  anything else. Measured: an assistant read every skill up front, and carried ~11k tokens of them in every turn.
- No migration while the project has none (development creates the tables from the model).
- Run `dotnet test` as it is, without pipes or log files; edit `.resx` files with the edit tool, not scripts.
- The API refuses `f.*` filters on fields that aren't `[Search]` (Attritect 0.3.2).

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
