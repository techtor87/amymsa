# Shared rules for reading a season's files. Dot-sourced by both
# Update-SeasonPage.ps1 (which generates the page) and Import-SeasonMeets.ps1
# (which bootstraps a season's meets.json), so the two can never disagree about
# what a given file is.

# The buckets every file falls into. They are also the Downloads panel's
# categories, in the order the panel lists them.
$script:AllKinds = @("announcement", "heatSheet", "meetEvents", "results", "topTen", "teamTopTimes", "hiPoint", "other")

# Files that exist only to keep an empty folder in git. They are never season
# content, so they are left out of the Downloads panel and cannot be picked up
# as a meet card's "Results" link by the "other" fallback.
function Test-IgnoredFile([string]$Name) {
    return ($Name -ieq ".gitkeep")
}

# The season-root subfolder holding the per-team top-times exports (one file
# per team: BCY.pdf, AACM-TT.TXT). Those names are just a team code, so nothing
# in the name says what the file is -- files in this folder are classified by
# the folder they sit in rather than by Get-FileKind. It is not a meet folder:
# its files only ever populate the Downloads panel's "Team Top Times"
# category, never a meet card.
#
# The match is case-insensitive (PowerShell's -match) because the generator
# also runs on Linux, where the folder name's casing is not forgiven.
function Test-TeamTopTimesFolder([string]$Name) {
    return ($Name -match '^teamtoptimes$')
}

# The team code a TeamTopTimes/ file is named after: the filename without its
# extension and without a trailing "-TT" (SEWY-TT.TXT -> SEWY), upper-cased for
# the lookup in team-codes.json. A file named after the team rather than the
# code (a few of the oldest seasons do that) simply never matches.
# Mirrored by teamCode() in season-dynamic.js.
function Get-TeamCode([string]$Name) {
    $stem = [System.IO.Path]::GetFileNameWithoutExtension($Name)
    return ($stem -replace '-TT$', '').ToUpperInvariant()
}

# The label a Team Top Times link carries: "<team name> (<CODE>)" when the code
# is in the map, otherwise $null so the caller falls back to the plain filename
# label -- an unmapped code keeps the label it has today. $Names is the "teams"
# object out of team-codes.json.
#
# The name is hand-written in that file and goes straight into the page, so it
# is escaped here exactly as ConvertTo-DownloadLabel escapes a filename (and as
# esc() does on the browser side). Without this a team name containing "&"
# would emit invalid markup, and the two renderers would stop agreeing.
function Get-TeamTopTimesLabel([string]$Name, $Names) {
    $code = Get-TeamCode $Name
    if ($Names -and $Names.PSObject.Properties.Name -contains $code) {
        $label = "$($Names.$code) ($code)"
        return ($label -replace '&', '&amp;' -replace '<', '&lt;' -replace '>', '&gt;')
    }
    return $null
}

# Season-root files that are never Downloads content. TeamTopTimes.html is the
# hand-maintained index of the TeamTopTimes/ folder; the panel lists that
# folder's files one by one instead, and the page's own extensionless URL
# collides with the folder (see the note in ConvertTo-Href).
function Test-NonContentSeasonFile([string]$Name) {
    return ($Name -ieq "season.html" -or $Name -ieq "meets.json" -or $Name -ieq "TeamTopTimes.html")
}

