<?php
// Results archive: /results. Every season folder under Results/, newest first,
// with every file in it -- read from disk on each request, so a file posted
// to any season shows up here at once.
require __DIR__ . '/lib/amymsa.php';

header('Content-Type: text/html; charset=utf-8');
?>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>AMYMSA Results Archive</title>
<meta name="description" content="Archive of AMYMSA swim meet results, heat sheets, and season standings by season, 1999-2000 through present.">
<link rel="stylesheet" href="/style.css">
<script src="/site-data.js" defer></script>
<script src="/header.js" defer></script>
</head>
<body>
<?= amy_header() ?>
<div class="page-content">
<h1>AMYMSA Results Archive</h1>
<p>Meet results, heat sheets, high point standings, and top-times files for every AMYMSA season on record. Click a season to expand it. Team-by-team raw times files (used to generate these reports) aren't listed individually here - the season files below cover everything most people are looking for. All files are PDF or HTML unless noted.</p>
<?php foreach (amy_seasons() as $i => $season):
    $files = array_values(array_filter(amy_season_files($season), fn($f) => !preg_match('/^teamtoptimes\//i', $f['path'])));
    foreach ($files as &$f) {
        $f['label'] = str_replace('_', ' ', amy_stem($f['name']));
    }
    unset($f);
    usort($files, fn($a, $b) => strcasecmp($a['label'], $b['label']) ?: strcmp($a['path'], $b['path']));
    $label = amy_season_label($season);
?>
        <details<?= $i < 2 ? ' open' : '' ?>>
            <summary><?= amy_esc($label) ?> Season (<?= amy_plural(count($files), 'file') ?>)</summary>
            <p><a href="<?= amy_esc(amy_season_url($season)) ?>">View <?= amy_esc($label) ?> Season Hub (Schedule, High Point &amp; Downloads) &rarr;</a></p>
            <ul>
<?php foreach ($files as $f): ?>
                <li><a href="/Results/<?= $season ?>/<?= amy_href($f['path']) ?>"><?= amy_esc_label($f['label']) ?></a></li>
<?php endforeach; ?>
            </ul>
        </details>
<?php endforeach; ?>
</div>
</body>
</html>
