#!/usr/bin/perl 

# top10swims2002.pl
# this is the template where we maintain Trophy's high points standing 
# 

use CGI qw(:standard);
$q = new CGI;
$script = 'top10swims2002.pl';

# HTML VARIABLES
$title = 'AMYMSA Top-10 Swims For the 2002-2003 Season';
$amymsa = '../AMYMSA-info.html';
$color = '../water.jpg';

# BEGIN HTML
print	$q->header(),
	"<body background = $color>",
	$q->start_html(-title=>$title),
	"<center>",
        a({-href=>$amymsa},h3('AMYMSA')),
        hr;     
print   pre,b,"
</center><left>
                  UPDATED 4/6/2003
                  
Here is a list of swims by people that have improved their Top-10
Times in an event or have broken into the Top-10 lists.  All swims
have occurred the current season (2002-2003) for the gender/age group
listed below. You will actually see that we are keeping track of 
more than just the top ten times.  

Individual swims are listed first and then the relays are at the bottom.

*******************************************************************
************************ INDIVIDUAL *******************************
*******************************************************************


                    Gender/Age Group: F18-19
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Free     4  DANIELLE KOCH             GRBG  03/03  HLBG     13.39

                    Gender/Age Group: F20-24
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Fly      6  LEIGH MATHER              SEWY  10/02  BUTL     13.32
50Fly      5  LEIGH MATHER              SEWY  01/03  AVY      29.18
200IM      5  LEIGH MATHER              SEWY  10/02  CUMB   2:26.70
50Free     3  LEIGH MATHER              SEWY  12/02  GCAC     26.73
500Free    6  CATHERINE KERN            ERIE  12/02  GCAC   5:49.95
1000Free   5  BECCA SURGENOR            GROV  04/03  CLAR  13:58.56
1650Free   1  LEIGH MATHER              SEWY  03/03  MAIL  19:50.33

                    Gender/Age Group: F25-29
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
100Back    2  MELISSA VARLAS            SHY   09/02  SEWY   1:05.68
200Brst    1  LAUREN KUHN               GROV  04/03  CLAR   2:33.98
25Fly      9  JESSICA PLATZ             ECYM  04/03  CLAR     13.70
50Fly      8  JESSICA PLATZ             ECYM  04/03  CLAR     30.31
100Fly     1  MELISSA VARLAS            SHY   09/02  SEWY   1:04.34
          11  KARIN STAMFORD            GRBG  11/02  GRBG   1:11.07
          12  WENDY MATTHEWS            GROV  11/02  ERIE   1:11.22
200Fly     5  WENDY MATTHEWS            GROV  12/02  GCAC   2:38.71
          11  LAUREN KUHN               GROV  02/03  JMST   2:48.21
100IM      5  LAUREN KUHN               GROV  04/03  CLAR   1:08.32
200IM     11  LAUREN KUHN               GROV  04/03  CLAR   2:32.73
400IM      7  WENDY MATTHEWS            GROV  04/03  CLAR   5:33.13
          10  LAUREN KUHN               GROV  01/03  AVY    5:38.44
          11  KARIN STAMFORD            GRBG  04/03  CLAR   5:43.33
25Free     6  LIZ CALIMERI              JMST  11/02  ERIE     12.36
50Free     5  LIZ CALIMERI              JMST  02/03  JMST     26.53
100Free    8  LIZ CALIMERI              JMST  02/03  JMST     59.22
          13  JESSICA PLATZ             ECYM  04/03  CLAR   1:00.44
200Free    5  KARIN STAMFORD            GRBG  03/03  HLBG   2:14.08
          11  JESSICA PLATZ             ECYM  11/02  ERIE   2:16.92
1000Free   7  WENDY MATTHEWS            GROV  04/03  CLAR  12:53.44
1650Free   4  WENDY MATTHEWS            GROV  03/03  MAIL  21:32.90
           8  KARIN STAMFORD            GRBG  03/03  MAIL  22:13.72
          18  LIZ CALIMERI              JMST  03/03  MAIL  23:38.03
          22  DANIELLE ANDELORA         JMST  03/03  MAIL  24:18.30
          23  ERIKA BECKSTROM           JMST  03/03  MAIL  24:22.03
          27  JESSICA PLATZ             ECYM  03/03  MAIL  25:10.32

                    Gender/Age Group: F30-34
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
100Back    1  LAURA BROCKENBROUGH       ESPY  04/03  CLAR   1:07.34
           5  BECKY ROSS                AVY   04/03  CLAR   1:15.36
          11  JUDY MARSH                JMST  01/03  AVY    1:18.81
25Brst     6  TAWNEY SCHMITT            HLBG  09/02  SEWY     16.37
200Brst    8  ELLEN BANICK KELLAR       GROV  01/03  AVY    2:56.08
100IM      2  LAURA BROCKENBROUGH       ESPY  04/03  CLAR   1:07.84
200Free   10  LAURA BROCKENBROUGH       ESPY  01/03  AVY    2:16.52
1000Free  11  MARLYN JENSEN             GROV  04/03  CLAR  15:01.13
          13  AIMEE MCKNIGHT            GROV  04/03  CLAR  15:29.33
1650Free  23  BECKY ROSS                AVY   03/03  MAIL  25:19.07
          24  JUDY MARSH                JMST  03/03  MAIL  25:30.25
          26  ELLEN BANICK KELLAR       GROV  03/03  MAIL  26:36.59
          36  YVETTE BECK               AVY   03/03  MAIL  28:41.10

                    Gender/Age Group: F35-39
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back     7  DIANE SANFORD             GROV  12/02  GCAC     16.20
50Back     4  BRENDA FREEMAN            AVY   11/02  GRBG     33.52
           6  NANETTE CUMMINGS          HLBG  09/02  SEWY     34.59
100Back    9  BRENDA FREEMAN            AVY   01/03  MEAD   1:20.32
          10  NANETTE CUMMINGS          HLBG  03/03  HLBG   1:20.47
200Back   10  LAURI WROBLEWSKI          SEWY  04/03  CLAR   2:58.15
25Brst     6  JEAN ZARGER               CORY  04/03  CLAR     16.43
50Brst    12  BRENDA FREEMAN            AVY   10/02  BUTL     37.86
100Brst   12  BRENDA FREEMAN            AVY   10/02  BUTL   1:23.68
          13  NANETTE CUMMINGS          HLBG  10/02  CUMB   1:24.54
200Brst    9  BRENDA FREEMAN            AVY   01/03  MEAD   3:05.78
          11  LAURI WROBLEWSKI          SEWY  04/03  CLAR   3:07.16
50Fly     10  CAROL IDE                 SHY   04/03  CLAR     32.86
100Fly    10  LAURI WROBLEWSKI          SEWY  04/03  CLAR   1:18.70
          11  CAROL IDE                 SHY   04/03  CLAR   1:19.09
          13  BRENDA FREEMAN            AVY   01/03  MEAD   1:21.54
200Fly     8  LAURI WROBLEWSKI          SEWY  12/02  GCAC   3:19.78
          10  BRENDA FREEMAN            AVY   12/02  GCAC   3:21.29
100IM      9  JEAN ZARGER               CORY  04/03  CLAR   1:13.63
200IM     12  LAURI WROBLEWSKI          SEWY  04/03  CLAR   2:50.09
400IM      7  LAURI WROBLEWSKI          SEWY  04/03  CLAR   6:02.10
25Free     9  CAROL IDE                 SHY   09/02  SEWY     13.35
          22  TERRI BATTLE              SHY   11/02  GRBG     14.24
          23  BETH MACIEJEWSKI          ERIE  11/02  ERIE     14.25
          30  ANDREA CARR               JMST  01/03  MEAD     15.62
