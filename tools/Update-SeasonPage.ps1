<#
.SYNOPSIS
    Regenerates the meet cards and the Downloads panel in a season's season.html
    from the files actually present in that season's per-meet folders.

.DESCRIPTION
    Every meet card on a season page is rendered from one reusable template,
    tools/templates/meet-card.template.html, so all cards share exactly one
    structure. The card's file links (Results, Team Rep Meet File, Announcement)
    and the entire "Downloads (All Files)" panel are derived by scanning
    Results/<Season>/<YYYY-MM-DD>_<Location>/ -- drop a new PDF or ZIP into a
    meet folder, re-run this script, and the page picks it up.

    Everything that is NOT derivable from the files (display date text, the
    location name as shown, meet director, schedule badge, sublines such as map
    and directions links, "(Revised ...)" notes) lives in the season's
    meets.json. That file is the thing a human edits; season.html is output.

    The High Point Standings panel and the stats pills at the top of the page
    are generated too: the panel from the season's HiPoint.html (the file the
    meet software exports; drop in a new one and re-run), the pills from the
    meet count and the High Point group/swimmer totals.

    Only the regions between the BEGIN/END generated markers are touched:

        <!-- BEGIN generated: meet-grid -->  ...  <!-- END generated: meet-grid -->
        <!-- BEGIN generated: downloads -->  ...  <!-- END generated: downloads -->
        <!-- BEGIN generated: hipoint -->    ...  <!-- END generated: hipoint -->    (optional)
        <!-- BEGIN generated: stats -->      ...  <!-- END generated: stats -->      (optional)

    meet-grid and downloads are required. hipoint and stats are optional: a
    season page without those markers keeps its hand-written panel and pills.
    The deploy workflow runs this script before uploading, so a push is enough.

    Everything else on the page (the High Point tables, the Event Schedule
    table, footnotes, the SSI header include) is left byte-for-byte alone.

.PARAMETER Season
    One or more season folder names, e.g. S2025-2026. Defaults to every season
    under Results/ that has a meets.json.

.PARAMETER DryRun
    Report what would change without writing anything.

.EXAMPLE
    pwsh -File tools/Update-SeasonPage.ps1
    pwsh -File tools/Update-SeasonPage.ps1 -Season S2026-2027 -DryRun
#>

[CmdletBinding()]
param(
    [string[]]$Season,
    [string]$Root,
    [switch]$DryRun
)

$ErrorActionPreference = "Stop"

# $PSScriptRoot is not reliably populated inside a param-block default, so the
# script directory (and from it the site root) is resolved here instead.
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
if (-not $Root) { $Root = Split-Path -Parent $scriptDir }

$script:Warnings = @()
function Add-SeasonWarning([string]$SeasonName, [string]$Message) {
    $script:Warnings += [PSCustomObject]@{ Season = $SeasonName; Message = $Message }
}

# ---------------------------------------------------------------------------
# Tiny mustache-ish template renderer.
#
#   {{VAR}}                     scalar substitution (missing key -> empty)
#   {{#NAME}} ... {{/NAME}}     section. The value is either
#                                 - an array of hashtables: the body repeats
#                                   once per element, with that element's keys
#                                   added to the scope, or
#                                 - a scalar: the body is included once if
#                                   truthy, omitted otherwise.
#                               Section tags must sit alone on their own line.
# ---------------------------------------------------------------------------
$script:SectionRx = [regex]'(?ms)^[ \t]*\{\{#(\w+)\}\}[ \t]*\r?\n(.*?)^[ \t]*\{\{/\1\}\}[ \t]*\r?\n'
$script:VarRx = [regex]'\{\{(\w+)\}\}'

function Invoke-Template {
    param([string]$Template, [hashtable]$Data)

    $out = $Template
    while ($true) {
        $m = $script:SectionRx.Match($out)
        if (-not $m.Success) { break }

        $name = $m.Groups[1].Value
        $body = $m.Groups[2].Value
        $value = $Data[$name]
        $rendered = ""

        if ($value -is [array]) {
            foreach ($item in $value) {
                $scope = @{}
                foreach ($k in $Data.Keys) { $scope[$k] = $Data[$k] }
                foreach ($k in $item.Keys) { $scope[$k] = $item[$k] }
                $rendered += Invoke-Template -Template $body -Data $scope
            }
        }
        elseif ($value) {
            $rendered = Invoke-Template -Template $body -Data $Data
        }

        $out = $out.Substring(0, $m.Index) + $rendered + $out.Substring($m.Index + $m.Length)
    }

    $local = $Data
    return $script:VarRx.Replace($out, {
            param($match)
            $key = $match.Groups[1].Value
            if ($local.ContainsKey($key) -and $null -ne $local[$key]) { return [string]$local[$key] }
            return ""
        })
}

