#!/usr/local/bin/perl

# top10swims.pl
# this is the template where we maintain Trophy's high points standing 
# 

use CGI qw(:standard);
$q = new CGI;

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
                  UPDATED 10/26/2001
                  
Here is a list of swims by people that have improved their Top-10
Times in an event or have broken into the Top-10 lists.  All swims
have occurred the current season (2001-2002) for the gender/age group
listed below. You will actually see that we are keeping track of 
more than just the top ten times.  The official Top-10 list will
be updated at the end of the season.

Individual swims are listed first and then the relays are at the bottom.

*******************************************************************
************************ INDIVIDUAL *******************************
*******************************************************************

   Gender/Age Group: F20-24
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
50Fly     11  LEIGH MATHER              SEWY  10/01  CUMB     30.37
25Free     3  LEIGH MATHER              SEWY  10/01  CORY     11.98
100Free   10  LEIGH MATHER              SEWY  09/01  SEWY     59.22
200Free    2  LEIGH MATHER              SEWY  10/01  CUMB   2:06.23

   Gender/Age Group: F25-29
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Fly      4  BETH MEYERS               SEWY  09/01  SEWY     13.27
50Fly      4  BETH MEYERS               SEWY  10/01  CUMB     29.39
100Fly     4  BETH MEYERS               SEWY  10/01  CUMB   1:05.99
100IM     10  BETH MEYERS               SEWY  10/01  CUMB   1:10.34
100Free    9  KARIN STAMFORD            GRBG  09/01  SEWY   1:00.12

   Gender/Age Group: F30-34
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
100Back    5  TRICIA RAINES             SHY   10/01  CUMB   1:16.03

   Gender/Age Group: F35-39
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Brst     4  MELANIE VARNER            CORY  10/01  CORY     16.22
200Brst    4  MELANIE VARNER            CORY  10/01  CUMB   2:56.65
           7  TINA JOHNSTON             HLBG  10/01  CUMB   3:02.05
50Fly      3  MELANIE VARNER            CORY  10/01  CORY     31.18
100Fly    10  TINA JOHNSTON             HLBG  10/01  CUMB   1:21.67
100IM      3  MELANIE VARNER            CORY  10/01  CORY   1:10.13
25Free     1  MELANIE VARNER            CORY  10/01  CUMB     11.80
          17  LAURI WROBLEWSKI          SEWY  10/01  CUMB     14.43
50Free     2  BRENDA FREEMAN            AVY   09/01  SEWY     27.47
100Free   12  CAROL IDE                 SHY   09/01  SEWY   1:06.66

   Gender/Age Group: F40-44
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
200Back    6  GRACE BOJARSKI            ERIE  09/01  SEWY   3:01.16
200Brst   10  JUDY BAKER                CORY  10/01  CORY   3:22.44
25Free    11  MICHELLE MCMURTRIE        CORY  10/01  CORY     13.60
50Free    10  KIM GOLDSTROHM            GRBG  09/01  SEWY     29.83

   Gender/Age Group: F45-49
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back     5  GRETCHEN DONALDSON        SEWY  09/01  SEWY     18.35
25Brst     7  CAROL METZGER             SEWY  10/01  CORY     19.15
50Brst    11  CAROL METZGER             SEWY  09/01  SEWY     44.10
200Brst    2  ROSANNA SIKORA            SHY   10/01  CUMB   3:06.98
25Fly      5  CAROL METZGER             SEWY  09/01  SEWY     16.95
50Fly      1  ROSANNA SIKORA            SHY   10/01  CUMB     32.12
100IM      1  NANCY GORINSKI            GRBG  10/01  CUMB   1:13.29
           9  CAROL METZGER             SEWY  10/01  CORY   1:26.02
400IM      1  ROSANNA SIKORA            SHY   10/01  CUMB   5:59.99
25Free     4  CAROL METZGER             SEWY  10/01  CUMB     14.17
100Free   12  CAROL METZGER             SEWY  09/01  SEWY   1:15.00
200Free    1  ROSANNA SIKORA            SHY   10/01  CUMB   2:30.50
          10  CAROL METZGER             SEWY  10/01  CORY   2:49.18

   Gender/Age Group: F50-54
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
200Back   13  KATHY HOLTER              SHY   09/01  SEWY   4:16.45

   Gender/Age Group: F55-59
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
100Free    4  TINGLE BARNES             SHY   09/01  SEWY   1:23.75

   Gender/Age Group: F60-64
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
100Back    5  AMY WORKMAN               CUMB  10/01  CUMB   1:49.20
200Back   10  JUDY SPAHR                SHY   09/01  SEWY   4:30.29
100Brst    5  JUDY SPAHR                SHY   09/01  SEWY   1:57.52
200Brst    5  ELSIE RESBY               SHY   10/01  CUMB   4:23.43
           7  GEORGIA BENES             ERIE  10/01  CORY   4:34.45
