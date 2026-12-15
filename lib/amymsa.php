<?php
// AMYMSA site library: everything the pages need to know about seasons, meet
// files, High Point standings and newsletters, read straight off the disk at
// request time. Nothing here is generated ahead of time, so dropping a file
// into a folder (or editing a meets.json) shows up on the next page load.
//
// This file replaces tools/SeasonFiles.ps1, tools/Update-SeasonPage.ps1,
// season-dynamic.js, season-files.php, upcoming-meets.js and latest-news.js.
// The rules below are ported from them unchanged unless a comment says
// otherwise, so a page renders the same links it did when it was generated.
//
// Requires PHP 8.0+ (str_starts_with etc.); the host runs 8.3.

declare(strict_types=1);

date_default_timezone_set('America/New_York');

const AMY_ROOT = __DIR__ . '/..';
const AMY_EARLIEST_SEASON = 1999;
const AMY_SEASON_START_MONTH = 9;   // seasons run September -> spring
const AMY_NEWS_WINDOW_DAYS = 14;    // how long an automatic news item stays up

// The buckets every file falls into, in the order the Downloads panel lists them.
const AMY_DOWNLOAD_CATEGORIES = [
    'announcement' => 'Announcements',
    'heatSheet'    => 'Heat Sheets',
    'meetEvents'   => 'Meet Event Files (Team Rep)',
    'results'      => 'Meet Results',
    'topTen'       => 'Top Ten Times',
    'teamTopTimes' => 'Team Top Times',
    'hiPoint'      => 'High Point',
    'other'        => 'Other Files',
];

// ---------------------------------------------------------------------------
// Small helpers
// ---------------------------------------------------------------------------

function amy_esc(?string $s): string
{
    return htmlspecialchars((string)$s, ENT_QUOTES | ENT_HTML5, 'UTF-8');
}

// Escapes only what the old generator escaped in labels (& < >), so text that
// already holds an entity from a hand-written source is not double-escaped.
function amy_esc_label(string $s): string
{
    return str_replace(['&', '<', '>'], ['&amp;', '&lt;', '&gt;'], $s);
}

function amy_plural(int $n, string $word): string
{
    return $n . ' ' . $word . ($n === 1 ? '' : 's');
}

// A link to a site file: each path segment percent-encoded, and ".html"
// dropped because .htaccess serves /x from x.html.
function amy_href(string $path): string
{
    $path = preg_replace('/\.html$/i', '', $path);
    $parts = array_map(fn($seg) => $seg === '..' || $seg === '.' ? $seg : rawurlencode($seg), explode('/', $path));
    return amy_esc(implode('/', $parts));
}

function amy_stem(string $name): string
{
    $dot = strrpos($name, '.');
    return $dot === false ? $name : substr($name, 0, $dot);
}

function amy_read_json(string $path): ?array
{
    if (!is_file($path)) {
        return null;
    }
    $data = json_decode((string)file_get_contents($path), true);
    return is_array($data) ? $data : null;
}

function amy_today(): string
{
    return date('Y-m-d');
}

function amy_long_date(string $iso): string
{
    $t = strtotime($iso . ' 00:00:00');
    return $t === false ? $iso : date('F j, Y', $t);
}

// ---------------------------------------------------------------------------
// Seasons
// ---------------------------------------------------------------------------

function amy_current_season_start(?string $today = null): int
{
    $t = strtotime(($today ?? amy_today()) . ' 00:00:00');
    $y = (int)date('Y', $t);
    return ((int)date('n', $t) >= AMY_SEASON_START_MONTH) ? $y : $y - 1;
}

function amy_season_name(int $startYear): string
{
    return 'S' . $startYear . '-' . ($startYear + 1);
}

function amy_season_label(string $season): string
{
    return substr($season, 1);
}

function amy_season_start_year(string $season): int
{
    return (int)substr($season, 1, 4);
}

function amy_season_url(string $season): string
{
    return '/Results/' . $season . '/season';
}

function amy_valid_season(string $season): bool
{
    return (bool)preg_match('/^S\d{4}-\d{4}$/', $season)
        && is_dir(AMY_ROOT . '/Results/' . $season);
}