1650Free   9  LAURI WROBLEWSKI          SEWY  03/03  MAIL  24:07.16
          14  JEAN ZARGER               CORY  03/03  MAIL  25:40.61
          16  NINA BELL                 MDVL  03/03  MAIL  26:20.50
          19  KATHY MCGILL              GROV  03/03  MAIL  27:26.45

                    Gender/Age Group: F40-44
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
100Back    7  GRACE BOJARSKI            ERIE  11/02  ERIE   1:22.00
200Brst    8  GRACE BOJARSKI            ERIE  11/02  ERIE   3:20.73
25Fly      5  ELIZABETH SOMERVILLE      BUTL  12/02  GCAC     14.53
50Fly      6  ELIZABETH SOMERVILLE      BUTL  04/03  CLAR     33.61
100Fly     1  ELIZABETH SOMERVILLE      BUTL  04/03  CLAR   1:15.04
200Fly     2  ELIZABETH SOMERVILLE      BUTL  04/03  CLAR   2:54.53
25Free     3  REBECCA PROVENZANO        SEWY  09/02  SEWY     13.12
50Free    13  GRACE BOJARSKI            ERIE  12/02  GCAC     30.41
100Free   16  JANE GREGG                GROV  12/02  GCAC   1:08.89
500Free   14  JANE GREGG                GROV  04/03  CLAR   7:39.00
1650Free   1  REBECCA PROVENZANO        SEWY  03/03  MAIL  20:31.56
           6  EVE DATER                 SHY   03/03  MAIL  24:21.21

                    Gender/Age Group: F45-49
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back     3  KIM GOLDSTROHM            GRBG  12/02  GCAC     16.87
           6  GRETCHEN DONALDSON        SEWY  04/03  CLAR     17.81
50Back     4  KIM GOLDSTROHM            GRBG  03/03  HLBG     36.63
100Back    2  NANCY GORINSKI            GRBG  11/02  ERIE   1:14.84
           4  KIM GOLDSTROHM            GRBG  09/02  SEWY   1:20.22
200Back    4  KIM GOLDSTROHM            GRBG  10/02  BUTL   2:57.06
           6  GRETCHEN DONALDSON        SEWY  04/03  CLAR   3:08.61
25Brst     1  NANCY GORINSKI            GRBG  03/03  HLBG     16.06
           5  LINDA BAKER               ECYM  11/02  ERIE     17.90
           9  KIM GOLDSTROHM            GRBG  04/03  CLAR     19.04
50Brst     1  NANCY GORINSKI            GRBG  02/03  JMST     36.14
           5  LINDA BAKER               ECYM  04/03  CLAR     39.55
          10  CAROL METZGER             SEWY  10/02  CUMB     43.30
          12  KIM GOLDSTROHM            GRBG  02/03  JMST     43.41
100Brst    1  NANCY GORINSKI            GRBG  12/02  GCAC   1:17.69
          12  KIM GOLDSTROHM            GRBG  12/02  GCAC   1:35.47
25Fly      4  KIM GOLDSTROHM            GRBG  02/03  JMST     15.00
           7  LINDA BAKER               ECYM  04/03  CLAR     15.71
50Fly      4  KIM GOLDSTROHM            GRBG  03/03  HLBG     33.79
           5  NANCY GORINSKI            GRBG  11/02  ERIE     34.50
          11  LINDA BAKER               ECYM  04/03  CLAR     38.04
          14  MELISSA SHAW              AVY   04/03  CLAR     39.55
100Fly     1  ROSANNA SIKORA            SHY   11/02  GRBG   1:17.63
           5  KIM GOLDSTROHM            GRBG  11/02  GRBG   1:28.72
           9  MELISSA SHAW              AVY   04/03  CLAR   1:33.63
          13  PATTY BROWN               GROV  01/03  MEAD   1:41.66
          15  NORA HIGGINS              GRBG  01/03  AVY    1:49.22
200Fly     1  NANCY GORINSKI            GRBG  10/02  BUTL   2:53.02
           5  KIM GOLDSTROHM            GRBG  02/03  JMST   3:38.35
           6  CAROL METZGER             SEWY  04/03  CLAR   3:38.70
100IM      5  KIM GOLDSTROHM            GRBG  03/03  HLBG   1:17.45
           6  LINDA BAKER               ECYM  04/03  CLAR   1:18.77
          12  CAROL METZGER             SEWY  01/03  AVY    1:25.67
200IM      6  KIM GOLDSTROHM            GRBG  12/02  GCAC   3:01.25
400IM      4  KIM GOLDSTROHM            GRBG  11/02  ERIE   6:35.20
           8  MELISSA SHAW              AVY   09/02  SEWY   7:21.03
25Free     1  KIM GOLDSTROHM            GRBG  03/03  HLBG     12.65
           6  LINDA BAKER               ECYM  11/02  ERIE     13.98
50Free     1  KIM GOLDSTROHM            GRBG  02/03  JMST     28.73
           7  LINDA BAKER               ECYM  04/03  CLAR     31.11
          13  GRETCHEN DONALDSON        SEWY  04/03  CLAR     32.60
100Free    1  KIM GOLDSTROHM            GRBG  10/02  BUTL   1:04.61
          18  GRETCHEN DONALDSON        SEWY  04/03  CLAR   1:17.96
200Free    2  ROSANNA SIKORA            SHY   04/03  CLAR   2:28.37
           4  KIM GOLDSTROHM            GRBG  01/03  AVY    2:32.85
500Free    4  KIM GOLDSTROHM            GRBG  10/02  BUTL   7:05.97
          13  CAROL METZGER             SEWY  04/03  CLAR   7:46.10
1650Free   4  NANCY GORINSKI            GRBG  03/03  MAIL  24:23.57
           5  KIM GOLDSTROHM            GRBG  03/03  MAIL  24:41.52
           6  CAROL METZGER             SEWY  03/03  MAIL  26:51.17
          12  GRETCHEN DONALDSON        SEWY  03/03  MAIL  28:36.00

                    Gender/Age Group: F50-54
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back     5  BECKY GANNON              BUTL  10/02  BUTL     18.98
          12  KATHY SCHRECKENGOST       ERIE  04/03  CLAR     21.13
50Back     6  BECKY GANNON              BUTL  11/02  ERIE     41.45
100Back    2  BECKY GANNON              BUTL  04/03  CLAR   1:29.35
          17  SHERRY MASON              MDVL  11/02  ERIE   1:50.21
200Back    2  CAROL ZACHERL             GROV  12/02  GCAC   3:13.72
           4  BECKY GANNON              BUTL  04/03  CLAR   3:15.00
          15  KATHY HOLTER              SHY   10/02  CUMB   4:14.42
50Brst     5  KATHLEEN ALTER            NKEN  04/03  CLAR     46.28
100Brst    7  KATHY SCHRECKENGOST       ERIE  04/03  CLAR   1:44.80
200Brst    7  SHERRY MASON              MDVL  11/02  ERIE   3:52.20
25Fly      1  KATHLEEN ALTER            NKEN  04/03  CLAR     15.87
           4  BECKY GANNON              BUTL  12/02  GCAC     17.60
           6  CAROL ZACHERL             GROV  12/02  GCAC     18.41
          10  KATHY SCHRECKENGOST       ERIE  04/03  CLAR     19.40
50Fly      5  BECKY GANNON              BUTL  01/03  AVY      41.54
          10  SHERRY MASON              MDVL  11/02  ERIE     46.59
100Fly     6  SHERRY MASON              MDVL  01/03  MEAD   1:53.35
200Fly     2  KATHY SCHRECKENGOST       ERIE  12/02  GCAC   4:06.16
100IM      2  BECKY GANNON              BUTL  04/03  CLAR   1:28.02
200IM      2  BECKY GANNON              BUTL  10/02  BUTL   3:18.31
          11  KATHY SCHRECKENGOST       ERIE  04/03  CLAR   3:37.33
400IM      7  SHERRY MASON              MDVL  01/03  MEAD   8:07.03
25Free     4  BECKY GANNON              BUTL  01/03  AVY      15.00
           6  KATHLEEN ALTER            NKEN  04/03  CLAR     15.17
