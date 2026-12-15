#!/usr/bin/env bash
# Installs the Attritect AI kit (rules and skills for AI coding assistants) into a project.
#
#   curl -fsSL https://raw.githubusercontent.com/khaledkamara/attritect-ai-kit/main/install.sh | bash
#   curl -fsSL https://raw.githubusercontent.com/khaledkamara/attritect-ai-kit/main/install.sh | bash -s -- --tool cursor
#
# Options: --tool all|claude|cursor|copilot|windsurf|agents (repeatable; default all)
#          --version 0.2.0 (default: the latest release)   --path DIR (default: .)
#          --source DIR_OR_ZIP (a local kit, for testing)   --force (overwrite AGENTS.md, CLAUDE.md, copilot-instructions.md)
#
# Files you may have written yourself (AGENTS.md, CLAUDE.md, .github/copilot-instructions.md) are never overwritten:
# if yours differs, the kit's version is saved next to it as <name>.attritect-new for you to merge. The kit's own
# files (skills, tool rules) are replaced, so running it again updates the kit.
set -euo pipefail

repo="https://github.com/khaledkamara/attritect-ai-kit"
tools=(); version=""; target="."; source=""; force=0
while [ $# -gt 0 ]; do
  case "$1" in
    --tool) tools+=("$2"); shift 2 ;;
    --version) version="${2#v}"; shift 2 ;;
    --path) target="$2"; shift 2 ;;
    --source) source="$2"; shift 2 ;;
    --force) force=1; shift ;;
    -h|--help) sed -n '2,15p' "$0" 2>/dev/null || true; exit 0 ;;
    *) echo "Unknown option: $1" >&2; exit 2 ;;
  esac
done
[ ${#tools[@]} -eq 0 ] && tools=(all)
for t in "${tools[@]}"; do
  case "$t" in all|claude|cursor|copilot|windsurf|agents) ;; *) echo "Unknown tool: $t" >&2; exit 2 ;; esac
done

work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT

# 1. Get the kit
if [ -n "$source" ] && [ -d "$source" ]; then
  kit="$(cd "$source" && pwd)"
else
  command -v unzip >/dev/null || { echo "unzip is required" >&2; exit 1; }
  if [ -n "$source" ]; then cp "$source" "$work/kit.zip"
  else
    if [ -n "$version" ]; then url="$repo/releases/download/v$version/attritect-ai-kit.zip"
    else url="$repo/releases/latest/download/attritect-ai-kit.zip"; fi
    echo "Downloading $url"
    curl -fsSL "$url" -o "$work/kit.zip"
  fi
  kit="$work/kit"
  unzip -q "$work/kit.zip" -d "$kit"
fi
[ -f "$kit/AGENTS.md" ] || { echo "No AGENTS.md in the kit at $kit" >&2; exit 1; }

wanted() {   # is this kit file wanted for the chosen tools?
  local f="$1" t
  case "$f" in AGENTS.md|.attritect/*|.claude/skills/*) return 0 ;; esac
  for t in "${tools[@]}"; do
    case "$t:$f" in
      all:*|claude:CLAUDE.md|cursor:.cursor/*|copilot:.github/*|windsurf:.windsurf/*) return 0 ;;
    esac
  done
  return 1
}
is_user_file() { case "$1" in AGENTS.md|CLAUDE.md|.github/copilot-instructions.md) return 0 ;; esac; return 1; }

# 2. Copy
mkdir -p "$target"; target="$(cd "$target" && pwd)"
added=0; updated=0; same=0; kept=()
while IFS= read -r f; do
  f="${f#./}"
  wanted "$f" || continue
  from="$kit/$f"; to="$target/$f"
  mkdir -p "$(dirname "$to")"
  if [ ! -e "$to" ]; then cp "$from" "$to"; added=$((added+1)); continue; fi
  if cmp -s <(tr -d '\r' < "$from") <(tr -d '\r' < "$to"); then same=$((same+1)); continue; fi
  if is_user_file "$f" && [ $force -eq 0 ]; then cp "$from" "$to.attritect-new"; kept+=("$f"); continue; fi
  cp "$from" "$to"; updated=$((updated+1))
done < <(cd "$kit" && find . -type f | sort)

echo
echo "Attritect AI kit installed in $target"
echo "  $added added, $updated updated, $same unchanged"
for k in ${kept[@]+"${kept[@]}"}; do
  echo "  kept your $k: merge the Attritect parts from $k.attritect-new, then delete it"
done
echo
echo "Next: fill in the 'This project' table in AGENTS.md (folders, tenant column, translations, build command), then commit."
echo "Project without Attritect yet? Ask your assistant to follow .claude/skills/attritect-install/SKILL.md."
