#!/usr/bin/perl 

# top10swims.pl
# this is the template where we maintain Trophy's high points standing 
# 

use CGI qw(:standard);
$q = new CGI;
$script = 'top10swims.pl';

# HTML VARIABLES
$title = 'AMYMSA Top-10 Swims For the 2001-2002 Season';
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
                  UPDATED 4/10/2002
                  
Here is a list of swims by people that have improved their Top-10
Times in an event or have broken into the Top-10 lists.  All swims
have occurred the current season (2001-2002) for the gender/age group
listed below. You will actually see that we are keeping track of 
more than just the top ten times.  

Individual swims are listed first and then the relays are at the bottom.

*******************************************************************
************************ INDIVIDUAL *******************************
*******************************************************************

                    Gender/Age Group: F20-24
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
100Back    8  DEBBIE TURNER             SEWY  02/02  ALDC   1:08.89
200Back    8  DEBBIE TURNER             SEWY  04/02  CLAR   2:30.82
50Brst     3  DEBBIE TURNER             SEWY  01/02  AVY      34.43
100Brst    4  DEBBIE TURNER             SEWY  04/02  CLAR   1:14.73
200Brst    5  DEBBIE TURNER             SEWY  04/02  CLAR   2:43.14
50Fly     11  LEIGH MATHER              SEWY  04/02  CLAR     30.17
100IM     10  DEBBIE TURNER             SEWY  02/02  ALDC   1:07.62
200IM     10  LEIGH MATHER              SEWY  04/02  CLAR   2:29.31
400IM      9  DEBBIE TURNER             SEWY  02/02  ALDC   5:32.63
25Free     3  LEIGH MATHER              SEWY  10/01  CORY     11.98
          11  HEATHER FAZEKAS           SEWY  12/01  GROV     12.60
50Free     4  LEIGH MATHER              SEWY  01/02  AVY      26.87
100Free    4  LEIGH MATHER              SEWY  04/02  CLAR     56.74
200Free    2  LEIGH MATHER              SEWY  12/01  GROV   2:04.03
500Free    4  LEIGH MATHER              SEWY  04/02  CLAR   5:43.51
1000Free   1  LEIGH MATHER              SEWY  04/02  CLAR  11:58.03
1650Free   1  LEIGH MATHER              SEWY  03/02  MAIL  20:20.80
          11  DEBBIE TURNER             SEWY  03/02  MAIL  23:12.20
          12  BECCA SURGENOR            GROV  03/02  MAIL  23:17.02

                    Gender/Age Group: F25-29
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Brst     1  LAUREN KUHN               GROV  04/02  CLAR     14.53
50Brst     1  LAUREN KUHN               GROV  04/02  CLAR     32.38
100Brst    1  LAUREN KUHN               GROV  04/02  CLAR   1:10.82
200Brst    1  LAUREN KUHN               GROV  04/02  CLAR   2:35.34
25Fly      3  BETH MEYERS               SEWY  11/01  ERIE     12.97
50Fly      3  BETH MEYERS               SEWY  02/02  ALDC     29.20
100Fly     1  BETH MEYERS               SEWY  02/02  ALDC   1:04.41
200Fly     2  BETH MEYERS               SEWY  11/01  ERIE   2:30.67
           6  KARIN STAMFORD            GRBG  11/01  GRBG   2:43.10
100IM      4  BETH MEYERS               SEWY  02/02  ALDC   1:08.05
          11  LAUREN KUHN               GROV  12/01  GROV   1:09.94
200IM      8  BETH MEYERS               SEWY  11/01  GRBG   2:30.19
100Free    8  KARIN STAMFORD            GRBG  11/01  ERIE     59.76
           9  BETH MEYERS               SEWY  11/01  GRBG     59.93
1000Free   6  KARIN STAMFORD            GRBG  04/02  CLAR  12:39.84
1650Free   7  LAUREN KUHN               GROV  03/02  MAIL  22:25.03
          25  SHANNAN WINKLEBLECH       MCKP  03/02  MAIL  28:09.99

                    Gender/Age Group: F30-34
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back     7  BECKY ROSS                AVY   01/02  AVY      15.37
          10  LAURA BROCKENBROUGH       ESPY  11/01  GRBG     15.84
50Back     3  BECKY ROSS                AVY   04/02  CLAR     32.78
100Back    3  TRICIA RAINES             SHY   04/02  CLAR   1:12.07
           6  BECKY ROSS                AVY   04/02  CLAR   1:15.85
200Back    4  TRICIA RAINES             SHY   04/02  CLAR   2:38.64
           7  BECKY ROSS                AVY   01/02  AVY    2:44.26
200Fly    11  TRICIA RAINES             SHY   01/02  AVY    3:04.93
400IM     11  TRICIA RAINES             SHY   02/02  ALDC   5:55.50
1000Free   8  TRICIA RAINES             SHY   04/02  CLAR  13:00.11
          12  AIMEE MCKNIGHT            GROV  04/02  CLAR  15:38.15
1650Free  15  TRICIA RAINES             SHY   03/02  MAIL  22:39.12
          26  AIMEE MCKNIGHT            GROV  03/02  MAIL  26:50.00

                    Gender/Age Group: F35-39
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back     2  BRENDA FREEMAN            AVY   01/02  MDVL     15.21
           6  NANETTE CUMMINGS          HLBG  01/02  AVY      16.20
           7  DIANE SANFORD             GROV  01/02  MDVL     16.26
50Back     4  BRENDA FREEMAN            AVY   12/01  GROV     33.78
           7  NANETTE CUMMINGS          HLBG  04/02  CLAR     35.02
          11  DIANE SANFORD             GROV  12/01  GROV     35.68
100Back    7  DIANE SANFORD             GROV  12/01  GROV   1:18.16
200Back    6  DIANE SANFORD             GROV  04/02  CLAR   2:50.80
           9  CAROL IDE                 SHY   11/01  ERIE   2:58.09
          10  JENNIFER LONG             HLBG  01/02  AVY    3:01.41
          11  LAURI WROBLEWSKI          SEWY  04/02  CLAR   3:02.12
25Brst     4  MELANIE VARNER            CORY  10/01  CORY     16.22
           7  NANETTE CUMMINGS          HLBG  04/02  CLAR     16.57
50Brst     3  MELANIE VARNER            CORY  03/02  HLBG     36.23
          11  NANETTE CUMMINGS          HLBG  04/02  CLAR     37.39
          12  JENNIFER LONG             HLBG  03/02  HLBG     38.15
200Brst    4  MELANIE VARNER            SHY   04/02  CLAR   2:56.04
25Fly      5  MELANIE VARNER            CORY  03/02  HLBG     13.98
          12  JENNIFER LONG             HLBG  03/02  HLBG     14.82
50Fly      3  MELANIE VARNER            CORY  10/01  CORY     31.18
          13  CAROL IDE                 SHY   04/02  CLAR     33.76
100Fly     9  TINA JOHNSTON             HLBG  04/02  CLAR   1:17.39
          11  JENNIFER LONG             HLBG  04/02  CLAR   1:22.07
          12  LAURI WROBLEWSKI          SEWY  04/02  CLAR   1:22.93
200Fly     6  JEAN ZARGER               CORY  04/02  CLAR   3:04.03
100IM      3  MELANIE VARNER            SHY   04/02  CLAR   1:09.82
           4  BRENDA FREEMAN            AVY   04/02  CLAR   1:11.36
          11  CAROL IDE                 SHY   04/02  CLAR   1:15.07
200IM      8  BRENDA FREEMAN            AVY   01/02  AVY    2:45.55
25Free     1  MELANIE VARNER            CORY  10/01  CUMB     11.80
           2  BRENDA FREEMAN            AVY   04/02  CLAR     12.15
          13  JENNIFER LONG             HLBG  04/02  CLAR     13.75
          16  KATHY MCGILL              GROV  12/01  GROV     14.04
          18  LAURI WROBLEWSKI          SEWY  04/02  CLAR     14.08
          19  NANETTE CUMMINGS          HLBG  02/02  ALDC     14.11
          22  WENDY FAGEN               GROV  12/01  GROV     14.54
          27  NATASHA AQUE              GROV  02/02  ALDC     16.81
50Free     2  MELANIE VARNER            SHY   04/02  CLAR     26.85
           3  BRENDA FREEMAN            AVY   04/02  CLAR     26.88
           5  CAROL IDE                 SHY   04/02  CLAR     28.12
100Free    2  MELANIE VARNER            SHY   04/02  CLAR     59.53
           3  BRENDA FREEMAN            AVY   01/02  AVY    1:00.86
           5  CAROL IDE                 SHY   04/02  CLAR   1:02.31
200Free    4  CAROL IDE                 SHY   04/02  CLAR   2:17.17
500Free    4  CAROL IDE                 SHY   01/02  AVY    6:13.03
          12  JENNIFER LONG             HLBG  11/01  GRBG   6:37.51
1000Free   3  CAROL IDE                 SHY   04/02  CLAR  12:55.77
           9  NINA BELL                 MDVL  04/02  CLAR  14:53.69
