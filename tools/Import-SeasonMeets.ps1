<#
.SYNOPSIS
    Creates a season's meets.json by reading the meet cards already on its
    season.html.

.DESCRIPTION
    A one-time bootstrap for a season page that predates meets.json. It lifts
    the hand-authored parts of each card -- date text, location, meet director,
    schedule badge, sublines, and any link that does NOT point into the meet's
    own folder -- into meets.json, so that Update-SeasonPage.ps1 can regenerate
    the page from the template without losing anything a human typed.

    Links that DO point into the meet's own folder are deliberately dropped:
    those are exactly the ones Update-SeasonPage.ps1 rebuilds from the files on
    disk. Everything else is carried through verbatim as "extraLinks".

    Each card's folder is inferred from its own links, not guessed from the
    date, so a card whose files live at the season root comes out as
    "folder": null with its links preserved.

    data-start / data-end are NOT invented here. Only the two current seasons
    need them (upcoming-meets.js reads them off the current and next season
    only), and several older cards have date text that disagrees with their
    folder date -- see REORGANIZATION_ISSUES.md.

.PARAMETER Season
    Season folder names, e.g. S2012-2013. Required.

.PARAMETER Force
    Overwrite an existing meets.json.

.EXAMPLE
    pwsh -File tools/Import-SeasonMeets.ps1 -Season S2012-2013
#>

[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)][string[]]$Season,
    [string]$Root,
    [switch]$Force
)

$ErrorActionPreference = "Stop"
Add-Type -AssemblyName System.Web
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
if (-not $Root) { $Root = Split-Path -Parent $scriptDir }

. (Join-Path $scriptDir "SeasonFiles.ps1")

# Strip the stray </td> and </tr> fragments left behind when these pages were
# converted from tables to cards, plus any surrounding whitespace.
function Get-Inner([string]$Html) {
    $t = $Html -replace '</t[dr]>', ''
    $t = $t -replace '\s+', ' '
    return $t.Trim()
}

function Get-First([string]$Html, [string]$Pattern) {
    $m = [regex]::Match($Html, $Pattern, 'Singleline')
    if ($m.Success) { return Get-Inner $m.Groups[1].Value }
    return $null
}

# Index of the </div> that closes the <div> starting at $OpenStart, by counting
# nesting depth. Anchoring on the tags themselves rather than on line numbers is
# what makes this safe to run across 20-odd differently formatted pages.
function Get-MatchingClose([string]$Html, [int]$OpenStart) {
    $depth = 0
    foreach ($m in [regex]::Matches($Html.Substring($OpenStart), '(?i)<div\b|</div>')) {
        if ($m.Value -like '</*') {
            $depth--
            if ($depth -eq 0) { return $OpenStart + $m.Index }
        }
        else { $depth++ }
    }
    throw "Unbalanced <div> starting at offset $OpenStart"
}

# Replace a region's contents with BEGIN/END markers for Update-SeasonPage.ps1.
# $ExpectCards asserts how many meet cards the region should contain, so a page
# whose markup does not match expectations fails loudly instead of being gutted.
function Set-Markers {
    param([string]$Html, [string]$OpenPattern, [string]$Marker, [int]$Indent, [int]$ExpectCards = -1)

    $open = [regex]::Match($Html, $OpenPattern)
    if (-not $open.Success) { throw "Could not find the '$Marker' container ($OpenPattern)" }

    $bodyStart = $open.Index + $open.Length
    $close = Get-MatchingClose $Html $open.Index
    $body = $Html.Substring($bodyStart, $close - $bodyStart)

    if ($ExpectCards -ge 0) {
        $found = ([regex]::Matches($body, '<article class="meet-card')).Count
        if ($found -ne $ExpectCards) {
            throw "'$Marker' region holds $found meet cards but $ExpectCards were extracted; refusing to replace it."
        }
    }

    $pad = " " * $Indent
    $replacement = "`n$pad<!-- BEGIN generated: $Marker -->`n$pad<!-- END generated: $Marker -->`n" + (" " * ($Indent - 4))
    return $Html.Substring(0, $bodyStart) + $replacement + $Html.Substring($close)
}

