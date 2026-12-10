# Builds the downloadable package: dist/Simulators-<date>.zip
#
# Run from PowerShell in the repository folder:
#   .\build-package.ps1
# (If scripts are blocked: powershell -ExecutionPolicy Bypass -File .\build-package.ps1)
#
# Before zipping it checks that:
#   - every simulator in a subject folder is linked from index.html
#   - every link in index.html points to a file that exists
#   - no simulator loads anything from the internet
# Any problem stops the build.

$ErrorActionPreference = 'Stop'
Set-Location -LiteralPath $PSScriptRoot

$root = (Get-Location).Path
$problems = @()

# ---------------- Find the simulators ----------------
# Every .html file in a subject folder (any top-level folder except dist and hidden ones).
$subjectDirs = Get-ChildItem -Directory | Where-Object { $_.Name -ne 'dist' -and $_.Name -notlike '.*' }
$simulators = foreach ($dir in $subjectDirs) {
    Get-ChildItem -LiteralPath $dir.FullName -Recurse -File -Filter *.html
}
$simPaths = $simulators | ForEach-Object { $_.FullName.Substring($root.Length + 1).Replace('\', '/') } | Sort-Object

if (-not $simPaths) { throw 'No simulators found.' }

# ---------------- Check index.html ----------------
$index = Get-Content -LiteralPath (Join-Path $root 'index.html') -Raw -Encoding UTF8
# Only local links: links to other websites (http/https) are not checked.
$links = [regex]::Matches($index, 'href="(?!https?:)([^"#?]+\.html)"') | ForEach-Object { $_.Groups[1].Value } | Sort-Object -Unique

foreach ($p in $simPaths) {
    if ($links -notcontains $p) { $problems += "index.html has no link to $p. Add a card for it." }
}
foreach ($l in $links) {
    if (-not (Test-Path -LiteralPath (Join-Path $root $l))) { $problems += "index.html links to $l, which does not exist." }
}

# ---------------- Check the simulators work offline ----------------
# http(s) URLs are allowed only as SVG/XML namespace names, which are never loaded.
$allowed = '^https?://www\.w3\.org/'
foreach ($f in $simulators) {
    $text = Get-Content -LiteralPath $f.FullName -Raw -Encoding UTF8
    foreach ($m in [regex]::Matches($text, '(?:src|href|url\()\s*=?\s*["'']?(https?://[^"''\s)>]+)')) {
        $u = $m.Groups[1].Value
        if ($u -notmatch $allowed) { $problems += "$($f.Name) loads $u, which needs the internet." }
    }
}

if ($problems) {
    Write-Host 'Build stopped:' -ForegroundColor Red
    $problems | ForEach-Object { Write-Host "  - $_" -ForegroundColor Red }
    exit 1
}

# ---------------- Build the zip ----------------
# Files go inside a top-level "Simulators" folder so extracting doesn't scatter them.
# Entries are written with forward slashes so the zip opens on Windows, macOS and ChromeOS.
$readme = @"
SIMULATORS
==========

Open index.html to start. It opens in your web browser and lists every simulator.

The simulators work without the internet. Keep all the files and folders
together: index.html links to the simulators in the subject folders.

To put them on a VLE such as Teams, Google Classroom or Moodle, upload the
single simulator file you need. Each simulator is one complete HTML file.

(c) 2026 Jim Finn. MIT Licence: see LICENSE.txt.
"@

$date = Get-Date -Format 'yyyy-MM-dd'
$distDir = Join-Path $root 'dist'
New-Item -ItemType Directory -Force -Path $distDir | Out-Null
$zipPath = Join-Path $distDir "Simulators-$date.zip"
if (Test-Path -LiteralPath $zipPath) { Remove-Item -LiteralPath $zipPath }

Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

$entries = [ordered]@{ 'index.html' = 'index.html'; 'LICENSE.txt' = 'LICENSE' }
foreach ($p in $simPaths) { $entries[$p] = $p }

$zip = [System.IO.Compression.ZipFile]::Open($zipPath, 'Create')
try {
    foreach ($name in $entries.Keys) {
        $src = Join-Path $root $entries[$name]
        [System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip, $src, "Simulators/$name", 'Optimal') | Out-Null
    }
    $entry = $zip.CreateEntry('Simulators/README.txt', 'Optimal')
    $writer = New-Object System.IO.StreamWriter($entry.Open(), (New-Object System.Text.UTF8Encoding($false)))
    try { $writer.Write(($readme -replace "`r?`n", "`r`n")) } finally { $writer.Dispose() }
}
finally {
    $zip.Dispose()
}

$sizeKb = [math]::Round((Get-Item -LiteralPath $zipPath).Length / 1KB)
Write-Host "Built dist/Simulators-$date.zip ($sizeKb KB) with $($simPaths.Count) simulators:" -ForegroundColor Green
$simPaths | ForEach-Object { Write-Host "  $_" }