// Every season folder on disk, newest first.
function amy_seasons(): array
{
    $out = [];
    foreach (scandir(AMY_ROOT . '/Results') ?: [] as $name) {
        if (preg_match('/^S\d{4}-\d{4}$/', $name) && is_dir(AMY_ROOT . '/Results/' . $name)) {
            $out[] = $name;
        }
    }
    rsort($out, SORT_STRING);
    return $out;
}

// ---------------------------------------------------------------------------
// File classification (was tools/SeasonFiles.ps1)
// ---------------------------------------------------------------------------

function amy_file_kind(string $name): string
{
    if (preg_match('/^heat[_ -]?sheet/i', $name)) return 'heatSheet';
    // Team Lite was the Team Rep meet-file format before Meet Events zips.
    if (preg_match('/^meet[_ -]?events/i', $name) || preg_match('/^team[_ ]?lite[_ ]?meet/i', $name)) return 'meetEvents';
    if (preg_match('/announcement/i', $name)) return 'announcement';
    if (preg_match('/^top[_ ]?(times|10swims|tentimes)/i', $name) || preg_match('/^TT-/i', $name)) return 'topTen';
    if (preg_match('/^teamtoptimes/i', $name)) return 'teamTopTimes';
    // "<CODE>-TT.TXT", the per-team top-times naming, when it sits loose at a season root.
    if (preg_match('/-TT$/i', amy_stem($name))) return 'teamTopTimes';
    if (preg_match('/^hipoint/i', $name)) return 'hiPoint';
    if (preg_match('/^results?[_ -]/i', $name)) return 'results';
    return 'other';
}

// Revision from a trailing _rN, or null when the file has none.
function amy_revision(string $name): ?int
{
    return preg_match('/_r(\d+)$/', amy_stem($name), $m) ? (int)$m[1] : null;
}

// Highest revision wins, then the shorter name (_r0 beats _r00), then alphabetical.
function amy_select_newest(array $names): ?string
{
    if (!$names) {
        return null;
    }
    usort($names, function ($a, $b) {
        $ra = amy_revision($a) ?? -1;
        $rb = amy_revision($b) ?? -1;
        if ($ra !== $rb) return $rb <=> $ra;
        if (strlen($a) !== strlen($b)) return strlen($a) <=> strlen($b);
        return strcmp($a, $b);
    });
    return $names[0];
}

// Files that are never season content: dot files, git placeholders, Windows
// thumbnails, and the site's own per-season files (meets.json, and anything
// starting with "_", e.g. _notes.html / _hipoint.html).
function amy_ignored_file(string $name): bool
{
    return $name === '' || $name[0] === '.' || $name[0] === '_'
        || strcasecmp($name, 'Thumbs.db') === 0
        || strcasecmp($name, 'meets.json') === 0
        || strcasecmp($name, 'season.html') === 0          // retired generated page
        || strcasecmp($name, 'TeamTopTimes.html') === 0;    // its URL collides with the TeamTopTimes/ folder
}

function amy_list_files(string $dir): array
{
    $out = [];
    foreach (scandir($dir) ?: [] as $name) {
        if (!amy_ignored_file($name) && is_file($dir . '/' . $name)) {
            $out[] = $name;
        }
    }
    return $out;
}

// Every file of a season, one level into its dated meet folders and its
// TeamTopTimes folder. Each entry: name, path (relative to the season
// folder), kind, folder ('' for the season root), mtime.
function amy_season_files(string $season): array
{
    $dir = AMY_ROOT . '/Results/' . $season;
    $files = [];
    foreach (amy_list_files($dir) as $name) {
        $files[] = ['name' => $name, 'path' => $name, 'kind' => amy_file_kind($name), 'folder' => ''];
    }
    foreach (scandir($dir) ?: [] as $sub) {
        if ($sub[0] === '.' || !is_dir("$dir/$sub")) continue;
        $isMeet = (bool)preg_match('/^\d{4}-\d{2}-\d{2}_/', $sub);
        $isTeamTopTimes = (bool)preg_match('/^teamtoptimes$/i', $sub);
        if (!$isMeet && !$isTeamTopTimes) continue;
        foreach (amy_list_files("$dir/$sub") as $name) {
            $files[] = [
                'name' => $name,
                'path' => "$sub/$name",
                // TeamTopTimes files are bare team codes; classified by their folder.
                'kind' => $isTeamTopTimes ? 'teamTopTimes' : amy_file_kind($name),
                'folder' => $isMeet ? $sub : '',
            ];
        }
    }
    return $files;
}

