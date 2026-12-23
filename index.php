<?php
// Homepage. Upcoming meets, latest news and the newest newsletters are all
// worked out from the files on each request -- see lib/amymsa.php.
//
// Latest News is made of:
//   1. announcements.json  -- hand-written notes (positive check-in, entry
//                             deadlines...). Each drops off by itself 14 days
//                             after its "posted" date, or on its "expires" date.
//   2. automatic items     -- "results are now available / have been revised"
//                             for meets in the last 14 days, and "the heat sheet
//                             is now available" for meets in the next 14 days.
// When there is neither, it shows the most recent meet with results posted.
require __DIR__ . '/lib/amymsa.php';

$today = amy_today();
$upcoming = amy_upcoming_meets(2, $today);
$news = array_merge(amy_announcements($today), amy_auto_news($today));
$latest = $news ? null : amy_latest_results($today);
$newsletters = array_slice(amy_newsletters(), 0, 2);
$currentSeason = amy_season_name(amy_current_season_start($today));

header('Content-Type: text/html; charset=utf-8');
?>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>AMYMSA - Allegheny Mountain Y Masters Swimming Association</title>
<meta name="description" content="Official site of the Allegheny Mountain YMCA/YWCA Masters Swimming Association (AMYMSA) - meet schedules, results, top ten times, newsletters, and forms for member teams across Pennsylvania, New York, Ohio, West Virginia, and Maryland.">
<link rel="canonical" href="https://amymsa.org/">
<link rel="stylesheet" href="/style.css">
<script src="/site-data.js" defer></script>
<script src="/header.js" defer></script>
</head>
<body>
<?= amy_header() ?>
<main class="page-content">
<center>
    <h1>Welcome to AMYMSA</h1>
    <img src="/gifiles/amymsa.gif" width="160" height="140" alt="AMYMSA logo">
</center>

<section class="upcoming-meets" id="upcoming-meets">
    <h2>Upcoming Meets</h2>
    <div class="upcoming-meets-body">
<?php if (!$upcoming): ?>
        <p class="upcoming-meets-empty">Have a good summer. See you next season!</p>
<?php else: ?>
        <div class="upcoming-meets-grid">
<?php foreach ($upcoming as $m):
    $location = strip_tags($m['location'] ?? 'TBD');
    $deadline = amy_meet_deadline($m);
    // A heat sheet shows only until the meet's results are posted.
    $hasResults = (bool)array_filter($m['links'], fn($l) => $l['kind'] === 'results');
    $hs = $hasResults ? null : amy_meet_heat_sheet($m);
?>
            <article class="upcoming-meet-card">
                <div class="upcoming-meet-date"><?= amy_esc(amy_format_range($m['start'], $m['end'] ?? null)) ?></div>
                <h3 class="upcoming-meet-location"><?= amy_esc($location) ?></h3>
<?php if (!empty($m['schedule'])): ?>
                <p class="upcoming-meet-schedule">Schedule: <?= amy_esc(strip_tags($m['schedule'])) ?></p>
<?php endif; ?>
<?php if ($deadline && !preg_match('/virtual/i', $location)): ?>
                <p class="upcoming-meet-deadline">All meet entries need to be submitted to the meet director by <?= amy_esc(amy_long_date($deadline)) ?> at noon</p>
<?php endif; ?>
<?php if ($hs): ?>
                <p class="upcoming-meet-heatsheet"><a href="/Results/<?= $m['season'] ?>/<?= amy_href($m['folder'] . '/' . $hs) ?>" target="top"><?= amy_esc(amy_heat_sheet_label($hs)) ?></a></p>
                <p class="upcoming-meet-deadline">All heat sheet corrections need to be submitted by 5:00 p.m. on Thursday, <?= amy_esc(amy_long_date(amy_thursday_before($m['start']))) ?></p>
<?php endif; ?>
            </article>
<?php endforeach; ?>
        </div>
<?php endif; ?>
    </div>
</section>

    <center>
        <h2>Latest News</h2>
        <div class="latest-news-body" id="latest-news">
<?php if ($news): ?>
<?php foreach ($news as $item): ?>
            <p class="latest-news-item"><?= $item ?></p>