function Add-Indent([string]$Text, [int]$Spaces) {
    $pad = " " * $Spaces
    $result = @()
    foreach ($line in ($Text -split "`n")) {
        $trimmed = $line.TrimEnd("`r")
        if ($trimmed.Trim().Length -eq 0) { $result += "" } else { $result += ($pad + $trimmed) }
    }
    return ($result -join "`n")
}

# ---------------------------------------------------------------------------
# File classification
# ---------------------------------------------------------------------------
# Get-FileKind / Get-Revision / New-EmptyKindMap / Get-ResultsCandidates live in
# SeasonFiles.ps1, shared with Import-SeasonMeets.ps1 so the two agree on what
# every file is.
. (Join-Path $scriptDir "SeasonFiles.ps1")

# Select-NewestFile (in SeasonFiles.ps1) picks the file; this wraps it to report
# the case where several candidates share the top revision, so a folder holding
# both _r0 and _r00 is flagged rather than silently flipping between them.
function Select-NewestPicked($Files, [string]$SeasonName, [string]$Folder, [string]$Kind) {
    $list = @($Files)
    $top = Select-NewestFile $list
    if ($list.Count -gt 1 -and $null -ne $top) {
        $topRev = Get-Revision $top.Name
        $tied = @($list | Where-Object { (Get-Revision $_.Name) -eq $topRev })
        if ($tied.Count -gt 1) {
            $names = ($tied | ForEach-Object { $_.Name }) -join ", "
            Add-SeasonWarning $SeasonName ("{0}: {1} files tie at revision '{2}' ({3}). Linking '{4}'." -f $Folder, $Kind, $topRev, $names, $top.Name)
        }
    }
    return $top
}

# ---------------------------------------------------------------------------
# HTML helpers
# ---------------------------------------------------------------------------
function ConvertTo-Href([string]$Path) {
    # Percent-encode the characters that actually occur in these filenames
    # (spaces), then escape what an HTML attribute value requires.
    # Extensionless URLs: .htaccess serves /x from x.html and 301s /x.html to /x.
    $encoded = ($Path -replace '\.html$', '') -replace ' ', '%20'
    return ($encoded -replace '&', '&amp;' -replace '"', '&quot;')
}

function ConvertTo-DownloadLabel([string]$FileName) {
    $label = [System.IO.Path]::GetFileNameWithoutExtension($FileName) -replace '_', ' '
    return ($label -replace '&', '&amp;' -replace '<', '&lt;' -replace '>', '&gt;')
}

function New-TargetAttr([string]$Target) {
    # target="top" (no underscore) is a NAMED window, not _top. Some older cards
    # deliberately have no target at all, so an empty value must stay empty
    # rather than being normalised to the site default.
    if (-not $Target) { return "" }
    return " target=""$Target"""
}

# Sort-Object is culture-aware, which treats '-' and '_' as near-weightless and
# so orders e.g. TT-2004.html after Top10Swims2004.html. The hand-maintained
# download lists these pages already carry are in plain ordinal order, so sort
# that way and the generated lists come out in the order readers are used to.
#
# Nulls are dropped first: a Where-Object that matches nothing yields $null,
# and @($null) is an array of length 1 -- which is how empty Downloads
# categories used to render as a card with a single blank link.
# Ordinal sort by $Property, with $TieBreaker deciding equal values. The
# tie-breaker matters because [Array]::Sort is not stable: two files can share a
# Name (a season root and its TeamTopTimes/ folder both holding JOHN-TT.TXT),
# and without it their order would be arbitrary here and different again in
# season-dynamic.js -- see byName() there, which breaks the same tie on path.
function Sort-Ordinal($Items, [string]$Property, [string]$TieBreaker) {
    $arr = @($Items | Where-Object { $null -ne $_ })
    if ($arr.Count -lt 2) { return $arr }
    [Array]::Sort($arr, [System.Comparison[object]] {
            param($a, $b)
            $c = [string]::CompareOrdinal($a.$Property, $b.$Property)
            if ($c -ne 0 -or -not $TieBreaker) { return $c }
            return [string]::CompareOrdinal($a.$TieBreaker, $b.$TieBreaker)
        })
    return $arr
}

