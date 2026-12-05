<#
.SYNOPSIS
    Packs kit/ into dist/attritect-ai-kit.zip, the file attached to each GitHub release (the installers download it).
    Text is stored with LF line endings and a fixed timestamp, so the zip is the same on every OS.
#>
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

$root = Split-Path $PSScriptRoot -Parent
$kit = (Resolve-Path (Join-Path $root 'kit')).Path
$dist = Join-Path $root 'dist'
$zipPath = Join-Path $dist 'attritect-ai-kit.zip'
$utf8 = New-Object System.Text.UTF8Encoding($false)

New-Item -ItemType Directory -Force $dist | Out-Null
if (Test-Path $zipPath) { Remove-Item $zipPath }
$stamp = [DateTimeOffset]::new(2026, 1, 1, 0, 0, 0, [TimeSpan]::Zero)
$files = Get-ChildItem $kit -Recurse -File -Force | Sort-Object FullName
$zip = [IO.Compression.ZipFile]::Open($zipPath, [IO.Compression.ZipArchiveMode]::Create)
try {
    foreach ($f in $files) {
        $entry = $zip.CreateEntry($f.FullName.Substring($kit.Length + 1).Replace('\', '/'), [IO.Compression.CompressionLevel]::Optimal)
        $entry.LastWriteTime = $stamp
        $writer = New-Object IO.StreamWriter($entry.Open(), $utf8)
        try { $writer.Write([IO.File]::ReadAllText($f.FullName).Replace("`r`n", "`n")) } finally { $writer.Dispose() }
    }
}
finally { $zip.Dispose() }
Write-Host "Packed $($files.Count) files into $zipPath"