1650Free   4  CAROL IDE                 SHY   03/02  MAIL  21:35.97
           6  TINA JOHNSTON             HLBG  03/02  MAIL  23:05.89
          10  LAURI WROBLEWSKI          SEWY  03/02  MAIL  24:19.94
          14  DIANE SANFORD             GROV  03/02  MAIL  25:54.38
          15  KATHY MCGILL              GROV  03/02  MAIL  26:30.01
          20  JEAN ZARGER               CORY  03/02  MAIL  28:05.63
          26  NINA BELL                 MDVL  03/02  MAIL  28:32.83
          27  WENDY FAGEN               GROV  03/02  MAIL  29:06.00

                    Gender/Age Group: F40-44
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back     8  KIM GOLDSTROHM            GRBG  11/01  GRBG     17.20
           9  MICHELLE MCMURTRIE        CORY  11/01  ERIE     17.21
          11  SANDY FELICE              GRBG  11/01  GRBG     17.34
50Back     8  GRACE BOJARSKI            ERIE  12/01  GROV     38.09
100Back    7  GRACE BOJARSKI            ERIE  12/01  GROV   1:23.66
200Back    6  GRACE BOJARSKI            ERIE  01/02  AVY    2:55.63
           7  BETH VUKMER               MDVL  01/02  MDVL   2:58.02
          10  KIM GOLDSTROHM            GRBG  11/01  GRBG   3:05.62
50Brst     8  KIT CONCILUS              MDVL  01/02  MDVL     38.57
100Brst    4  KIT CONCILUS              MDVL  01/02  MDVL   1:22.62
200Brst   10  GRACE BOJARSKI            ERIE  12/01  GROV   3:22.23
          11  JUDY BAKER                CORY  10/01  CORY   3:22.44
25Fly      1  MICHELE CHERESON          ERIE  04/02  CLAR     13.68
           7  ELIZABETH SOMERVILLE      BUTL  04/02  CLAR     14.86
          11  KIM GOLDSTROHM            GRBG  11/01  GRBG     15.17
50Fly      6  ELIZABETH SOMERVILLE      BUTL  04/02  CLAR     33.62
100Fly     1  ELIZABETH SOMERVILLE      BUTL  04/02  CLAR   1:15.93
200Fly     4  GRACE BOJARSKI            ERIE  01/02  AVY    3:06.98
200IM      4  GRACE BOJARSKI            ERIE  01/02  AVY    2:53.04
400IM      6  GRACE BOJARSKI            ERIE  04/02  CLAR   6:17.87
25Free    11  MICHELLE MCMURTRIE        CORY  10/01  CORY     13.60
          13  ELIZABETH SOMERVILLE      BUTL  04/02  CLAR     13.65
          17  JANE GREGG                GROV  12/01  GROV     13.87
50Free     2  KIT CONCILUS              MDVL  01/02  MDVL     28.47
           8  KIM GOLDSTROHM            GRBG  04/02  CLAR     29.37
          13  ELIZABETH SOMERVILLE      BUTL  04/02  CLAR     30.42
          14  GRACE BOJARSKI            ERIE  01/02  MDVL     30.46
100Free    2  KIT CONCILUS              MDVL  01/02  MDVL   1:00.97
           8  KIM GOLDSTROHM            GRBG  04/02  CLAR   1:05.64
          10  BETH VUKMER               MDVL  01/02  MDVL   1:06.13
          11  ELIZABETH SOMERVILLE      BUTL  04/02  CLAR   1:06.34
          13  GRACE BOJARSKI            ERIE  01/02  AVY    1:07.64
          18  JANE GREGG                GROV  01/02  AVY    1:10.03
200Free    5  GRACE BOJARSKI            ERIE  02/02  ALDC   2:28.64
500Free   13  MAUREEN GAUL              GRBG  04/02  CLAR   7:31.64
          14  KIM GOLDSTROHM            GRBG  11/01  GRBG   7:42.77
1000Free   2  GRACE BOJARSKI            ERIE  04/02  CLAR  13:36.43
           5  MAUREEN GAUL              GRBG  04/02  CLAR  15:50.32
1650Free   4  GRACE BOJARSKI            ERIE  03/02  MAIL  23:27.93
          11  MAUREEN GAUL              GRBG  03/02  MAIL  26:06.90
          12  MICHELLE MCMURTRIE        CORY  03/02  MAIL  26:10.00

                    Gender/Age Group: F45-49
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back     1  NANCY GORINSKI            GRBG  04/02  CLAR     15.75
           2  LAURIE BERKOW             SHY   11/01  GRBG     16.46
           5  GRETCHEN DONALDSON        SEWY  11/01  GRBG     17.93
           9  CAROL METZGER             SHY   03/02  HLBG     18.84
50Back     2  LAURIE BERKOW             SHY   12/01  GROV     34.16
           5  GRETCHEN DONALDSON        SEWY  02/02  ALDC     37.57
           6  ROSANNA SIKORA            SHY   12/01  GROV     37.78
          13  WENDY MAZZINI             MCKP  12/01  GROV     41.33
100Back    1  LAURIE BERKOW             SHY   04/02  CLAR   1:12.71
           5  GRETCHEN DONALDSON        SEWY  02/02  ALDC   1:26.73
           7  BECKY GANNON              BUTL  04/02  CLAR   1:28.57
200Back    1  LAURIE BERKOW             SHY   03/02  HLBG   2:36.27
           2  NANCY GORINSKI            GRBG  11/01  ERIE   2:46.42
           3  ROSANNA SIKORA            SHY   01/02  AVY    2:52.87
25Brst     1  NANCY GORINSKI            GRBG  02/02  ALDC     16.18
           2  LAURIE BERKOW             SHY   12/01  GROV     16.81
           8  CAROL METZGER             SEWY  10/01  CORY     19.15
50Brst     1  NANCY GORINSKI            GRBG  11/01  GRBG     36.15
           2  LAURIE BERKOW             SHY   11/01  GRBG     37.08
           5  ROSANNA SIKORA            SHY   01/02  AVY      40.25
          11  CAROL METZGER             SEWY  11/01  ERIE     43.68
100Brst    1  NANCY GORINSKI            GRBG  03/02  HLBG   1:18.33
           2  LAURIE BERKOW             SHY   03/02  HLBG   1:20.10
           4  ROSANNA SIKORA            SHY   11/01  GRBG   1:28.14
200Brst    1  LAURIE BERKOW             SHY   02/02  ALDC   2:52.71
           2  NANCY GORINSKI            GRBG  02/02  JMST   2:54.97
           3  ROSANNA SIKORA            SHY   10/01  CUMB   3:06.98
25Fly      2  LAURIE BERKOW             SHY   03/02  HLBG     14.52
           3  NANCY GORINSKI            GRBG  04/02  CLAR     14.99
           6  CAROL METZGER             SHY   03/02  HLBG     15.89
          10  GRETCHEN DONALDSON        SEWY  11/01  GRBG     17.18
50Fly      1  ROSANNA SIKORA            SHY   10/01  CUMB     32.12
           2  LAURIE BERKOW             SHY   02/02  ALDC     32.20
           8  CAROL METZGER             SEWY  02/02  ALDC     37.60
100Fly     3  ROSANNA SIKORA            SHY   12/01  GROV   1:19.66
           6  CAROL METZGER             SEWY  02/02  ALDC   1:31.34
200Fly     2  ROSANNA SIKORA            SHY   04/02  CLAR   2:57.15
100IM      1  LAURIE BERKOW             SHY   12/01  GROV   1:12.13
           2  NANCY GORINSKI            GRBG  10/01  CUMB   1:13.29
           4  ROSANNA SIKORA            SHY   12/01  GROV   1:16.48
          10  GRETCHEN DONALDSON        SEWY  12/01  GROV   1:25.86
          12  CAROL METZGER             SEWY  12/01  GROV   1:26.01
200IM      1  LAURIE BERKOW             SHY   01/02  AVY    2:41.34
           2  NANCY GORINSKI            GRBG  11/01  ERIE   2:44.46
           3  ROSANNA SIKORA            SHY   11/01  GRBG   2:49.42
          10  BECKY GANNON              BUTL  01/02  AVY    3:16.32
400IM      1  NANCY GORINSKI            GRBG  02/02  ALDC   5:53.31
           2  ROSANNA SIKORA            SHY   04/02  CLAR   5:55.44
25Free     2  LAURIE BERKOW             SHY   02/02  ALDC     13.31
           5  CAROL METZGER             SEWY  10/01  CUMB     14.17
           8  GRETCHEN DONALDSON        SEWY  12/01  GROV     14.77
50Free     2  LAURIE BERKOW             SHY   03/02  HLBG     29.81
           6  ROSANNA SIKORA            SHY   03/02  HLBG     31.15
           8  CAROL METZGER             SHY   03/02  HLBG     31.88
          14  GRETCHEN DONALDSON        SEWY  04/02  CLAR     33.41
100Free    1  LAURIE BERKOW             SHY   01/02  AVY    1:06.11
           3  ROSANNA SIKORA            SHY   03/02  HLBG   1:06.66
          11  BECKY GANNON              BUTL  01/02  AVY    1:13.49
          14  CAROL METZGER             SEWY  09/01  SEWY   1:15.00
          17  GRETCHEN DONALDSON        SEWY  04/02  CLAR   1:18.12
