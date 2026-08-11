#!/usr/bin/perl

# mile2002.pl
# Template for final results
#
#<FONT size='2' COLOR='#000000'>

use CGI qw(:standard);
$q = new CGI;
$script = 'mile2002.pl';

# HTML VARIABLES
$color = '../../water.jpg';
$title = '2001-2002 AMYMSA Masters 1650 Mail-In Swimming Meet';

# BEGIN HTML
print	$q->header(),
	"<body background = $color>",
	$q->start_html(-title=>$title),
	$q->center,
        hr;
print   pre,
        b,
        "
<BODY TEXT='black'>
<P ALIGN=center>
1650 MAIL IN MEET
MARCH 01, 2002

--------------------
EV #1 M/F 1650YD FREESTYLE
--------------------

FEMALE RESULTS:
AGE GROUP: 19-24
1   LEIGH MATHER              23  F SEWY 20:20.80
2   DEBBIE TURNER             23  F SEWY 23:12.20
3   BECCA SURGENOR            23  F GROV 23:17.02
4   JAMIE BUCHANAN            21  F GROV 33:11.28
AGE GROUP: 25-29
1   LAUREN KUHN               27  F GROV 22:25.03
2   SHANNAN WINKLEBLECH       27  F MCKP 28:09.99
3   ELLEN BANICK              29  F GROV 30:17.00
AGE GROUP: 30-34
1   TRICIA RAINES             32  F SHY  22:39.12
2   LAURA BROCKENBROUGH       31  F ESPY 23:12.20
3   AIMEE MCKNIGHT            33  F GROV 26:50.00
4   MARLYN JENSEN             31  F GROV 28:28.00
5   KELLI MCINTYRE            32  F ESPY 33:26.92
AGE GROUP: 35-39
1   CAROL IDE                 35  F SHY  21:35.97
2   TINA JOHNSTON             37  F HLBG 23:05.89
3   LAURI WROBLEWSKI          36  F SEWY 24:19.94
4   DIANE SANFORD             37  F GROV 25:54.38
5   KATHY MCGILL              36  F GROV 26:30.01
6   JEAN ZARGER               38  F CORY 28:05.63
7   NINA BELL                 35  F MDVL 28:32.83
8   WENDY FAGEN               38  F GROV 29:06.00
9   NATASHA AQUE              39  F GROV 33:43.03
AGE GROUP: 40-44
1   GRACE BOJARSKI            41  F ERIE 23:27.93
2   MAUREEN GAUL              42  F GRBG 26:06.90
3   MICHELLE MCMURTRIE        43  F CORY 26:10.00
4   JUDY BAKER                41  F CORY 31:01.54
5   PATTY BROWN               44  F GROV 32:09.00
6   MICHELE CHERESON          40  F ERIE 36:02.80
AGE GROUP: 45-49
1   ROSANNA SIKORA            46  F SHY  22:04.84
2   NANCY GORINSKI            46  F GRBG 24:46.01
3   CAROL METZGER             45  F SEWY 27:30.52
4   GRETCHEN DONALDSON        45  F SEWY 29:56.20
5   MARTHA YOUNG              47  F JMST 30:44.01
6   NORA HIGGINS              46  F GRBG 32:08.31
7   GAYE DOMSIC               49  F ERIE 35:06.00
AGE GROUP: 50-54
1   KATHY SCHRECKENGOST       53  F ERIE 30:24.22
2   DIANA BERNER              54  F GROV 33:29.04
AGE GROUP: 55-59
1   ANN SVENSON               56  F SHY  25:24.52
2   TINGLE BARNES             55  F SHY  26:52.90
3   MARTHA WILCOX             57  F CORY 37:45.05
AGE GROUP: 60-64
1   DOTTY STEENSON            60  F GRBG 30:34.90
2   ELAINE KUZMA              64  F ERIE 39:23.11
3   PATRICIA HART             64  F GRBG 40:40.25
AGE GROUP: 65-69
1   MARYLEE MEDVE             66  F SHY  32:42.00
AGE GROUP: 75-79
1   JUDY YOUNG                75  F JMST 37:22.09
2   PEG MENGES                75  F SHY  39:56.90
AGE GROUP: 80-84
1   BETTY PRYCL               80  F GRBG 45:37.84
MALE RESULTS:
AGE GROUP: 19-24
1   JEFF COLE                 24  M LHY  20:52.37
2   MATT VANEMON              23  M LHY  20:52.57
3   MIKE ALLEGRETTO           22  M LHY  21:07.17
4   BEN SHORTLEDGE            23  M LHY  25:41.71
AGE GROUP: 25-29
1   DAN PRUZINSKY             26  M GRBG 23:49.90
2   SCOTTY CASTEEL            26  M UNIO 29:32.27
AGE GROUP: 30-34
1   BRIAN EDMISTER            32  M CORY 18:38.56
2   CHRIS OSKIN               32  M ESPY 18:58.21
3   TIM RYAN                  33  M ERIE 20:04.01
4   ROB REDA                  30  M GRBG 23:44.41
5   GRANT MCKNIGHT            30  M GROV 25:27.02
6   LARRY LABOWSKI            31  M CORY 26:24.62
7   SHANE MCINTYRE            32  M CORY 26:51.68
AGE GROUP: 35-39
1   CARL GOLDMAN              37  M SHY  17:59.38
2   BILL POWERS               37  M ESPY 18:35.64
3   MIKE MICHAELSON           38  M MDVL 24:56.00
AGE GROUP: 40-44
1   GLENN BATTLE              40  M SHY  18:26.34
2   FRED MUNSON               43  M SHY  19:01.08
3   JOHN BROCKENBROUGH        43  M ESPY 21:05.94
4   MARK WAGNER               42  M SHY  21:06.06
5   DAVE GORMAN               42  M HLBG 21:20.00
6   MARK KUCHERER             40  M CLFD 22:54.81
7   ARDALAN SADEGHI           41  M SHY  23:21.06
8   SCOTT GARSO               44  M AVY  23:55.97
9   JEFF CHERESON             41  M ERIE 25:09.35
10  DENNIS SCHAUMAN           40  M SEWY 26:09.82
11  JAMES ZAHN                42  M GROV 29:43.00
12  JAY JACOBS                40  M INDY 30:09.25
13  RICH ZARGER               42  M CORY 47:19.56
AGE GROUP: 45-49
1   RICH ALEXANDER            46  M SHY  19:24.66
2   JIM THORNTON              49  M SEWY 19:27.75
3   STEVE LOVE                47  M GRBG 19:59.98
4   RON JOHNSTON              47  M HLBG 23:04.35
5   BILL LAWRENCE             49  M MDVL 23:15.12
6   LOREN HERSHBERGER         45  M HLBG 23:29.67
7   GREG TOWER                48  M ERIE 26:38.31
8   GARY ABBATE               47  M HCY  26:50.02
9   DAVID YOUNG               49  M JMST 28:14.48
10  DOUG HAGY                 45  M GRBG 29:03.44
11  JEFF DOWDELL              49  M HCY  30:24.07
AGE GROUP: 50-54
1   ANDRE WEISBROD            52  M SEWY 22:31.92
2   RICK MCCUNE               52  M MDVL 22:36.44
3   STEVE MUTHLER             50  M LHY  23:08.17
4   LEE GUSTAFSON             50  M HCY  23:25.11
5   TOM MANN                  53  M JMST 23:56.18
6   DAN ANDRUS                53  M GRBG 24:22.25
7   MIKE SCHNEIDERLOCHNER     50  M SHY  31:16.34
AGE GROUP: 55-59
1   DALE SIRINEK              56  M SEWY 23:16.07
2   OMER AKIN                 55  M SHY  23:37.26
3   STEPHEN SCHACHNER         58  M SHY  26:59.40
4   MARK BARNHART             55  M GRBG 28:31.40
5   JACK MCINTYRE             55  M CORY 34:14.48
AGE GROUP: 60-64
1   MEL TREFONOFF             60  M ERIE 25:12.00
AGE GROUP: 65-69
1   JIMMY GOLDMAN             65  M SHY  25:04.06
2   RICHARD HUNKLER           66  M SHY  26:12.34
3   JIM LONGNECKER            69  M GROV 27:23.01
4   ROGER BROCKENBROUGH       68  M ESPY 33:16.23
5   FRANK KUZMA               69  M ERIE 35:12.02
        ";
print	hr,
        br,
	$q->end_html;
exit;

