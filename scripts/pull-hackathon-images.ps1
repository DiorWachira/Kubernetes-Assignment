#!/usr/bin/env pwsh
[CmdletBinding()]
param(
    [string]$Root = "hackathon",
    [switch]$Pull,
    [switch]$IncludeTemplateImages,
    [switch]$ShowOnly
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

if (-not (Test-Path $Root)) {
    throw "Cannot find path: $Root"
}

$files = Get-ChildItem $Root -Recurse -File -Include *.yaml,*.yml
$images = @()

foreach ($f in $files) {
    $matches = Select-String -Path $f.FullName -Pattern '^\s*image:\s*(.+)$'
    foreach ($m in $matches) {
        $img = $m.Matches[0].Groups[1].Value.Trim()

        # Strip inline comments from concrete image refs.
        if ($img -match '#') {
            $img = ($img -split '#', 2)[0].Trim()
        }

        # Skip Helm template expressions by default.
        if (-not $IncludeTemplateImages -and $img -match '{{') {
            continue
        }

        if (-not [string]::IsNullOrWhiteSpace($img)) {
            $images += $img
        }
    }
}

$images = $images | Sort-Object -Unique

if (-not $images -or $images.Count -eq 0) {
    Write-Warning "No images found."
    exit 0
}

Write-Host "Hackathon images found: $($images.Count)" -ForegroundColor Cyan
$images | ForEach-Object { Write-Host $_ }

if ($ShowOnly -or -not $Pull) {
    Write-Host ""
    Write-Host "Dry run only. Use -Pull to download images." -ForegroundColor Yellow
    exit 0
}

$failed = @()
foreach ($img in $images) {
    Write-Host "docker pull $img" -ForegroundColor DarkCyan
    docker pull $img
    if ($LASTEXITCODE -ne 0) {
        $failed += $img
    }
}

if ($failed.Count -gt 0) {
    Write-Warning "Failed pulls: $($failed.Count)"
    $failed | ForEach-Object { Write-Host "- $_" -ForegroundColor Red }
    exit 1
}

Write-Host "All hackathon images pulled successfully." -ForegroundColor Green
