#!/usr/bin/perl

# mail2003.pl
# Template for final results
#
#<FONT size='2' COLOR='#000000'>

use CGI qw(:standard);
$q = new CGI;
$script = 'mail2003.pl';

# HTML VARIABLES
$color = '../../water.jpg';
$title = 'Grove City YMCA';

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
AMYMSA 1650
09/03/2002 - 03/03/2003

---------------
EV #1 M/F 1650YD FREESTYLE
---------------

FEMALE RESULTS:
AGE GROUP: 20-24
1   Leigh Mather             24 F SEWY                19:50.33
AGE GROUP: 25-29
1   Wendy Matthews           29 F GCY                 21:32.90
2   Karin Stamford           26 F GRBG                22:13.72
3   Lauren Kuhn              28 F GCY                 22:45.33
4   Elizabeth Calimeri       26 F JMST                23:38.03
5   Danielle Andalora        28 F JMST                24:18.30
6   Erica Beckstrom          29 F JMST                24:22.03
7   Jessica Platz            26 F ECYM                25:10.32
AGE GROUP: 30-34
1   Laura Brockenbrough      32 F ESPY                21:15.03
2   Becky Ross               31 F AVY                 25:19.07
3   Judith Marsh             31 F JMST                25:30.25
4   Ellen Kellar             30 F GCY                 26:36.59
5   Marlyn Jensen            32 F GCY                 27:54.57
6   Yvette Back              34 F AVY                 28:41.10
7   Kim Beckstrom            32 F JMST                31:57.04
8   Monica Daniels           31 F JMST                37:42.02
AGE GROUP: 35-39
1   Carol Ide                36 F SHY                 21:41.48
2   Lauri Wroblewski         38 F SEWY                24:07.16
3   Jean Zarger              39 F CORY                25:40.61
4   Nina Bell                36 F MDVL                26:20.50
5   Kathy McGill             38 F GCY                 27:26.45
6   Wendy Fagan              39 F GCY                 31:40.23
AGE GROUP: 40-44
1   Rebecca Provenzano       43 F SEWY                20:31.56
2   Eve Dater                40 F SHY                 24:21.21
3   Maureen Gaul             43 F GRBG                26:36.09
4   Michele Chereson         41 F ERIE                35:30.00
AGE GROUP: 45-49
1   Rosanna Sikora           47 F SHY                 22:29.98
2   Nancy Gorinski           47 F GRBG                24:23.57
3   Kim Goldstrohm           45 F GRBG                24:41.52
4   Carol Metzger            46 F SEWY                26:51.17
5   Gretchen Donaldson       46 F SEWY                28:36.00
6   Martha Young             48 F JMST                31:20.02
7   Nora Higgins             47 F GRBG                33:12.07
AGE GROUP: 50-54
1   Becky Gannon             50 F BUTL                25:15.89
2   Kathy Schreckengost      54 F ERIE                28:53.99
3   Gaye Domsic              50 F ERIE                34:43.33
4   Kathy Holter             51 F SHY                 34:59.14
5   Kathleen Alter           52 F NKY                 35:04.56
6   Shirley Bankovich        50 F GRBG                36:43.12
AGE GROUP: 55-59
1   Diana Berner             55 F GCY                 35:18.68
AGE GROUP: 60-64
1   Dotty Steenson           61 F GRBG                30:20.01
2   Katherine Blair          60 F AVY                 39:27.61
AGE GROUP: 65-69
1   Elaine Kuzma             65 F ERIE                38:49.22
2   Patricia Hart            65 F GRBG                42:47.42
AGE GROUP: 75-79
1   Judy Young               76 F JMST                34:25.02
2   Peggy Menges             76 F SHY                 38:36.73
AGE GROUP: 80-84
1   Betty Prycl              81 F GRBG                47:18.66
MALE RESULTS:
AGE GROUP: 20-24
1   Adrian Figueroa          22 M GCY                 19:07.70
AGE GROUP: 25-29
1   Dan Pruzinsky            27 M GRBG                23:43.23
AGE GROUP: 30-34
1   Bill White               32 M SEWY                18:31.29
2   Brian Edmister           33 M BDFD                19:48.51
3   Mitch Simons             33 M JMST                21:57.35
4   Dan Confer               33 M BDFD                23:24.07
5   Shane McIntyre           33 M CORY                25:02.30
6   Nick Weis                32 M BDFD                25:30.08
7   Larry Labowski           32 M CORY                27:16.83
8   Scott Mekus              31 M JMST                29:45.77
AGE GROUP: 35-39
1   Bill Powers              38 M ESPY                18:37.14
2   Jim Skirboll             37 M SHY                 22:22.08
3   Ronald Jacobs            39 M SEWY                22:41.12
4   Michael Giunta           35 M GRBG                22:59.98
5   Chris Johnson            35 M JMST                23:15.37
6   Rob Lind                 39 M JMST                26:52.96
AGE GROUP: 40-44
1   Glenn Battle             41 M SHY                 18:22.38
2   Tom Zehmisch             44 M GCY                 20:25.64
3   Mark Wagner              43 M SHY                 21:33.01
4   Mark Kucherer            41 M CLFD                22:09.28
5   Rick Stachel             42 M SHY                 23:33.23
6   Dennis Schauman          41 M SEWY                24:20.81
7   John Brockenbrough       44 M ESPY                25:19.01
8   Jeffrey Chereson         42 M ERIE                25:22.52
9   James Zahn               43 M GCY                 28:17.69
10  Rich Zarger              43 M CORY                32:27.76
AGE GROUP: 45-49
1   Mac Martin               48 M SHY                 19:48.00
2   Loren Hershberger        46 M HLBG                23:14.65
3   Scott Garso              45 M AVY                 23:30.80
4   Greg Tower               49 M ERIE                24:41.57
5   Gary Abbate              48 M HCY                 26:46.17
6   Doug Hagy                46 M GRBG                26:53.74
AGE GROUP: 50-54
1   Jim Thornton             50 M SEWY                18:53.69
2   Bill Lawrence            50 M MDVL                22:52.82
3   Andre Weisbrod           53 M SEWY                23:02.00
4   Lee Gustafson            51 M HCY                 23:23.50
5   David Rotthoff           51 M SHY                 24:00.63
6   Steve Muthler            51 M LHY                 24:03.36
7   Daniel Andrus            54 M GRBG                25:12.85
8   Tom Mann                 54 M JMST                25:20.04
9   David Young              50 M JMST                26:25.01
10  Kyle Kimes               50 M ESPY                28:50.55
11  Jim Starrett             50 M SHY                 30:40.52
12  Jeffrey Dowdell          50 M HCY                 31:35.00
13  Rich Mazon               53 M MSLN                38:58.50
AGE GROUP: 55-59
1   Dale Sirinek             57 M SEWY                25:14.45
2   Peter Lauer              59 M GCY                 26:22.88
3   Mark Barnhart            56 M GRBG                29:15.32
4   Jack McIntyre            56 M CORY                30:02.64
5   David Acker              57 M ERIE                49:30.01
AGE GROUP: 60-64
1   Tom Smith                62 M SHY                 28:38.02
2   Richard Rosenzweig       62 M SHY                 38:28.58
AGE GROUP: 65-69
1   Jimmy Goldman            65 M SHY                 25:54.96
2   Roger Brockenbrough      68 M ESPY                34:35.45
AGE GROUP: 70-74
1   Frank Kuzma              70 M ERIE                34:27.15
        ";
print	hr,
        br,
	$q->end_html;
exit;
