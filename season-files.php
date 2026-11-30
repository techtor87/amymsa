<?php
// Lists the files of one season for season-dynamic.js (Downloads panel), so the
// page doesn't depend on the web server's directory listings being enabled.
//
//   /season-files.php?season=S2026-2027
//   -> {"files":["HiPoint.html","2026-10-04_Allegheny_College/results_x.pdf", ...]}
//
// Paths are relative to Results/<season>/. Only the season folder itself, its
// dated meet folders (YYYY-MM-DD_*) and its TeamTopTimes folder are read, one
// level deep. Dot files, Thumbs.db, season.html, meets.json and
// TeamTopTimes.html are left out -- TeamTopTimes.html is the hand-maintained
// index of the TeamTopTimes folder, whose files the panel lists one by one.

header('Content-Type: application/json; charset=utf-8');
header('Cache-Control: no-store');

$season = isset($_GET['season']) ? $_GET['season'] : '';
if (!preg_match('/^S\d{4}-\d{4}$/', $season)) {
    http_response_code(400);
    echo '{"error":"bad season"}';
    exit;
}

$dir = __DIR__ . '/Results/' . $season;
if (!is_dir($dir)) {
    http_response_code(404);
    echo '{"error":"no such season"}';
    exit;
}

function visible_files($path) {
    $out = array();
    foreach (scandir($path) as $name) {
        if ($name[0] === '.') { continue; }
        if (strcasecmp($name, 'Thumbs.db') === 0) { continue; }
        if (is_file($path . '/' . $name)) { $out[] = $name; }
    }
    return $out;
}

// Season folder itself. TeamTopTimes.html is skipped: its extensionless URL
// collides with the TeamTopTimes folder next to it, so the panel lists that
// folder's per-team files instead of the index page.
$files = array();
foreach (visible_files($dir) as $name) {
    if (strcasecmp($name, 'season.html') === 0 ||
        strcasecmp($name, 'meets.json') === 0 ||
        strcasecmp($name, 'TeamTopTimes.html') === 0) { continue; }
    $files[] = $name;
}

// Subfolders: the dated meet folders, plus TeamTopTimes (the per-team
// top-times exports). Matched case-insensitively so the casing on disk is what
// gets returned either way.
foreach (scandir($dir) as $sub) {
    if (!is_dir($dir . '/' . $sub)) { continue; }
    $isMeet = preg_match('/^\d{4}-\d{2}-\d{2}_/', $sub);
    $isTeamTopTimes = preg_match('/^teamtoptimes$/i', $sub);
    if (!$isMeet && !$isTeamTopTimes) { continue; }
    foreach (visible_files($dir . '/' . $sub) as $name) {
        $files[] = $sub . '/' . $name;
    }
}

echo json_encode(array('files' => $files));