// meet folder => kind => [file names]
function amy_files_by_folder(array $files): array
{
    $out = [];
    foreach ($files as $f) {
        if ($f['folder'] === '') continue;
        $out[$f['folder']][$f['kind']][] = $f['name'];
    }
    return $out;
}

function amy_meets(string $season): ?array
{
    return amy_read_json(AMY_ROOT . '/Results/' . $season . '/meets.json');
}

function amy_team_names(): array
{
    static $names = null;
    if ($names === null) {
        $data = amy_read_json(AMY_ROOT . '/team-codes.json');
        $names = is_array($data['teams'] ?? null) ? $data['teams'] : [];
    }
    return $names;
}

function amy_team_code(string $name): string
{
    return strtoupper(preg_replace('/-TT$/i', '', amy_stem($name)));
}

function amy_download_label(array $f): string
{
    if ($f['kind'] === 'teamTopTimes') {
        $code = amy_team_code($f['name']);
        $names = amy_team_names();
        if (isset($names[$code])) {
            return amy_esc_label($names[$code] . ' (' . $code . ')');
        }
    }
    return amy_esc_label(str_replace('_', ' ', amy_stem($f['name'])));
}

// ---------------------------------------------------------------------------
// Meet cards (was New-MeetCard in Update-SeasonPage.ps1)
// ---------------------------------------------------------------------------

function amy_target_attr(?string $t): string
{
    // target="top" (no underscore) is a named window, not _top. Some older
    // cards deliberately have no target, so "" stays empty.
    return ($t === null || $t === '') ? '' : ' target="' . amy_esc($t) . '"';
}

function amy_results_label(string $name): string
{
    $r = amy_revision($name);
    return ($r !== null && $r > 0) ? "Results r$r" : 'Results';
}

function amy_heat_sheet_label(string $name): string
{
    $r = amy_revision($name);
    return ($r !== null && $r > 0) ? "Heat Sheet r$r" : 'Heat Sheet';
}

// Seasons from this one on name their results Results_*.pdf. Before it,
// results had one-off names (SewySept04.html), so a meet folder with no
// Results_* file treats its other files as the results.
const AMY_RESULTS_PREFIX_FROM = 2021;

// The files a card may link as Results.
function amy_results_candidates(array $byKind, ?string $season = null): array
{
    $results = $byKind['results'] ?? [];
    if ($results || ($season !== null && amy_season_start_year($season) >= AMY_RESULTS_PREFIX_FROM)) {
        return $results;
    }
    return $byKind['other'] ?? [];
}