200Free    1  LAURIE BERKOW             SHY   02/02  ALDC   2:25.66
           2  ROSANNA SIKORA            SHY   02/02  ALDC   2:28.96
           4  NANCY GORINSKI            GRBG  02/02  JMST   2:33.81
          11  BECKY GANNON              BUTL  02/02  ALDC   2:46.56
          12  CAROL METZGER             SEWY  10/01  CORY   2:49.18
500Free    1  ROSANNA SIKORA            SHY   04/02  CLAR   6:28.26
          10  BECKY GANNON              BUTL  01/02  AVY    7:43.63
          15  NORA HIGGINS              GRBG  03/02  HLBG   8:10.07
1000Free   1  ROSANNA SIKORA            SHY   04/02  CLAR  13:13.54
           7  NORA HIGGINS              GRBG  04/02  CLAR  18:20.49
           9  GAYE DOMSIC               ERIE  04/02  CLAR  20:56.27
1650Free   4  NANCY GORINSKI            GRBG  03/02  MAIL  24:46.01
           9  CAROL METZGER             SEWY  03/02  MAIL  27:30.52
          13  GRETCHEN DONALDSON        SEWY  03/02  MAIL  29:56.20
          17  NORA HIGGINS              GRBG  03/02  MAIL  32:08.31
          20  GAYE DOMSIC               ERIE  03/02  MAIL  35:06.00

                    Gender/Age Group: F50-54
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back     2  KATHLEEN ALTER            NKEN  11/01  GRBG     17.49
           8  DIANA BERNER              GROV  04/02  CLAR     19.88
50Back    12  DIANA BERNER              GROV  04/02  CLAR     45.41
100Back   11  DIANA BERNER              GROV  02/02  ALDC   1:42.03
200Back   10  KATHY SCHRECKENGOST       ERIE  01/02  MDVL   3:59.08
          13  KATHY HOLTER              SHY   09/01  SEWY   4:16.45
25Brst    10  DIANA BERNER              GROV  04/02  CLAR     21.28
50Brst    13  DIANA BERNER              GROV  04/02  CLAR     49.41
100Brst    5  KATHLEEN ALTER            NKEN  01/02  MDVL   1:40.55
          12  DIANA BERNER              GROV  03/02  HLBG   1:49.01
200Brst    9  DIANA BERNER              GROV  02/02  JMST   3:57.78
25Fly      2  KATHLEEN ALTER            NKEN  01/02  AVY      16.09
50Fly      1  KATHLEEN ALTER            NKEN  12/01  GROV     36.91
100Fly     3  KATHY SCHRECKENGOST       ERIE  02/02  JMST   1:49.91
200Fly     2  KATHY SCHRECKENGOST       ERIE  03/02  HLBG   4:10.17
100IM      3  KATHLEEN ALTER            NKEN  12/01  GROV   1:31.08
50Free     5  KATHLEEN ALTER            NKEN  11/01  GRBG     33.44
           8  KATHY SCHRECKENGOST       ERIE  03/02  HLBG     35.58
100Free    9  KATHLEEN ALTER            NKEN  11/01  GRBG   1:23.27
500Free    9  KATHLEEN ALTER            NKEN  01/02  AVY    8:44.89
          10  KATHY SCHRECKENGOST       ERIE  01/02  MDVL   8:46.44
1650Free   4  KATHY SCHRECKENGOST       ERIE  03/02  MAIL  30:24.22
           8  DIANA BERNER              GROV  03/02  MAIL  33:29.04

                    Gender/Age Group: F55-59
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
100Back    1  TINGLE BARNES             SHY   02/02  ALDC   1:35.65
100Fly     1  TINGLE BARNES             SHY   02/02  ALDC   1:38.28
200IM      1  TINGLE BARNES             SHY   11/01  GRBG   3:26.63
400IM      1  TINGLE BARNES             SHY   02/02  ALDC   7:12.91
100Free    1  TINGLE BARNES             SHY   11/01  GRBG   1:18.96
200Free    1  TINGLE BARNES             SHY   02/02  ALDC   2:53.33
500Free    2  TINGLE BARNES             SHY   11/01  GRBG   7:45.80
1650Free   1  ANN SVENSON               SHY   03/02  MAIL  25:24.52
           2  TINGLE BARNES             SHY   03/02  MAIL  26:52.90
          15  MARTHA WILCOX             CORY  03/02  MAIL  37:45.05

                    Gender/Age Group: F60-64
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back     6  AMY WORKMAN               CUMB  11/01  GRBG     22.35
50Back     1  DOTTY STEENSON            SHEN  12/01  GROV     44.52
100Back    1  DOTTY STEENSON            GRBG  02/02  ALDC   1:39.38
           6  AMY WORKMAN               CUMB  10/01  CUMB   1:49.20
200Back    1  DOTTY STEENSON            GRBG  01/02  MDVL   3:33.97
          11  JUDY SPAHR                SHY   09/01  SEWY   4:30.29
25Brst     4  JUDY SPAHR                SHY   02/02  ALDC     23.87
50Brst     2  DOTTY STEENSON            GRBG  01/02  AVY      49.30
           5  JUDY SPAHR                SHY   11/01  ERIE     51.79
           9  AMY WORKMAN               CUMB  11/01  GRBG     55.35
          14  GEORGIA BENES             ERIE  11/01  GRBG   1:00.28
100Brst    2  DOTTY STEENSON            GRBG  04/02  CLAR   1:49.98
           6  JUDY SPAHR                SHY   09/01  SEWY   1:57.52
           9  GEORGIA BENES             ERIE  11/01  ERIE   2:05.75
          15  PATRICIA HART             GRBG  11/01  GRBG   3:18.20
200Brst    2  DOTTY STEENSON            GRBG  02/02  JMST   3:55.58
           6  ELSIE RESBY               SHY   10/01  CUMB   4:23.43
           7  JUDY SPAHR                SHY   12/01  GROV   4:24.83
           9  GEORGIA BENES             ERIE  10/01  CORY   4:34.45
25Fly      6  JUDY SPAHR                SHY   11/01  GRBG     24.07
50Fly      2  DOTTY STEENSON            GRBG  04/02  CLAR     50.87
           5  JUDY SPAHR                SHY   10/01  CUMB     54.02
100Fly     2  JUDY SPAHR                SHY   10/01  CUMB   2:06.78
           6  DOTTY STEENSON            GRBG  02/02  JMST   2:22.73
200Fly     2  DOTTY STEENSON            GRBG  01/02  AVY    4:54.94
           4  JUDY SPAHR                SHY   01/02  MDVL   5:07.94
100IM      1  DOTTY STEENSON            SHEN  12/01  GROV   1:39.22
           2  AMY WORKMAN               CUMB  10/01  CUMB   1:39.71
           6  JUDY SPAHR                SHY   10/01  CUMB   1:55.81
           8  ELSIE RESBY               SHY   10/01  CUMB   1:57.84
          16  PATRICIA HART             GRBG  12/01  GROV   2:51.69
200IM      1  DOTTY STEENSON            GRBG  04/02  CLAR   3:42.54
           5  JUDY SPAHR                SHY   11/01  GRBG   4:26.12
           9  PATRICIA HART             GRBG  09/01  SEWY   6:04.61
400IM      1  DOTTY STEENSON            GRBG  02/02  ALDC   7:55.59
           5  JUDY SPAHR                SHY   02/02  ALDC   9:25.41
25Free     5  AMY WORKMAN               CUMB  10/01  CUMB     18.06
50Free     1  DOTTY STEENSON            GRBG  01/02  AVY      38.44
           3  AMY WORKMAN               CUMB  11/01  GRBG     39.06
100Free    3  AMY WORKMAN               CUMB  11/01  GRBG   1:28.12
           4  DOTTY STEENSON            GRBG  01/02  MDVL   1:30.01
          14  JUDY SPAHR                SHY   09/01  SEWY   1:49.12
200Free    2  DOTTY STEENSON            SHEN  12/01  GROV   3:14.67
           3  AMY WORKMAN               CUMB  10/01  CUMB   3:15.17
           7  ELSIE RESBY               SHY   02/02  ALDC   3:43.94
          13  JUDY SPAHR                SHY   10/01  CUMB   4:09.74
500Free    3  DOTTY STEENSON            GRBG  01/02  MDVL   8:47.98
           8  JUDY SPAHR                SHY   09/01  SEWY  10:33.09
          14  PATRICIA HART             GRBG  01/02  AVY   11:56.18
1000Free   2  DOTTY STEENSON            GRBG  04/02  CLAR  17:47.90
1650Free   3  DOTTY STEENSON            GRBG  03/02  MAIL  30:34.90
          14  PATRICIA HART             GRBG  03/02  MAIL  40:40.25

                    Gender/Age Group: F65-69
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back     8  MARYLEE MEDVE             SHY   11/01  GRBG     23.80
50Back     8  MARYLEE MEDVE             SHY   12/01  GROV     51.42
25Fly      9  MARYLEE MEDVE             SHY   04/02  CLAR     25.21
100IM      2  MARYLEE MEDVE             SHY   12/01  GROV   1:52.00
200IM      1  MARYLEE MEDVE             SHY   11/01  GRBG   4:15.79
25Free     3  MARYLEE MEDVE             SHY   12/01  GROV     18.10
50Free     7  MARYLEE MEDVE             SHY   11/01  GRBG     43.46

                    Gender/Age Group: F70-74
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back     1  ALICE SLUSS               AVY   11/01  ERIE     22.45
          11  CARRIE PLUMBO             AVY   01/02  AVY      29.25
