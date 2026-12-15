<?php
// Newsletter archive: /newsletters. Lists every file in the newsletters/
// folder, titled and dated from its file name (see amy_newsletter_info in
// lib/amymsa.php). To publish a newsletter, upload it there named like
// 2027_01_Newsletter.pdf -- nothing else needs editing. A file whose name
// doesn't follow the pattern gets its title and date from
// newsletters/titles.json.
//
// /newsletters.php?format=json returns the same list for the nav menu
// (header.js, via site-data.js).
require __DIR__ . '/lib/amymsa.php';

$items = amy_newsletters();

if (($_GET['format'] ?? '') === 'json') {
    header('Content-Type: application/json; charset=utf-8');
    header('Cache-Control: no-cache');
    echo json_encode(array_map(fn($n) => ['date' => $n['date'], 'href' => $n['href'], 'label' => $n['title']], $items),
        JSON_UNESCAPED_SLASHES | JSON_UNESCAPED_UNICODE);
    exit;
}

$byYear = [];
foreach ($items as $n) {
    $byYear[substr($n['date'], 0, 4)][] = $n;
}
krsort($byYear, SORT_STRING);

header('Content-Type: text/html; charset=utf-8');
?>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>AMYMSA Newsletters</title>
<meta name="description" content="Archive of AMYMSA newsletters, grouped by year.">
<link rel="stylesheet" href="/style.css">
<script src="/site-data.js" defer></script>
<script src="/header.js" defer></script>
</head>
<body>
<?= amy_header() ?>
<div class="page-content">
<h1>AMYMSA Newsletters</h1>
<p>All newsletters, grouped by year (newest first).</p>
<?php foreach ($byYear as $year => $list): ?>
        <h2><?= amy_esc((string)$year) ?></h2>
        <ul>
<?php foreach ($list as $n): ?>
            <li><a href="<?= amy_esc($n['href']) ?>"><?= amy_esc($n['title']) ?></a></li>
<?php endforeach; ?>
        </ul>
<?php endforeach; ?>
</div>
</body>
</html>