function Get-Prop($Object, [string]$Name) {
    if ($null -eq $Object) { return $null }
    if ($Object.PSObject.Properties.Name -contains $Name) { return $Object.$Name }
    return $null
}

# ---------------------------------------------------------------------------
# Card rendering
# ---------------------------------------------------------------------------
function New-MeetCard {
    param($Meet, [hashtable]$FilesByKind, [string]$Folder, [string]$CardTemplate, [string[]]$CardLinks, [string]$SeasonName, [string]$DefaultLinkTarget)

    $linkTarget = $DefaultLinkTarget
    if ($Meet.PSObject.Properties.Name -contains "linkTarget") { $linkTarget = $Meet.linkTarget }
    $targetAttr = New-TargetAttr $linkTarget

    $attrs = ""
    # season-dynamic.js uses data-folder to confirm it is re-linking the right card.
    if ($Folder) { $attrs += " data-folder=""$Folder""" }
    $start = Get-Prop $Meet "start"
    $end = Get-Prop $Meet "end"
    if ($start) { $attrs += " data-start=""$start""" }
    if ($end) { $attrs += " data-end=""$end""" }

    # Update deadline: meets.json "deadline" (YYYY-MM-DD) wins; otherwise one
    # week before the meet's start date. Meets with no start date (the
    # season-long 1650/Marathon/IronPerson entry) get no deadline.
    $deadline = Get-Prop $Meet "deadline"
    if (-not $deadline -and $start) {
        $deadline = [datetime]::ParseExact($start, "yyyy-MM-dd", [System.Globalization.CultureInfo]::InvariantCulture).AddDays(-7).ToString("yyyy-MM-dd")
    }
    if ($deadline) { $attrs += " data-deadline=""$deadline""" }

    $sublines = @()
    foreach ($s in @(Get-Prop $Meet "sublines")) {
        if ($s) { $sublines += @{ SUBLINE = $s } }
    }

    # A meet can narrow the season's cardLinks -- e.g. two cards share one
    # folder (a postponed meet and its 1650 event) and only one should carry the
    # Team Rep file.
    $meetCardLinks = @(@(Get-Prop $Meet "cardLinks") | Where-Object { $_ })
    if ($meetCardLinks.Count -gt 0) { $CardLinks = $meetCardLinks }

    # Heat sheets show until results are posted: with no results file, the newest
    # heat sheet takes the Results slot (unless "heatSheet" is listed in its own
    # right); once results exist the heat sheet drops off the card. Mirrored in
    # season-dynamic.js -- keep the two in step.
    $resultsPosted = @(Get-ResultsCandidates $FilesByKind | Where-Object { $_ }).Count -gt 0
    $heatSheetListed = $CardLinks -contains "heatSheet"

    $links = @()
    foreach ($kind in $CardLinks) {
        $candidates = @($FilesByKind[$kind] | Where-Object { $_ })

        # Before 2021 a meet's results were a one-off .html name (SewySept04.html)
        # that no prefix rule can recognise, so they land in "other". When a meet
        # folder holds no Results_* file, its other files are the results.
        if ($kind -eq "results") {
            $candidates = @(Get-ResultsCandidates $FilesByKind | Where-Object { $_ })
            if ($candidates.Count -eq 0 -and -not $heatSheetListed) {
                $candidates = @($FilesByKind["heatSheet"] | Where-Object { $_ })
                $kind = "heatSheet"
            }
        }
        if ($kind -eq "heatSheet" -and $resultsPosted) { continue }
        if ($candidates.Count -eq 0) { continue }

        switch ($kind) {
            "results" {
                # Where several candidates carry no _rN revision there is nothing
                # to sort on, so meets.json names the one the card should link.
                $pinned = Get-Prop $Meet "resultsFile"
                $file = $null
                if ($pinned) {
                    $file = $candidates | Where-Object { $_.Name -eq $pinned } | Select-Object -First 1
                    if (-not $file) {
                        Add-SeasonWarning $SeasonName ("{0}: resultsFile '{1}' is not in the folder; falling back to newest." -f $Folder, $pinned)
                    }
                }
                if (-not $file) { $file = Select-NewestPicked $candidates $SeasonName $Folder "Results" }
                $label = Get-Prop $Meet "resultsLabel"
                if (-not $label) { $label = Get-ResultsLabel $file.Name }
                $links += @{
                    HREF        = ConvertTo-Href "$Folder/$($file.Name)"
                    LABEL       = $label
                    TARGET_ATTR = $targetAttr
                    NOTE        = (Get-Prop $Meet "resultsNote")
                }
            }
            "meetEvents" {
                if ($candidates.Count -gt 1) {
                    $names = ($candidates | ForEach-Object { $_.Name }) -join ", "
                    Add-SeasonWarning $SeasonName ("{0}: {1} Meet Events files ({2}); all linked." -f $Folder, $candidates.Count, $names)
                }
                $override = Get-Prop $Meet "meetEventsLabel"
                foreach ($file in (Sort-Ordinal $candidates "Name")) {
                    $label = if ($override) { $override } else { Get-MeetEventsLabel $file.Name $candidates.Count }
                    $links += @{ HREF = ConvertTo-Href "$Folder/$($file.Name)"; LABEL = $label; TARGET_ATTR = $targetAttr; NOTE = "" }
                }
            }
            "announcement" {
                foreach ($file in (Sort-Ordinal $candidates "Name")) {
                    $links += @{ HREF = ConvertTo-Href "$Folder/$($file.Name)"; LABEL = (Get-AnnouncementLabel $file.Name); TARGET_ATTR = $targetAttr; NOTE = "" }
                }
            }
            "heatSheet" {
                $file = Select-NewestPicked $candidates $SeasonName $Folder "Heat Sheet"
                $links += @{ HREF = ConvertTo-Href "$Folder/$($file.Name)"; LABEL = (Get-HeatSheetLabel $file.Name); TARGET_ATTR = $targetAttr; NOTE = "" }
            }
        }
    }

    # Hand-authored links go back at the position they were written in, so a
    # "Team Scores" link that sat between Results and the Team Rep file stays
    # there instead of being shunted to the end. "at" is the 0-based slot in the
    # finished list; without it the link is simply appended.
    foreach ($extra in @(Get-Prop $Meet "extraLinks")) {
        if (-not $extra) { continue }
        # An extraLink states its own target; absent means it inherits the
        # meet's, and "" means the link deliberately carries no target.
        $extraTarget = $linkTarget
        if ($extra.PSObject.Properties.Name -contains "target") { $extraTarget = $extra.target }
        $rendered = @{
            HREF        = (Get-Prop $extra "href")
            LABEL       = (Get-Prop $extra "label")
            TARGET_ATTR = (New-TargetAttr $extraTarget)
            NOTE        = (Get-Prop $extra "note")
        }
        $at = Get-Prop $extra "at"
        $list = [System.Collections.Generic.List[object]]::new()
        foreach ($l in $links) { $list.Add($l) }
        if ($null -ne $at -and $at -ge 0 -and $at -lt $list.Count) { $list.Insert($at, $rendered) }
        else { $list.Add($rendered) }
        $links = @($list)
    }

    $data = @{
        DATA_ATTRS = $attrs
        DATE_TEXT  = (Get-Prop $Meet "dateText")
        LOCATION   = (Get-Prop $Meet "location")
        SUBLINES   = $sublines
        DIRECTOR   = (Get-Prop $Meet "director")
        SCHEDULE   = (Get-Prop $Meet "schedule")
        LINKS      = ($links.Count -gt 0)
        LINK       = $links
    }

    return (Invoke-Template -Template $CardTemplate -Data $data)
}

