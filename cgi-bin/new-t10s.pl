#!/usr/bin/perl

# new-t10s.pl
# 

use CGI qw(:standard);
$q = new CGI;
$script = 'new-t10s.pl';

# HTML VARIABLES
$title = 'New Top-10 Swims for 2000-2001';
$amymsa = '../AMYMSA-info.html';
$color = '../water.jpg';

# BEGIN HTML
print	$q->header(),
	"<body background = $color>",
	$q->start_html(-title=>$title),
	"<center>",
        a({-href=>$amymsa},h3('AMYMSA')),
	"</left>",
        hr;     
print pre,b,"
                  UPDATED 4/01/01
                  
Here is a list of swims by people that have improved their Top-10
Times in an event or have broken into the Top-10 lists.  All swims
have occurred the last season (2000-2001) (including the Regional
Championship meet) for the gender/age group listed below.  

                    Gender/Age Group: F18-19
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back     3  LAURA FISHER              CUMB  10/00  CUMB     15.69
50Brst     3  LAURA FISHER              CUMB  10/00  CUMB     37.39
25Fly      4  LAURA FISHER              CUMB  10/00  CUMB     14.41
50Free     2  LAURA FISHER              CUMB  10/00  CUMB     28.11

                    Gender/Age Group: F20-24
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back    10  CELESTE RAVER             CUMB  10/00  CUMB     15.56
50Back     4  NIKKI CLIFFORD            SHY   09/00  SEWY     30.47
50Fly      3  NIKKI CLIFFORD            SHY   09/00  SEWY     28.46
100IM      4  NIKKI CLIFFORD            SHY   11/00  GRBG   1:05.06

                    Gender/Age Group: F25-29
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
50Back     3  MELISSA VARLAS            SHY   04/01  CLAR     31.29
100Back    3  MELISSA VARLAS            SHY   03/01  HLBG   1:06.34
200Back    2  MELISSA VARLAS            SHY   04/01  CLAR   2:22.68
50Fly      3  MELISSA VARLAS            SHY   11/00  GRBG     29.35
100Fly     3  MELISSA VARLAS            SHY   03/01  HLBG   1:05.65
200Fly     1  MELISSA VARLAS            SHY   12/00  GRBG   2:23.60
100IM      4  MELISSA VARLAS            SHY   01/01  LIGV   1:08.59
200IM      2  MELISSA VARLAS            SHY   04/01  CLAR   2:26.40
400IM      2  MELISSA VARLAS            SHY   11/00  GRBG   5:06.30
200Free    3  MELISSA VARLAS            SHY   01/01  LIGV   2:13.43
500Free    2  MELISSA VARLAS            SHY   04/01  CLAR   5:45.79
1000Free   1  MELISSA VARLAS            SHY   04/01  CLAR  11:59.55
1650Free  24  SHANNON WINKLEBLECH       MCKP  02/01  MAIL  29:11.92

                    Gender/Age Group: F30-34
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back    12  SHAUNA ZUKOWSKI           AVY   02/01  CMU      16.00
          13  KELLI MCINTYRE            ESPY  04/01  CLAR     16.04
50Back     1  LAURA BROCKENBROUGH       ESPY  04/01  CLAR     30.71
100Back    1  LAURA BROCKENBROUGH       ESPY  04/01  CLAR   1:07.69
           6  SHAUNA ZUKOWSKI           AVY   01/01  MEAD   1:16.76
200Back    1  LAURA BROCKENBROUGH       ESPY  04/01  CLAR   2:25.97
          10  SHAUNA ZUKOWSKI           AVY   12/00  GRBG   2:49.49
25Brst     9  SHAUNA ZUKOWSKI           AVY   01/01  MEAD     16.88
100Brst   12  LAURA BROCKENBROUGH       ESPY  12/00  GRBG   1:21.29
200Brst    4  LAURA BROCKENBROUGH       ESPY  04/01  CLAR   2:50.86
          10  ANNE MICHE LYONS          ESPY  01/01  MEAD   2:59.43
25Fly      1  KIM MURPHY                GROV  02/01  CMU      13.15
50Fly      1  KIM MURPHY                GROV  04/01  CLAR     29.01
100Fly     1  KIM MURPHY                GROV  04/01  CLAR   1:07.02
200Fly     9  LAURA BROCKENBROUGH       ESPY  02/01  CMU    2:50.43
100IM      3  LAURA BROCKENBROUGH       ESPY  04/01  CLAR   1:08.38
          11  KIM MURPHY                GROV  11/00  GRBG   1:11.97
200IM      1  LAURA BROCKENBROUGH       ESPY  04/01  CLAR   2:28.17
400IM      3  LAURA BROCKENBROUGH       ESPY  04/01  CLAR   5:21.47
50Free     1  LAURA BROCKENBROUGH       ESPY  02/01  CMU      25.01
           2  KIM MURPHY                GROV  04/01  CLAR     26.63
100Free    3  KIM MURPHY                GROV  04/01  CLAR     59.38
           9  LAURA BROCKENBROUGH       ESPY  12/00  GRBG   1:00.61
200Free    4  KIM MURPHY                GROV  04/01  CLAR   2:11.99
          10  LAURA BROCKENBROUGH       ESPY  01/01  MEAD   2:16.76
500Free    5  LAURA BROCKENBROUGH       ESPY  02/01  CMU    5:57.00
           7  KIM MURPHY                GROV  04/01  CLAR   6:03.62
1000Free  10  AINEE MCKNIGHT            GROV  04/01  CLAR  15:16.94
1650Free   2  LAURA BROCKENBROUGH       ESPY  02/01  MAIL  20:37.54
           9  CAROL IDE                 SHY   02/01  MAIL  21:36.66
          11  KIM MURPHY                GROV  02/01  MAIL  22:12.69
          16  SHAUNA ZUKOWSKI           AVY   02/01  MAIL  22:56.00
          22  MARLYN JENSEN             GROV  02/01  MAIL  26:23.05
          24  DEBORAH ARMSTRONG         GROV  02/01  MAIL  26:44.33
          26  AINEE MCKNIGHT            GROV  02/01  MAIL  27:09.34

                    Gender/Age Group: F35-39
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back     4  JENNIFER LONG             HLBG  02/01  CMU      16.20
50Back     8  JENNIFER LONG             HLBG  03/01  HLBG     35.68
200Back    8  TINA YANDE                HLBG  10/00  CUMB   3:02.63
25Brst     6  JEAN ZARGER               CORY  04/01  CLAR     16.68
           8  JENNIFER LONG             HLBG  03/01  HLBG     17.01