50Back     1  ALICE SLUSS               AVY   12/01  GROV     47.02
100Back   10  CARRIE PLUMBO             AVY   02/02  ALDC   2:39.35
25Brst     5  ALICE SLUSS               AVY   02/02  ALDC     28.86
           7  CARRIE PLUMBO             AVY   04/02  CLAR     31.99
50Brst     6  ALICE SLUSS               AVY   03/02  HLBG   1:07.17
           8  PHYL CHARNES              HCY   11/01  GRBG   1:13.20
          11  CARRIE PLUMBO             AVY   11/01  GRBG   1:16.71
100Brst    7  CARRIE PLUMBO             AVY   01/02  AVY    2:54.00
25Fly      1  ALICE SLUSS               AVY   03/02  HLBG     19.63
50Fly      1  ALICE SLUSS               AVY   10/01  CUMB     49.77
100IM      2  ALICE SLUSS               AVY   12/01  GROV   1:58.59
25Free     1  ALICE SLUSS               AVY   12/01  GROV     16.89
           8  CARRIE PLUMBO             AVY   12/01  GROV     22.45
50Free     1  ALICE SLUSS               AVY   04/02  CLAR     38.70
          10  CARRIE PLUMBO             AVY   11/01  GRBG     54.21
100Free    1  ALICE SLUSS               AVY   03/02  HLBG   1:34.14
           4  SALLY MARTIN              SHY   11/01  GRBG   1:44.18
          14  CARRIE PLUMBO             AVY   09/01  SEWY   2:26.28
200Free    8  CARRIE PLUMBO             AVY   12/01  GROV   4:50.33

                    Gender/Age Group: F75-79
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back     1  PEG MENGES                SHY   01/02  AVY      26.00
           3  JUDY YOUNG                JMST  11/01  ERIE     27.74
50Back     1  JUDY YOUNG                JMST  10/01  CORY     52.66
           3  PEG MENGES                SHY   12/01  GROV     59.15
100Back    1  JUDY YOUNG                JMST  10/01  CORY   1:55.45
           2  PEG MENGES                SHY   10/01  CUMB   2:03.19
200Back    1  JUDY YOUNG                JMST  11/01  ERIE   4:06.74
           2  PEG MENGES                SHY   09/01  SEWY   4:23.50
50Brst     3  PEG MENGES                SHY   09/01  SEWY   1:08.18
100Brst    3  PEG MENGES                SHY   11/01  ERIE   2:32.68
           4  BETTY SCHULTE             GRBG  01/02  AVY    2:33.04
200Brst    1  PEG MENGES                SHY   10/01  CUMB   5:04.38
25Fly      2  PEG MENGES                SHY   01/02  AVY      27.27
           6  BETTY SCHULTE             GRBG  11/01  GRBG     36.33
50Fly      1  PEG MENGES                SHY   10/01  CUMB   1:03.06
100Fly     1  PEG MENGES                SHY   12/01  GROV   2:25.05
200Fly     1  PEG MENGES                SHY   11/01  ERIE   5:52.88
100IM      1  PEG MENGES                SHY   10/01  CUMB   2:04.70
           5  BETTY SCHULTE             GRBG  10/01  CUMB   2:39.54
200IM      1  PEG MENGES                SHY   09/01  SEWY   4:34.03
400IM      1  PEG MENGES                SHY   12/01  GROV   9:50.75
25Free     2  JUDY YOUNG                JMST  10/01  CORY     21.00
50Free     1  JUDY YOUNG                JMST  11/01  ERIE     46.18
           2  PEG MENGES                SHY   01/02  AVY      48.62
100Free    2  PEG MENGES                SHY   01/02  AVY    1:50.03
200Free    1  JUDY YOUNG                JMST  10/01  CORY   3:55.56
           2  PEG MENGES                SHY   12/01  GROV   4:06.10
500Free    1  PEG MENGES                SHY   09/01  SEWY  10:27.55
           2  JUDY YOUNG                JMST  11/01  ERIE  10:30.17
1650Free   1  JUDY YOUNG                JMST  03/02  MAIL  37:22.09
           2  PEG MENGES                SHY   03/02  MAIL  39:56.90

                    Gender/Age Group: F80-84
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back     1  BETTY PRYCL               GRBG  01/02  MDVL     34.38
50Back     1  BETTY PRYCL               GRBG  12/01  GROV   1:19.47
100Back    1  BETTY PRYCL               GRBG  10/01  CUMB   2:58.33
200Back    1  BETTY PRYCL               GRBG  11/01  ERIE   6:22.97
25Brst     1  BETTY PRYCL               GRBG  12/01  GROV     31.30
50Brst     1  BETTY PRYCL               GRBG  11/01  ERIE   1:12.98
100Brst    1  BETTY PRYCL               GRBG  11/01  ERIE   2:39.44
200Brst    1  BETTY PRYCL               GRBG  10/01  CORY   6:17.74
50Fly      1  BETTY PRYCL               GRBG  12/01  GROV   1:21.21
100Fly     1  BETTY PRYCL               GRBG  10/01  CORY   3:13.84
200Fly     1  BETTY PRYCL               GRBG  09/01  SEWY   7:15.14
100IM      1  BETTY PRYCL               GRBG  04/02  CLAR   2:33.35
200IM      1  BETTY PRYCL               GRBG  09/01  SEWY   5:39.56
400IM      1  BETTY PRYCL               GRBG  10/01  CORY  12:42.83
25Free     1  BETTY PRYCL               GRBG  04/02  CLAR     23.77
50Free     1  BETTY PRYCL               GRBG  01/02  MDVL     52.77
100Free    1  BETTY PRYCL               GRBG  01/02  AVY    1:56.18
200Free    1  BETTY PRYCL               GRBG  10/01  CUMB   4:36.66
500Free    1  BETTY PRYCL               GRBG  09/01  SEWY  11:36.60
1650Free   1  BETTY PRYCL               GRBG  03/02  MAIL  45:37.84

                    Gender/Age Group: M18-19
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back     3  JONATHAN SLOAN            GRBG  04/02  CLAR     13.79
           8  MATT SNYDER               HLBG  03/02  HLBG     14.61
50Back     6  JONATHAN SLOAN            GRBG  12/01  GROV     31.85
          12  CHRIS RUGGIERI            GRBG  02/02  JMST     43.88
100Back    6  JONATHAN SLOAN            GRBG  12/01  GROV   1:09.60
50Brst     6  MATT SNYDER               HLBG  03/02  HLBG     33.91
100Brst    7  MATT SNYDER               HLBG  11/01  GRBG   1:16.52
25Fly      9  JONATHAN SLOAN            GRBG  04/02  CLAR     12.68
50Free    12  MATT SNYDER               HLBG  11/01  GRBG     25.88
100Free    8  MATT SNYDER               HLBG  11/01  GRBG     56.60
500Free    9  CHRIS RUGGIERI            GRBG  04/02  CLAR   9:35.06
1000Free   2  CHRIS RUGGIERI            GRBG  04/02  CLAR  19:58.95

                    Gender/Age Group: M20-24
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
100Back   10  JEFF COLE                 LHY   04/02  CLAR     59.36
25Brst     9  BEN SHORTLEDGE            LHY   04/02  CLAR     13.50
1650Free   8  JEFF COLE                 LHY   03/02  MAIL  20:52.37
           9  MATT VANEMON              LHY   03/02  MAIL  20:52.57
          12  MIKE ALLEGRETTO           LHY   03/02  MAIL  21:07.17

                    Gender/Age Group: M25-29
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
1650Free  21  DAN PRUZINSKY             GRBG  03/02  MAIL  23:49.90

                    Gender/Age Group: M30-34
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back     5  BRIAN EDMISTER            SHY   04/02  CLAR     12.82
           8  LARRY LABOWSKI            CORY  04/02  CLAR     13.12
          11  BILL WHITE                SEWY  11/01  ERIE     13.32
          14  CHRIS OSKIN               ESPY  01/02  AVY      13.50
50Back     7  BRIAN EDMISTER            BDFD  10/01  CORY     28.15
100Back    1  BILL WHITE                SEWY  10/01  CORY     58.75
200Back    5  BILL WHITE                SEWY  01/02  AVY    2:16.24
           8  CHRIS OSKIN               ESPY  11/01  ERIE   2:19.72
200Brst    6  CHRIS OSKIN               ESPY  12/01  GROV   2:28.63
25Fly      7  BILL WHITE                SEWY  01/02  MDVL     11.57
100Fly     2  BILL WHITE                SEWY  10/01  CUMB     55.72
200Fly     2  BILL WHITE                SEWY  01/02  MDVL   2:09.64
100IM      1  BILL WHITE                SEWY  10/01  CORY     56.75
200IM      1  BILL WHITE                SEWY  01/02  MDVL   2:06.30
25Free     5  BILL WHITE                SEWY  10/01  CORY     10.65
50Free     2  BILL WHITE                SEWY  01/02  MDVL     22.41
           3  DAN CONFER                SHY   04/02  CLAR     22.73
