<?php
// One season's page: /Results/S2026-2027/season (rewritten here by .htaccess).
// Built from the season folder on every request:
//   meet cards        Results/<S>/meets.json + the files in each meet folder
//   schedule notes    Results/<S>/_notes.html  (footnotes, event table; hand-written)
//   High Point        Results/<S>/HiPoint.html (the meet software's export), or
//                     Results/<S>/_hipoint.html for older seasons with no export
//   Downloads         every file in the season folder
// Links on the page are relative to the season folder, as they always were.

require __DIR__ . '/lib/amymsa.php';

$season = (string)($_GET['season'] ?? '');
if (!amy_valid_season($season)) {
    amy_not_found('There is no ' . ($season ?: 'such') . ' season on file.');
}

$dir = AMY_ROOT . '/Results/' . $season;
$label = amy_season_label($season);
$files = amy_season_files($season);
$meta = amy_meets($season);
$meets = $meta ? amy_season_meets($season, $files) : [];
$notes = is_file("$dir/_notes.html") ? (string)file_get_contents("$dir/_notes.html") : '';
$hp = amy_read_hipoint($season);
$hpArchive = (!$hp && is_file("$dir/_hipoint.html")) ? (string)file_get_contents("$dir/_hipoint.html") : null;
$hpTotals = amy_hipoint_totals($hp, $hpArchive);

$scheduleAvailable = $meta !== null;
$hpAvailable = $hp || $hpArchive !== null;

header('Content-Type: text/html; charset=utf-8');
?>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>AMYMSA - <?= amy_esc($label) ?> Season</title>
<meta name="description" content="<?= amy_esc($label) ?> AMYMSA season: meet schedule and results, High Point standings, and downloadable files.">
<link rel="stylesheet" href="/style.css">
<script src="/site-data.js" defer></script>
<script src="/header.js" defer></script>
<script src="/season-tabs.js" defer></script>
</head>
<body>
<?= amy_header() ?>
<main class="page-content season-content season-modern">
<h1><?= amy_esc($label) ?> Season</h1>
<?php if ($meta || $hpTotals): ?>
<div class="stats-strip"><?php
    if ($meta) echo '<span class="stat-pill">' . amy_plural(count($meets), 'meet') . ' scheduled</span>';
    if ($hpTotals) echo '<span class="stat-pill">' . amy_plural($hpTotals[0], 'High Point age group') . ' &middot; ' . amy_plural($hpTotals[1], 'swimmer') . '</span>';
?></div>
<?php endif; ?>
<ul class="season-tabs modern-tabs" role="tablist">
<li><button type="button" class="tab-button<?= $scheduleAvailable ? '' : ' tab-unavailable' ?>" id="tab-schedule" aria-controls="panel-schedule" aria-selected="true">Meet Schedule &amp; Results</button></li>
<li><button type="button" class="tab-button<?= $hpAvailable ? '' : ' tab-unavailable' ?>" id="tab-hipoint" aria-controls="panel-hipoint" aria-selected="false">High Point Standings</button></li>
<li><button type="button" class="tab-button" id="tab-downloads" aria-controls="panel-downloads" aria-selected="false">Downloads (All Files)</button></li>
</ul>
<div class="tab-panel modern-panel is-active" id="panel-schedule" role="tabpanel">
<?php if ($scheduleAvailable): ?>
<div class="meet-grid">
<?php foreach ($meets as $meet) echo amy_render_meet_card($meet); ?>
</div>
<?php endif; ?>
<?= $notes ?>
</div>
<div class="tab-panel modern-panel" id="panel-hipoint" role="tabpanel">
<?php
if ($hp) {
    echo amy_render_hipoint($hp);
} elseif ($hpArchive !== null) {
    echo $hpArchive;
} else {
    echo '<p class="tab-unavailable-note">No High Point results are on file for this season.</p>';
}
?>
</div>
<div class="tab-panel modern-panel" id="panel-downloads" role="tabpanel">
<?= amy_render_downloads($files) ?>
</div>
</main>
</body>
</html>