50Brst     3  JEAN ZARGER               CORY  04/01  CLAR     36.68
           4  ANNE TILLEY               SHY   02/01  CMU      36.98
          12  JENNIFER LONG             HLBG  10/00  CUMB     39.09
100Brst    4  ANNE TILLEY               SHY   02/01  CMU    1:19.78
25Fly      1  JEAN ZARGER               CORY  04/01  CLAR     13.50
           3  BRENDA FREEMAN            AVY   04/01  CLAR     13.85
50Fly      7  BRENDA FREEMAN            AVY   04/01  CLAR     32.58
           9  JENNIFER LONG             HLBG  03/01  HLBG     33.06
100IM      3  BRENDA FREEMAN            AVY   03/01  HLBG   1:11.80
200IM      6  TINA YANDE                HLBG  02/01  CMU    2:42.21
          11  JENNIFER LONG             HLBG  02/01  CMU    2:50.34
400IM      5  TINA YANDE                HLBG  03/01  HLBG   5:47.17
25Free     1  BRENDA FREEMAN            AVY   04/01  CLAR     12.40
           3  JEAN ZARGER               CORY  04/01  CLAR     12.65
           7  NADINE DELOZIER           HLBG  03/01  HLBG     13.24
          13  JANE GREGG                GROV  01/01  MEAD     14.01
          19  CHRIS CLARK               SEWY  09/00  SEWY     15.23
          21  MICHELE CHERESON          ERIE  04/01  CLAR     16.95
50Free     2  BRENDA FREEMAN            AVY   04/01  CLAR     27.67
          10  JENNIFER LONG             HLBG  02/01  CMU      29.56
100Free    3  BRENDA FREEMAN            AVY   04/01  CLAR   1:02.06
          11  JENNIFER LONG             HLBG  10/00  CUMB   1:05.83
200Free   11  BRENDA FREEMAN            AVY   01/01  LIGV   2:25.40
500Free    6  ANNE TILLEY               SHY   02/01  CMU    6:19.05
           9  TINA YANDE                HLBG  02/01  CMU    6:29.15
1000Free   5  TINA YANDE                HLBG  04/01  CLAR  13:20.07

                    Gender/Age Group: F40-44
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back     9  KIM GOLDSTROHM            GRBG  12/00  GRBG     17.36
100Back    4  BETH VUKMER               MDVL  01/01  MEAD   1:18.49
           8  GRACE BOJARSKI            GE    01/01  MEAD   1:23.72
200Back    7  GRACE BOJARSKI            GE    10/00  JMST   3:04.56
25Brst    10  SUE JEFFRIES              NKEN  04/01  CLAR     18.43
          11  SUSAN KUTCH               SEWY  09/00  SEWY     18.50
50Brst     6  LINDA BAKER               BDFD  04/01  CLAR     37.69
200Brst   10  GRACE BOJARSKI            ERIE  03/01  HLBG   3:22.67
25Fly      9  ELIZABETH CHAMBERLAIN     BUTL  04/01  CLAR     15.18
50Fly      3  ELIZABETH CHAMBERLAIN     BUTL  04/01  CLAR     33.43
           8  GRACE BOJARSKI            GE    01/01  MEAD     34.76
           9  SUSAN KUTCH               SEWY  09/00  SEWY     34.97
          12  KIM GOLDSTROHM            GRBG  11/00  GRBG     35.01
          13  KIT CONCILUS              MDVL  01/01  MEAD     35.31
100Fly     4  GRACE BOJARSKI            ERIE  03/01  HLBG   1:21.98
200Fly     4  GRACE BOJARSKI            GE    02/01  CMU    3:07.87
100IM      5  REBECCA PROVENZANO        SEWY  09/00  SEWY   1:13.87
           8  KIT CONCILUS              MDVL  01/01  MEAD   1:16.23
          11  SUSAN KUTCH               SEWY  09/00  SEWY   1:18.16
200IM      5  GRACE BOJARSKI            ERIE  04/01  CLAR   2:56.07
400IM      6  GRACE BOJARSKI            ERIE  03/01  HLBG   6:18.92
25Free     1  CHERI RAMBISH             ERIE  01/01  MEAD     12.70
          11  KIM GOLDSTROHM            GRBG  11/00  GRBG     13.63
          13  SUE JEFFRIES              NKEN  03/01  HLBG     13.86
50Free     1  REBECCA PROVENZANO        SEWY  02/01  CMU      27.70
100Free    1  REBECCA PROVENZANO        SEWY  02/01  CMU    1:00.78
          10  ELIZABETH CHAMBERLAIN     BUTL  04/01  CLAR   1:07.86
          11  GRACE BOJARSKI            GE    02/01  BRAD   1:08.47
          14  KIM GOLDSTROHM            GRBG  12/00  GRBG   1:09.76
200Free    4  ELIZABETH CHAMBERLAIN     BUTL  04/01  CLAR   2:28.19
           5  GRACE BOJARSKI            ERIE  04/01  CLAR   2:31.09
500Free    4  GRACE BOJARSKI            GE    02/01  CMU    6:38.23
1000Free   2  GRACE BOJARSKI            ERIE  04/01  CLAR  13:49.82
          10  BIRDIE HULLEY             ERIE  04/01  CLAR  21:45.01
1650Free   1  REBECCA PROVENZANO        SEWY  02/01  MAIL  20:40.42
           6  GRACE BOJARSKI            GE    02/01  MAIL  24:29.20
          18  CAROL METZGER             SEWY  02/01  MAIL  27:58.39

                    Gender/Age Group: F45-49
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
50Back     1  NANCY GORINSKI            GRBG  01/01  MEAD     33.48
           6  ROSANNA SIKORA            CUMB  11/00  GRBG     38.57