100Free    3  BILL WHITE                SEWY  11/01  ERIE     49.63
           5  DAN CONFER                SHY   04/02  CLAR     50.47
          13  CHRIS OSKIN               ESPY  01/02  MDVL     52.47
500Free    6  BILL WHITE                SEWY  11/01  GRBG   5:20.26
           7  CHRIS OSKIN               ESPY  04/02  CLAR   5:21.25
1000Free   3  CHRIS OSKIN               ESPY  04/02  CLAR  11:08.91
1650Free   2  BRIAN EDMISTER            CORY  03/02  MAIL  18:38.56
           4  CHRIS OSKIN               ESPY  03/02  MAIL  18:58.21

                    Gender/Age Group: M35-39
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
200Back   10  BILL POWERS               ESPY  03/02  HLBG   2:24.27
50Brst     4  BILL POWERS               ESPY  01/02  AVY      29.87
100Brst    2  BILL POWERS               ESPY  01/02  AVY    1:04.66
25Fly     10  BILL POWERS               ESPY  01/02  AVY      12.06
50Fly      8  BILL POWERS               ESPY  10/01  CUMB     26.33
          10  JIM SKIRBOLL              SHY   02/02  ALDC     26.42
100Fly     3  BILL POWERS               ESPY  02/02  ALDC     57.53
          11  JIM SKIRBOLL              SHY   02/02  ALDC   1:00.41
200Fly     1  BILL POWERS               ESPY  11/01  GRBG   2:09.57
100IM      7  RONALD JACOBS             SEWY  12/01  GROV   1:01.28
          10  JIM SKIRBOLL              SHY   02/02  ALDC   1:01.77
          11  BILL POWERS               ESPY  02/02  ALDC   1:01.90
400IM      3  BILL POWERS               ESPY  02/02  ALDC   4:51.00
100Free    6  BILL POWERS               ESPY  11/01  ERIE     52.88
200Free    4  BILL POWERS               ESPY  12/01  GROV   1:58.32
1650Free   1  CARL GOLDMAN              SHY   03/02  MAIL  17:59.38
           3  BILL POWERS               ESPY  03/02  MAIL  18:35.64

                    Gender/Age Group: M40-44
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
50Back     2  GLENN BATTLE              SHY   04/02  CLAR     28.84
          11  CHARLIE DAILEY            ERIE  04/02  CLAR     30.41
100Back    1  GLENN BATTLE              SHY   04/02  CLAR     59.85
200Back    3  JOHN BAUMAN               ERIE  01/02  MDVL   2:26.26
50Brst     8  GLENN BATTLE              SHY   09/01  SEWY     31.33
25Fly      3  PRESTON TEST              SEWY  03/02  HLBG     11.81
           7  ED HALTENHOFF             LHY   04/02  CLAR     12.16
50Fly      7  GLENN BATTLE              SHY   04/02  CLAR     26.80
          11  ED HALTENHOFF             LHY   04/02  CLAR     27.20
100Fly     5  GLENN BATTLE              SHY   04/02  CLAR   1:00.16
           6  ED HALTENHOFF             LHY   04/02  CLAR   1:00.68
100IM      1  GLENN BATTLE              SHY   02/02  ALDC     59.15
          11  ED HALTENHOFF             LHY   04/02  CLAR   1:03.20
200IM      4  ED HALTENHOFF             LHY   04/02  CLAR   2:17.79
          11  PRESTON TEST              SEWY  01/02  AVY    2:26.78
25Free     7  GREG PHILLIPS             ERIE  02/02  JMST     11.06
          10  PRESTON TEST              SEWY  12/01  GROV     11.08
50Free     2  PRESTON TEST              SEWY  01/02  MDVL     23.44
           5  GLENN BATTLE              SHY   09/01  SEWY     24.12
          11  CHARLIE DAILEY            ERIE  01/02  MDVL     24.47
100Free    2  PRESTON TEST              SEWY  01/02  MDVL     52.78
           6  GLENN BATTLE              SHY   09/01  SEWY     53.61
           7  ED HALTENHOFF             LHY   04/02  CLAR     53.66
200Free    3  ED HALTENHOFF             LHY   04/02  CLAR   1:59.31
          10  FRED MUNSON               SHY   02/02  ALDC   2:02.57
          12  PRESTON TEST              SEWY  12/01  GROV   2:04.89
500Free    4  FRED MUNSON               SHY   04/02  CLAR   5:35.58
1000Free   3  JOHN BROCKENBROUGH        ESPY  04/02  CLAR  11:46.07
           8  DENNIS JACK               BUTL  04/02  CLAR  12:43.18
1650Free   1  GLENN BATTLE              SHY   03/02  MAIL  18:26.34
           2  FRED MUNSON               SHY   03/02  MAIL  19:01.08
          11  JOHN BROCKENBROUGH        ESPY  03/02  MAIL  21:05.94
          13  DAVE GORMAN               HLBG  03/02  MAIL  21:20.00
          24  MARK KUCHERER             CLFD  03/02  MAIL  22:54.81
          25  ARDALAN SADEGHI           SHY   03/02  MAIL  23:21.06
          29  SCOTT GARSO               AVY   03/02  MAIL  23:55.97

                    Gender/Age Group: M45-49
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back     4  JIM THORNTON              SEWY  11/01  ERIE     13.92
100Back   10  BILL LAWRENCE             MDVL  02/02  ALDC   1:12.64
200Back    1  NEIL WALLACE              DOWN  03/02  HLBG   2:17.85
           3  STEVE LOVE                GRBG  04/02  CLAR   2:20.44
           9  BILL LAWRENCE             MDVL  04/02  CLAR   2:36.83
25Brst     3  LOREN HERSHBERGER         HLBG  02/02  ALDC     14.28
          12  BILL LAWRENCE             MDVL  12/01  GROV     15.31
50Brst     3  BOB JENNER                SHY   04/02  CLAR     31.93
           6  LOREN HERSHBERGER         HLBG  01/02  AVY      32.54
100Brst    5  BOB JENNER                SHY   04/02  CLAR   1:12.47
           6  LOREN HERSHBERGER         HLBG  01/02  AVY    1:12.55
200Brst    2  LOREN HERSHBERGER         HLBG  02/02  ALDC   2:41.70
           8  BILL LAWRENCE             MDVL  02/02  ALDC   2:45.06
          12  STEVE LOVE                GRBG  02/02  ALDC   2:48.56
100Fly     1  JIM THORNTON              SEWY  02/02  ALDC     59.59
          11  STEVE LOVE                GRBG  02/02  ALDC   1:06.74
200Fly     1  JIM THORNTON              SEWY  03/02  HLBG   2:21.22
           8  LOREN HERSHBERGER         HLBG  04/02  CLAR   2:49.16
100IM      9  LOREN HERSHBERGER         HLBG  02/02  ALDC   1:06.50
200IM      3  JIM THORNTON              SEWY  01/02  AVY    2:16.72
           9  BILL LAWRENCE             MDVL  04/02  CLAR   2:32.67
          11  LOREN HERSHBERGER         HLBG  04/02  CLAR   2:33.89
400IM      2  JIM THORNTON              SEWY  02/02  ALDC   4:58.97
           4  STEVE LOVE                GRBG  04/02  CLAR   5:15.49
          10  LOREN HERSHBERGER         HLBG  02/02  ALDC   5:39.21
25Free     2  JIM THORNTON              SEWY  10/01  CUMB     11.01
100Free    8  STEVE LOVE                GRBG  04/02  CLAR     55.50
200Free    1  RICH ALEXANDER            SHY   02/02  ALDC   1:56.44
           3  JIM THORNTON              SEWY  12/01  GROV   1:57.88
           4  STEVE LOVE                GRBG  10/01  CUMB   2:01.64
          13  BILL LAWRENCE             MDVL  02/02  ALDC   2:15.34
500Free    1  JIM THORNTON              SEWY  01/02  MDVL   5:26.07
           5  STEVE LOVE                GRBG  04/02  CLAR   5:36.94
           7  NEIL WALLACE              DOWN  03/02  HLBG   5:45.28
1000Free   1  JIM THORNTON              SEWY  04/02  CLAR  11:33.85
           2  STEVE LOVE                GRBG  04/02  CLAR  11:46.24
1650Free   1  RICH ALEXANDER            SHY   03/02  MAIL  19:24.66
           2  JIM THORNTON              SEWY  03/02  MAIL  19:27.75
           4  STEVE LOVE                GRBG  03/02  MAIL  19:59.98
          14  RON JOHNSTON              HLBG  03/02  MAIL  23:04.35
          15  LOREN HERSHBERGER         HLBG  03/02  MAIL  23:29.67

                    Gender/Age Group: M50-54
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back    10  STEVE MUTHLER             LHY   01/02  AVY      15.27
          12  RICK MCCUNE               MDVL  01/02  MDVL     15.47