# ---------------------------------------------------------------------------
# Downloads panel
# ---------------------------------------------------------------------------

# Order the Downloads lists appear in, matching the existing pages.
$script:DownloadCategories = @(
    @{ Name = "Announcements"; Kind = "announcement" }
    @{ Name = "Heat Sheets"; Kind = "heatSheet" }
    @{ Name = "Meet Event Files (Team Rep)"; Kind = "meetEvents" }
    @{ Name = "Meet Results"; Kind = "results" }
    @{ Name = "Top Ten Times"; Kind = "topTen" }
    @{ Name = "Team Top Times"; Kind = "teamTopTimes" }
    @{ Name = "High Point"; Kind = "hiPoint" }
    @{ Name = "Other Files"; Kind = "other" }
)

function New-DownloadsPanel {
    param($AllFiles, [string]$DownloadTemplate, $TeamNames)

    $blocks = @()
    foreach ($category in $script:DownloadCategories) {
        $files = @(Sort-Ordinal ($AllFiles | Where-Object { $_.Kind -eq $category.Kind }) "Name" "RelPath")
        if ($files.Count -eq 0) { continue }

        $rows = @()
        foreach ($f in $files) {
            # Team Top Times files are named after the team's code, which on its
            # own says nothing to a reader; team-codes.json turns it into a name.
            $label = $null
            if ($f.Kind -eq "teamTopTimes") { $label = Get-TeamTopTimesLabel $f.Name $TeamNames }
            if (-not $label) { $label = ConvertTo-DownloadLabel $f.Name }
            $rows += @{ HREF = ConvertTo-Href $f.RelPath; LABEL = $label }
        }
        $blocks += Invoke-Template -Template $DownloadTemplate -Data @{
            CATEGORY = $category.Name
            COUNT    = $files.Count
            FILES    = $rows
        }
    }
    return ($blocks -join "")
}