50Fly      4  JUDY SPAHR                SHY   10/01  CUMB     54.02
100Fly     2  JUDY SPAHR                SHY   10/01  CUMB   2:06.78
100IM      1  AMY WORKMAN               CUMB  10/01  CUMB   1:39.71
           5  JUDY SPAHR                SHY   10/01  CUMB   1:55.81
           7  ELSIE RESBY               SHY   10/01  CUMB   1:57.84
200IM      7  PATRICIA HART             GRBG  09/01  SEWY   6:04.61
25Free     5  AMY WORKMAN               CUMB  10/01  CUMB     18.06
100Free   12  JUDY SPAHR                SHY   09/01  SEWY   1:49.12
200Free    2  AMY WORKMAN               CUMB  10/01  CUMB   3:15.17
          11  JUDY SPAHR                SHY   10/01  CUMB   4:09.74
500Free    7  JUDY SPAHR                SHY   09/01  SEWY  10:33.09

   Gender/Age Group: F70-74
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back     2  ALICE SLUSS               AVY   09/01  SEWY     22.55
          12  CARRIE PLUMBO             AVY   09/01  SEWY     31.49
50Back     1  ALICE SLUSS               AVY   10/01  CUMB     48.16
25Brst     5  ALICE SLUSS               AVY   10/01  CUMB     28.90
100Brst    7  CARRIE PLUMBO             AVY   09/01  SEWY   3:04.86
25Fly      1  ALICE SLUSS               AVY   09/01  SEWY     19.97
50Fly      1  ALICE SLUSS               AVY   10/01  CUMB     49.77
25Free     1  ALICE SLUSS               AVY   10/01  CORY     16.99
50Free     1  ALICE SLUSS               AVY   09/01  SEWY     39.83
          12  CARRIE PLUMBO             AVY   09/01  SEWY   1:00.25
100Free    1  ALICE SLUSS               AVY   09/01  SEWY   1:34.93
          13  CARRIE PLUMBO             AVY   09/01  SEWY   2:26.28

   Gender/Age Group: F75-79
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
50Back     1  JUDY YOUNG                JMST  10/01  CORY     52.66
100Back    1  JUDY YOUNG                JMST  10/01  CORY   1:55.45
           2  PEG MENGES                SHY   10/01  CUMB   2:03.19
200Back    1  PEG MENGES                SHY   09/01  SEWY   4:23.50
50Brst     3  PEG MENGES                SHY   09/01  SEWY   1:08.18
200Brst    1  PEG MENGES                SHY   10/01  CUMB   5:04.38
25Fly      5  BETTY SCHULTE             GRBG  09/01  SEWY     38.13
50Fly      1  PEG MENGES                SHY   10/01  CUMB   1:03.06
100IM      1  PEG MENGES                SHY   10/01  CUMB   2:04.70
           5  BETTY SCHULTE             GRBG  10/01  CUMB   2:39.54