// The links a meet card carries, in order. Each: href (relative to the
// season folder, already escaped), label, target attribute, note, kind.
function amy_card_links(array $meet, array $byKind, array $seasonCardLinks, ?string $defaultTarget, ?string $season = null): array
{
    $folder = $meet['folder'] ?? null;
    $target = array_key_exists('linkTarget', $meet) ? $meet['linkTarget'] : $defaultTarget;
    $targetAttr = amy_target_attr($target);
    $cardLinks = array_values(array_filter($meet['cardLinks'] ?? [])) ?: $seasonCardLinks;

    // Heat sheets show until results are posted.
    $resultsPosted = count(amy_results_candidates($byKind, $season)) > 0;
    $heatSheetListed = in_array('heatSheet', $cardLinks, true);

    $links = [];
    foreach ($cardLinks as $kind) {
        $candidates = $byKind[$kind] ?? [];
        if ($kind === 'results') {
            $candidates = amy_results_candidates($byKind, $season);
            if (!$candidates && !$heatSheetListed) {
                $candidates = $byKind['heatSheet'] ?? [];
                $kind = 'heatSheet';
            }
        }
        if ($kind === 'heatSheet' && $resultsPosted) continue;
        if (!$candidates) continue;

        $mk = fn($name, $label, $note = '') => [
            'href' => amy_href("$folder/$name"), 'label' => $label,
            'target' => $targetAttr, 'note' => $note, 'kind' => $kind, 'file' => $name,
        ];

        switch ($kind) {
            case 'results':
                $file = null;
                if (!empty($meet['resultsFile']) && in_array($meet['resultsFile'], $candidates, true)) {
                    $file = $meet['resultsFile'];
                }
                $file ??= amy_select_newest($candidates);
                $links[] = $mk($file, $meet['resultsLabel'] ?? '' ?: amy_results_label($file), $meet['resultsNote'] ?? '');
                break;
            case 'meetEvents':
                sort($candidates, SORT_STRING);
                foreach ($candidates as $name) {
                    $label = $meet['meetEventsLabel'] ?? '' ?: (count($candidates) > 1
                        ? 'Team Rep Meet File (' . amy_stem($name) . ')' : 'Team Rep Meet File');
                    $links[] = $mk($name, $label);
                }
                break;
            case 'announcement':
                sort($candidates, SORT_STRING);
                foreach ($candidates as $name) {
                    $links[] = $mk($name, 'Meet Announcement');
                }
                break;
            case 'heatSheet':
                $file = amy_select_newest($candidates);
                $links[] = $mk($file, amy_heat_sheet_label($file));
                break;
        }
    }

    // Hand-written links go back in at the slot they were written in.
    foreach ($meet['extraLinks'] ?? [] as $extra) {
        if (!$extra) continue;
        $t = array_key_exists('target', $extra) ? $extra['target'] : $target;
        $link = [
            'href' => (string)($extra['href'] ?? ''), 'label' => (string)($extra['label'] ?? ''),
            'target' => amy_target_attr($t), 'note' => (string)($extra['note'] ?? ''), 'kind' => 'extra', 'file' => null,
        ];
        $at = $extra['at'] ?? null;
        if (is_int($at) && $at >= 0 && $at < count($links)) {
            array_splice($links, $at, 0, [$link]);
        } else {
            $links[] = $link;
        }
    }
    return $links;
}

function amy_meet_deadline(array $meet): ?string
{
    if (!empty($meet['deadline'])) return $meet['deadline'];
    if (!empty($meet['start'])) return date('Y-m-d', strtotime($meet['start'] . ' -7 days'));
    return null;
}

// One season's meets, each with its card links worked out.
function amy_season_meets(string $season, ?array $files = null): array
{
    $meta = amy_meets($season);
    if (!$meta) return [];
    $files ??= amy_season_files($season);
    $byFolder = amy_files_by_folder($files);
    $cardLinks = array_values(array_filter($meta['cardLinks'] ?? [])) ?: ['announcement', 'results', 'meetEvents'];
    $defaultTarget = array_key_exists('defaultLinkTarget', $meta) ? $meta['defaultLinkTarget'] : 'top';
    $out = [];
    foreach ($meta['meets'] ?? [] as $meet) {
        $folder = $meet['folder'] ?? null;
        $byKind = ($folder && isset($byFolder[$folder])) ? $byFolder[$folder] : [];
        $meet['links'] = amy_card_links($meet, $byKind, $cardLinks, $defaultTarget, $season);
        $meet['byKind'] = $byKind;
        $meet['season'] = $season;
        $out[] = $meet;
    }
    return $out;
}