50Back     2  STEVE MUTHLER             LHY   10/01  CUMB     30.67
           7  RICK MCCUNE               MDVL  12/01  GROV     33.10
100Back    1  ANDRE WEISBROD            SEWY  04/02  CLAR   1:05.74
           2  STEVE MUTHLER             LHY   02/02  JMST   1:06.37
          11  RICK MCCUNE               MDVL  10/01  CUMB   1:17.79
200Back    1  STEVE MUTHLER             LHY   04/02  CLAR   2:31.50
           2  ANDRE WEISBROD            SEWY  04/02  CLAR   2:32.75
           8  RICK MCCUNE               MDVL  09/01  SEWY   2:52.02
25Brst     1  RICK MCCUNE               MDVL  02/02  ALDC     14.03
           5  STEVE MUTHLER             LHY   10/01  CUMB     15.46
          12  ANDRE WEISBROD            SEWY  02/02  ALDC     16.48
          14  DAN ANDRUS                GRBG  10/01  CORY     16.52
50Brst     1  RICK MCCUNE               MDVL  01/02  MDVL     31.93
           6  STEVE MUTHLER             LHY   01/02  AVY      34.40
           7  TOM MANN                  JMST  01/02  MDVL     34.69
          13  DAN ANDRUS                GRBG  01/02  MDVL     36.63
          14  ANDRE WEISBROD            SEWY  01/02  MDVL     36.70
          15  STEVE HALL                MDVL  11/01  ERIE     37.28
          18  MIKE RUNATZ               SEWY  11/01  GRBG     39.08
          21  TOM ZELEHOSKI             SHY   04/02  CLAR     42.43
100Brst    2  RICK MCCUNE               MDVL  11/01  ERIE   1:14.40
           5  STEVE MUTHLER             LHY   01/02  MDVL   1:18.35
200Brst    1  STEVE MUTHLER             LHY   02/02  JMST   2:48.91
           3  RICK MCCUNE               MDVL  02/02  ALDC   2:51.95
25Fly      1  STEVE MUTHLER             LHY   11/01  ERIE     12.30
           2  FRANK HARTYE              HLBG  03/02  HLBG     12.41
           5  TOM MANN                  JMST  04/02  CLAR     12.84
          12  RICK MCCUNE               MDVL  01/02  MDVL     13.31
50Fly      2  MIKE SHERRILL             SHY   02/02  ALDC     27.27
           3  STEVE MUTHLER             LHY   10/01  CUMB     27.65
          10  ANDRE WEISBROD            SEWY  10/01  CUMB     29.84
100Fly     5  STEVE MUTHLER             LHY   12/01  GROV   1:09.59
           8  RICK MCCUNE               MDVL  02/02  ALDC   1:13.34
200Fly     1  LEE GUSTAFSON             HCY   11/01  GRBG   2:41.00
           4  RICK MCCUNE               MDVL  09/01  SEWY   2:54.03
           6  STEVE MUTHLER             LHY   01/02  MDVL   3:01.48
100IM      1  STEVE MUTHLER             LHY   12/01  GROV   1:05.59
           5  RICK MCCUNE               MDVL  12/01  GROV   1:07.36
           6  ANDRE WEISBROD            SEWY  02/02  ALDC   1:08.66
200IM      2  STEVE MUTHLER             LHY   04/02  CLAR   2:27.11
           5  RICK MCCUNE               MDVL  11/01  GRBG   2:39.70
           9  FRANK HARTYE              HLBG  11/01  GRBG   2:44.16
          11  ANDRE WEISBROD            SEWY  09/01  SEWY   2:45.68
400IM      2  STEVE MUTHLER             LHY   04/02  CLAR   5:26.97
           8  RICK MCCUNE               MDVL  10/01  CORY   6:05.74
25Free     4  STEVE MUTHLER             LHY   04/02  CLAR     11.32
           7  RICK MCCUNE               MDVL  02/02  JMST     11.50
          13  ANDRE WEISBROD            SEWY  10/01  CUMB     12.23
50Free     2  RICK MCCUNE               MDVL  01/02  MDVL     25.30
           3  STEVE MUTHLER             LHY   11/01  ERIE     25.36
          12  LEE GUSTAFSON             HCY   11/01  GRBG     26.79
100Free    3  RICK MCCUNE               MDVL  11/01  ERIE     57.39
           6  STEVE MUTHLER             LHY   01/02  AVY      58.73
           7  LEE GUSTAFSON             HCY   11/01  GRBG     59.47
200Free    1  MIKE SHERRILL             SHY   02/02  ALDC   1:57.25
           5  STEVE MUTHLER             LHY   12/01  GROV   2:15.07
           9  RICK MCCUNE               MDVL  10/01  CUMB   2:22.09
500Free    5  STEVE MUTHLER             LHY   01/02  AVY    6:26.51
           8  ANDRE WEISBROD            SEWY  03/02  HLBG   6:35.81
          11  RICK MCCUNE               MDVL  09/01  SEWY   6:45.11
1000Free   4  ANDRE WEISBROD            SEWY  04/02  CLAR  13:24.43
           7  MIKE SCHNEIDERLOCHNER     SHY   04/02  CLAR  14:34.09
          10  TOM MANN                  JMST  04/02  CLAR  14:58.47
          11  DAN ANDRUS                GRBG  04/02  CLAR  15:07.30
1650Free   3  ANDRE WEISBROD            SEWY  03/02  MAIL  22:31.92
           4  RICK MCCUNE               MDVL  03/02  MAIL  22:36.44
           5  STEVE MUTHLER             LHY   03/02  MAIL  23:08.17
           7  LEE GUSTAFSON             HCY   03/02  MAIL  23:25.11
          11  TOM MANN                  JMST  03/02  MAIL  23:56.18
          15  DAN ANDRUS                GRBG  03/02  MAIL  24:22.25

                    Gender/Age Group: M55-59
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
50Back     5  DALE SIRINEK              SEWY  02/02  ALDC     34.71
100Back    6  DALE SIRINEK              SEWY  12/01  GROV   1:19.89
          11  OMER AKIN                 SHY   02/02  JMST   1:24.57
200Back    6  DALE SIRINEK              SEWY  04/02  CLAR   2:57.38
           7  OMER AKIN                 SHY   11/01  ERIE   3:01.27
25Brst    11  JACK MCINTYRE             CORY  10/01  CORY     17.56
50Brst     4  JACK MCINTYRE             CORY  04/02  CLAR     36.67
           8  OMER AKIN                 SHY   11/01  GRBG     37.96
100Brst    5  JACK MCINTYRE             CORY  04/02  CLAR   1:24.67
          10  MARK BARNHART             GRBG  11/01  ERIE   1:27.49
          13  OMER AKIN                 SHY   11/01  ERIE   1:28.70
200Brst    7  MARK BARNHART             GRBG  04/02  CLAR   3:13.32
           9  OMER AKIN                 SHY   02/02  JMST   3:13.53
          13  DALE SIRINEK              SEWY  10/01  CUMB   3:19.00
25Fly      5  DALE SIRINEK              SEWY  09/01  SEWY     14.06
          11  JACK MCINTYRE             CORY  04/02  CLAR     15.15
50Fly      6  DALE SIRINEK              SEWY  02/02  ALDC     32.19
          10  OMER AKIN                 SHY   02/02  ALDC     33.15
100Fly     6  OMER AKIN                 SHY   02/02  ALDC   1:18.85
           8  DALE SIRINEK              SEWY  04/02  CLAR   1:22.24
          11  JACK MCINTYRE             CORY  04/02  CLAR   1:28.57
          14  MARK BARNHART             GRBG  10/01  CUMB   1:32.83
200Fly     4  OMER AKIN                 SHY   11/01  ERIE   3:04.36
           6  MARK BARNHART             GRBG  04/02  CLAR   3:19.70
100IM      6  OMER AKIN                 SHY   10/01  CUMB   1:14.00
          12  GREG DAVIES               SHY   02/02  ALDC   1:21.13
200IM      3  DALE SIRINEK              SEWY  03/02  HLBG   2:48.57
           6  OMER AKIN                 SHY   11/01  ERIE   2:53.77
400IM      2  OMER AKIN                 SHY   02/02  ALDC   6:00.79
           5  DALE SIRINEK              SEWY  02/02  ALDC   6:22.18
          10  MARK BARNHART             GRBG  02/02  JMST   6:54.21
25Free     3  GREG DAVIES               SHY   02/02  ALDC     12.27
           8  OMER AKIN                 SHY   02/02  JMST     12.67
50Free     8  DALE SIRINEK              SEWY  01/02  MDVL     27.94
           9  OMER AKIN                 SHY   04/02  CLAR     28.05
100Free    4  OMER AKIN                 SHY   04/02  CLAR   1:01.50
           7  DALE SIRINEK              SEWY  11/01  ERIE   1:02.99
200Free    5  OMER AKIN                 SHY   02/02  ALDC   2:20.27
           7  DALE SIRINEK              SEWY  10/01  CUMB   2:26.12
          13  PETER LAUER               GROV  12/01  GROV   2:37.98