50Free     4  BECKY GANNON              BUTL  04/03  CLAR     32.38
           7  CAROL ZACHERL             GROV  12/02  GCAC     33.55
          10  KATHY SCHRECKENGOST       ERIE  04/03  CLAR     35.55
100Free    3  BECKY GANNON              BUTL  04/03  CLAR   1:11.55
           5  CAROL ZACHERL             GROV  12/02  GCAC   1:14.88
           9  KATHY SCHRECKENGOST       ERIE  04/03  CLAR   1:22.04
200Free    1  BECKY GANNON              BUTL  04/03  CLAR   2:40.42
500Free    2  BECKY GANNON              BUTL  04/03  CLAR   7:13.40
          10  KATHY SCHRECKENGOST       ERIE  12/02  GCAC   8:39.26
1650Free   2  BECKY GANNON              BUTL  03/03  MAIL  25:15.89
           3  KATHY SCHRECKENGOST       ERIE  03/03  MAIL  28:53.99
          11  GAYE DOMSIC               ERIE  03/03  MAIL  34:43.33
          13  KATHY HOLTER              SHY   03/03  MAIL  34:59.14
          16  SHIRLEY BANKOVICH         GRBG  03/03  MAIL  36:43.12

                    Gender/Age Group: F55-59
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back     4  DIANA BERNER              GROV  10/02  CUMB     20.67
50Back     6  DIANA BERNER              GROV  01/03  AVY      46.84
           9  EVA WHITBECK              MDVL  01/03  MEAD     47.25
25Brst     4  DIANA BERNER              GROV  01/03  AVY      22.12
50Brst     5  DIANA BERNER              GROV  04/03  CLAR     49.07
100Brst    2  DIANA BERNER              GROV  02/03  UNIO   1:44.89
200Brst    4  DIANA BERNER              GROV  04/03  CLAR   3:57.54
25Fly      6  DIANA BERNER              GROV  12/02  GCAC     21.41
100IM      2  TINGLE BARNES             SHY   09/02  SEWY   1:28.15
          10  DIANA BERNER              GROV  01/03  AVY    1:44.90
25Free     3  DIANA BERNER              GROV  11/02  ERIE     16.09
50Free     9  DIANA BERNER              GROV  04/03  CLAR     39.94
100Free    1  TINGLE BARNES             SHY   10/02  BUTL   1:18.39
500Free    9  DIANA BERNER              GROV  02/03  UNIO   9:21.89
1650Free  14  DIANA BERNER              GROV  03/03  MAIL  35:18.68

                    Gender/Age Group: F60-64
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back     1  ELSIE RESBY               SHY   02/03  UNIO     18.73
          11  JUDY SPAHR                SHY   10/02  CUMB     23.43
          12  KATHY BLAIR               AVY   02/03  UNIO     23.51
50Back     1  DOTTY STEENSON            GRBG  01/03  AVY      43.98
           5  KATHY BLAIR               AVY   01/03  AVY      49.84
100Back    9  KATHY BLAIR               AVY   01/03  AVY    1:55.42
200Back    3  BOBBIE BRADEN             SHY   12/02  GCAC   3:49.20
          11  KATHY BLAIR               AVY   04/03  CLAR   4:22.74
25Brst     2  DOTTY STEENSON            GRBG  11/02  ERIE     22.24
           5  JUDY SPAHR                SHY   01/03  AVY      23.20
           9  KATHY BLAIR               AVY   01/03  AVY      24.77
50Brst     2  DOTTY STEENSON            GRBG  02/03  JMST     49.25
           4  JUDY SPAHR                SHY   10/02  CUMB     50.93
          11  KATHY BLAIR               AVY   04/03  CLAR     56.30
100Brst    2  DOTTY STEENSON            GRBG  04/03  CLAR   1:46.16
200Brst    2  DOTTY STEENSON            GRBG  11/02  ERIE   3:54.55
           5  JUDY SPAHR                SHY   09/02  SEWY   4:20.07
           6  ELSIE RESBY               SHY   11/02  GRBG   4:20.10
25Fly      1  BOBBIE BRADEN             SHY   12/02  GCAC     19.83
          10  KATHY BLAIR               AVY   04/03  CLAR     24.87
50Fly      1  DOTTY STEENSON            GRBG  01/03  AVY      49.95
           6  JUDY SPAHR                SHY   11/02  GRBG     55.70
100Fly     5  DOTTY STEENSON            GRBG  11/02  ERIE   2:11.84
           7  JUDY SPAHR                SHY   01/03  AVY    2:16.13
200Fly     1  BOBBIE BRADEN             SHY   12/02  GCAC   4:01.99
100IM      1  DOTTY STEENSON            GRBG  01/03  MEAD   1:25.19
          12  JUDY SPAHR                SHY   11/02  GRBG   2:07.82
200IM      1  BOBBIE BRADEN             SHY   12/02  GCAC   3:34.59
25Free     5  DOTTY STEENSON            GRBG  09/02  SEWY     17.75
50Free    10  KATHY BLAIR               AVY   02/03  UNIO     44.18
100Free    2  DOTTY STEENSON            GRBG  12/02  GCAC   1:26.89
500Free   12  KATHY BLAIR               AVY   02/03  UNIO  10:44.27
1000Free   2  DOTTY STEENSON            GRBG  04/03  CLAR  17:45.57
1650Free   3  DOTTY STEENSON            GRBG  03/03  MAIL  30:20.01
          14  KATHY BLAIR               AVY   03/03  MAIL  39:27.61

                    Gender/Age Group: F65-69
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
100Brst   12  ELAINE KUZMA              ERIE  10/02  CUMB   2:49.44
          13  PATRICIA HART             GRBG  10/02  CUMB   2:54.24
100Fly     5  PATRICIA HART             GRBG  01/03  AVY    3:31.38
           6  ELAINE KUZMA              ERIE  11/02  ERIE   3:34.79
200Fly     4  PATRICIA HART             GRBG  10/02  BUTL   7:32.79
           5  ELAINE KUZMA              ERIE  10/02  CUMB   7:39.90
100IM     12  ELAINE KUZMA              ERIE  01/03  MEAD   2:30.11
          13  PATRICIA HART             GRBG  03/03  HLBG   2:32.88
200IM      7  ELAINE KUZMA              ERIE  04/03  CLAR   5:35.63
           8  PATRICIA HART             GRBG  02/03  UNIO   5:45.97
400IM      4  PATRICIA HART             GRBG  04/03  CLAR  11:43.26
           5  ELAINE KUZMA              ERIE  11/02  ERIE  12:56.70
50Free     4  MARYLEE MEDVE             SHY   12/02  GCAC     41.27
1000Free   6  ELAINE KUZMA              ERIE  04/03  CLAR  22:51.11
1650Free   8  ELAINE KUZMA              ERIE  03/03  MAIL  38:49.22
          10  PATRICIA HART             GRBG  03/03  MAIL  42:47.42

                    Gender/Age Group: F70-74
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back     9  CARRIE PLUMBO             AVY   12/02  GCAC     28.41
100Back    1  ALICE SLUSS               AVY   01/03  AVY    1:49.66
200Back    6  SALLY MARTIN              SHY   10/02  CUMB   4:50.26
25Brst     5  ALICE SLUSS               AVY   03/03  HLBG     28.74
50Brst     4  SALLY MARTIN              SHY   10/02  CUMB   1:02.15
          12  CARRIE PLUMBO             AVY   04/03  CLAR   1:15.87
25Fly      1  ALICE SLUSS               AVY   10/02  CUMB     19.46
200Fly     3  SALLY MARTIN              SHY   10/02  CUMB   6:30.19
100IM      1  ALICE SLUSS               AVY   01/03  AVY    1:55.68
50Free     1  ALICE SLUSS               AVY   10/02  CUMB     38.51
           5  SALLY MARTIN              SHY   10/02  BUTL     46.46