function amy_render_meet_card(array $meet): string
{
    $attrs = '';
    if (!empty($meet['folder'])) $attrs .= ' data-folder="' . amy_esc($meet['folder']) . '"';
    if (!empty($meet['start'])) $attrs .= ' data-start="' . amy_esc($meet['start']) . '"';
    if (!empty($meet['end'])) $attrs .= ' data-end="' . amy_esc($meet['end']) . '"';
    if ($d = amy_meet_deadline($meet)) $attrs .= ' data-deadline="' . amy_esc($d) . '"';
    // dateText, location, director, schedule and sublines are hand-written
    // HTML in meets.json and go in as written.
    $h = "<article class=\"meet-card\"$attrs>\n";
    $h .= '    <div class="meet-card-date">' . ($meet['dateText'] ?? '') . "</div>\n";
    $h .= '    <h3 class="meet-card-location">' . ($meet['location'] ?? '') . "</h3>\n";
    foreach ($meet['sublines'] ?? [] as $s) {
        if ($s) $h .= "    <div class=\"meet-card-subline\">$s</div>\n";
    }
    if (!empty($meet['director'])) {
        $h .= '    <p class="meet-card-meta"><strong>Meet Director:</strong> ' . $meet['director'] . "</p>\n";
    }
    if (!empty($meet['schedule'])) {
        $h .= '    <div class="meet-card-tags"><span class="badge">Schedule: ' . $meet['schedule'] . "</span></div>\n";
    }
    if ($meet['links']) {
        $h .= "    <div class=\"meet-card-links\">\n";
        foreach ($meet['links'] as $l) {
            $h .= '        <a href="' . $l['href'] . '"' . $l['target'] . '>' . $l['label'] . '</a>' . $l['note'] . "\n";
        }
        $h .= "    </div>\n";
    }
    return $h . "</article>\n";
}

// ---------------------------------------------------------------------------
// Downloads panel
// ---------------------------------------------------------------------------

function amy_render_downloads(array $files): string
{
    $h = '';
    foreach (AMY_DOWNLOAD_CATEGORIES as $kind => $title) {
        $list = array_values(array_filter($files, fn($f) => $f['kind'] === $kind));
        if (!$list) continue;
        usort($list, fn($a, $b) => strcmp($a['name'], $b['name']) ?: strcmp($a['path'], $b['path']));
        $h .= "<details class=\"dl-category\" open>\n    <summary>$title (" . count($list) . ")</summary>\n    <ul class=\"downloads-list\">\n";
        foreach ($list as $f) {
            $h .= '        <li><a href="' . amy_href($f['path']) . '">' . amy_download_label($f) . "</a></li>\n";
        }
        $h .= "    </ul>\n</details>\n";
    }
    return $h;
}

// ---------------------------------------------------------------------------
// High Point standings (the meet software's HiPoint.html export)
// ---------------------------------------------------------------------------

function amy_read_hipoint(string $season): ?array
{
    $dir = AMY_ROOT . '/Results/' . $season;
    $path = null;
    foreach (scandir($dir) ?: [] as $name) {
        if (strcasecmp($name, 'HiPoint.html') === 0) $path = "$dir/$name";
    }
    if (!$path) return null;
    $html = str_replace("\r\n", "\n", (string)file_get_contents($path));
    $updated = preg_match('/UPDATED\s+([A-Za-z]+\s+\d{1,2},\s+\d{4})/i', $html, $um) ? $um[1] : null;
    $groups = [];
    preg_match_all('/(Female|Male)\s+Age\s+Group\s*=\s*([^\r\n<]+?)\s*<table.*?<\/table>/is', $html, $ms, PREG_SET_ORDER);
    foreach ($ms as $m) {
        $table = $m[0];
        if (!preg_match('/<tbody>(.*?)<\/tbody>/is', $table, $body)) continue;
        preg_match_all('/<th\b[^>]*>(.*?)<\/th>/is', $table, $th);
        $rows = [];
        preg_match_all('/<tr\b[^>]*>(.*?)<\/tr>/is', $body[1], $trs);
        foreach ($trs[1] as $tr) {
            preg_match_all('/<td\b[^>]*>(.*?)<\/td>/is', $tr, $td);
            $rows[] = array_map('trim', $td[1]);
        }
        $groups[] = [
            'gender' => ucfirst(strtolower($m[1])),
            'age' => trim($m[2]),
            'headers' => array_map('trim', $th[1]),
            'rows' => $rows,
        ];
    }
    return $groups ? ['updated' => $updated, 'groups' => $groups] : null;
}