<?php endforeach; ?>
            <p class="latest-news-more"><a href="<?= amy_esc(amy_season_url($currentSeason)) ?>">All <?= amy_esc(amy_season_label($currentSeason)) ?> meets &amp; results &rarr;</a></p>
<?php elseif ($latest):
    $m = $latest['meet'];
    $l = $latest['link'];
    $y = amy_season_start_year($latest['season']);
    $revised = (bool)preg_match('/^results\s+r[1-9]/i', $l['label']);
?>
            <p class="latest-news-season"><?= $y ?> / <?= $y + 1 ?> Season</p>
            <p class="latest-news-item">The results for the <?= amy_esc(strip_tags($m['location'] ?? '')) ?> meet<?= !empty($m['dateText']) ? ' (' . amy_esc(strip_tags($m['dateText'])) . ')' : '' ?> <?= $revised ? 'have been revised' : 'are now available' ?>.<br />
            <a href="/Results/<?= $latest['season'] ?>/<?= $l['href'] ?>"><?= $l['label'] ?></a><?= $l['note'] ?></p>
            <p class="latest-news-more"><a href="<?= amy_esc(amy_season_url($latest['season'])) ?>">All <?= amy_esc(amy_season_label($latest['season'])) ?> meets &amp; results &rarr;</a></p>
<?php else: ?>
            <p class="latest-news-empty">See the <a href="<?= amy_esc(amy_season_url($currentSeason)) ?>"><?= amy_esc(amy_season_label($currentSeason)) ?> season page</a> for meet results.</p>
<?php endif; ?>
        </div>
    </center>
    <center>
        <h2>Newsletters</h2>
    </center>
    <div class="latest-newsletters-body" id="latest-newsletters">
<?php if (!$newsletters): ?>
        <p class="latest-newsletters-empty">No newsletters on file yet.</p>
<?php endif; ?>
<?php foreach ($newsletters as $n): ?>
        <p class="latest-newsletter-item"><a href="<?= amy_esc($n['href']) ?>"><?= amy_esc($n['title']) ?></a></p>
<?php endforeach; ?>
    </div>
    <center><a href="/newsletters">All Newsletters (by year) &rarr;</a></center>
    <center id="about">
        <h2>AMYMSA General Information</h2>
        <hr /> AMYMSA is the Allegheny Mountain YMCA/YWCA Masters Swimming Association.
        <hr /> This association began in 1976 to promote competitive swimming in the 'more-mature' ages (18 and over). The association has member teams from YMCAs and YWCAs that span the Allegheny Mountain region of Pennsylvania, New York, Maryland, Ohio, and West Virginia. It sponsors about 12 regular meets per year that each cover about half of the swimming events, a Mail-In 1650 Meet, and a championship meet at the end of the season that covers all the events. The regular season starts in September and runs through March with either one or two meets each month with one of the member teams sponsoring the meet at either the local YMCA/YWCA, a local college/university/high school, or other available municipal pools.
        <hr /> The regular swim meets provide for competition within a person's age group and gender and also across age groups. The regular swim meets also include relays. In addition, the championship meet provides competition between the organized teams and determines Team Champions for men's teams, women's teams, and combined teams and includes different size categories for the teams (e.g., &quot;large&quot; teams and &quot;small&quot; teams).
        <hr /> For all meets, seeding of the events is from fastest to slowest with men, women, and all age groups intermixed. The fastest heats swim first and continue down to the slowest heats. Results are summarized by age group and gender categories. The age groups are generally broken down in 5 year increments (18-19, 20-24, 25-29, 30-34, ...). The association has had participants in the 85-89 age group category and hopes to add older age groups in the future. Relays are classified by the total age of the relay team members (72-99, 100-139, 140-179, 180-219, 220-259, 260-299,...) and the gender makeup of the relay (Men, Women, Mixed). Historical records of the fastest swims in the association-sponsored meets are also maintained (Top-10 Swims Lists)
        <hr /> To participate, a person only needs to be a member of a YMCA or YWCA and contact the association Secretary to register the team for the season. The association has teams with as little as a single member. A participant should be able to at least swim one length of a pool (typically 25 yards) since the minimum event distance is one length.
        <table align="left" width="100%">
            <tbody>
                <tr></tr>
            </tbody>
        </table>
        <hr />
    </center>

</main>
</body>
</html>