100Free    1  ALICE SLUSS               AVY   04/03  CLAR   1:31.42
500Free    1  SALLY MARTIN              SHY   10/02  CUMB  10:21.41

                    Gender/Age Group: F75-79
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back     1  JUDY YOUNG                JMST  10/02  BUTL     23.50
50Back     1  JUDY YOUNG                JMST  11/02  ERIE     52.46
           3  PEG MENGES                SHY   09/02  SEWY     56.43
200Back    2  PEG MENGES                SHY   10/02  BUTL   4:20.85
50Brst     3  PEG MENGES                SHY   10/02  BUTL   1:07.82
50Fly      1  PEG MENGES                SHY   11/02  ERIE   1:00.84
25Free     1  JUDY YOUNG                JMST  11/02  ERIE     20.51
           8  BETTY SCHULTE             GRBG  11/02  GRBG     32.89
50Free     1  JUDY YOUNG                JMST  02/03  JMST     45.20
          11  BETTY SCHULTE             GRBG  10/02  BUTL   1:17.94
100Free    1  JUDY YOUNG                JMST  02/03  JMST   1:42.04
200Free    1  JUDY YOUNG                JMST  11/02  ERIE   3:54.95
500Free    1  JUDY YOUNG                JMST  02/03  JMST  10:25.11
1650Free   1  JUDY YOUNG                JMST  03/03  MAIL  34:25.02
           2  PEG MENGES                SHY   03/03  MAIL  38:36.73

                    Gender/Age Group: F80-84
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
50Back     1  BETTY PRYCL               GRBG  11/02  GRBG   1:16.80
100Back    1  BETTY PRYCL               GRBG  09/02  SEWY   2:54.66
200Back    1  BETTY PRYCL               GRBG  10/02  CUMB   6:15.31
25Brst     1  BETTY PRYCL               GRBG  11/02  GRBG     30.66
200Brst    1  BETTY PRYCL               GRBG  11/02  ERIE   6:08.20
50Fly      1  BETTY PRYCL               GRBG  04/03  CLAR   1:20.90
100IM      1  BETTY PRYCL               GRBG  04/03  CLAR   2:31.00
25Free     1  BETTY PRYCL               GRBG  04/03  CLAR     23.75
200Free    1  BETTY PRYCL               GRBG  11/02  ERIE   4:29.07

                    Gender/Age Group: M18-19
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
50Back    10  BEN MIHALKO               UNIO  09/02  SEWY     36.56
25Brst    10  BEN MIHALKO               UNIO  09/02  SEWY     16.94
50Brst     8  BRANDON BURKE             UNIO  02/03  UNIO     34.76
100Brst   10  BRANDON BURKE             UNIO  02/03  UNIO   1:20.84

                    Gender/Age Group: M20-24
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
100Fly     5  ADRIAN FIGUEROA           GROV  04/03  CLAR     55.46
200Fly     1  ADRIAN FIGUEROA           GROV  02/03  UNIO   2:04.17
200IM     10  ADRIAN FIGUEROA           GROV  12/02  GCAC   2:13.27
1650Free   2  ADRIAN FIGUEROA           GROV  03/03  MAIL  19:07.70

                    Gender/Age Group: M25-29
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
1650Free  21  DAN PRUZINSKY             GRBG  03/03  MAIL  23:43.23

                    Gender/Age Group: M30-34
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back    10  SEAN GALLAGHER            CUMB  10/02  CUMB     13.23
50Back     5  BRIAN EDMISTER            BDFD  04/03  CLAR     27.53
           7  DAN CONFER                BDFD  04/03  CLAR     27.78
100Back    1  BILL WHITE                SEWY  11/02  ERIE     58.59
50Brst     5  SEAN GALLAGHER            CUMB  10/02  CUMB     29.74
25Fly      3  NICK WEIS                 BDFD  04/03  CLAR     11.37
           4  BILL WHITE                SEWY  12/02  GCAC     11.42
50Fly      1  JOHN LANDRETH             SHY   09/02  SEWY     24.09
           3  BILL WHITE                SEWY  11/02  GRBG     25.28
100Fly     1  JOHN LANDRETH             SHY   09/02  SEWY     54.08
           8  NICK WEIS                 BDFD  04/03  CLAR     57.71
100IM      1  BILL WHITE                SEWY  11/02  GRBG     55.82
           2  JOHN LANDRETH             SHY   09/02  SEWY     56.23
           6  BRIAN EDMISTER            BDFD  04/03  CLAR     58.77
           9  DAN CONFER                BDFD  04/03  CLAR     59.37
200IM      1  BILL WHITE                SEWY  12/02  GCAC   2:04.75
          10  BRIAN EDMISTER            BDFD  04/03  CLAR   2:13.46
400IM      2  BILL WHITE                SEWY  01/03  AVY    4:37.22
25Free     3  BILL WHITE                SEWY  01/03  AVY      10.56
50Free     1  BILL WHITE                SEWY  01/03  MEAD     22.32
           3  DAN CONFER                BDFD  04/03  CLAR     22.64
          11  NICK WEIS                 BDFD  04/03  CLAR     23.70
100Free    3  BILL WHITE                SEWY  02/03  JMST     49.48
200Free    5  JOHN LANDRETH             SHY   09/02  SEWY   1:54.16
           6  BILL WHITE                SEWY  11/02  ERIE   1:54.27
500Free   11  BRIAN EDMISTER            BDFD  04/03  CLAR   5:27.01
1650Free   2  BILL WHITE                SEWY  03/03  MAIL  18:31.29
          27  MITCH SIMONS              JMST  03/03  MAIL  21:57.35

                    Gender/Age Group: M35-39
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
100Back    4  JIM SKIRBOLL              SHY   04/03  CLAR   1:01.43
          11  RANDY MCELWAIN            BUTL  11/02  GRBG   1:05.92
200Back    6  JIM SKIRBOLL              SHY   04/03  CLAR   2:21.25
          12  RANDY MCELWAIN            BUTL  10/02  BUTL   2:25.02
25Brst     5  BILL POWERS               ESPY  01/03  MEAD     13.53
          10  CHRIS JOHNSON             JMST  01/03  MEAD     13.80
          12  BRAD SLUSS                AVY   04/03  CLAR     13.96
50Brst     8  CHRIS JOHNSON             JMST  12/02  GCAC     30.77
100Brst    9  CHRIS JOHNSON             JMST  02/03  JMST   1:07.77
200Brst    1  BILL POWERS               ESPY  01/03  MEAD   2:25.06
           7  CHRIS JOHNSON             JMST  01/03  MEAD   2:30.09
25Fly      1  BRAD SLUSS                AVY   10/02  CUMB     10.90
50Fly      5  JIM SKIRBOLL              SHY   04/03  CLAR     26.13
          11  BRAD SLUSS                AVY   04/03  CLAR     26.38
100Fly     5  JIM SKIRBOLL              SHY   04/03  CLAR     58.19
100IM      6  JIM SKIRBOLL              SHY   04/03  CLAR     59.88
          10  BILL POWERS               ESPY  01/03  AVY    1:01.62
          12  KEVIN LOUIS               ERIE  01/03  MEAD   1:02.59
25Free     8  KEVIN LOUIS               ERIE  04/03  CLAR     11.01
100Free    3  JIM SKIRBOLL              SHY   04/03  CLAR     52.48
200Free   10  KEVIN LOUIS               ERIE  01/03  MEAD   2:00.86
1650Free  21  JIM SKIRBOLL              SHY   03/03  MAIL  22:22.08
          24  MICHAEL GIUNTA            GRBG  03/03  MAIL  22:59.98

                    Gender/Age Group: M40-44
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
50Back    11  PRESTON TEST              SEWY  01/03  AVY      30.28
200Back    1  GLENN BATTLE              SHY   04/03  CLAR   2:05.06
           5  FRED MUNSON               SHY   12/02  GCAC   2:26.38