# ---------------------------------------------------------------------------
# High Point standings
# ---------------------------------------------------------------------------
function ConvertTo-Plural([int]$N, [string]$Word) {
    if ($N -eq 1) { return "$N $Word" }
    return "$N ${Word}s"
}

# Reads the meet software's HiPoint.html export: a free-text "Female Age Group
# = 18-19" line followed by one <table> per group. Cell text is passed through
# as-is (the export is already HTML-escaped).
function Read-HighPoint([string]$Path) {
    $html = (Get-Content $Path -Raw -Encoding UTF8) -replace "`r`n", "`n"
    $opt = [System.Text.RegularExpressions.RegexOptions]"IgnoreCase, Singleline"

    $updated = $null
    $um = [regex]::Match($html, '(?i)UPDATED\s+([A-Za-z]+\s+\d{1,2},\s+\d{4})')
    if ($um.Success) { $updated = $um.Groups[1].Value }

    $groups = @()
    foreach ($m in [regex]::Matches($html, '(Female|Male)\s+Age\s+Group\s*=\s*([^\r\n<]+?)\s*<table.*?</table>', $opt)) {
        $table = $m.Value
        $body = [regex]::Match($table, '<tbody>(.*?)</tbody>', $opt)
        if (-not $body.Success) { continue }
        $headers = @([regex]::Matches($table, '<th\b[^>]*>(.*?)</th>', $opt) | ForEach-Object { $_.Groups[1].Value.Trim() })
        $rows = @()
        foreach ($r in [regex]::Matches($body.Groups[1].Value, '<tr\b[^>]*>(.*?)</tr>', $opt)) {
            $cells = @([regex]::Matches($r.Groups[1].Value, '<td\b[^>]*>(.*?)</td>', $opt) | ForEach-Object { $_.Groups[1].Value.Trim() })
            $rows += , $cells
        }
        $gender = $m.Groups[1].Value.Substring(0, 1).ToUpper() + $m.Groups[1].Value.Substring(1).ToLower()
        $groups += [PSCustomObject]@{ Gender = $gender; Age = $m.Groups[2].Value.Trim(); Headers = $headers; Rows = $rows }
    }
    return [PSCustomObject]@{ Updated = $updated; Groups = $groups }
}

function New-HighPointPanel($HighPoint) {
    $lines = [System.Collections.Generic.List[string]]::new()
    if ($HighPoint.Updated) { $lines.Add("<p>Updated: $($HighPoint.Updated)</p>") }

    $genders = @($HighPoint.Groups | ForEach-Object { $_.Gender } | Select-Object -Unique)
    foreach ($gender in $genders) {
        $groups = @($HighPoint.Groups | Where-Object { $_.Gender -eq $gender })
        $swimmers = 0
        foreach ($g in $groups) { $swimmers += @($g.Rows).Count }

        $lines.Add('<details class="hp-gender-group" open>')
        $groupCount = $groups.Count
        $groupLabel = ConvertTo-Plural $groupCount "group"
        $swimmerLabel = ConvertTo-Plural $swimmers "swimmer"
        $lines.Add("    <summary>$gender Age Groups ($groupLabel, $swimmerLabel)</summary>")
        $lines.Add('    <div class="hp-gender-body">')
        foreach ($g in $groups) {
            $lines.Add('        <details class="hp-age-group">')
            $rowCount = @($g.Rows).Count
            $rowLabel = ConvertTo-Plural $rowCount "swimmer"
            $lines.Add("            <summary>Ages $($g.Age) ($rowLabel)</summary>")
            $lines.Add('            <table class="season-table">')
            $lines.Add('                <thead>')
            $lines.Add('                    <tr>')
            foreach ($h in $g.Headers) { $lines.Add("                        <th>$h</th>") }
            $lines.Add('                    </tr>')
            $lines.Add('                </thead>')
            $lines.Add('                <tbody>')
            foreach ($row in $g.Rows) {
                $lines.Add('                    <tr>')
                foreach ($cell in $row) { $lines.Add("                        <td>$cell</td>") }
                $lines.Add('                    </tr>')
            }
            $lines.Add('                </tbody>')
            $lines.Add('            </table>')
            $lines.Add('        </details>')
        }
        $lines.Add('    </div>')
        $lines.Add('</details>')
    }
    return ($lines -join "`n")
}