foreach ($s in $Season) {
    $seasonDir = Join-Path $Root "Results\$s"
    $pagePath = Join-Path $seasonDir "season.html"
    $metaPath = Join-Path $seasonDir "meets.json"

    if (-not (Test-Path $pagePath)) { throw "No season.html in $seasonDir" }

    # An existing meets.json is never clobbered without -Force, but the markers
    # still get installed: a season can have hand-written metadata and a page
    # that has not been handed over to the generator yet.
    $writeMeta = $Force -or -not (Test-Path $metaPath)

    $html = (Get-Content $pagePath -Raw -Encoding UTF8) -replace "`r`n", "`n"
    $cards = [regex]::Matches($html, '(?s)<article class="meet-card"[^>]*>(.*?)</article>')

    $meets = @()
    $targets = @()

    foreach ($card in $cards) {
        $body = $card.Groups[1].Value

        $dateText = Get-First $body '<div class="meet-card-date">(.*?)</div>'
        $location = Get-First $body '<h3 class="meet-card-location">(.*?)</h3>'
        $badge = Get-First $body '<span class="badge">(.*?)</span>'
        $schedule = $null
        if ($badge) { $schedule = ($badge -replace '^Schedule:\s*', '').Trim() }

        $director = $null
        $metaMatch = [regex]::Match($body, '(?s)<p class="meet-card-meta">(.*?)</p>')
        if ($metaMatch.Success) {
            $director = (Get-Inner ($metaMatch.Groups[1].Value -replace '(?s)<strong>.*?</strong>', '')).Trim()
        }

        $sublines = @()
        foreach ($m in [regex]::Matches($body, '(?s)<div class="meet-card-subline">(.*?)</div>')) {
            $inner = Get-Inner $m.Groups[1].Value
            if ($inner) { $sublines += $inner }
        }

        # --- links ---------------------------------------------------------
        # Read the card's links, then work out which of them Update-SeasonPage
        # would rebuild from the folder by itself. Those are dropped; everything
        # else -- a hand-written label, a "Team Scores" link, an external URL --
        # is carried through so regenerating the page loses nothing.
        $folder = $null
        $original = @()
        $linksMatch = [regex]::Match($body, '(?s)<div class="meet-card-links">(.*?)</div>')
        if ($linksMatch.Success) {
            $linksHtml = $linksMatch.Groups[1].Value

            foreach ($m in [regex]::Matches($linksHtml, 'href="([^"]+)"')) {
                $h = $m.Groups[1].Value -replace '^\./', ''
                if ($h -match '^(\d{4}-\d{2}-\d{2}_[^/]+)/') { $folder = $Matches[1]; break }
            }

            foreach ($m in [regex]::Matches($linksHtml, '(?s)<a\s+([^>]*?)>(.*?)</a>([^<]*)')) {
                $attrs = $m.Groups[1].Value
                $hrefMatch = [regex]::Match($attrs, 'href="([^"]*)"')
                $targetMatch = [regex]::Match($attrs, 'target="([^"]*)"')
                $note = (($m.Groups[3].Value -replace '</t[dr]>', '') -replace '\s+', ' ') -replace '\s+$', ''
                $href = if ($hrefMatch.Success) { $hrefMatch.Groups[1].Value } else { "" }
                $original += [PSCustomObject]@{
                    href     = $href
                    file     = [System.Web.HttpUtility]::UrlDecode((($href -replace '^\./', '') -split '/')[-1])
                    label    = Get-Inner $m.Groups[2].Value
                    note     = $note
                    target   = if ($targetMatch.Success) { $targetMatch.Groups[1].Value } else { "" }
                    inFolder = $folder -and ($href -replace '^\./', '').StartsWith("$folder/")
                }
            }
        }

        # What the generator would produce for this folder, as (file, label).
        $generated = @()
        $byKind = New-EmptyKindMap
        if ($folder) {
            $folderPath = Join-Path $seasonDir $folder
            if (Test-Path $folderPath) {
                foreach ($f in (Get-ChildItem -Path $folderPath -File)) { $byKind[(Get-FileKind $f.Name)] += $f }
            }
        }
        $announcements = @($byKind["announcement"] | Sort-Object Name)
        foreach ($f in $announcements) { $generated += [PSCustomObject]@{ file = $f.Name; label = (Get-AnnouncementLabel $f.Name); kind = "announcement" } }

        $candidates = @(Get-ResultsCandidates $byKind)
        $autoResults = Select-NewestFile $candidates
        if ($autoResults) { $generated += [PSCustomObject]@{ file = $autoResults.Name; label = (Get-ResultsLabel $autoResults.Name); kind = "results" } }

        $events = @($byKind["meetEvents"] | Sort-Object Name)
        foreach ($f in $events) { $generated += [PSCustomObject]@{ file = $f.Name; label = (Get-MeetEventsLabel $f.Name $events.Count); kind = "meetEvents" } }

        # Match the card's links against that, by filename.
        $extraLinks = @()
        $resultsNote = $null
        $resultsFile = $null
        $resultsLabel = $null
        $meetEventsLabel = $null
        $cardTarget = $null
        $matchedKinds = @()
        $index = 0
        foreach ($link in $original) {
            $hit = $generated | Where-Object { $_.file -eq $link.file } | Select-Object -First 1

            # A results link pointing at a different file in the same folder
            # than "newest wins" would choose has to be pinned in meets.json.
            if (-not $hit -and $link.inFolder -and $link.label -match '^Results' -and
                ($candidates | Where-Object { $_.Name -eq $link.file })) {
                $resultsFile = $link.file
                $hit = [PSCustomObject]@{ file = $link.file; label = (Get-ResultsLabel $link.file); kind = "results" }
            }

            # Pin it as well when the candidates carry no revisions at all, even
            # if the tie-break happens to land on the right file today: the
            # choice should be recorded, not re-guessed on every run.
            if ($hit -and $hit.kind -eq "results" -and (Test-ResultsAmbiguous $candidates)) {
                $resultsFile = $link.file
            }

            if ($hit) {
                if ($null -eq $cardTarget) { $cardTarget = $link.target }
                $matchedKinds += $hit.kind
                if ($hit.kind -eq "results") {
                    if ($link.note) { $resultsNote = $link.note }
                    if ($link.label -ne $hit.label) { $resultsLabel = $link.label }
                }
                elseif ($hit.kind -eq "meetEvents" -and $link.label -ne $hit.label) {
                    $meetEventsLabel = $link.label
                }
                $index++
                continue
            }

            $extra = [ordered]@{ href = $link.href; label = $link.label; target = $link.target; at = $index }
            if ($link.note) { $extra.note = $link.note }
            $extraLinks += $extra
            $index++
        }
        if ($null -ne $cardTarget) { $targets += $cardTarget }

        # Where two cards share one folder, only the card that actually links a
        # kind today should keep it -- otherwise both would sprout the same
        # Team Rep file.
        $meetCardLinks = $null
        $producedKinds = @($generated.kind | Sort-Object -Unique)
        $keptKinds = @($matchedKinds | Sort-Object -Unique)
        if ($original.Count -gt 0 -and ($producedKinds | Where-Object { $keptKinds -notcontains $_ })) {
            $meetCardLinks = @("announcement", "results", "meetEvents") | Where-Object { $keptKinds -contains $_ }
        }

        $meet = [ordered]@{ folder = $folder; dateText = $dateText; location = $location }
        if ($sublines.Count -gt 0) { $meet.sublines = $sublines }
        if ($director) { $meet.director = $director }
        if ($schedule) { $meet.schedule = $schedule }
        if ($meetCardLinks) { $meet.cardLinks = @($meetCardLinks) }
        if ($resultsFile) { $meet.resultsFile = $resultsFile }
        if ($resultsLabel) { $meet.resultsLabel = $resultsLabel }
        if ($resultsNote) { $meet.resultsNote = $resultsNote }
        if ($meetEventsLabel) { $meet.meetEventsLabel = $meetEventsLabel }
        if ($null -ne $cardTarget) { $meet.linkTarget = $cardTarget }
        if ($extraLinks.Count -gt 0) { $meet.extraLinks = $extraLinks }

        $meets += $meet
    }

    # Whichever target the majority of this season's cards use becomes the
    # season default; cards that differ keep their own explicit linkTarget.
    $defaultTarget = "top"
    if ($targets.Count -gt 0) {
        $defaultTarget = ($targets | Group-Object | Sort-Object Count -Descending | Select-Object -First 1).Name
    }
    foreach ($meet in $meets) {
        if ($meet.Contains("linkTarget") -and $meet.linkTarget -eq $defaultTarget) { $meet.Remove("linkTarget") }
    }

    $doc = [ordered]@{
        _comment          = @(
            "Authored meet metadata for this season -- imported from the cards that were",
            "already on season.html by tools/Import-SeasonMeets.ps1. See",
            "Results/S2025-2026/meets.json for what each field means.",
            "",
            "Regenerate the page with:",
            "  pwsh -File tools/Update-SeasonPage.ps1 -Season $s"
        )
        season            = $s
        cardLinks         = @("announcement", "results", "meetEvents")
        defaultLinkTarget = $defaultTarget
        meets             = $meets
    }

    if ($writeMeta) {
        # ConvertTo-Json escapes < > & ' as \uXXXX, which makes the subline HTML
        # unreadable in a file people are expected to edit. These are all valid
        # unescaped in a JSON string.
        $json = $doc | ConvertTo-Json -Depth 8
        $json = $json -replace '\\u003c', '<' -replace '\\u003e', '>' -replace '\\u0026', '&' -replace '\\u0027', "'"
        [System.IO.File]::WriteAllText($metaPath, $json + "`n", (New-Object System.Text.UTF8Encoding $false))
    }

    # Install the generated-region markers so Update-SeasonPage.ps1 can take
    # over the page. Done here rather than by hand because anchoring on the
    # container tags is the only way this is safe across 20-odd pages whose
    # formatting ranges from one-card-per-line to fully indented.
    $marked = $html
    if ($marked -notmatch '<!-- BEGIN generated: meet-grid -->') {
        $marked = Set-Markers -Html $marked -OpenPattern '<div class="meet-grid">' `
            -Marker "meet-grid" -Indent 16 -ExpectCards $meets.Count
    }
    if ($marked -notmatch '<!-- BEGIN generated: downloads -->') {
        $marked = Set-Markers -Html $marked -OpenPattern '<div class="tab-panel[^"]*" id="panel-downloads"[^>]*>' `
            -Marker "downloads" -Indent 12
    }
    if ($marked -ne $html) {
        [System.IO.File]::WriteAllText($pagePath, $marked, (New-Object System.Text.UTF8Encoding $false))
    }

    $what = if ($writeMeta) { "wrote meets.json" } else { "kept meets.json" }
    Write-Host "$s : $what ($($meets.Count) meets, default target '$defaultTarget'), markers installed." -ForegroundColor Green
}