25Fly      6  TOM ZEHMISCH              GROV  02/03  JMST     12.10
50Fly      1  GLENN BATTLE              SHY   09/02  SEWY     25.75
           9  TOM ZEHMISCH              GROV  04/03  CLAR     27.05
100Fly     4  GLENN BATTLE              SHY   11/02  GRBG     59.78
           8  TOM ZEHMISCH              GROV  04/03  CLAR   1:01.25
200Fly     1  GLENN BATTLE              SHY   04/03  CLAR   2:11.31
100IM     12  PRESTON TEST              SEWY  01/03  AVY    1:03.59
200IM      1  GLENN BATTLE              SHY   04/03  CLAR   2:07.21
          10  TOM ZEHMISCH              GROV  04/03  CLAR   2:22.86
          11  PRESTON TEST              SEWY  12/02  GCAC   2:24.66
25Free     5  PRESTON TEST              SEWY  01/03  MEAD     10.72
50Free    16  TOM ZEHMISCH              GROV  04/03  CLAR     24.92
200Free    1  GLENN BATTLE              SHY   11/02  GRBG   1:57.50
          10  TOM ZEHMISCH              GROV  04/03  CLAR   2:02.14
500Free    1  GLENN BATTLE              SHY   04/03  CLAR   5:07.81
           4  FRED MUNSON               SHY   12/02  GCAC   5:33.87
1000Free  12  MARK KUCHERER             CLFD  04/03  CLAR  13:11.35
1650Free   1  GLENN BATTLE              SHY   03/03  MAIL  18:22.38
           8  TOM ZEHMISCH              GROV  03/03  MAIL  20:25.64
          21  MARK KUCHERER             CLFD  03/03  MAIL  22:09.28
          29  RICK STACHEL              SHY   03/03  MAIL  23:33.23
          37  DENNIS SCHAUMAN           SEWY  03/03  MAIL  24:20.81

                    Gender/Age Group: M45-49
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back     3  NEIL WALLACE              GROV  04/03  CLAR     13.37
           9  JOHN BAUMAN               ERIE  04/03  CLAR     14.63
50Back     2  NEIL WALLACE              GROV  04/03  CLAR     28.18
           5  CHARLIE DAILEY            ERIE  04/03  CLAR     30.26
           7  DALE WAGNER               SHY   09/02  SEWY     31.01
100Back    1  NEIL WALLACE              GROV  04/03  CLAR   1:00.72
           6  STEVE LOVE                GRBG  04/03  CLAR   1:05.71
           7  JOHN BAUMAN               ERIE  04/03  CLAR   1:05.76
          12  CHARLIE DAILEY            ERIE  11/02  ERIE   1:10.87
200Back    1  NEIL WALLACE              GROV  04/03  CLAR   2:11.64
           6  JOHN BAUMAN               ERIE  02/03  JMST   2:23.32
          12  SCOTT GARSO               AVY   12/02  GCAC   2:41.98
25Brst     8  SCOTT GARSO               AVY   03/03  HLBG     14.95
50Brst    10  CHARLIE DAILEY            ERIE  02/03  JMST     32.87
100Brst    5  LOREN HERSHBERGER         HLBG  12/02  GCAC   1:12.28
          10  CHARLIE DAILEY            ERIE  12/02  GCAC   1:14.02
          14  SCOTT GARSO               AVY   04/03  CLAR   1:15.64
200Brst    9  SCOTT GARSO               AVY   01/03  AVY    2:46.19
          17  CHARLIE DAILEY            ERIE  11/02  ERIE   2:52.53
25Fly      5  CHARLIE DAILEY            ERIE  02/03  JMST     12.41
50Fly     10  CHARLIE DAILEY            ERIE  03/03  HLBG     28.46
          11  MAC MARTIN                SHY   03/03  HLBG     28.90
          12  STEVE LOVE                GRBG  03/03  HLBG     29.06
          14  SCOTT GARSO               AVY   03/03  HLBG     29.16
100Fly    12  SCOTT GARSO               AVY   03/03  HLBG   1:07.32
          13  CHARLIE DAILEY            ERIE  01/03  MEAD   1:09.20
200Fly     7  LOREN HERSHBERGER         HLBG  12/02  GCAC   2:48.01
          12  CHARLIE DAILEY            ERIE  12/02  GCAC   2:53.36
100IM      4  CHARLIE DAILEY            ERIE  03/03  HLBG   1:03.53
          10  MAC MARTIN                SHY   03/03  HLBG   1:05.24
          12  SCOTT GARSO               AVY   03/03  HLBG   1:06.95
          13  STEVE LOVE                GRBG  11/02  GRBG   1:07.53
200IM      5  CHARLIE DAILEY            ERIE  04/03  CLAR   2:27.42
           6  MAC MARTIN                SHY   12/02  GCAC   2:30.21
          11  SCOTT GARSO               AVY   02/03  UNIO   2:32.32
400IM     13  SCOTT GARSO               AVY   01/03  AVY    5:54.02
50Free     4  CHARLIE DAILEY            ERIE  02/03  JMST     24.41
100Free    5  CHARLIE DAILEY            ERIE  04/03  CLAR     54.15
           7  NEIL WALLACE              GROV  04/03  CLAR     54.56
          11  JOHN BAUMAN               ERIE  12/02  GCAC     55.68
200Free    4  STEVE LOVE                GRBG  04/03  CLAR   1:59.92
           5  NEIL WALLACE              GROV  04/03  CLAR   2:01.06
           7  JOHN BAUMAN               ERIE  04/03  CLAR   2:02.73
          13  DALE WAGNER               SHY   09/02  SEWY   2:11.50
          18  CHARLIE DAILEY            ERIE  11/02  ERIE   2:16.81
500Free    3  NEIL WALLACE              GROV  04/03  CLAR   5:30.06
           5  JOHN BAUMAN               ERIE  04/03  CLAR   5:33.19
           7  STEVE LOVE                GRBG  04/03  CLAR   5:36.72
          16  RON JOHNSTON              HLBG  04/03  CLAR   6:18.46
1650Free   3  MAC MARTIN                SHY   03/03  MAIL  19:48.00
          16  LOREN HERSHBERGER         HLBG  03/03  MAIL  23:14.65
          18  SCOTT GARSO               AVY   03/03  MAIL  23:30.80

                    Gender/Age Group: M50-54
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back     2  JIM THORNTON              SEWY  12/02  GCAC     13.67
           4  MARK LIVEZEY              GROV  04/03  CLAR     14.13
          13  JIM STARRETT              SHY   04/03  CLAR     15.29
50Back     2  JIM THORNTON              SEWY  01/03  AVY      29.61
           3  MARK LIVEZEY              GROV  04/03  CLAR     30.38
          11  JIM STARRETT              SHY   04/03  CLAR     33.19
          16  TOM MANN                  JMST  11/02  ERIE     34.17
100Back    1  JIM THORNTON              SEWY  01/03  MEAD   1:03.88
           4  MARK LIVEZEY              GROV  01/03  AVY    1:08.00
          10  BILL LAWRENCE             MDVL  04/03  CLAR   1:14.69
          14  JIM STARRETT              SHY   04/03  CLAR   1:17.73
          17  DAVID YOUNG               JMST  04/03  CLAR   1:19.76
200Back    1  JIM THORNTON              SEWY  12/02  GCAC   2:20.41
           2  STEVE MUTHLER             LHY   04/03  CLAR   2:25.84
           3  ANDRE WEISBROD            SEWY  04/03  CLAR   2:32.38
           5  MARK LIVEZEY              GROV  04/03  CLAR   2:37.16
           7  BILL LAWRENCE             MDVL  04/03  CLAR   2:40.62
          13  DAVID YOUNG               JMST  02/03  JMST   2:54.37