function New-StatsStrip([int]$MeetCount, $HighPoint) {
    $meetLabel = ConvertTo-Plural $MeetCount "meet"
    $html = '<div class="stats-strip"><span class="stat-pill">' + $meetLabel + ' scheduled</span>'
    $groupCount = 0
    if ($HighPoint) { $groupCount = @($HighPoint.Groups).Count }
    if ($groupCount -gt 0) {
        $swimmers = 0
        foreach ($g in $HighPoint.Groups) { $swimmers += @($g.Rows).Count }
        $groupLabel = ConvertTo-Plural $groupCount "High Point age group"
        $swimmerLabel = ConvertTo-Plural $swimmers "swimmer"
        $html += '<span class="stat-pill">' + $groupLabel + ' &middot; ' + $swimmerLabel + '</span>'
    }
    return $html + '</div>'
}

# ---------------------------------------------------------------------------
# Marker replacement
# ---------------------------------------------------------------------------
function Test-GeneratedRegion([string]$Html, [string]$Marker) {
    return ($Html.Contains("<!-- BEGIN generated: $Marker -->") -and $Html.Contains("<!-- END generated: $Marker -->"))
}

function Set-GeneratedRegion {
    param([string]$Html, [string]$Marker, [string]$Content, [string]$SeasonPath, [switch]$Optional)

    $begin = "<!-- BEGIN generated: $Marker -->"
    $end = "<!-- END generated: $Marker -->"
    $startIdx = $Html.IndexOf($begin)
    $endIdx = $Html.IndexOf($end)
    if ($Optional -and $startIdx -lt 0 -and $endIdx -lt 0) { return $Html }
    if ($startIdx -lt 0 -or $endIdx -lt 0 -or $endIdx -lt $startIdx) {
        throw "$SeasonPath is missing the '$Marker' generated region. Wrap the block this script owns in:`n    $begin`n    $end"
    }

    # Keep the indentation the BEGIN marker already sits at, so the END marker
    # lands back in the same column.
    $lineStart = $Html.LastIndexOf("`n", $startIdx) + 1
    $indent = $Html.Substring($lineStart, $startIdx - $lineStart)

    $body = if ($Content.Trim().Length -eq 0) { "" } else { $Content.TrimEnd("`n") + "`n" }
    return $Html.Substring(0, $startIdx) + $begin + "`n" + $body + $indent + $Html.Substring($endIdx)
}

# ---------------------------------------------------------------------------
# Main
# ---------------------------------------------------------------------------
$resultsRoot = Join-Path $Root "Results"
$cardTemplate = (Get-Content (Join-Path $scriptDir "templates/meet-card.template.html") -Raw -Encoding UTF8) -replace "`r`n", "`n"
$downloadTemplate = (Get-Content (Join-Path $scriptDir "templates/downloads-category.template.html") -Raw -Encoding UTF8) -replace "`r`n", "`n"

if (-not $Season) {
    $Season = Get-ChildItem -Path $resultsRoot -Directory |
        Where-Object { Test-Path (Join-Path $_.FullName "meets.json") } |
        ForEach-Object { $_.Name }
}

$utf8NoBom = New-Object System.Text.UTF8Encoding $false

# Cache-buster for the <script src="../../season-dynamic.js"> tag.
#
# Everything season-dynamic.js fetches at run time (season-files.php,
# team-codes.json) is requested "no-store", so it is always fresh -- but the
# script tag itself carries no cache headers, so a browser that has been to a
# season page before happily runs a stale copy of the script against a fresh
# file list. That mismatch is what makes the Team Top Times files reappear under
# "Other Files": the old script only knew the name-based rules. Stamping the
# script's own hash into the URL means a changed script is always a new URL.
# Derived from the file, not the clock, so re-running this script is a no-op.
$scriptVersion = $null
$dynamicPath = Join-Path $Root "season-dynamic.js"
if (Test-Path $dynamicPath) {
    $scriptVersion = (Get-FileHash $dynamicPath -Algorithm SHA256).Hash.Substring(0, 8).ToLowerInvariant()
}
else {
    Write-Warning "No season-dynamic.js at $dynamicPath; the script tag's cache-buster is left as it is."
}