100Back    1  NANCY GORINSKI            GRBG  11/00  ERIE   1:15.18
           2  ROSANNA SIKORA            CUMB  11/00  GRBG   1:19.94
200Back    1  NANCY GORINSKI            GRBG  02/01  BRAD   2:47.83
           2  ROSANNA SIKORA            CUMB  10/00  CUMB   2:53.21
25Brst     1  NANCY GORINSKI            GRBG  01/01  LIGV     16.25
50Brst     1  NANCY GORINSKI            GRBG  04/01  CLAR     36.26
           6  ROSANNA SIKORA            CUMB  02/01  CMU      42.81
100Brst    1  NANCY GORINSKI            GRBG  04/01  CLAR   1:18.96
           3  ROSANNA SIKORA            CUMB  10/00  CUMB   1:30.03
200Brst    1  NANCY GORINSKI            GRBG  04/01  CLAR   2:55.62
50Fly      2  WENDY MAZZINI             MCKP  04/01  CLAR     34.51
           3  NANCY GORINSKI            GRBG  01/01  LIGV     34.56
100Fly     1  WENDY MAZZINI             MCKP  04/01  CLAR   1:17.71
           2  NANCY GORINSKI            GRBG  11/00  ERIE   1:18.14
200Fly     1  NANCY GORINSKI            GRBG  02/01  BRAD   2:53.80
           2  ROSANNA SIKORA            CUMB  02/01  CMU    3:13.28
100IM      1  NANCY GORINSKI            GRBG  04/01  CLAR   1:14.37
           3  WENDY MAZZINI             MCKP  03/01  HLBG   1:20.42
200IM      1  NANCY GORINSKI            GRBG  02/01  BRAD   2:45.87
           3  WENDY MAZZINI             MCKP  04/01  CLAR   2:55.84
           4  ROSANNA SIKORA            CUMB  02/01  CMU    2:57.62
400IM      1  NANCY GORINSKI            GRBG  11/00  GRBG   6:01.37
           2  ROSANNA SIKORA            CUMB  11/00  GRBG   6:09.94
25Free     3  NANCY GORINSKI            GRBG  01/01  MEAD     13.78
          10  WENDY MAZZINI             MCKP  09/00  SEWY     15.28
50Free     2  NANCY GORINSKI            GRBG  04/01  CLAR     30.17
           4  WENDY MAZZINI             MCKP  04/01  CLAR     30.86
           7  ROSANNA SIKORA            CUMB  02/01  CMU      32.37
100Free    2  NANCY GORINSKI            GRBG  04/01  CLAR   1:06.67
           4  ROSANNA SIKORA            CUMB  10/00  CUMB   1:09.19
           5  WENDY MAZZINI             MCKP  04/01  CLAR   1:09.65
200Free    1  WENDY MAZZINI             MCKP  04/01  CLAR   2:31.53
           2  ROSANNA SIKORA            CUMB  11/00  GRBG   2:34.20
           3  NANCY GORINSKI            GRBG  11/00  GRBG   2:36.06
500Free    1  ROSANNA SIKORA            CUMB  10/00  CUMB   6:48.99
           2  WENDY MAZZINI             MCKP  04/01  CLAR   6:51.34
           4  NANCY GORINSKI            GRBG  02/01  CMU    7:07.09
1650Free   1  ROSANNA SIKORA            SHY   02/01  MAIL  21:35.07
           4  NANCY GORINSKI            GRBG  02/01  MAIL  24:56.38
          11  MARTHA YOUNG              JMST  02/01  MAIL  29:33.85
          18  JAN SWENY                 ERIE  02/01  MAIL  36:28.12
          19  GAYE DOMSIC               ERIE  02/01  MAIL  37:31.00
          22  KAREN PASCALE             BDFD  02/01  MAIL  40:15.07

                    Gender/Age Group: F50-54
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back     9  DIANA BERNER              GROV  02/01  CMU      20.81
50Back     2  TINGLE BARNES             SHY   11/00  GRBG     37.57
           5  KATHLEEN ALTER            NKEN  01/01  LIGV     41.09
100Back    4  KATHLEEN ALTER            NKEN  01/01  LIGV   1:35.19
           5  TINGLE BARNES             SHY   11/00  GRBG   1:35.80
          13  DIANA BERNER              GROV  03/01  HLBG   1:45.83
          14  KATHY SCHRECKENGOST       ERIE  03/01  HLBG   1:47.75
200Back    6  KATHLEEN ALTER            NKEN  02/01  BRAD   3:40.04
          12  KATHY SCHRECKENGOST       ERIE  02/01  BRAD   4:11.22
25Brst     6  KATHLEEN ALTER            NKEN  09/00  SEWY     20.38
50Brst     5  KATHLEEN ALTER            NKEN  12/00  GRBG     46.48
          11  KATHY SCHRECKENGOST       ERIE  02/01  BRAD     47.77
100Brst    6  KATHLEEN ALTER            NKEN  12/00  GRBG   1:45.00
200Brst    5  KATHY SCHRECKENGOST       ERIE  04/01  CLAR   3:44.17
           6  KATHLEEN ALTER            NKEN  01/01  MEAD   3:47.22
          10  MAUREEN DWYER             ERIE  01/01  MEAD   3:59.63
25Fly      7  KATHY SCHRECKENGOST       ERIE  02/01  CMU      19.81
50Fly      1  KATHLEEN ALTER            NKEN  11/00  GRBG     38.55
           8  KATHY SCHRECKENGOST       ERIE  04/01  CLAR     45.29
100Fly     2  KATHLEEN ALTER            NKEN  01/01  MEAD   1:41.75
           5  KATHY SCHRECKENGOST       ERIE  11/00  ERIE   1:52.23
200Fly     1  KATHLEEN ALTER            NKEN  02/01  BRAD   4:02.80
           3  KATHY SCHRECKENGOST       ERIE  02/01  BRAD   4:22.98
