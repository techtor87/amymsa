<#
.SYNOPSIS
    One-time cleanup after the switch to PHP pages: removes the files the site
    no longer uses, with "git rm" so the removal is part of your next commit.

.DESCRIPTION
    Every page these files produced is now built on request by PHP:
      Results/S*/season.html     -> season.php (+ each season's meets.json, _notes.html, _hipoint.html)
      results.html               -> results.php
      newsletters.html           -> newsletters.php
      index.html                 -> index.php
    and the scripts that used to generate or patch those pages are retired.

    Run from anywhere inside the repo:
        pwsh -File tools/Remove-RetiredFiles.ps1           # remove
        pwsh -File tools/Remove-RetiredFiles.ps1 -WhatIf   # just list
#>
[CmdletBinding(SupportsShouldProcess)]
param()

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
Push-Location $root
try {
    $retired = @(
        "index.html",
        "results.html",
        "newsletters.html",
        "season-dynamic.js",
        "season-files.php",
        "upcoming-meets.js",
        "latest-news.js",
        "latest-newsletters.js",
        "tools/Update-SeasonPage.ps1",
        "tools/Import-SeasonMeets.ps1",
        "tools/SeasonFiles.ps1",
        "tools/templates/meet-card.template.html",
        "tools/templates/downloads-category.template.html"
    )
    $retired += Get-ChildItem -Path "Results" -Directory |
        Where-Object { $_.Name -match '^S\d{4}-\d{4}$' } |
        ForEach-Object { "Results/$($_.Name)/season.html" }

    foreach ($path in $retired) {
        if (-not (Test-Path $path)) { continue }
        if ($PSCmdlet.ShouldProcess($path, "git rm")) {
            git rm --quiet -- $path
            if ($LASTEXITCODE -ne 0) { Remove-Item -LiteralPath $path }  # not tracked by git
            Write-Host "removed $path"
        }
    }
}
finally {
    Pop-Location
}