500Free    4  DALE SIRINEK              SEWY  09/01  SEWY   6:48.20
           8  OMER AKIN                 SHY   11/01  GRBG   6:59.77
          10  PETER LAUER               GROV  01/02  AVY    7:02.09
          15  STEPHEN SCHACHNER         SHY   04/02  CLAR   7:26.50
1000Free   2  DALE SIRINEK              SEWY  04/02  CLAR  14:11.20
           9  MARK BARNHART             GRBG  04/02  CLAR  16:37.11
1650Free   2  DALE SIRINEK              SEWY  03/02  MAIL  23:16.07
           3  OMER AKIN                 SHY   03/02  MAIL  23:37.26
          15  MARK BARNHART             GRBG  03/02  MAIL  28:31.40
          28  JACK MCINTYRE             CORY  03/02  MAIL  34:14.48

                    Gender/Age Group: M60-64
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back     6  MEL TREFONOFF             ERIE  04/02  CLAR     16.54
50Back     7  BOB GARDNER               CUMB  10/01  CUMB     36.47
100Back    5  BOB GARDNER               CUMB  10/01  CUMB   1:23.90
200Back    5  BOB GARDNER               CUMB  11/01  GRBG   3:08.29
50Brst     2  BILL RADACK               JMST  04/02  CLAR     37.64
           9  MEL TREFONOFF             ERIE  01/02  MDVL     39.06
100Brst    6  BILL RADACK               JMST  01/02  MDVL   1:26.81
25Fly      3  BILL RADACK               JMST  04/02  CLAR     14.25
           8  MEL TREFONOFF             ERIE  04/02  CLAR     15.45
          11  KEN KANTROWITZ            SHY   04/02  CLAR     16.09
50Fly      6  MEL TREFONOFF             ERIE  02/02  JMST     34.41
100IM      6  MEL TREFONOFF             ERIE  02/02  JMST   1:19.21
           7  BOB GARDNER               CUMB  10/01  CUMB   1:22.00
200IM      2  BOB GARDNER               CUMB  11/01  GRBG   3:04.46
400IM      2  BOB GARDNER               CUMB  10/01  CUMB   6:43.23
25Free     7  MEL TREFONOFF             ERIE  02/02  JMST     12.56
50Free     3  MEL TREFONOFF             ERIE  01/02  MDVL     27.92
           5  BILL RADACK               JMST  01/02  MDVL     28.17
100Free    6  MEL TREFONOFF             ERIE  01/02  MDVL   1:06.13
1650Free   3  MEL TREFONOFF             ERIE  03/02  MAIL  25:12.00

                    Gender/Age Group: M65-69
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back     3  RICHARD HUNKLER           SHY   09/01  SEWY     16.98
           4  JIM LONGNECKER            GROV  09/01  SEWY     17.00
25Brst     5  JIM LONGNECKER            GROV  10/01  CORY     17.79
50Brst     8  RICHARD HUNKLER           SHY   09/01  SEWY     41.35
25Fly      4  RICHARD HUNKLER           SHY   09/01  SEWY     14.53
100Fly     7  BILL SACHSE               CORY  10/01  CORY   2:24.04
           8  FRANK KUZMA               ERIE  02/02  ALDC   3:02.90
200Fly     7  BILL SACHSE               CORY  11/01  ERIE   5:49.45
100IM      2  RICHARD HUNKLER           SHY   12/01  GROV   1:18.27
200IM     10  FRANK KUZMA               ERIE  11/01  ERIE   4:38.24
400IM      5  FRANK KUZMA               ERIE  10/01  CORY  10:33.23
25Free     1  RICHARD HUNKLER           SHY   12/01  GROV     12.09
50Free     2  RICHARD HUNKLER           SHY   09/01  SEWY     27.75
200Free   10  JIMMY GOLDMAN             SHY   02/02  ALDC   2:57.39
500Free    2  JIMMY GOLDMAN             SHY   04/02  CLAR   7:21.85
1000Free   8  BILL SACHSE               SHY   04/02  CLAR  22:32.81
1650Free   1  JIMMY GOLDMAN             SHY   03/02  MAIL  25:04.06
           4  RICHARD HUNKLER           SHY   03/02  MAIL  26:12.34
          11  ROGER BROCKENBROUGH       ESPY  03/02  MAIL  33:16.23

                    Gender/Age Group: M70-74
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back     9  BEN PAMULA                ERIE  04/02  CLAR     23.37
25Brst    10  BILL KENNEDY              MDVL  12/01  GROV     23.18
50Brst     6  OLIVER GOODMAN            LHY   01/02  AVY      45.24
100Brst    7  OLIVER GOODMAN            LHY   04/02  CLAR   1:53.10
          12  BEN PAMULA                ERIE  03/02  HLBG   2:21.10
200Brst    5  OLIVER GOODMAN            LHY   12/01  GROV   4:08.51
100IM     10  BEN PAMULA                ERIE  10/01  CUMB   2:10.00
100Free    2  THOMAS SMITH              SHY   01/02  MDVL   1:13.76
          11  OLIVER GOODMAN            LHY   01/02  AVY    1:34.20
200Free    8  OLIVER GOODMAN            LHY   04/02  CLAR   3:35.63
500Free    6  OLIVER GOODMAN            LHY   04/02  CLAR   9:45.72

                    Gender/Age Group: M75-79
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back     9  BERNIE KISIEL             ERIE  11/01  GRBG     27.67
50Back    11  BERNIE KISIEL             ERIE  12/01  GROV   1:10.52
25Brst    11  BERNIE KISIEL             ERIE  12/01  GROV     32.52
25Free     9  BERNIE KISIEL             ERIE  12/01  GROV     19.21

                    Gender/Age Group: M80-84
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
50Free     5  JOHN SABATINI             AVY   09/01  SEWY     47.78


*******************************************************************
*************************** RELAYS ********************************
*******************************************************************


MIXED 200YD FREESTYLE RELAY ************************

    Mixed Relay Results:

AGE GROUP:  100 
Place  Time       Total Age  Team\@(Meet)
 2    1:42.73      119       SEWY\@SEWICKLEY VALLEY YMCA
     RONALD JACOBS 38M, LEIGH MATHER 23F, BETH MEYERS 27F, BILL WHITE 31M
 4    1:44.84      121       SEWY\@ERIE YWCA 2001
     PRESTON TEST 40M, BETH MEYERS 27F, LEIGH MATHER 23F, BILL WHITE 31M

AGE GROUP:  140 
Place  Time       Total Age  Team\@(Meet)
 1    1:48.44      142       SEWY\@ALLEGHENY VALLEY YMCA
     DALE SIRINEK 56M, PRESTON TEST 40M, DEBBIE TURNER 23F, LEIGH MATHER 23F
 4    1:51.02      145       SEWY\@ALLEGHENY VALLEY YMCA
     BILL WHITE 31M, PAUL CASTRONOVO 63M, HEATHER FAZEKAS 24F, BETH MEYERS 27F
 8    1:55.78      169       HLBG\@HOLLIDAYSBURG YMCA
     NANETTE CUMMINGS 37F, JENNIFER LONG 36F, DAVE GORMAN 42M, FRANK HARTYE 53M
 10   1:55.91      151       GROV\@ERIE YWCA 2001
     JANE GREGG 40F, JAMES ZAHN 42M, LAUREN KUHN 27F, TOM ZEHMISCH 43M
 17   1:59.34      157       HLBG\@ALLEGHENY VALLEY YMCA
     NANETTE CUMMINGS 37F, TOBY KENNERDELL 41M, DAVE GORMAN 42M, JENNIFER LONG 36F
 18   1:59.53      144       SEWY\@GREENSBURG YMCA
     GRETCHEN DONALDSON 45F, LAURI WROBLEWSKI 36F, SETH RUNATZ 22M, PRESTON TEST 40M

AGE GROUP:  180 
Place  Time       Total Age  Team\@(Meet)
 3    1:56.93      183       SEWY\@ERIE YWCA 2001
     JIM THORNTON 49M, LAURI WROBLEWSKI 36F, ANDRE WEISBROD 52M, CAROL METZGER 45F
 4    1:58.15      183       SEWY\@ALLEGHENY VALLEY YMCA
     JIM THORNTON 49M, ANDRE WEISBROD 52M, CAROL METZGER 45F, LAURI WROBLEWSKI 36F
 6    1:59.50      191       SEWY\@SEWICKLEY VALLEY YMCA
     ANDRE WEISBROD 52M, GRETCHEN DONALDSON 45F, CAROL METZGER 45F, JIM THORNTON 49M


MIXED 200YD MEDLEY RELAY ************************

    Mixed Relay Results:

AGE GROUP:  100 
Place  Time       Total Age  Team\@(Meet)
 7    1:59.95      100       SEWY\@GROVE CITY 2001
     BILL WHITE 31M, SETH RUNATZ 22M, HEATHER FAZEKAS 24F, LEIGH MATHER 23F
 12   2:02.66      136       GROV\@GROVE CITY 2001
     DIANE SANFORD 37F, LAUREN KUHN 27F, TOM ZEHMISCH 43M, GRANT MCKNIGHT 30M

AGE GROUP:  140 
Place  Time       Total Age  Team\@(Meet)
 4    2:01.98      151       SEWY\@CUMBERLAND YMCA
     ANDRE WEISBROD 52M, LEIGH MATHER 23F, BETH MEYERS 27F, JIM THORNTON 49M