200IM      1  PEG MENGES                SHY   09/01  SEWY   4:34.03
25Free     2  JUDY YOUNG                JMST  10/01  CORY     21.00
200Free    1  JUDY YOUNG                JMST  10/01  CORY   3:55.56
500Free    1  PEG MENGES                SHY   09/01  SEWY  10:27.55

   Gender/Age Group: F80-84
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
50Back     1  BETTY PRYCL               GRBG  10/01  CUMB   1:21.43
100Back    1  BETTY PRYCL               GRBG  10/01  CUMB   2:58.33
200Brst    1  BETTY PRYCL               GRBG  10/01  CORY   6:17.74
50Fly      1  BETTY PRYCL               GRBG  10/01  CUMB   1:25.17
100Fly     1  BETTY PRYCL               GRBG  10/01  CORY   3:13.84
200Fly     1  BETTY PRYCL               GRBG  09/01  SEWY   7:15.14
100IM      1  BETTY PRYCL               GRBG  10/01  CORY   2:35.87
200IM      1  BETTY PRYCL               GRBG  09/01  SEWY   5:39.56
400IM      1  BETTY PRYCL               GRBG  10/01  CORY  12:42.83
100Free    1  BETTY PRYCL               GRBG  09/01  SEWY   1:58.51
200Free    1  BETTY PRYCL               GRBG  10/01  CUMB   4:36.66
500Free    1  BETTY PRYCL               GRBG  09/01  SEWY  11:36.60

   Gender/Age Group: M30-34
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
50Back     7  BRIAN EDMISTER            BDFD  10/01  CORY     28.15
100Back    1  BILL WHITE                SEWY  10/01  CORY     58.75
200Back    6  BILL WHITE                SEWY  09/01  SEWY   2:18.20
100Fly     2  BILL WHITE                SEWY  10/01  CUMB     55.72
100IM      1  BILL WHITE                SEWY  10/01  CORY     56.75
25Free     5  BILL WHITE                SEWY  10/01  CORY     10.65

   Gender/Age Group: M35-39
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
200Back   11  BILL POWERS               ESPY  09/01  SEWY   2:26.38
50Fly      8  BILL POWERS               ESPY  10/01  CUMB     26.33
400IM      3  BILL POWERS               ESPY  10/01  CUMB   4:52.66

   Gender/Age Group: M40-44
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
50Brst     8  GLENN BATTLE              SHY   09/01  SEWY     31.33
50Free     4  GLENN BATTLE              SHY   09/01  SEWY     24.12
100Free    5  GLENN BATTLE              SHY   09/01  SEWY     53.61

   Gender/Age Group: M45-49
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back     5  JIM THORNTON              SEWY  09/01  SEWY     14.03
50Brst     5  LOREN HERSHBERGER         HLBG  09/01  SEWY     32.55
100Brst    8  LOREN HERSHBERGER         HLBG  09/01  SEWY   1:13.80
100Fly     1  JIM THORNTON              SEWY  10/01  CUMB   1:00.09
400IM      5  STEVE LOVE                GRBG  10/01  CUMB   5:26.00
25Free     2  JIM THORNTON              SEWY  10/01  CUMB     11.01
200Free    4  STEVE LOVE                GRBG  10/01  CUMB   2:01.64

   Gender/Age Group: M50-54
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
50Back     2  STEVE MUTHLER             LHY   10/01  CUMB     30.67
          12  RICK MCCUNE               MDVL  10/01  CORY     33.87
100Back    8  STEVE MUTHLER             LHY   10/01  CORY   1:15.62
          11  RICK MCCUNE               MDVL  10/01  CUMB   1:17.79
200Back    7  RICK MCCUNE               MDVL  09/01  SEWY   2:52.02
25Brst     4  STEVE MUTHLER             LHY   10/01  CUMB     15.46
          12  DAN ANDRUS                GRBG  10/01  CORY     16.52
50Brst    13  DAN ANDRUS                GRBG  09/01  SEWY     38.16
          15  MIKE RUNATZ               SEWY  09/01  SEWY     39.47
200Brst    5  RICK MCCUNE               MDVL  10/01  CUMB   2:57.00
50Fly      2  STEVE MUTHLER             LHY   10/01  CUMB     27.65
           9  ANDRE WEISBROD            SEWY  10/01  CUMB     29.84
100Fly     7  RICK MCCUNE               MDVL  10/01  CUMB   1:13.84
200Fly     3  RICK MCCUNE               MDVL  09/01  SEWY   2:54.03
100IM      4  RICK MCCUNE               MDVL  10/01  CORY   1:08.88
200IM      8  RICK MCCUNE               MDVL  09/01  SEWY   2:45.51
           9  ANDRE WEISBROD            SEWY  09/01  SEWY   2:45.68
400IM      7  RICK MCCUNE               MDVL  10/01  CORY   6:05.74
25Free     6  STEVE MUTHLER             LHY   10/01  CUMB     11.50
          12  ANDRE WEISBROD            SEWY  10/01  CUMB     12.23
200Free    7  RICK MCCUNE               MDVL  10/01  CUMB   2:22.09
500Free    9  RICK MCCUNE               MDVL  09/01  SEWY   6:45.11

   Gender/Age Group: M55-59
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
100Back    9  DALE SIRINEK              SEWY  10/01  CORY   1:22.52
25Brst    11  JACK MCINTYRE             CORY  10/01  CORY     17.56
50Brst     7  OMER AKIN                 SHY   09/01  SEWY     38.23
200Brst   11  DALE SIRINEK              SEWY  10/01  CUMB   3:19.00
25Fly      5  DALE SIRINEK              SEWY  09/01  SEWY     14.06
50Fly     11  OMER AKIN                 SHY   10/01  CUMB     33.68
100Fly    12  MARK BARNHART             GRBG  10/01  CUMB   1:32.83
200Fly     5  MARK BARNHART             GRBG  09/01  SEWY   3:29.08
100IM      6  OMER AKIN                 SHY   10/01  CUMB   1:14.00
50Free    11  OMER AKIN                 SHY   09/01  SEWY     28.50
100Free    8  OMER AKIN                 SHY   09/01  SEWY   1:03.72
200Free    6  DALE SIRINEK              SEWY  10/01  CUMB   2:26.12
500Free    4  DALE SIRINEK              SEWY  09/01  SEWY   6:48.20
           9  PETER LAUER               GROV  09/01  SEWY   7:05.14

   Gender/Age Group: M60-64
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
50Back     7  BOB GARDNER               CUMB  10/01  CUMB     36.47
100Back    5  BOB GARDNER               CUMB  10/01  CUMB   1:23.90
100IM      6  BOB GARDNER               CUMB  10/01  CUMB   1:22.00
400IM      2  BOB GARDNER               CUMB  10/01  CUMB   6:43.23

   Gender/Age Group: M65-69
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back     3  RICHARD HUNKLER           SHY   09/01  SEWY     16.98
           4  JIM LONGNECKER            GROV  09/01  SEWY     17.00