# Team code -> team name, for the Downloads panel's Team Top Times labels. Read
# once for every season; season-dynamic.js fetches the same file at run time.
# Missing or unreadable, the labels fall back to the bare codes.
$teamNames = $null
$teamCodesPath = Join-Path $Root "team-codes.json"
if (Test-Path $teamCodesPath) {
    try {
        $teamNames = (Get-Content $teamCodesPath -Raw -Encoding UTF8 | ConvertFrom-Json).teams
    }
    catch {
        Write-Warning "team-codes.json could not be parsed ($($_.Exception.Message)); Team Top Times links fall back to bare team codes."
    }
}
else {
    Write-Warning "No team-codes.json at $teamCodesPath; Team Top Times links fall back to bare team codes."
}

foreach ($s in $Season) {
    $seasonDir = Join-Path $resultsRoot $s
    $metaPath = Join-Path $seasonDir "meets.json"
    $pagePath = Join-Path $seasonDir "season.html"

    if (-not (Test-Path $metaPath)) { throw "No meets.json in $seasonDir" }
    if (-not (Test-Path $pagePath)) { throw "No season.html in $seasonDir" }

    $meta = Get-Content $metaPath -Raw -Encoding UTF8 | ConvertFrom-Json
    # @($null) is an array of length 1, so the nulls have to be filtered out
    # before the count means "the season did not specify any".
    $cardLinks = @(@(Get-Prop $meta "cardLinks") | Where-Object { $_ })
    if ($cardLinks.Count -eq 0) { $cardLinks = @("announcement", "results", "meetEvents") }

    # Per-season default for the link target attribute; an individual meet can
    # override it with "linkTarget", including to "" for no target at all.
    $defaultLinkTarget = "top"
    if ($meta.PSObject.Properties.Name -contains "defaultLinkTarget") { $defaultLinkTarget = $meta.defaultLinkTarget }

    # --- Scan every file in the season, bucketed by kind -------------------
    $allFiles = @()
    foreach ($file in (Get-ChildItem -Path $seasonDir -File)) {
        if (Test-NonContentSeasonFile $file.Name) { continue }
        if (Test-IgnoredFile $file.Name) { continue }
        $kind = Get-FileKind $file.Name
        $allFiles += [PSCustomObject]@{ Name = $file.Name; RelPath = $file.Name; Kind = $kind; Folder = "" }
    }

    $meetFolders = @(Get-ChildItem -Path $seasonDir -Directory |
            Where-Object { $_.Name -match '^\d{4}-\d{2}-\d{2}_' } |
            ForEach-Object { $_.Name })

    $filesByFolder = @{}
    foreach ($folder in $meetFolders) {
        $byKind = New-EmptyKindMap
        foreach ($file in (Get-ChildItem -Path (Join-Path $seasonDir $folder) -File)) {
            if (Test-IgnoredFile $file.Name) { continue }
            $kind = Get-FileKind $file.Name
            $byKind[$kind] += $file
            $allFiles += [PSCustomObject]@{
                Name    = $file.Name
                RelPath = "$folder/$($file.Name)"
                Kind    = $kind
                Folder  = $folder
            }
        }
        $filesByFolder[$folder] = $byKind
    }

    # The per-team top-times folder is scanned too, so the Downloads panel can
    # list each team's file instead of linking the folder (which the host
    # refuses: directory listings are off). It is not a meet folder, so its
    # files are kept out of $filesByFolder -- no meet card can link them -- and
    # they are classified by folder, not by name. See Test-TeamTopTimesFolder.
    $ttDir = Get-ChildItem -Path $seasonDir -Directory |
        Where-Object { Test-TeamTopTimesFolder $_.Name } |
        Select-Object -First 1
    if ($ttDir) {
        foreach ($file in (Get-ChildItem -Path $ttDir.FullName -File)) {
            if (Test-IgnoredFile $file.Name) { continue }
            $allFiles += [PSCustomObject]@{
                Name    = $file.Name
                RelPath = "$($ttDir.Name)/$($file.Name)"
                Kind    = "teamTopTimes"
                Folder  = $ttDir.Name
            }
        }
    }

    # --- Render cards ------------------------------------------------------
    $cards = @()
    $usedFolders = @()
    foreach ($meet in $meta.meets) {
        $folder = Get-Prop $meet "folder"
        $byKind = New-EmptyKindMap
        if ($folder) {
            if (-not $filesByFolder.ContainsKey($folder)) {
                Add-SeasonWarning $s "meets.json names folder '$folder', which does not exist on disk; card rendered without file links."
            }
            else {
                $byKind = $filesByFolder[$folder]
                $usedFolders += $folder
            }
        }
        $cards += New-MeetCard -Meet $meet -FilesByKind $byKind -Folder $folder `
            -CardTemplate $cardTemplate -CardLinks $cardLinks -SeasonName $s -DefaultLinkTarget $defaultLinkTarget
    }

    foreach ($folder in $meetFolders) {
        if ($folder -notin $usedFolders) {
            Add-SeasonWarning $s "Folder '$folder' has no entry in meets.json; its files appear in Downloads only."
        }
    }

    # --- High Point standings (optional: only seasons with the markers) ----
    $html = (Get-Content $pagePath -Raw -Encoding UTF8) -replace "`r`n", "`n"
    $hpFile = Get-ChildItem -Path $seasonDir -File | Where-Object { $_.Name -ieq "HiPoint.html" } | Select-Object -First 1
    $highPoint = $null
    if ($hpFile) {
        $highPoint = Read-HighPoint $hpFile.FullName
        if (@($highPoint.Groups).Count -eq 0) {
            Add-SeasonWarning $s "$($hpFile.Name) has no 'Female/Male Age Group = ...' tables; the High Point panel was not regenerated."
            $highPoint = $null
        }
        elseif (-not $highPoint.Updated) {
            Add-SeasonWarning $s "$($hpFile.Name) has no 'UPDATED <date>' line; the High Point panel has no Updated date."
        }
    }

    # --- Sanity-check the "N meets scheduled" pill when it is hand-written -
    if (-not (Test-GeneratedRegion $html "stats") -and $html -match '(\d+)\s+meets scheduled') {
        $pill = [int]$Matches[1]
        if ($pill -ne $meta.meets.Count) {
            Add-SeasonWarning $s "stats-strip says '$pill meets scheduled' but meets.json has $($meta.meets.Count). Update the pill in season.html by hand."
        }
    }

    # --- Splice ------------------------------------------------------------
    $gridHtml = Add-Indent ($cards -join "") 16
    $downloadsHtml = Add-Indent (New-DownloadsPanel -AllFiles $allFiles -DownloadTemplate $downloadTemplate -TeamNames $teamNames) 12

    $updated = Set-GeneratedRegion -Html $html -Marker "meet-grid" -Content $gridHtml -SeasonPath $pagePath
    $updated = Set-GeneratedRegion -Html $updated -Marker "downloads" -Content $downloadsHtml -SeasonPath $pagePath

    # Re-stamp the script tag's ?v= (see $scriptVersion above). Pages that don't
    # load season-dynamic.js are untouched -- the pattern simply doesn't match.
    if ($scriptVersion) {
        $updated = $updated -replace '(season-dynamic\.js)(\?v=[0-9a-fA-F]*)?(?=")', "`$1?v=$scriptVersion"
    }

    if ($hpFile -and -not $highPoint) {
        # Unparseable HiPoint.html: leave the existing panel and pills alone.
    }
    else {
        $hpHtml = if ($highPoint) { Add-Indent (New-HighPointPanel $highPoint) 12 } else { "            <p>High Point standings have not been posted yet.</p>" }
        $updated = Set-GeneratedRegion -Html $updated -Marker "hipoint" -Content $hpHtml -SeasonPath $pagePath -Optional
        $meetCount = @($meta.meets).Count
        $statsHtml = Add-Indent (New-StatsStrip -MeetCount $meetCount -HighPoint $highPoint) 8
        $updated = Set-GeneratedRegion -Html $updated -Marker "stats" -Content $statsHtml -SeasonPath $pagePath -Optional
    }

    $summary = "$($meta.meets.Count) cards, $($allFiles.Count) files"
    if ($updated -eq $html) {
        Write-Host "$s : already up to date ($summary)." -ForegroundColor DarkGray
    }
    elseif ($DryRun) {
        Write-Host "[dry run] $s : would rewrite season.html ($summary)." -ForegroundColor Yellow
    }
    else {
        [System.IO.File]::WriteAllText($pagePath, $updated, $utf8NoBom)
        Write-Host "$s : wrote season.html ($summary)." -ForegroundColor Green
    }
}

if ($script:Warnings.Count -gt 0) {
    Write-Host "`nWarnings ($($script:Warnings.Count)):" -ForegroundColor Yellow
    $script:Warnings | Format-Table -AutoSize -Wrap | Out-String -Width 160 | Write-Host
}