100IM      5  KATHLEEN ALTER            NKEN  01/01  LIGV   1:31.78
200IM      5  KATHLEEN ALTER            NKEN  02/01  BRAD   3:27.80
          10  KATHY SCHRECKENGOST       ERIE  02/01  CMU    3:41.68
400IM      4  KATHY SCHRECKENGOST       ERIE  03/01  HLBG   7:50.33
           5  KATHLEEN ALTER            NKEN  09/00  SEWY   7:58.03
25Free     5  KATHY SCHRECKENGOST       ERIE  04/01  CLAR     15.20
50Free     6  KATHLEEN ALTER            NKEN  02/01  BRAD     34.52
          10  KATHY SCHRECKENGOST       ERIE  02/01  CMU      36.59
100Free    8  KATHY SCHRECKENGOST       ERIE  02/01  BRAD   1:23.20
200Free    9  MAUREEN DWYER             ERIE  04/01  CLAR   3:15.02
          10  KATHLEEN ALTER            NKEN  01/01  MEAD   3:15.32
1000Free   7  MAUREEN DWYER             ERIE  04/01  CLAR  18:08.10
1650Free   4  KATHLEEN ALTER            NKEN  02/01  MAIL  31:20.48
           6  KATHY SCHRECKENGOST       ERIE  02/01  MAIL  32:10.00
          12  DIANA BERNER              GROV  02/01  MAIL  38:16.50
          14  MARCIA SCHACHNER          SHY   02/01  MAIL  43:09.04

                    Gender/Age Group: F55-59
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Fly      5  AMY WORKMAN               CUMB  10/00  CUMB     20.76
1650Free  13  MARTHA WILCOX             BDFD  02/01  MAIL  38:02.27

                    Gender/Age Group: F60-64
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Brst     1  JUDY SPAHR                SHY   04/01  CLAR     21.56
50Brst     2  JUDY SPAHR                SHY   04/01  CLAR     50.22
100Brst    5  JUDY SPAHR                SHY   12/00  GRBG   2:03.46
           6  ELSIE RESBY               SHY   02/01  CMU    2:04.65
          12  PATRICIA HART             GRBG  12/00  GRBG   3:26.81
200Brst    5  JUDY SPAHR                SHY   11/00  ERIE   4:27.50
50Fly      3  JUDY SPAHR                SHY   09/00  SEWY     53.52
           7  ELSIE RESBY               SHY   09/00  SEWY   1:05.63
100Fly     2  JUDY SPAHR                SHY   11/00  GRBG   2:08.75
200Fly     2  JUDY SPAHR                SHY   12/00  GRBG   5:02.09
100IM      6  JUDY SPAHR                SHY   04/01  CLAR   1:59.05
           7  ELSIE RESBY               SHY   09/00  SEWY   2:01.38
           9  CHAR ST.AMAND             CUMB  11/00  GRBG   2:08.81
          12  ELAINE KUZMA              ERIE  01/01  MEAD   2:23.65
          13  PATRICIA HART             GRBG  03/01  HLBG   2:52.74
200IM      3  JUDY SPAHR                SHY   02/01  CMU    4:16.59
           7  PATRICIA HART             GRBG  10/00  CUMB   6:19.37
400IM      3  JUDY SPAHR                SHY   03/01  HLBG   9:14.90
           5  PATRICIA HART             GRBG  11/00  GRBG  12:34.81
100Free    7  ELSIE RESBY               SHY   02/01  CMU    1:41.59
200Free    9  JUDY SPAHR                SHY   09/00  SEWY   4:05.57
500Free    8  JUDY SPAHR                SHY   12/00  GRBG  10:37.56
          10  ELAINE KUZMA              ERIE  04/01  CLAR  11:47.65
          12  PATRICIA HART             GRBG  12/00  GRBG  12:09.78
1650Free   8  JUDY SPAHR                SHY   02/01  MAIL  35:59.66
          15  PATRICIA HART             GRBG  02/01  MAIL  42:32.21

                    Gender/Age Group: F65-69
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
50Back     8  MARYLEE MEDVE             CUMB  01/01  MEAD     52.41
100Back    3  MARYLEE MEDVE             CUMB  04/01  CLAR   1:50.36
200Back    2  MARYLEE MEDVE             CUMB  04/01  CLAR   3:52.40
25Brst     4  MARYLEE MEDVE             CUMB  01/01  MEAD     24.19
50Brst     4  MARYLEE MEDVE             CUMB  12/00  GRBG     55.07
100Brst    4  MARYLEE MEDVE             CUMB  12/00  GRBG   2:04.01
200Brst    6  MARYLEE MEDVE             CUMB  01/01  MEAD   4:42.13
50Fly      3  MARYLEE MEDVE             CUMB  01/01  MEAD     56.03
100IM      5  MARYLEE MEDVE             CUMB  11/00  GRBG   1:58.89
           6  ALICE SLUSS               AVY   04/01  CLAR   2:01.29
100Free    3  MARYLEE MEDVE             CUMB  04/01  CLAR   1:32.83
200Free    1  MARYLEE MEDVE             CUMB  04/01  CLAR   3:29.65
500Free    2  MARYLEE MEDVE             CUMB  04/01  CLAR   9:09.87
1000Free   2  MARYLEE MEDVE             CUMB  04/01  CLAR  18:40.31
1650Free   1  MARYLEE MEDVE             CUMB  02/01  MAIL  32:15.02

                    Gender/Age Group: F70-74
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
500Free    1  PEG MENGES                SHY   04/01  CLAR  10:30.46

                    Gender/Age Group: F75-79
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back     5  BETTY SCHULTE             GRBG  02/01  CMU      32.56
           6  BETTY PRYCL               GRBG  02/01  CMU      32.65
