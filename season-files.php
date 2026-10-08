<?php
// Lists the files of one season for season-dynamic.js (Downloads panel), so the
// page doesn't depend on the web server's directory listings being enabled.
//
//   /season-files.php?season=S2026-2027
//   -> {"files":["HiPoint.html","2026-10-04_Allegheny_College/results_x.pdf", ...]}
//
// Paths are relative to Results/<season>/. Only the season folder itself and its
// dated meet folders (YYYY-MM-DD_*) are read, one level deep. Dot files,
// season.html and meets.json are left out.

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
        if (is_file($path . '/' . $name)) { $out[] = $name; }
    }
    return $out;
}

$files = array();
foreach (visible_files($dir) as $name) {
    if (strcasecmp($name, 'season.html') === 0 || strcasecmp($name, 'meets.json') === 0) { continue; }
    $files[] = $name;
}
foreach (scandir($dir) as $sub) {
    if (!preg_match('/^\d{4}-\d{2}-\d{2}_/', $sub) || !is_dir($dir . '/' . $sub)) { continue; }
    foreach (visible_files($dir . '/' . $sub) as $name) {
        $files[] = $sub . '/' . $name;
    }
}

echo json_encode(array('files' => $files));