AGE GROUP:  180 
Place  Time       Total Age  Team\@(Meet)
 7    2:29.06      200       SEWY\@CUMBERLAND YMCA
     LAURI WROBLEWSKI 36F, DALE SIRINEK 56M, CAROL METZGER 45F, PAUL CASTRONOVO 63M

AGE GROUP:  260 
Place  Time       Total Age  Team\@(Meet)
 10   4:10.56      262       ERIE\@GROVE CITY 2001
     BERNIE KISIEL 76M, FRANK KUZMA 69M, KATHY SCHRECKENGOST 53F, ELAINE KUZMA 64F
 11   4:13.22      266       ERIE\@JAMESTOWN
     ELAINE KUZMA 64F, EMIL DAESCHNER 84M, FRANK KUZMA 69M, GAYE DOMSIC 49F


M/F 200YD FREESTYLE RELAY ************************

    Female Relay Results:

AGE GROUP:  140 
Place  Time       Total Age  Team\@(Meet)
 1    1:51.95      148       SHY \@2002  AMYMSA CHAMPIONSHIP MEET 
     CAROL IDE 35F, TRICIA RAINES 32F, ROSANNA SIKORA 46F, MELANIE VARNER 35F

AGE GROUP:  180 
Place  Time       Total Age  Team\@(Meet)
 13   2:23.56      191       SHY \@2002  AMYMSA CHAMPIONSHIP MEET 
     LAURIE BERKOW 45F, JUDY BAKER 41F, JUDY SPAHR 61F, LINDA BAKER 44F

AGE GROUP:  260 
Place  Time       Total Age  Team\@(Meet)
 6    3:47.78      280       GRBG\@2002  AMYMSA CHAMPIONSHIP MEET 
     BETTY PRYCL 80F, PATRICIA HART 64F, BETTY SCHULTE 76F, DOTTY STEENSON 60F

    Male Relay Results:

AGE GROUP:  140 
Place  Time       Total Age  Team\@(Meet)
 1    1:34.85      153       SHY \@2002  AMYMSA CHAMPIONSHIP MEET 
     DAN CONFER 32M, GARY MATYKO 49M, BRIAN EDMISTER 32M, GLENN BATTLE 40M

AGE GROUP:  180 
Place  Time       Total Age  Team\@(Meet)
 14   1:51.84      190       SHY \@2002  AMYMSA CHAMPIONSHIP MEET 
     MARK WAGNER 42M, GREG BELL 53M, TOM ZELEHOSKI 52M, FRED MUNSON 43M

AGE GROUP:  220 
Place  Time       Total Age  Team\@(Meet)
 1    1:45.96      220       SEWY\@2002  AMYMSA CHAMPIONSHIP MEET 
     JIM THORNTON 49M, ANDRE WEISBROD 52M, DALE SIRINEK 56M, PAUL CASTRONOVO 63M
 2    1:48.20      220       SEWY\@CUMBERLAND YMCA
     DALE SIRINEK 56M, PAUL CASTRONOVO 63M, JIM THORNTON 49M, ANDRE WEISBROD 52M

AGE GROUP:  260 
Place  Time       Total Age  Team\@(Meet)
 3    2:38.62      273       SHY \@2002  AMYMSA CHAMPIONSHIP MEET 
     GUS DIEHL 72M, MORRIS SHRATTER 77M, BILL SACHSE 66M, STEPHEN SCHACHNER 58M
 10   2:43.99      261       ERIE\@JAMESTOWN
     GREG TOWER 48M, EMIL DAESCHNER 84M, FRANK KUZMA 69M, MEL TREFONOFF 60M

AGE GROUP:  300 
Place  Time       Total Age  Team\@(Meet)
 1    3:22.76      301       ERIE\@GROVE CITY 2001
     BERNIE KISIEL 76M, EMIL DAESCHNER 84M, FRANK KUZMA 69M, BEN PAMULA 72M


M/F 200YD MEDLEY RELAY ************************

    Female Relay Results:

AGE GROUP:  72 
Place  Time       Total Age  Team\@(Meet)
 4    2:05.83      97        SEWY\@ALLEGHENY VALLEY YMCA
     BETH MEYERS 27F, DEBBIE TURNER 23F, LEIGH MATHER 23F, HEATHER FAZEKAS 24F

AGE GROUP:  140 
Place  Time       Total Age  Team\@(Meet)
 1    2:08.85      148       SHY \@2002  AMYMSA CHAMPIONSHIP MEET 
     TRICIA RAINES 32F, MELANIE VARNER 35F, ROSANNA SIKORA 46F, CAROL IDE 35F
 4    2:17.45      157       GRBG\@2002  AMYMSA CHAMPIONSHIP MEET 
     MAUREEN GAUL 42F, KIM GOLDSTROHM 44F, KARIN STAMFORD 25F, NANCY GORINSKI 46F
 10   2:20.88      140       HLBG\@HOLLIDAYSBURG YMCA
     NANETTE CUMMINGS 37F, TINA JOHNSTON 37F, DEB SOLOMON 37F, HEIDI SOLDNER 29F
 13   2:22.78      173       SHY \@2002  AMYMSA CHAMPIONSHIP MEET 
     LAURIE BERKOW 45F, JUDY BAKER 41F, LINDA BAKER 44F, MICHELLE MCMURTRIE 43F

AGE GROUP:  180 
Place  Time       Total Age  Team\@(Meet)
 2    2:34.49      180       AVY \@2002  AMYMSA CHAMPIONSHIP MEET 
     BECKY ROSS 30F, BRENDA FREEMAN 36F, MELISSA SHAW 44F, ALICE SLUSS 70F

AGE GROUP:  220 
Place  Time       Total Age  Team\@(Meet)
 2    2:54.40      232       SHY \@ALLEGHENY VALLEY YMCA
     PEG MENGES 75F, LAURIE BERKOW 45F, ROSANNA SIKORA 46F, MARYLEE MEDVE 66F
 7    3:20.44      222       SHY \@2002  AMYMSA CHAMPIONSHIP MEET 
     MARYLEE MEDVE 66F, KATHY HOLTER 50F, JUDY SPAHR 61F, ANGELA SORG 45F

AGE GROUP:  260 
Place  Time       Total Age  Team\@(Meet)
 5    4:22.27      280       GRBG\@2002  AMYMSA CHAMPIONSHIP MEET 
     BETTY PRYCL 80F, PATRICIA HART 64F, BETTY SCHULTE 76F, DOTTY STEENSON 60F

    Male Relay Results:

AGE GROUP:  140 
Place  Time       Total Age  Team\@(Meet)
 3    1:46.76      143       SEWY\@SEWICKLEY VALLEY YMCA
     MIKE KELTON 25M, BILL WHITE 31M, JIM THORNTON 49M, RONALD JACOBS 38M
 7    1:49.63      146       SHY \@2002  AMYMSA CHAMPIONSHIP MEET 
     BRIAN EDMISTER 32M, MARK WAGNER 42M, DAVE CONFER 40M, DAN CONFER 32M

AGE GROUP:  180 
Place  Time       Total Age  Team\@(Meet)
 6    2:00.44      191       SHY \@2002  AMYMSA CHAMPIONSHIP MEET 
     GARY MATYKO 49M, BOB JENNER 46M, ARDALAN SADEGHI 41M, OMER AKIN 55M
 8    2:02.52      183       HLBG\@HOLLIDAYSBURG YMCA
     DAVE GORMAN 42M, LOREN HERSHBERGER 45M, TOBY KENNERDELL 41M, FRANK HARTYE 53M
 9    2:03.69      188       SEWY\@SEWICKLEY VALLEY YMCA
     ANDRE WEISBROD 52M, DALE SIRINEK 56M, BRIAN CORAN 33M, DICK LYNN 48M

AGE GROUP:  220 
Place  Time       Total Age  Team\@(Meet)
 2    2:04.40      220       SEWY\@2002  AMYMSA CHAMPIONSHIP MEET 
     JIM THORNTON 49M, ANDRE WEISBROD 52M, DALE SIRINEK 56M, PAUL CASTRONOVO 63M
 3    2:07.16      220       SEWY\@ALLEGHENY VALLEY YMCA
     ANDRE WEISBROD 52M, PAUL CASTRONOVO 63M, JIM THORNTON 49M, DALE SIRINEK 56M

AGE GROUP:  260 
Place  Time       Total Age  Team\@(Meet)
 3    2:51.33      260       ERIE\@2002  AMYMSA CHAMPIONSHIP MEET 
     EMIL DAESCHNER 84M, BEN PAMULA 72M, DAVID ACKER 56M, GREG TOWER 48M

AGE GROUP:  300 
Place  Time       Total Age  Team\@(Meet)
 1    4:15.51      301       ERIE\@GREENSBURG YMCA
     BEN PAMULA 72M, EMIL DAESCHNER 84M, FRANK KUZMA 69M, BERNIE KISIEL 76M
                       ",hr;
print	a({-href=>$amymsa},h3('AMYMSA')),
	"</center>",
	$q->end_html;
exit;