25Brst     2  STEVE MUTHLER             LHY   04/03  CLAR     14.29
           4  DAVID ROTTHOFF            SHY   11/02  ERIE     14.84
           5  TOM MANN                  JMST  01/03  MEAD     15.07
           6  BILL LAWRENCE             MDVL  11/02  ERIE     15.10
           7  JIM THORNTON              SEWY  11/02  GRBG     15.41
          13  DAN ANDRUS                GRBG  01/03  MEAD     15.95
          16  ANDRE WEISBROD            SEWY  11/02  ERIE     16.41
50Brst     2  DAVID ROTTHOFF            SHY   04/03  CLAR     32.66
           4  JIM THORNTON              SEWY  12/02  GCAC     33.35
           6  BILL LAWRENCE             MDVL  02/03  UNIO     33.96
           8  TOM MANN                  JMST  12/02  GCAC     34.31
          23  RICH FERRO                HCY   10/02  CUMB     39.71
          27  JEFF DOWDELL              HCY   10/02  CUMB     43.75
100Brst    2  JIM THORNTON              SEWY  02/03  JMST   1:14.30
           4  DAVID ROTTHOFF            SHY   04/03  CLAR   1:14.65
           5  BILL LAWRENCE             MDVL  04/03  CLAR   1:14.87
           6  GARY MATYKO               SHY   04/03  CLAR   1:16.41
          15  TOM MANN                  JMST  12/02  GCAC   1:20.78
200Brst    1  JIM THORNTON              SEWY  01/03  AVY    2:42.30
           2  GARY MATYKO               SHY   04/03  CLAR   2:44.97
           3  BILL LAWRENCE             MDVL  04/03  CLAR   2:45.85
          17  DAVID ROTTHOFF            SHY   04/03  CLAR   3:09.24
25Fly      1  STEVE MUTHLER             LHY   04/03  CLAR     11.96
           2  FRANK HARTYE              HLBG  10/02  CUMB     12.26
           3  JIM THORNTON              SEWY  12/02  GCAC     12.29
50Fly      2  JIM THORNTON              SEWY  09/02  SEWY     27.12
           8  GARY MATYKO               SHY   04/03  CLAR     29.11
          13  TOM MANN                  JMST  01/03  MEAD     30.01
          16  DAVID ROTTHOFF            SHY   11/02  ERIE     30.71
100Fly     1  JIM THORNTON              SEWY  09/02  SEWY   1:00.38
           2  FRANK HARTYE              HLBG  03/03  HLBG   1:01.75
200Fly     1  JIM THORNTON              SEWY  02/03  JMST   2:21.35
           4  STEVE MUTHLER             LHY   04/03  CLAR   2:49.11
           8  BILL LAWRENCE             MDVL  02/03  JMST   3:01.12
100IM      1  JIM THORNTON              SEWY  11/02  GRBG   1:03.28
           2  GARY MATYKO               SHY   01/03  AVY    1:03.77
           3  STEVE MUTHLER             LHY   04/03  CLAR   1:04.00
           8  ANDRE WEISBROD            SEWY  04/03  CLAR   1:07.68
           9  MARK LIVEZEY              GROV  04/03  CLAR   1:08.78
          11  BILL LAWRENCE             MDVL  03/03  HLBG   1:09.20
          13  DAVID ROTTHOFF            SHY   11/02  ERIE   1:10.40
200IM      1  JIM THORNTON              SEWY  10/02  BUTL   2:17.29
           3  GARY MATYKO               SHY   04/03  CLAR   2:18.76
           5  BILL LAWRENCE             MDVL  04/03  CLAR   2:32.40
400IM      1  JIM THORNTON              SEWY  09/02  SEWY   4:59.52
           2  GARY MATYKO               SHY   04/03  CLAR   5:01.89
           5  BILL LAWRENCE             MDVL  04/03  CLAR   5:35.22
          11  ANDRE WEISBROD            SEWY  04/03  CLAR   6:05.49
25Free     2  JIM THORNTON              SEWY  01/03  MEAD     11.03
          11  DAVID ROTTHOFF            SHY   11/02  ERIE     11.81
          12  MARK LIVEZEY              GROV  11/02  ERIE     12.02
          15  ANDRE WEISBROD            SEWY  03/03  HLBG     12.12
50Free     1  JIM THORNTON              SEWY  10/02  BUTL     24.28
100Free    1  JIM THORNTON              SEWY  04/03  CLAR     53.02
           6  GARY MATYKO               SHY   12/02  GCAC     58.09
           7  STEVE MUTHLER             LHY   12/02  GCAC     58.11
          10  BILL LAWRENCE             MDVL  02/03  UNIO     59.68
          15  DAVID ROTTHOFF            SHY   12/02  GCAC   1:00.56
200Free    1  JIM THORNTON              SEWY  01/03  MEAD   1:56.07
           7  BILL LAWRENCE             MDVL  03/03  HLBG   2:15.39
500Free    1  JIM THORNTON              SEWY  04/03  CLAR   5:20.35
           7  BILL LAWRENCE             MDVL  02/03  UNIO   6:27.93
1000Free   1  JIM THORNTON              SEWY  04/03  CLAR  11:15.86
1650Free   1  JIM THORNTON              SEWY  03/03  MAIL  18:53.69
           6  BILL LAWRENCE             MDVL  03/03  MAIL  22:52.82
           9  LEE GUSTAFSON             HCY   03/03  MAIL  23:23.50
          14  DAVID ROTTHOFF            SHY   03/03  MAIL  24:00.63
          24  DAVID YOUNG               JMST  03/03  MAIL  26:25.01
          37  KYLE KIMES                ESPY  03/03  MAIL  28:50.55

                    Gender/Age Group: M55-59
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Brst     3  JACK MCINTYRE             CORY  04/03  CLAR     15.97
           9  DALE SIRINEK              SEWY  11/02  ERIE     17.05
50Brst     3  JACK MCINTYRE             CORY  02/03  JMST     36.33
100Brst    8  JACK MCINTYRE             CORY  04/03  CLAR   1:25.80
200Brst    7  MARK BARNHART             GRBG  01/03  AVY    3:12.64
25Fly     12  JACK MCINTYRE             CORY  04/03  CLAR     15.20
100Fly    10  JACK MCINTYRE             CORY  04/03  CLAR   1:26.48
100IM     12  BOB CONCILUS              MDVL  01/03  MEAD   1:20.77
25Free     8  OMER AKIN                 SHY   04/03  CLAR     12.65
500Free   14  PETER LAUER               GROV  04/03  CLAR   7:19.18
1000Free   7  PETER LAUER               GROV  04/03  CLAR  15:42.39
1650Free  10  PETER LAUER               GROV  03/03  MAIL  26:22.88
          20  JACK MCINTYRE             CORY  03/03  MAIL  30:02.64
          32  DAVID ACKER               ERIE  03/03  MAIL  49:30.01

                    Gender/Age Group: M60-64
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
50Back     5  MEL TREFONOFF             ERIE  11/02  ERIE     36.19
200Back    3  BOB GARDNER               CUMB  10/02  CUMB   3:04.75
25Brst     3  MEL TREFONOFF             ERIE  11/02  ERIE     16.93
25Fly      5  MEL TREFONOFF             ERIE  12/02  GCAC     15.01
1650Free  10  TOM SMITH                 SHY   03/03  MAIL  28:38.02
          20  RICHARD ROSENZWEIG        SHY   03/03  MAIL  38:28.58

                    Gender/Age Group: M65-69
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back     2  BILL RADACK               JMST  02/03  JMST     16.10
200Back    4  BILL RADACK               JMST  10/02  BUTL   3:10.85
          11  JIMMY GOLDMAN             SHY   04/03  CLAR   3:39.90