50Back     5  BETTY SCHULTE             GRBG  11/00  ERIE   1:15.38
100Back    2  BETTY SCHULTE             GRBG  01/01  MEAD   2:33.44
200Back    2  BETTY SCHULTE             GRBG  04/01  CLAR   5:29.07
25Brst     2  BETTY SCHULTE             GRBG  11/00  GRBG     32.56
50Brst     3  BETTY SCHULTE             GRBG  02/01  CMU    1:10.93
100Brst    3  BETTY SCHULTE             GRBG  10/00  JMST   2:34.62
200Brst    1  BETTY SCHULTE             GRBG  09/00  SEWY   5:16.96
25Fly      5  BETTY SCHULTE             GRBG  04/01  CLAR     38.76
100IM      5  BETTY SCHULTE             GRBG  09/00  SEWY   2:40.22
500Free    2  BETTY PRYCL               GRBG  10/00  CUMB  12:29.61

                    Gender/Age Group: M18-19
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back     6  GEORGE KLEIN              GRBG  10/00  CUMB     14.42
100Back    6  MATT SNYDER               HLBG  03/01  HLBG   1:10.10
50Free     5  GEORGE KLEIN              GRBG  10/00  CUMB     24.80
100Free    7  GEORGE KLEIN              GRBG  10/00  CUMB     56.57
500Free    5  GEORGE KLEIN              GRBG  10/00  CUMB   7:13.39

                    Gender/Age Group: M20-24
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
100Back    6  MIKE KELTON               SEWY  04/01  CLAR     57.55
200Back    4  MIKE KELTON               SEWY  02/01  CMU    2:07.18
100Fly    10  MIKE KELTON               SEWY  01/01  LIGV     56.97
200Fly     4  MIKE KELTON               SEWY  04/01  CLAR   2:14.70
100IM      9  MIKE KELTON               SEWY  01/01  LIGV     58.84
200IM      9  MIKE KELTON               SEWY  02/01  CMU    2:12.46
100Free    7  MIKE KELTON               SEWY  02/01  CMU      50.28
500Free    5  SHAWN MODAR               ESPY  04/01  CLAR   5:38.27
1000Free   5  SHAWN MODAR               ESPY  04/01  CLAR  12:02.96
1650Free   7  SHAWN MODAR               ESPY  02/01  MAIL  20:44.46

                    Gender/Age Group: M25-29
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
1650Free  21  GRANT MCKNIGHT            GROV  02/01  MAIL  24:44.81

                    Gender/Age Group: M30-34
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back     7  BRAD ZUKOWSKI             AVY   02/01  CMU      13.00
50Back    10  BRIAN EDMISTER            BDFD  01/01  MEAD     28.37
25Brst     1  BILL WHITE                SEWY  04/01  CLAR     12.20
           4  CHRIS OSKIN               ESPY  03/01  HLBG     13.11
50Brst     1  BILL WHITE                SEWY  04/01  CLAR     27.86
          10  CHRIS OSKIN               ESPY  02/01  CMU      30.53
100Brst    1  BILL WHITE                SEWY  04/01  CLAR   1:00.29
200Brst    1  BILL WHITE                SEWY  04/01  CLAR   2:16.63
           6  CHRIS OSKIN               ESPY  04/01  CLAR   2:28.92
25Fly      1  BRAD ZUKOWSKI             AVY   02/01  CMU      11.03
50Fly      3  BRAD ZUKOWSKI             AVY   03/01  HLBG     25.34
           5  BILL WHITE                SEWY  03/01  HLBG     25.50
100Fly     6  BILL WHITE                SEWY  01/01  MEAD     57.53
          11  BRAD ZUKOWSKI             AVY   01/01  MEAD     58.53
200Fly     4  BILL WHITE                SEWY  02/01  CMU    2:13.03
100IM      2  BILL WHITE                SEWY  03/01  HLBG     57.83
           3  BRAD ZUKOWSKI             AVY   03/01  HLBG     58.50
           4  DAVE SCHEPNER             MDVL  04/01  CLAR     58.71
           5  BRIAN EDMISTER            BDFD  04/01  CLAR     58.92
200IM      1  BILL WHITE                SEWY  04/01  CLAR   2:07.15
400IM      2  BILL WHITE                SEWY  04/01  CLAR   4:38.00
25Free     2  BRAD ZUKOWSKI             AVY   03/01  HLBG     10.19
           5  BILL WHITE                SEWY  03/01  HLBG     10.66
           7  CHRIS OSKIN               ESPY  01/01  LIGV     10.87
          11  TOM GETZ                  HLBG  03/01  HLBG     11.00
50Free     2  BILL WHITE                SEWY  02/01  CMU      22.53
           3  BRAD ZUKOWSKI             AVY   02/01  CMU      23.03
           4  DAVE SCHEPNER             MDVL  02/01  CMU      23.06
          13  CHRIS OSKIN               ESPY  02/01  CMU      24.06
          15  BRIAN EDMISTER            BDFD  02/01  BRAD     24.09
100Free    1  DAVE SCHEPNER             MDVL  02/01  CMU      48.94
           3  BRAD ZUKOWSKI             AVY   02/01  CMU      50.25
           8  BILL WHITE                SEWY  12/00  GRBG     51.72
          14  CHRIS OSKIN               ESPY  02/01  CMU      52.93
200Free    2  DAVE SCHEPNER             MDVL  04/01  CLAR   1:50.60
           6  BILL WHITE                SEWY  01/01  LIGV   1:55.28
           8  BRIAN EDMISTER            BDFD  04/01  CLAR   1:56.57
           9  CHRIS OSKIN               ESPY  04/01  CLAR   1:57.20
500Free    7  BILL WHITE                SEWY  04/01  CLAR   5:23.56
           8  CHRIS OSKIN               ESPY  04/01  CLAR   5:23.94
          11  BRIAN EDMISTER            BDFD  04/01  CLAR   5:29.64
1000Free   4  CHRIS OSKIN               ESPY  04/01  CLAR  11:14.28
1650Free   5  BILL WHITE                SEWY  02/01  MAIL  19:17.79
           9  CHRIS OSKIN               ESPY  02/01  MAIL  19:34.53
          22  DAVE SCHEPNER             MDVL  02/01  MAIL  21:39.19

                    Gender/Age Group: M35-39
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
100Back    1  GLENN BATTLE              SHY   04/01  CLAR     57.16
           6  RANDY MCELWAIN            BUTL  04/01  CLAR   1:02.06
