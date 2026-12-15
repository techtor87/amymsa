<?php
// Site health check: /check. Lists what the old Update-SeasonPage.ps1 used to
// warn about -- things the pages can't fix by themselves because a file is
// misnamed or meets.json disagrees with the folders. Nothing here changes
// any file. Not linked from the site.
require __DIR__ . '/lib/amymsa.php';

$warnings = [];
$add = function (string $where, string $msg) use (&$warnings) { $warnings[] = [$where, $msg]; };
$current = amy_current_season_start();

foreach (amy_seasons() as $season) {
    $meta = amy_meets($season);
    $files = amy_season_files($season);
    $dir = AMY_ROOT . "/Results/$season";
    if (is_file("$dir/meets.json") && $meta === null) {
        $add($season, 'meets.json is not valid JSON, so the meet schedule is not shown.');
        continue;
    }
    if ($meta) {
        $byFolder = amy_files_by_folder($files);
        $used = [];
        foreach ($meta['meets'] ?? [] as $meet) {
            $folder = $meet['folder'] ?? null;
            if (!$folder) continue;
            $used[$folder] = true;
            if (!is_dir("$dir/$folder")) {
                $add($season, "meets.json names folder '$folder', which does not exist; the card has no file links.");
                continue;
            }
            $byKind = $byFolder[$folder] ?? [];
            $cands = amy_results_candidates($byKind, $season);
            if (!empty($meet['resultsFile']) && !in_array($meet['resultsFile'], $cands, true)) {
                $add($season, "$folder: resultsFile '{$meet['resultsFile']}' is not in the folder; linking the newest file instead.");
            }
            foreach (['results' => $cands, 'heat sheet' => $byKind['heatSheet'] ?? []] as $what => $list) {
                if (count($list) < 2 || ($what === 'results' && !empty($meet['resultsFile']))) continue;
                $top = amy_select_newest($list);
                $tied = array_filter($list, fn($n) => amy_revision($n) === amy_revision($top));
                if (count($tied) > 1) {
                    $add($season, "$folder: " . count($tied) . " $what files tie (" . implode(', ', $tied) . "); linking '$top'. Give the newest a higher _rN" . ($what === 'results' ? ', or set resultsFile in meets.json' : '') . '.');
                }
            }
        }
        foreach (array_keys($byFolder) as $folder) {
            if (!isset($used[$folder])) {
                $add($season, "Folder '$folder' has no entry in meets.json; its files appear under Downloads only.");
            }
        }
        // Unrecognized names in this season's and next season's meet folders
        // are usually a typo that keeps a file off its meet card.
        if (amy_season_start_year($season) >= $current) {
            foreach ($files as $f) {
                if ($f['folder'] !== '' && $f['kind'] === 'other') {
                    $add($season, "{$f['path']}: name not recognized (expected Results_…, Heat_Sheet_…, Meet_Events-… or …Announcement…). It is listed under Other Files.");
                }
            }
        }
    }
    foreach (scandir($dir) ?: [] as $n) {
        if (strcasecmp($n, 'HiPoint.html') === 0 && !amy_read_hipoint($season)) {
            $add($season, "$n has no 'Female/Male Age Group = …' tables; the High Point tab can't show it.");
        }
    }
    foreach ($files as $f) {
        if ($f['kind'] === 'teamTopTimes' && preg_match('/^[A-Z0-9]+$/', $code = amy_team_code($f['name']))
            && !isset(amy_team_names()[$code]) && amy_season_start_year($season) >= $current - 1) {
            $add($season, "{$f['path']}: team code $code is not in team-codes.json, so it shows as a bare code.");
        }
    }
}
foreach (amy_newsletters() as $n) {
    if (!$n['matched']) {
        $add('newsletters', "{$n['file']}: name doesn't match a pattern; shown as \"{$n['title']}\" dated {$n['date']}. Rename it or add it to newsletters/titles.json.");
    }
}

header('Content-Type: text/html; charset=utf-8');
header('X-Robots-Tag: noindex');
?>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="robots" content="noindex">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>AMYMSA site check</title>
<link rel="stylesheet" href="/style.css">
</head>
<body>
<div class="page-content">
<h1>Site check</h1>
<p><?= count($warnings) ? count($warnings) . ' thing(s) to look at.' : 'Nothing to fix.' ?> Checked <?= amy_esc(date('F j, Y g:i a')) ?>.</p>
<?php if ($warnings): ?>
<table class="season-table">
<thead><tr><th>Where</th><th>What</th></tr></thead>
<tbody>
<?php foreach ($warnings as [$where, $msg]): ?>
<tr><td><?= amy_esc($where) ?></td><td><?= amy_esc($msg) ?></td></tr>
<?php endforeach; ?>
</tbody>
</table>
<?php endif; ?>
</div>
</body>
</html>