function amy_render_hipoint(array $hp): string
{
    $out = [];
    if ($hp['updated']) $out[] = '<p>Updated: ' . $hp['updated'] . '</p>';
    $genders = array_values(array_unique(array_column($hp['groups'], 'gender')));
    foreach ($genders as $gender) {
        $groups = array_values(array_filter($hp['groups'], fn($g) => $g['gender'] === $gender));
        $swimmers = array_sum(array_map(fn($g) => count($g['rows']), $groups));
        $out[] = '<details class="hp-gender-group" open>';
        $out[] = "    <summary>$gender Age Groups (" . amy_plural(count($groups), 'group') . ', ' . amy_plural($swimmers, 'swimmer') . ')</summary>';
        $out[] = '    <div class="hp-gender-body">';
        foreach ($groups as $g) {
            $out[] = '        <details class="hp-age-group">';
            $out[] = '            <summary>Ages ' . $g['age'] . ' (' . amy_plural(count($g['rows']), 'swimmer') . ')</summary>';
            $out[] = '            <table class="season-table">';
            $out[] = '                <thead>';
            $out[] = '                    <tr>';
            foreach ($g['headers'] as $th) $out[] = "                        <th>$th</th>";
            $out[] = '                    </tr>';
            $out[] = '                </thead>';
            $out[] = '                <tbody>';
            foreach ($g['rows'] as $row) {
                $out[] = '                    <tr>';
                foreach ($row as $cell) $out[] = "                        <td>$cell</td>";
                $out[] = '                    </tr>';
            }
            $out[] = '                </tbody>';
            $out[] = '            </table>';
            $out[] = '        </details>';
        }
        $out[] = '    </div>';
        $out[] = '</details>';
    }
    return implode("\n", $out) . "\n";
}

// Group / swimmer totals for the stats pill: from the parsed export, or
// counted off an archived panel (_hipoint.html) by its "(N swimmers)" labels.
function amy_hipoint_totals(?array $hp, ?string $archiveHtml): ?array
{
    if ($hp) {
        return [count($hp['groups']), array_sum(array_map(fn($g) => count($g['rows']), $hp['groups']))];
    }
    if ($archiveHtml !== null && preg_match_all('/<details class="hp-age-group">\s*<summary>[^<]*?\((\d+) swimmers?\)<\/summary>/', $archiveHtml, $m)) {
        return [count($m[1]), array_sum(array_map('intval', $m[1]))];
    }
    return null;
}

// ---------------------------------------------------------------------------
// Newsletters (files in /newsletters, titled from their names)
// ---------------------------------------------------------------------------

// Title and sort date from a newsletter's file name:
//   2026_12_Newsletter.pdf              -> December 2026 Newsletter, 2026-12-01
//   2022_03.pdf                         -> March 2022 Newsletter, 2022-03-01
//   2025_01_Newsletter_Part_2.pdf       -> January 2025 Newsletter (Part 2)
//   2025_Championship_Newsletter.pdf    -> 2025 Championship Newsletter, 2025-04-15
// Anything else needs an entry in newsletters/titles.json (or falls back to
// its file name, dated January 1 of the year it starts with).
function amy_newsletter_info(string $file, array $overrides): array
{
    $stem = amy_stem($file);
    $o = $overrides[$file] ?? [];
    $title = null;
    $date = null;
    $parsed = true;
    $part = preg_match('/_Part_(\d+)$/i', $stem, $pm) ? (int)$pm[1] : null;
    $base = preg_replace('/_Part_\d+$/i', '', $stem);
    if (preg_match('/^(\d{4})_(\d{2})(?:_Newsletter)?$/i', $base, $m) && (int)$m[2] >= 1 && (int)$m[2] <= 12) {
        $title = date('F', mktime(0, 0, 0, (int)$m[2], 1, 2000)) . " $m[1] Newsletter";
        $date = "$m[1]-$m[2]-01";
    } elseif (preg_match('/^(\d{4})_Championship_Newsletter$/i', $base, $m)) {
        $title = "$m[1] Championship Newsletter";
        $date = date('Y-m-d', strtotime("$m[1]-04-15 +" . (($part ?? 1) - 1) * 5 . ' days'));
    }
    if ($title !== null && $part !== null) {
        $title .= " (Part $part)";
    }
    if ($title === null) {
        $parsed = false;
        $title = str_replace('_', ' ', $stem);
        $date = preg_match('/^(\d{4})/', $stem, $ym) ? "$ym[1]-01-01" : '1970-01-01';
    }
    return [
        'file' => $file,
        'title' => $o['title'] ?? $title,
        'date' => $o['date'] ?? $date,
        'href' => '/newsletters/' . rawurlencode($file),
        'matched' => $parsed || isset($o['title']),
    ];
}