200Back    3  RANDY MCELWAIN            BUTL  04/01  CLAR   2:16.11
50Brst     5  BILL POWERS               ESPY  02/01  CMU      30.06
          10  RONALD JACOBS             SEWY  02/01  CMU      31.03
          12  GLENN BATTLE              SHY   12/00  GRBG     31.48
100Brst    3  BILL POWERS               ESPY  02/01  CMU    1:05.71
200Brst    6  BILL POWERS               ESPY  01/01  MEAD   2:29.93
100Fly     2  GLENN BATTLE              SHY   04/01  CLAR     57.40
           4  BILL POWERS               ESPY  04/01  CLAR     59.01
           5  RANDY MCELWAIN            BUTL  04/01  CLAR     59.12
200Fly     1  BILL POWERS               ESPY  04/01  CLAR   2:10.00
100IM     10  BILL POWERS               ESPY  01/01  LIGV   1:02.10
200IM      1  GLENN BATTLE              SHY   04/01  CLAR   2:07.37
           2  BILL POWERS               ESPY  02/01  CMU    2:13.43
           6  RANDY MCELWAIN            BUTL  04/01  CLAR   2:15.21
400IM      1  GLENN BATTLE              SHY   04/01  CLAR   4:37.62
           3  RANDY MCELWAIN            BUTL  04/01  CLAR   4:54.46
           4  BILL POWERS               ESPY  01/01  LIGV   4:54.56
25Free     7  WAYNE PARMENTER           GE    11/00  ERIE     10.95
200Free   10  BILL POWERS               ESPY  01/01  LIGV   2:01.13
500Free    3  BILL POWERS               ESPY  04/01  CLAR   5:17.34
           9  RANDY MCELWAIN            BUTL  04/01  CLAR   5:27.08
1000Free   3  BILL POWERS               ESPY  04/01  CLAR  11:02.29
           7  RANDY MCELWAIN            BUTL  04/01  CLAR  11:19.96
1650Free   1  CARL GOLDMAN              SHY   02/01  MAIL  18:04.86
           4  BILL POWERS               ESPY  02/01  MAIL  19:04.09

                    Gender/Age Group: M40-44
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back     7  CHARLIE DAILEY            ERIE  04/01  CLAR     13.91
200Back    4  FRED MUNSON               SHY   02/01  CMU    2:27.90
25Brst     1  BRUCE ZIEGLER             BUTL  04/01  CLAR     12.21
100Brst    4  MARK WAGNER               SHY   04/01  CLAR   1:08.56
200Brst    2  MARK WAGNER               SHY   03/01  HLBG   2:30.09
25Fly      5  BRUCE ZIEGLER             BUTL  04/01  CLAR     12.14
           9  CHARLIE DAILEY            ERIE  02/01  CMU      12.36
100IM      6  FRANK CICCO               BUTL  11/00  GRBG   1:01.28
200IM      7  MARK WAGNER               SHY   04/01  CLAR   2:21.95
400IM      3  MARK WAGNER               SHY   04/01  CLAR   4:59.45
50Free     6  CHARLIE DAILEY            ERIE  02/01  CMU      24.40
100Free   10  CHARLIE DAILEY            ERIE  04/01  CLAR     54.32
500Free    5  FRED MUNSON               SHY   02/01  CMU    5:36.24
           7  JOHN BROCKENBROUGH        ESPY  02/01  CMU    5:39.18
           8  MARK WAGNER               SHY   04/01  CLAR   5:39.88
1000Free   2  MARK WAGNER               SHY   04/01  CLAR  11:39.72
           3  JOHN BROCKENBROUGH        ESPY  04/01  CLAR  11:47.12
1650Free   4  MARK WAGNER               SHY   02/01  MAIL  20:18.35

                    Gender/Age Group: M45-49
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
100Back    6  STEVE LOVE                GRBG  04/01  CLAR   1:07.77
200Back    6  STEVE MUTHLER             LHY   04/01  CLAR   2:24.80
           7  STEVE LOVE                GRBG  04/01  CLAR   2:25.30
50Brst     4  GARY ABBATE               HCY   10/00  CUMB     32.51
100Brst    8  GARY ABBATE               HCY   10/00  CUMB   1:14.06
200Brst    4  MIKE GAVIN                SHY   09/00  SEWY   2:43.07
          11  STEVE LOVE                GRBG  09/00  SEWY   2:49.50
100Fly     1  JIM THORNTON              SEWY  04/01  CLAR   1:00.20
          11  STEVE LOVE                GRBG  11/00  ERIE   1:09.37
200Fly     7  STEVE LOVE                GRBG  02/01  CMU    2:48.58
200IM      7  STEVE LOVE                GRBG  02/01  CMU    2:31.25
25Free     5  JIM THORNTON              SEWY  01/01  MEAD     11.28
           9  RICH ALEXANDER            SHY   09/00  SEWY     11.43
50Free     1  JIM THORNTON              SEWY  02/01  CMU      23.84
           5  RICH ALEXANDER            SHY   04/01  CLAR     24.79
100Free    1  JIM THORNTON              SEWY  02/01  CMU      52.09
           5  RICH ALEXANDER            SHY   04/01  CLAR     54.41
200Free    3  RICH ALEXANDER            SHY   04/01  CLAR   2:00.62
           6  STEVE LOVE                GRBG  04/01  CLAR   2:06.58
          10  DICK LYNN                 SEWY  04/01  CLAR   2:11.14
          14  TOM SAGINAK               GROV  04/01  CLAR   2:17.28
500Free    3  RICH ALEXANDER            SHY   04/01  CLAR   5:36.17
           5  JIM THORNTON              SEWY  02/01  CMU    5:44.15
           8  STEVE LOVE                GRBG  04/01  CLAR   5:55.10
          10  STEVE MUTHLER             LHY   02/01  CMU    6:01.84
          13  TOM SAGINAK               GROV  04/01  CLAR   6:18.03
          14  BARRY SHIELDS             SHY   04/01  CLAR   6:19.51
1000Free   1  RICH ALEXANDER            SHY   04/01  CLAR  11:48.68
           4  STEVE LOVE                GRBG  04/01  CLAR  12:30.57
           8  RON JOHNSTON              HLBG  04/01  CLAR  13:20.98