100Brst    6  BILL RADACK               JMST  10/02  BUTL   1:32.39
25Fly      7  BILL RADACK               JMST  10/02  BUTL     15.36
50Fly      5  AL ROSE                   SHY   01/03  AVY      37.65
200Fly     7  BILL SACHSE               BDFD  12/02  GCAC   5:40.62
50Free     4  BILL RADACK               JMST  02/03  JMST     28.96
100Free    5  BILL RADACK               JMST  10/02  BUTL   1:10.48
1000Free   6  ROGER BROCKENBROUGH       ESPY  04/03  CLAR  19:56.42

                    Gender/Age Group: M70-74
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back     1  JIM LONGNECKER            GROV  04/03  CLAR     17.34
          11  FRANK KUZMA               ERIE  04/03  CLAR     23.64
50Back     1  JIM LONGNECKER            GROV  04/03  CLAR     38.87
          10  FRANK KUZMA               ERIE  11/02  GRBG     54.44
100Back    1  JIM LONGNECKER            GROV  04/03  CLAR   1:28.23
200Back    8  FRANK KUZMA               ERIE  02/03  UNIO   4:57.82
25Brst     6  JIM LONGNECKER            GROV  11/02  ERIE     19.26
200Brst    3  JIM LONGNECKER            GROV  11/02  GRBG   3:58.68
           8  FRANK KUZMA               ERIE  04/03  CLAR   5:04.79
25Fly      6  JIM LONGNECKER            GROV  02/03  JMST     17.59
50Fly      3  JIM LONGNECKER            GROV  11/02  ERIE     39.13
100Fly     1  JIM LONGNECKER            GROV  11/02  ERIE   1:36.20
           4  FRANK KUZMA               ERIE  01/03  MEAD   3:09.84
200Fly     1  JIM LONGNECKER            GROV  02/03  JMST   3:41.43
           3  FRANK KUZMA               ERIE  10/02  CUMB   7:02.75
100IM      2  JIM LONGNECKER            GROV  04/03  CLAR   1:27.21
          10  FRANK KUZMA               ERIE  01/03  MEAD   1:59.54
200IM      1  JIM LONGNECKER            GROV  04/03  CLAR   3:21.69
           6  FRANK KUZMA               ERIE  02/03  UNIO   4:59.87
400IM      2  FRANK KUZMA               ERIE  04/03  CLAR  10:49.83
           3  BEN PAMULA                ERIE  01/03  MEAD  11:09.35
25Free     3  JIM LONGNECKER            GROV  11/02  ERIE     14.19
50Free     3  JIM LONGNECKER            GROV  10/02  BUTL     32.42
100Free    1  JIM LONGNECKER            GROV  04/03  CLAR   1:11.49
200Free    2  JIM LONGNECKER            GROV  09/02  SEWY   2:54.53
          13  FRANK KUZMA               ERIE  11/02  ERIE   3:54.15
500Free    7  FRANK KUZMA               ERIE  04/03  CLAR   9:59.80
1000Free   3  FRANK KUZMA               ERIE  04/03  CLAR  20:33.58
1650Free   5  FRANK KUZMA               ERIE  03/03  MAIL  34:27.15

                    Gender/Age Group: M75-79
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back     9  BILL HOGENMILLER          ERIE  12/02  GCAC     26.92
50Back     9  BILL HOGENMILLER          ERIE  11/02  ERIE   1:00.57
          12  BERNIE KISIEL             ERIE  01/03  MEAD   1:07.70
          14  BILL KENNEDY              MDVL  11/02  ERIE   1:12.20
100Back    9  BILL KENNEDY              MDVL  01/03  MEAD   2:41.30
          10  BERNIE KISIEL             ERIE  03/03  HLBG   2:46.23
25Brst     4  BILL HOGENMILLER          ERIE  11/02  ERIE     22.60
           6  BILL KENNEDY              MDVL  01/03  MEAD     23.32
50Brst     5  BILL HOGENMILLER          ERIE  12/02  GCAC     53.11
           7  BILL KENNEDY              MDVL  10/02  BUTL     58.20
100Brst    7  BILL KENNEDY              MDVL  10/02  BUTL   2:31.68
200Brst    5  BILL HOGENMILLER          ERIE  11/02  ERIE   4:42.84
100IM      1  THOMAS SMITH              SHY   09/02  SEWY   1:27.15
           6  BILL HOGENMILLER          ERIE  04/03  CLAR   1:59.94
           9  BILL KENNEDY              MDVL  01/03  MEAD   2:23.35
25Free     5  BILL HOGENMILLER          ERIE  01/03  MEAD     16.17
50Free     5  BILL HOGENMILLER          ERIE  12/02  GCAC     39.02
100Free    6  BILL HOGENMILLER          ERIE  12/02  GCAC   1:30.91
200Free    7  BILL HOGENMILLER          ERIE  04/03  CLAR   3:52.28

                    Gender/Age Group: M80-84
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
50Fly      1  PAUL CRAGO                WHLG  09/02  SEWY     59.20

                    Gender/Age Group: M85-89
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back     1  EMIL DAESCHNER            ERIE  12/02  GCAC     27.08
50Back     1  EMIL DAESCHNER            ERIE  04/03  CLAR   1:03.38
25Brst     1  EMIL DAESCHNER            ERIE  01/03  MEAD     24.71
50Brst     1  EMIL DAESCHNER            ERIE  12/02  GCAC     59.47
100Brst    1  EMIL DAESCHNER            ERIE  10/02  BUTL   2:16.15
25Fly      1  EMIL DAESCHNER            ERIE  12/02  GCAC     29.26
50Fly      1  EMIL DAESCHNER            ERIE  09/02  SEWY   1:12.94
100IM      1  EMIL DAESCHNER            ERIE  11/02  ERIE   2:11.84
25Free     1  EMIL DAESCHNER            ERIE  09/02  SEWY     23.04
50Free     1  EMIL DAESCHNER            ERIE  12/02  GCAC     51.80


*******************************************************************
*************************** RELAYS ********************************
*******************************************************************


MIXED 200YD FREESTYLE RELAY ************************

    Mixed Relay Results:
AGE GROUP:  140 
Place  Time       Total Age  Team\@(Meet)
 8    1:55.06      153       SEWY\@GROVE CITY YMCA 2002
     LEIGH MATHER 24F, LAURI WROBLEWSKI 38F, JIM THORNTON 50M, PRESTON TEST 41M

AGE GROUP:  260 
Place  Time       Total Age  Team\@(Meet)
 9    3:37.47      263       ERIE\@JAMESTOWN YMCA 2003
     EMIL DAESCHNER 85M, ELAINE KUZMA 65F, DAVID ACKER 57M, NANCY FULLER 56F
 10   3:39.19      271       ERIE\@BUTLER
     EMIL DAESCHNER 85M, BEN PAMULA 73M, ELAINE KUZMA 65F, SUE TOWER 48F


MIXED 200YD MEDLEY RELAY ************************

    Mixed Relay Results:

AGE GROUP:  100 
Place  Time       Total Age  Team\@(Meet)
 14   2:03.51      132       GROV\@GREENSBURG YMCA
     GRANT MCKNIGHT 31M, LAUREN KUHN 28F, TOM ZEHMISCH 44M, ELLEN BANICK KELLAR 30F

AGE GROUP:  140 
Place  Time       Total Age  Team\@(Meet)
 7    2:03.66      142       SEWY\@MEADVILLE YMCA
     LAURI WROBLEWSKI 38F, LEIGH MATHER 24F, PRESTON TEST 41M, RONALD JACOBS 39M

AGE GROUP:  180 
Place  Time       Total Age  Team\@(Meet)
 1    2:11.19      180       SEWY\@ALLEGHENY VALLEY YMCA
     ANDRE WEISBROD 53M, LAURI WROBLEWSKI 38F, JIM THORNTON 50M, CAROL METZGER 46F
 3    2:18.34      180       GROV\@ALLEGHENY VALLEY YMCA
     MARK LIVEZEY 51M, ELLEN BANICK KELLAR 30F, TOM ZEHMISCH 44M, DIANA BERNER 55F
 8    2:26.87      180       SEWY\@HOLLIDAYSBURG YMCA
     CAROL METZGER 46F, ANDRE WEISBROD 53M, JIM VANBUSKIRK 50M, LAURI WROBLEWSKI 38F