// Every newsletter, newest first.
function amy_newsletters(): array
{
    $dir = AMY_ROOT . '/newsletters';
    $overrides = amy_read_json("$dir/titles.json") ?? [];
    unset($overrides['_comment']);
    $out = [];
    foreach (scandir($dir) ?: [] as $name) {
        if ($name[0] === '.' || $name[0] === '_' || !is_file("$dir/$name")) continue;
        if (!preg_match('/\.(pdf|png|jpe?g|gif|docx?|html?)$/i', $name)) continue;
        if (!empty($overrides[$name]['hidden'])) continue;
        $out[] = amy_newsletter_info($name, $overrides);
    }
    usort($out, fn($a, $b) => strcmp($b['date'], $a['date']) ?: strcmp($a['title'], $b['title']));
    return $out;
}

// ---------------------------------------------------------------------------
// Homepage: upcoming meets and latest news
// ---------------------------------------------------------------------------

function amy_dated_meets(string $season): array
{
    if (!amy_valid_season($season)) return [];
    return array_values(array_filter(amy_season_meets($season), fn($m) => !empty($m['start'])));
}

// The Thursday strictly before a date.
function amy_thursday_before(string $iso): string
{
    $t = strtotime($iso . ' 00:00:00');
    do {
        $t = strtotime('-1 day', $t);
    } while ((int)date('N', $t) !== 4);
    return date('Y-m-d', $t);
}

function amy_format_range(string $start, ?string $end): string
{
    $s = strtotime($start);
    if (!$end || $end === $start) return date('F j, Y', $s);
    $e = strtotime($end);
    if (date('Ym', $s) === date('Ym', $e)) return date('F j', $s) . '–' . date('j, Y', $e);
    return date('F j, Y', $s) . ' – ' . date('F j, Y', $e);
}

// Newest heat sheet in a meet folder, or null.
function amy_meet_heat_sheet(array $meet): ?string
{
    return amy_select_newest($meet['byKind']['heatSheet'] ?? []);
}

// Next two meets (today or later), looking into next season when this one runs out.
function amy_upcoming_meets(int $count = 2, ?string $today = null): array
{
    $today ??= amy_today();
    $y = amy_current_season_start($today);
    $out = [];
    foreach ([$y, $y + 1] as $year) {
        $season = amy_season_name($year);
        $meets = array_filter(amy_dated_meets($season), fn($m) => ($m['end'] ?? $m['start']) >= $today);
        usort($meets, fn($a, $b) => strcmp($a['start'], $b['start']));
        $out = array_merge($out, $meets);
        if (count($out) >= $count) break;
    }
    return array_slice($out, 0, $count);
}