1650Free   2  RICH ALEXANDER            SHY   02/01  MAIL  19:52.63
           7  DICK LYNN                 SEWY  02/01  MAIL  21:53.25
           8  BILL LAWRENCE             MDVL  02/01  MAIL  21:56.14
          21  GREG TOWER                ERIE  02/01  MAIL  24:20.75

                    Gender/Age Group: M50-54
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back    11  GREG BELL                 SHY   04/01  CLAR     15.61
25Brst     2  TOM MANN                  JMST  04/01  CLAR     15.32
50Brst    11  DAN HARKLESS              CORY  02/01  CMU      37.40
          13  DAN ANDRUS                GRBG  04/01  CLAR     38.59
          15  MARK BARNHART             GRBG  10/00  CUMB     39.56
          16  ALAN SILLIKER             BDFD  10/00  JMST     40.12
          17  TOM ZELEHOSKI             BDFD  04/01  CLAR     42.78
          19  JIM POSTON                AVY   02/01  CMU      44.93
200Brst    9  STEVE HALL                MDVL  01/01  MEAD   3:05.58
25Fly      7  TOM MANN                  JMST  02/01  BRAD     13.24
          11  ANDRE WEISBROD            SEWY  10/00  CUMB     13.45
200Fly     5  OMER AKIN                 SHY   02/01  CMU    3:06.53
          10  ALAN SILLIKER             BDFD  02/01  BRAD   3:13.28
25Free    10  TOM MANN                  JMST  11/00  ERIE     12.22
          11  ANDRE WEISBROD            SEWY  09/00  SEWY     12.26
50Free     8  ANDRE WEISBROD            SEWY  02/01  CMU      26.71
1000Free  10  DAN HARKLESS              CORY  04/01  CLAR  16:06.25
1650Free   4  SCOTT TUFTS               SEWY  02/01  MAIL  23:26.45
           5  DAN HARKLESS              ERIE  02/01  MAIL  23:51.79
          20  DAN ANDRUS                GRBG  02/01  MAIL  27:29.65
          24  ALAN SILLIKER             SEWY  02/01  MAIL  28:21.39

                    Gender/Age Group: M55-59
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back     1  DALE SIRINEK              SEWY  02/01  CMU      13.43
50Back     8  DALE SIRINEK              SEWY  01/01  LIGV     36.07
          10  BOB GARDNER               CUMB  11/00  GRBG     37.41
100Back    7  BOB GARDNER               CUMB  11/00  GRBG   1:20.81
           9  DALE SIRINEK              SEWY  11/00  GRBG   1:22.63
200Back    6  DALE SIRINEK              SEWY  12/00  GRBG   3:01.84
           7  BOB GARDNER               CUMB  12/00  GRBG   3:02.53
25Brst    10  DALE SIRINEK              SEWY  11/00  ERIE     17.45
50Brst     8  DALE SIRINEK              SEWY  02/01  CMU      39.00
100Brst    9  J.D. GRIFFITH             JOHN  12/00  GRBG   1:27.82
200Brst    4  J.D. GRIFFITH             JOHN  11/00  GRBG   3:06.51
25Fly      5  DALE SIRINEK              SEWY  10/00  CUMB     14.24
50Fly      6  DALE SIRINEK              SEWY  04/01  CLAR     32.70
100Fly     7  DALE SIRINEK              SEWY  11/00  GRBG   1:23.43
200Fly     4  DALE SIRINEK              SEWY  12/00  GRBG   3:19.49
100IM      5  DALE SIRINEK              SEWY  09/00  SEWY   1:12.94
200IM      5  DALE SIRINEK              SEWY  04/01  CLAR   2:55.57
           8  J.D. GRIFFITH             JOHN  12/00  GRBG   3:06.07
400IM      4  DALE SIRINEK              SEWY  11/00  GRBG   6:30.10
25Free     6  DALE SIRINEK              SEWY  04/01  CLAR     12.52
50Free     8  DALE SIRINEK              SEWY  10/00  JMST     28.03
100Free    7  DALE SIRINEK              SEWY  04/01  CLAR   1:03.45
200Free    6  DALE SIRINEK              SEWY  04/01  CLAR   2:26.29
500Free    7  DALE SIRINEK              SEWY  12/00  GRBG   6:58.83
1000Free   2  DALE SIRINEK              SEWY  04/01  CLAR  14:25.75
           7  STEPHEN SCHACHNER         SHY   04/01  CLAR  15:51.35
1650Free   4  DALE SIRINEK              SEWY  02/01  MAIL  24:06.07
          11  STEPHEN SCHACHNER         SHY   02/01  MAIL  26:52.10
          17  IRA RUBIN                 SHY   02/01  MAIL  30:29.91

                    Gender/Age Group: M60-64
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
50Back     5  DAVID ROBINSON            SHY   11/00  GRBG     36.46
50Brst    11  AL ROSE                   SHY   02/01  CMU      40.42
200Brst    8  PAUL CASTRONOVO           SEWY  09/00  SEWY   3:30.50
50Fly     10  KEN KANTROWITZ            SHY   04/01  CLAR     37.36
100Fly     5  PAUL CASTRONOVO           SEWY  01/01  MEAD   1:35.37
           8  KEN KANTROWITZ            SHY   04/01  CLAR   1:42.57
200Fly     2  PAUL CASTRONOVO           SEWY  02/01  CMU    3:33.84
           9  KEN KANTROWITZ            SHY   02/01  CMU    4:17.56
200IM      4  PAUL CASTRONOVO           SEWY  04/01  CLAR   3:14.91
400IM      7  PAUL CASTRONOVO           SEWY  09/00  SEWY   7:38.97
          10  KEN KANTROWITZ            SHY   01/01  LIGV   9:18.60
1650Free   6  PAUL CASTRONOVO           SEWY  02/01  MAIL  27:57.62
          16  KEN KANTROWITZ            SHY   02/01  MAIL  35:36.34

                    Gender/Age Group: M65-69
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back     1  RICHARD HUNKLER           CUMB  02/01  CMU      15.93
50Back     1  RICHARD HUNKLER           CUMB  04/01  CLAR     36.42
          10  CHET HEARN                ERIE  11/00  ERIE     42.20