AGE GROUP:  260 
Place  Time       Total Age  Team\@(Meet)
 1    3:30.42      264       ERIE\@ERIE YMCA 2002
     ELAINE KUZMA 65F, EMIL DAESCHNER 85M, BETH MACIEJEWSKI 35F, BILL HOGENMILLER 79M
 7    3:52.57      283       ERIE\@GREENSBURG YMCA
     ELAINE KUZMA 65F, EMIL DAESCHNER 85M, KATHY SCHRECKENGOST 54F, BILL HOGENMILLER 79M


M/F 200YD FREESTYLE RELAY ************************

    Female Relay Results:

AGE GROUP:  220 
Place  Time       Total Age  Team\@(Meet)
 11   2:50.31      220       SHY \@ALLEGHENY VALLEY YMCA
     MARYLEE MEDVE 67F, JUDY SPAHR 62F, ELSIE RESBY 62F, CAROL IDE 36F

AGE GROUP:  260 
Place  Time       Total Age  Team\@(Meet)
 7    3:49.17      285       GRBG\@AMYMSA CHAMPIONSHIPS April 2003
     PATRICIA HART 65F, BETTY PRYCL 81F, BETTY SCHULTE 77F, DOTTY STEENSON 61F

    Male Relay Results:

AGE GROUP:  100 
Place  Time       Total Age  Team\@(Meet)
 4    1:32.07      138       BDFD\@AMYMSA CHAMPIONSHIPS April 2003
     DAVE CONFER 41M, BRIAN EDMISTER 33M, NICK WEIS 32M, DAN CONFER 33M

AGE GROUP:  140 
Place  Time       Total Age  Team\@(Meet)
 1    1:31.84      162       SEWY\@MEADVILLE YMCA
     BILL WHITE 32M, PRESTON TEST 41M, RONALD JACOBS 39M, JIM THORNTON 50M

AGE GROUP:  180 
Place  Time       Total Age  Team\@(Meet)
 1    1:39.21      180       SEWY\@GREENSBURG YMCA
     BILL WHITE 32M, DALE SIRINEK 57M, JIM THORNTON 50M, PRESTON TEST 41M
 4    1:41.90      199       SEWY\@AMYMSA CHAMPIONSHIPS April 2003
     RONALD JACOBS 39M, ANDRE WEISBROD 53M, DALE SIRINEK 57M, JIM THORNTON 50M
 9    1:45.05      189       ERIE\@AMYMSA CHAMPIONSHIPS April 2003
     JOHN BAUMAN 45M, CHARLIE DAILEY 45M, KEVIN LOUIS 38M, MEL TREFONOFF 61M
 14   1:47.79      180       HLBG\@HOLLIDAYSBURG YMCA
     FRANK HARTYE 54M, DAVE GORMAN 43M, RON JOHNSTON 48M, STUART ROBERTS 43M
 16   1:49.07      190       HLBG\@GREENSBURG YMCA
     LOREN HERSHBERGER 46M, RON JOHNSTON 48M, DAVE GORMAN 43M, FRANK HARTYE 54M

AGE GROUP:  220 
Place  Time       Total Age  Team\@(Meet)
 6    2:00.64      223       GROV\@AMYMSA CHAMPIONSHIPS April 2003
     CARL WALTER 42M, JIM LONGNECKER 70M, PETER LAUER 59M, MARK LIVEZEY 51M

AGE GROUP:  300 
Place  Time       Total Age  Team\@(Meet)
 1    3:08.37      307       ERIE\@AMYMSA CHAMPIONSHIPS April 2003
     BEN PAMULA 73M, EMIL DAESCHNER 85M, BILL HOGENMILLER 79M, FRANK KUZMA 70M
 2    3:14.98      307       ERIE\@GREENSBURG YMCA
     BEN PAMULA 73M, EMIL DAESCHNER 85M, FRANK KUZMA 70M, BILL HOGENMILLER 79M
 3    3:16.59      307       ERIE\@ERIE YMCA 2002
     BEN PAMULA 73M, EMIL DAESCHNER 85M, FRANK KUZMA 70M, BILL HOGENMILLER 79M
 6    3:33.12      305       ERIE\@MEADVILLE YMCA
     BERNIE KISIEL 77M, EMIL DAESCHNER 85M, BEN PAMULA 73M, FRANK KUZMA 70M


M/F 200YD MEDLEY RELAY ************************

    Female Relay Results:

AGE GROUP:  140 
Place  Time       Total Age  Team\@(Meet)
 11   2:21.11      153       GROV\@AMYMSA CHAMPIONSHIPS April 2003
     LAUREN KUHN 28F, DIANA BERNER 55F, WENDY MATTHEWS 29F, JANE GREGG 41F

AGE GROUP:  180 
Place  Time       Total Age  Team\@(Meet)
 3    2:34.68      184       AVY \@AMYMSA CHAMPIONSHIPS April 2003
     BECKY ROSS 31F, BRENDA FREEMAN 37F, MELISSA SHAW 45F, ALICE SLUSS 71F
 15   2:48.50      201       SHY \@AMYMSA CHAMPIONSHIPS April 2003
     MARYLEE MEDVE 67F, KATHY HOLTER 51F, ROSANNA SIKORA 47F, CAROL IDE 36F

AGE GROUP:  260 
Place  Time       Total Age  Team\@(Meet)
 5    4:05.12      285       GRBG\@AMYMSA CHAMPIONSHIPS April 2003
     PATRICIA HART 65F, BETTY PRYCL 81F, BETTY SCHULTE 77F, DOTTY STEENSON 61F

    Male Relay Results:

AGE GROUP:  100 
Place  Time       Total Age  Team\@(Meet)
 5    1:45.95      138       BDFD\@AMYMSA CHAMPIONSHIPS April 2003
     DAVE CONFER 41M, BRIAN EDMISTER 33M, NICK WEIS 32M, DAN CONFER 33M

AGE GROUP:  140 
Place  Time       Total Age  Team\@(Meet)
 11   1:50.25      171       SHY \@AMYMSA CHAMPIONSHIPS April 2003
     GLENN BATTLE 41M, MARK WAGNER 43M, JIM SKIRBOLL 37M, GARY MATYKO 50M

AGE GROUP:  180 
Place  Time       Total Age  Team\@(Meet)
 5    1:59.53      199       SEWY\@AMYMSA CHAMPIONSHIPS April 2003
     ANDRE WEISBROD 53M, RONALD JACOBS 39M, JIM THORNTON 50M, DALE SIRINEK 57M

AGE GROUP:  220 
Place  Time       Total Age  Team\@(Meet)
 12   2:19.90      223       GROV\@AMYMSA CHAMPIONSHIPS April 2003
     MARK LIVEZEY 51M, JAMES ZAHN 43M, JIM LONGNECKER 70M, PETER LAUER 59M

AGE GROUP:  260 
Place  Time       Total Age  Team\@(Meet)
 9    3:09.40      266       ERIE\@GROVE CITY YMCA 2002
     BEN PAMULA 73M, EMIL DAESCHNER 85M, KEVIN LOUIS 38M, FRANK KUZMA 70M

AGE GROUP:  300 
Place  Time       Total Age  Team\@(Meet)
 1    3:54.65      307       ERIE\@AMYMSA CHAMPIONSHIPS April 2003
     BEN PAMULA 73M, EMIL DAESCHNER 85M, FRANK KUZMA 70M, BILL HOGENMILLER 79M
                       ",hr;
print	a({-href=>$amymsa},h3('AMYMSA')),
	"</center>",
	$q->end_html;
exit;