25Brst     5  JIM LONGNECKER            GROV  10/01  CORY     17.79
50Brst     8  RICHARD HUNKLER           SHY   09/01  SEWY     41.35
25Fly      4  RICHARD HUNKLER           SHY   09/01  SEWY     14.53
100Fly     7  BILL SACHSE               CORY  10/01  CORY   2:24.04
400IM      5  FRANK KUZMA               ERIE  10/01  CORY  10:33.23
50Free     2  RICHARD HUNKLER           SHY   09/01  SEWY     27.75

   Gender/Age Group: M70-74
EVENT    PLACE  NAME                    TEAM  MO/YR  POOL      TIME
-------- -----------------------------  ----  -----  ----  --------
25Back     9  BEN PAMULA                ERIE  09/01  SEWY     23.46
100IM     10  BEN PAMULA                ERIE  10/01  CUMB   2:10.00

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
Place  Time       Total Age  Team@(Meet)
 2    1:42.73      119       SEWY@SEWICKLEY VALLEY YMCA
     RONALD JACOBS 38M, LEIGH MATHER 23F, BETH MEYERS 27F, BILL WHITE 31M

AGE GROUP:  180 
Place  Time       Total Age  Team@(Meet)
 4    1:59.50      191       SEWY@SEWICKLEY VALLEY YMCA
     ANDRE WEISBROD 52M, GRETCHEN DONALDSON 45F, CAROL METZGER 45F, JIM THORNTON 49M

AGE GROUP:  260 
Place  Time       Total Age  Team@(Meet)
 8    3:26.92      266       ERIE@SEWICKLEY VALLEY YMCA
     ELAINE KUZMA 64F, EMIL DAESCHNER 84M, BEN PAMULA 72M, SUE TOWER 47F


MIXED 200YD MEDLEY RELAY ************************

    Mixed Relay Results:

AGE GROUP:  140 
Place  Time       Total Age  Team@(Meet)
 4    2:01.98      151       SEWY@CUMBERLAND YMCA
     ANDRE WEISBROD 52M, LEIGH MATHER 23F, BETH MEYERS 27F, JIM THORNTON 49M

AGE GROUP:  180 
Place  Time       Total Age  Team@(Meet)
 7    2:29.06      200       SEWY@CUMBERLAND YMCA
     LAURI WROBLEWSKI 36F, DALE SIRINEK 56M, CAROL METZGER 45F, PAUL CASTRONOVO 63M
 
M/F 200YD FREESTYLE RELAY ************************

    Male Relay Results:
 AGE GROUP:  220 
Place  Time       Total Age  Team@(Meet)
 1    1:48.20      220       SEWY@CUMBERLAND YMCA
     DALE SIRINEK 56M, PAUL CASTRONOVO 63M, JIM THORNTON 49M, ANDRE WEISBROD 52M
 
M/F 200YD MEDLEY RELAY ************************

    Female Relay Results:

AGE GROUP:  140 
    Male Relay Results:
Place  Time       Total Age  Team@(Meet)
 3    1:46.76      143       SEWY@SEWICKLEY VALLEY YMCA
     MIKE KELTON 25M, BILL WHITE 31M, JIM THORNTON 49M, RONALD JACOBS 38M

AGE GROUP:  180 
Place  Time       Total Age  Team@(Meet)
 7    2:03.69      188       SEWY@SEWICKLEY VALLEY YMCA
     ANDRE WEISBROD 52M, DALE SIRINEK 56M, BRIAN CORAN 33M, DICK LYNN 48M

                       ",hr;
print	a({-href=>$amymsa},h3('AMYMSA')),
	"</center>",
	$q->end_html;
exit;