// Automatic news: for meets in the current and previous season,
//   - results posted for a meet that ended within the last 14 days, and
//   - a heat sheet posted (results not yet up) for a meet in the next 14 days.
// Driven by the meet's date rather than the file's upload time on purpose:
// a git deploy rewrites every file's modification time, which would make
// every file look newly posted.
function amy_auto_news(?string $today = null): array
{
    $today ??= amy_today();
    $from = date('Y-m-d', strtotime("$today -" . AMY_NEWS_WINDOW_DAYS . ' days'));
    $to = date('Y-m-d', strtotime("$today +" . AMY_NEWS_WINDOW_DAYS . ' days'));
    $y = amy_current_season_start($today);
    $items = [];
    foreach ([$y - 1, $y] as $year) {
        $season = amy_season_name($year);
        foreach (amy_dated_meets($season) as $meet) {
            $end = $meet['end'] ?? $meet['start'];
            $base = '/Results/' . $season . '/';
            $results = null;
            foreach ($meet['links'] as $l) {
                if ($l['kind'] === 'results') { $results = $l; break; }
            }
            $where = strip_tags($meet['location'] ?? 'meet');
            $when = isset($meet['dateText']) ? ' (' . strip_tags($meet['dateText']) . ')' : '';
            if ($results && $meet['start'] <= $today && $end >= $from) {
                $revised = (bool)preg_match('/^results\s+r[1-9]/i', $results['label']);
                $items[] = [
                    'sort' => $end,
                    'html' => 'The results for the ' . amy_esc($where) . ' meet' . amy_esc($when) . ' '
                        . ($revised ? 'have been revised' : 'are now available') . '.<br />'
                        . '<a href="' . $base . $results['href'] . '">' . $results['label'] . '</a>' . $results['note'],
                ];
            } elseif (!$results && $end >= $today && $meet['start'] <= $to && ($hs = amy_meet_heat_sheet($meet))) {
                $rev = amy_revision($hs);
                $items[] = [
                    'sort' => $meet['start'],
                    'html' => 'The heat sheet for the ' . amy_esc($where) . ' meet' . amy_esc($when) . ' '
                        . (($rev ?? 0) > 0 ? 'has been revised' : 'is now available') . '.<br />'
                        . '<a href="' . $base . amy_href($meet['folder'] . '/' . $hs) . '" target="top">' . amy_esc(amy_heat_sheet_label($hs)) . '</a><br />'
                        . 'Corrections must be submitted by 5:00 p.m. on Thursday, ' . amy_esc(amy_long_date(amy_thursday_before($meet['start']))) . '.',
                ];
            }
        }
    }
    usort($items, fn($a, $b) => strcmp($b['sort'], $a['sort']));
    return array_column($items, 'html');
}

// The newest meet with results, this season or last (shown when there is no other news).
function amy_latest_results(?string $today = null): ?array
{
    $today ??= amy_today();
    $y = amy_current_season_start($today);
    foreach ([$y, $y - 1] as $year) {
        $season = amy_season_name($year);
        $best = null;
        foreach (amy_dated_meets($season) as $meet) {
            if ($meet['start'] > $today) continue;
            foreach ($meet['links'] as $l) {
                if ($l['kind'] === 'results' && (!$best || $meet['start'] > $best['meet']['start'])) {
                    $best = ['meet' => $meet, 'link' => $l, 'season' => $season];
                }
            }
        }
        if ($best) return $best;
    }
    return null;
}

// Hand-written announcements from /announcements.json that are live today.
function amy_announcements(?string $today = null): array
{
    $today ??= amy_today();
    $data = amy_read_json(AMY_ROOT . '/announcements.json') ?? [];
    $out = [];
    foreach ($data['announcements'] ?? [] as $a) {
        if (empty($a['html'])) continue;
        $posted = $a['posted'] ?? $today;
        $expires = $a['expires'] ?? date('Y-m-d', strtotime("$posted +" . AMY_NEWS_WINDOW_DAYS . ' days'));
        if ($posted <= $today && $today <= $expires) {
            $out[] = ['sort' => $posted, 'html' => $a['html']];
        }
    }
    usort($out, fn($a, $b) => strcmp($b['sort'], $a['sort']));
    return array_column($out, 'html');
}

// ---------------------------------------------------------------------------
// Shared page chrome
// ---------------------------------------------------------------------------

function amy_header(): string
{
    return (string)file_get_contents(AMY_ROOT . '/header.html');
}

function amy_not_found(string $what): void
{
    http_response_code(404);
    header('Content-Type: text/html; charset=utf-8');
    echo '<!DOCTYPE html><html lang="en"><head><meta charset="utf-8"><title>Not found - AMYMSA</title>'
        . '<link rel="stylesheet" href="/style.css"><script src="/site-data.js" defer></script><script src="/header.js" defer></script></head><body>'
        . amy_header() . '<main class="page-content"><h1>Not found</h1><p>' . amy_esc($what)
        . '</p><p><a href="/results">All seasons &rarr;</a></p></main></body></html>';
    exit;
}