25Brst     4  RICHARD HUNKLER           CUMB  01/01  MEAD     17.56
           9  JIM LONGNECKER            GROV  01/01  MEAD     18.37
50Brst     4  RICHARD HUNKLER           CUMB  02/01  CMU      40.21
100Brst    5  JIM LONGNECKER            GROV  02/01  CMU    1:32.37
25Fly      2  RICHARD HUNKLER           CUMB  02/01  CMU      13.56
           6  JIM LONGNECKER            GROV  02/01  CMU      16.21
50Fly      1  RICHARD HUNKLER           CUMB  01/01  MEAD     32.73
100Fly     7  FRANK KUZMA               ERIE  04/01  CLAR   3:05.33
100IM      3  JIM LONGNECKER            GROV  01/01  LIGV   1:20.55
200IM      1  JIM LONGNECKER            GROV  04/01  CLAR   3:08.51
400IM      5  FRANK KUZMA               ERIE  11/00  GRBG  11:20.82
25Free     2  RICHARD HUNKLER           CUMB  04/01  CLAR     12.59
50Free     1  RICHARD HUNKLER           CUMB  02/01  CMU      27.12
100Free    1  RICHARD HUNKLER           CUMB  04/01  CLAR   1:02.44
           3  JIM LONGNECKER            GROV  04/01  CLAR   1:08.01
           6  CHET HEARN                ERIE  10/00  JMST   1:11.97
200Free    1  CHET HEARN                ERIE  11/00  GRBG   2:42.28
           3  JIM LONGNECKER            GROV  04/01  CLAR   2:48.97
500Free    2  CHET HEARN                ERIE  10/00  JMST   7:38.03
1000Free   6  ROGER BROCKENBROUGH       ESPY  04/01  CLAR  20:10.51
           7  FRANK KUZMA               ERIE  04/01  CLAR  21:00.25
1650Free   2  RICHARD HUNKLER           CUMB  02/01  MAIL  26:08.93
          10  ROGER BROCKENBROUGH       ESPY  02/01  MAIL  34:03.42

                    Gender/Age Group: M70-74
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
50Back     2  GUS DIEHL                 BDFD  11/00  ERIE     40.91
25Brst     3  STAN PRAZER               GE    04/01  CLAR     18.81
50Brst     5  STAN PRAZER               GE    10/00  JMST     44.41
          12  JACK CONRY                NKEN  12/00  GRBG     55.41
100Brst    5  STAN PRAZER               GE    02/01  BRAD   1:46.52
           8  OLIVER GOODMAN            LHY   02/01  BRAD   1:58.87
          12  BEN PAMULA                ERIE  02/01  BRAD   2:21.56
200Brst    6  BEN PAMULA                ERIE  04/01  CLAR   5:19.46
25Fly      2  STAN PRAZER               GE    10/00  JMST     16.19
50Fly      3  STAN PRAZER               GE    04/01  CLAR     41.94
100Fly     3  BEN PAMULA                ERIE  03/01  HLBG   3:10.72
100IM      3  STAN PRAZER               GE    11/00  ERIE   1:32.78
100Free    6  STAN PRAZER               GE    10/00  JMST   1:26.47
1000Free   3  BEN PAMULA                ERIE  04/01  CLAR  23:53.19

                    Gender/Age Group: M75-79
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back     8  BILL HOGENMILLER          GE    10/00  JMST     26.81
50Back     8  BILL HOGENMILLER          GE    11/00  ERIE     58.17
          11  EBER GAYLORD              GROV  01/01  MEAD   1:11.13
100Back    6  BILL HOGENMILLER          GE    11/00  ERIE   2:14.70
25Brst     4  BILL HOGENMILLER          GE    11/00  ERIE     22.94
50Brst     4  BILL HOGENMILLER          GE    02/01  BRAD     52.72
25Fly      5  BILL HOGENMILLER          GE    02/01  BRAD     26.03
100IM      4  BILL HOGENMILLER          GE    01/01  MEAD   1:57.08
50Free     3  BILL HOGENMILLER          GE    02/01  BRAD     37.03
100Free    5  BILL HOGENMILLER          GE    02/01  BRAD   1:29.19
200Free    5  BILL HOGENMILLER          GE    01/01  MEAD   3:37.25

                    Gender/Age Group: M80-84
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back     6  BILL BERGER               GROV  02/01  CMU      33.71
           7  JOHN SABATINI             AVY   02/01  CMU      35.80
50Back     6  JOHN SABATINI             AVY   03/01  HLBG   1:19.13
           7  BILL BERGER               GROV  04/01  CLAR   1:20.32
100Back    3  EMIL DAESCHNER            ERIE  11/00  ERIE   2:20.52
25Brst     4  JOHN SABATINI             AVY   11/00  GRBG     33.14
           5  BILL BERGER               GROV  11/00  ERIE     33.92
           6  BEDE HINES                HLBG  03/01  HLBG     40.31
50Brst     5  JOHN SABATINI             AVY   02/01  CMU    1:19.12
           6  BILL BERGER               GROV  02/01  CMU    1:25.71
100IM      1  PAUL CRAGO                WHLG  11/00  GRBG   2:03.08
           2  EMIL DAESCHNER            ERIE  11/00  GRBG   2:05.19
25Free     5  JOHN SABATINI             AVY   11/00  GRBG     20.97
           8  BEDE HINES                HLBG  03/01  HLBG     22.87
           9  BILL BERGER               GROV  03/01  HLBG     26.03
50Free     7  JOHN SABATINI             AVY   10/00  JMST     49.50
           9  BILL BERGER               GROV  04/01  CLAR   1:03.74
100Free    7  BILL BERGER               GROV  04/01  CLAR   2:49.66
500Free    2  BEDE HINES                HLBG  10/00  CUMB  14:50.23

";
print	"<center>",   
        a({-href=>$amymsa},h3('AMYMSA')),
	"</center>",
	$q->end_html;
exit;
