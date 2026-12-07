<#
.SYNOPSIS
    Copies the kit from the engine repository (../Attritect/ai/kit), where it is written and kept true to the API.
.DESCRIPTION
    The engine repository is the source of truth: a skill changes in the same commit as the API it describes. Run
    this after such a change, then commit kit/ here. CI fails when kit/ differs from the engine's copy (-Check).
    The skills are also copied to plugin/skills: the Claude plugin folder, which holds only skills, so the plugin
    directory accepts it (no scripts, AGENTS.md or .claude folders).
#>
param([string] $EngineKit = (Join-Path $PSScriptRoot '../../Attritect/ai/kit'), [switch] $Check)

$ErrorActionPreference = 'Stop'
$kit = Join-Path (Split-Path $PSScriptRoot -Parent) 'kit'
$pluginSkills = Join-Path (Split-Path $PSScriptRoot -Parent) 'plugin/skills'
$engineSkills = Join-Path $EngineKit '.claude/skills'
if (-not (Test-Path (Join-Path $EngineKit 'AGENTS.md'))) { throw "Engine kit not found at $EngineKit." }

function Get-Files([string] $root) {
    $full = (Resolve-Path $root).Path
    $map = @{}
    Get-ChildItem $full -Recurse -File -Force | ForEach-Object {
        $map[$_.FullName.Substring($full.Length + 1).Replace('\', '/')] = [IO.File]::ReadAllText($_.FullName).Replace("`r`n", "`n")
    }
    $map
}

if ($Check) {
    $a = Get-Files $EngineKit; $b = Get-Files $kit
    $diff = @($a.Keys | Where-Object { -not $b.ContainsKey($_) -or $b[$_] -ne $a[$_] }) + @($b.Keys | Where-Object { -not $a.ContainsKey($_) })
    if ($diff.Count) { $diff | Sort-Object -Unique | ForEach-Object { "  differs: $_" }; throw 'kit/ is out of date: run scripts/sync.ps1 and commit.' }
    $a = Get-Files $engineSkills; $b = Get-Files $pluginSkills
    $diff = @($a.Keys | Where-Object { -not $b.ContainsKey($_) -or $b[$_] -ne $a[$_] }) + @($b.Keys | Where-Object { -not $a.ContainsKey($_) })
    if ($diff.Count) { $diff | Sort-Object -Unique | ForEach-Object { "  differs: plugin/skills/$_" }; throw 'plugin/skills is out of date: run scripts/sync.ps1 and commit.' }
    Write-Host "kit/ and plugin/skills match the engine's ai/kit."
    return
}

if (Test-Path $kit) { Remove-Item $kit -Recurse -Force }
Copy-Item $EngineKit $kit -Recurse
if (Test-Path $pluginSkills) { Remove-Item $pluginSkills -Recurse -Force }
Copy-Item $engineSkills $pluginSkills -Recurse
Write-Host "kit/ synced from $EngineKit"