# Classify a file -- in a meet folder or at the season root -- by its name.
# These rules were derived from, and checked against, how the existing
# hand-maintained season pages already categorise every file in every season.
# Matching is case-insensitive: S2026-2027 uses lowercase "results_*.pdf"
# while every other season uses "Results_*.pdf".
#
# "other" is the catch-all, and deliberately so: the pre-2021 seasons' meet
# results are one-off names like SewySept04.html, and the existing pages list
# those under "Other Files". Meet-card links handle them separately -- see the
# results fallback in New-MeetCard.
function Get-FileKind([string]$Name) {
    if ($Name -match '^heat[_ -]?sheet') { return "heatSheet" }
    # Team Lite was the Team Rep meet-file format before Meet Events zips.
    if ($Name -match '^meet[_ -]?events' -or $Name -match '^team[_ ]?lite[_ ]?meet') { return "meetEvents" }
    if ($Name -match 'announcement') { return "announcement" }
    if ($Name -match '^top[_ ]?(times|10swims|tentimes)' -or $Name -match '^TT-') { return "topTen" }
    if ($Name -match '^teamtoptimes') { return "teamTopTimes" }
    # "<CODE>-TT.TXT" is the per-team top-times naming. Nearly all of these sit
    # in the season's TeamTopTimes/ folder and are classified by that folder, but
    # a few seasons have one loose at the season root (S2011-2012/JOHN-TT.TXT),
    # and by name alone those used to fall through to "other".
    if ([System.IO.Path]::GetFileNameWithoutExtension($Name) -match '-TT$') { return "teamTopTimes" }
    if ($Name -match '^hipoint') { return "hiPoint" }
    if ($Name -match '^results?[_ -]') { return "results" }
    return "other"
}

# Revision number from a trailing _rN, or $null when the file carries no
# revision marker (e.g. Heat_Sheet_Championships_2026_04_11_Final.pdf, or any
# pre-2021 results file).
function Get-Revision([string]$Name) {
    $stem = [System.IO.Path]::GetFileNameWithoutExtension($Name)
    if ($stem -match '_r(\d+)$') { return [int]$Matches[1] }
    return $null
}

function New-EmptyKindMap {
    $map = @{}
    foreach ($k in $script:AllKinds) { $map[$k] = @() }
    return $map
}

# The files a meet card could link as "Results": the folder's Results_* files,
# or -- when it has none -- whatever else is in the folder.
function Get-ResultsCandidates([hashtable]$FilesByKind) {
    $candidates = @($FilesByKind["results"])
    if ($candidates.Count -eq 0) { $candidates = @($FilesByKind["other"]) }
    return $candidates
}

# Which of several candidates a card links: highest revision wins, then the
# shorter name (so _r0 beats _r00), then alphabetical. Pure -- the generator
# wraps this to report ties; the importer calls it to work out whether a card's
# existing link needs pinning in meets.json.
function Select-NewestFile($Files) {
    $list = @($Files)
    if ($list.Count -le 1) { return $list | Select-Object -First 1 }
    return ($list | Sort-Object `
        @{ Expression = { $r = Get-Revision $_.Name; if ($null -eq $r) { -1 } else { $r } }; Descending = $true }, `
        @{ Expression = { $_.Name.Length } }, `
        @{ Expression = { $_.Name } })[0]
}

# The labels the generator puts on each kind of file link. Shared so the
# importer can tell when a card's existing label is hand-written and therefore
# has to be preserved in meets.json rather than regenerated.
function Get-ResultsLabel([string]$Name) {
    $rev = Get-Revision $Name
    if ($rev -and $rev -gt 0) { return "Results r$rev" }
    return "Results"
}

function Get-MeetEventsLabel([string]$Name, [int]$Count) {
    if ($Count -gt 1) { return "Team Rep Meet File ($([System.IO.Path]::GetFileNameWithoutExtension($Name)))" }
    return "Team Rep Meet File"
}

# True when candidates cannot be ranked by revision at all -- typically a
# Championships folder holding both the results and a separate team-scores file.
# Which one the card links then has to be stated in meets.json rather than left
# to a tie-break.
function Test-ResultsAmbiguous($Candidates) {
    $list = @($Candidates)
    if ($list.Count -lt 2) { return $false }
    foreach ($f in $list) {
        if ($null -ne (Get-Revision $f.Name)) { return $false }
    }
    return $true
}

function Get-AnnouncementLabel([string]$Name) {
    return "Meet Announcement"
}

function Get-HeatSheetLabel([string]$Name) {
    $rev = Get-Revision $Name
    if ($rev -and $rev -gt 0) { return "Heat Sheet r$rev" }
    return "Heat Sheet"
}
