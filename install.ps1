<#
.SYNOPSIS
    Installs the Attritect AI kit (rules and skills for AI coding assistants) into a project.
.DESCRIPTION
    Run it in the repository's root folder. Files you may have written yourself (AGENTS.md, CLAUDE.md,
    .github/copilot-instructions.md) are never overwritten: if yours differs, the kit's version is saved next to it
    as <name>.attritect-new for you to merge. The kit's own files (skills, tool rules) are replaced, so running it
    again updates the kit.
.EXAMPLE
    irm https://raw.githubusercontent.com/khaledkamara/attritect-ai-kit/main/install.ps1 | iex
.EXAMPLE
    & ([scriptblock]::Create((irm https://raw.githubusercontent.com/khaledkamara/attritect-ai-kit/main/install.ps1))) -Tool cursor
.EXAMPLE
    ./install.ps1 -Source ./kit -Path ../MyApp     # from a local copy (testing)
#>
[CmdletBinding()]
param(
    # Which assistant: all (default), claude, cursor, copilot, windsurf, or agents (AGENTS.md readers: Codex, Gemini, ...).
    [ValidateSet('all', 'claude', 'cursor', 'copilot', 'windsurf', 'agents')]
    [string[]] $Tool = @('all'),
    # A kit version such as 0.2.0; default: the latest release.
    [string] $Version,
    # The project folder; default: the current folder.
    [string] $Path = '.',
    # A local kit folder or zip instead of downloading (testing).
    [string] $Source,
    # Overwrite AGENTS.md, CLAUDE.md and .github/copilot-instructions.md too.
    [switch] $Force
)

$ErrorActionPreference = 'Stop'
$repo = 'https://github.com/khaledkamara/attritect-ai-kit'
$userFiles = @('AGENTS.md', 'CLAUDE.md', '.github/copilot-instructions.md')
$byTool = @{
    claude   = @('CLAUDE.md')
    cursor   = @('.cursor/')
    copilot  = @('.github/')
    windsurf = @('.windsurf/')
    agents   = @()
}

$work = Join-Path ([IO.Path]::GetTempPath()) ("attritect-ai-kit-" + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory $work | Out-Null
try {
    # 1. Get the kit
    if ($Source -and (Test-Path $Source -PathType Container)) {
        $kit = (Resolve-Path $Source).Path
    }
    else {
        $zip = Join-Path $work 'kit.zip'
        if ($Source) { Copy-Item $Source $zip }
        else {
            $url = if ($Version) { "$repo/releases/download/v$($Version.TrimStart('v'))/attritect-ai-kit.zip" }
                   else { "$repo/releases/latest/download/attritect-ai-kit.zip" }
            Write-Host "Downloading $url"
            [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
            Invoke-WebRequest $url -OutFile $zip -UseBasicParsing
        }
        $kit = Join-Path $work 'kit'
        Expand-Archive $zip -DestinationPath $kit
    }
    if (-not (Test-Path (Join-Path $kit 'AGENTS.md'))) { throw "No AGENTS.md in the kit at $kit." }

    # 2. Choose the files
    $all = $Tool -contains 'all'
    $files = Get-ChildItem $kit -Recurse -File -Force | ForEach-Object { $_.FullName.Substring($kit.Length).TrimStart('\', '/').Replace('\', '/') }
    $chosen = $files | Where-Object {
        $f = $_
        if ($f -eq 'AGENTS.md' -or $f.StartsWith('.attritect/') -or $f.StartsWith('.claude/skills/')) { return $true }     # every assistant reads these
        if ($all) { return $true }
        foreach ($t in $Tool) { foreach ($p in $byTool[$t]) { if ($f -eq $p -or ($p.EndsWith('/') -and $f.StartsWith($p))) { return $true } } }
        return $false
    }

    # 3. Copy
    $target = (Resolve-Path $Path).Path
    $added = 0; $updated = 0; $same = 0; $kept = @()
    foreach ($f in $chosen) {
        $from = Join-Path $kit $f
        $to = Join-Path $target $f
        New-Item -ItemType Directory -Force (Split-Path $to) | Out-Null
        if (-not (Test-Path $to)) { Copy-Item $from $to; $added++; continue }
        $old = [IO.File]::ReadAllText($to).Replace("`r`n", "`n")
        $new = [IO.File]::ReadAllText($from).Replace("`r`n", "`n")
        if ($old -eq $new) { $same++; continue }
        if ($userFiles -contains $f -and -not $Force) { Copy-Item $from "$to.attritect-new"; $kept += $f; continue }
        Copy-Item $from $to -Force; $updated++
    }

    Write-Host ""
    Write-Host "Attritect AI kit installed in $target" -ForegroundColor Green
    Write-Host "  $added added, $updated updated, $same unchanged"
    foreach ($k in $kept) { Write-Host "  kept your ${k}: merge the Attritect parts from ${k}.attritect-new, then delete it" -ForegroundColor Yellow }
    Write-Host ""
    Write-Host "Next: fill in the 'This project' table in AGENTS.md (folders, tenant column, translations, build command), then commit."
    Write-Host "Project without Attritect yet? Ask your assistant to follow .claude/skills/attritect-install/SKILL.md."
}
finally {
    Remove-Item $work -Recurse -Force -ErrorAction SilentlyContinue
}
