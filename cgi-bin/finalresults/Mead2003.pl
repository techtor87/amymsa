#!/usr/bin/perl

# Mead2003.pl
# Template for final results
#
#<FONT size='2' COLOR='#000000'>

use CGI qw(:standard);
$q = new CGI;
$script = 'Mead2003.pl';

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
MEADVILLE YMCA
JANUARY 5, 2003
 
--------------------
EV #1 M/F 200YD FREESTYLE RELAY
--------------------
 
FEMALE RESULTS:
AGE GROUP:  100
1   JAMESTOWN A             136   F JMST 2:15.87
  JUDY MARSH  31F, MARTHA YOUNG  48F, ERIKA BECKSTROM  29F, DANIELLE ANDALORA  28F
AGE GROUP:  140
1   MEADVILLE A             171   F MDVL 2:28.91
  NINA BELL  36F, ANNE LA ROCHELLE  43F, SHERRY MASON  50F, KIT CONCILUS  42F
MALE RESULTS:
1   SEWICKLEY A             162   M SEWY 1:32.14
  BILL WHITE  32M, PETE TEST  41M, RONALD JACOBS  39M, JIM THORNTON  50M
2   JAMESTOWN B             155   M JMST 1:59.11
  RANDY SHERRICK  39M, DAVID YOUNG  50M, SCOTT MEKUS  31M, CHRIS JOHNSON  35M
3   BRADFORD A               174  M BDFD 2:10.00
  BILL SACHSE  67M, DAVE CONFER  41M, DAN CONFER  34M, NICK WEIS  32M
AGE GROUP:  220
1   ERIE B                   223  M ERIE 2:27.06
  BILL HOGENMILLER  79M, CHARLIE DAILEY  45M, DAVE ACKER  57M, JEFF CHERESON  42M
AGE GROUP:  300
1   ERIE A                  305   M ERIE 3:33.12
  BERNIE KISIEL  77M, EMIL DAESCHNER  85M, BEN PAMULA  73M, FRANK KUZMA  70M

--------------------
EV #1 M/F 50YD FREESTYLE (Relay Leadoff Swimmer above)
--------------------
 
MALE RESULTS:
AGE GROUP: 30-34
    BILL WHITE                32  M SEWY :22.32
 
 
--------------------
EV #2 M/F 100YD INDIVIDUAL MEDLEY
--------------------
 
FEMALE RESULTS:
AGE GROUP: 20-24
1   LEIGH MATHER              24  F SEWY 1:07.70
2   CATHERINE KERN            23  F ERIE 1:29.72
             :43.12    :46.60                                                                   
AGE GROUP: 25-29
1   LAUREN KUHN               28  F GROV 1:10.27
2   DANIELLE ANDELORA         28  F JMST 1:16.40
3   ERIKA BECKSTROM           29  F JMST 1:17.22
             :36.22    :41.00                                                                   
4   SHANNAN WINKLEBLECH       28  F MCKP 1:56.81
             :55.06   1:01.75                                                                   
    JESSICA PLATZ             26  F ECYM SCR
AGE GROUP: 30-34
1   JUDY MARSH                31  F JMST 1:21.46
             :38.65    :42.81                                                                   
AGE GROUP: 35-39
1   ANDREA CARR               35  F JMST 1:32.66
AGE GROUP: 40-44
1   KIT CONCILUS              42  F MDVL 1:16.27
2   ANNE LA ROCHELLE          43  F MDVL 2:01.86
             :58.65   1:03.21                                                                   
    JUDY BAKER                42  F ECYM SCR
    NATASHA AQUE              40  F GROV SCR
AGE GROUP: 45-49
1   MARTHA YOUNG              48  F JMST 1:47.76
             :52.57    :55.19                                                                   
    CAROL METZGER             46  F SEWY SCR
    KIM GOLDSTROHM            45  F GRBG SCR
AGE GROUP: 55-59
    DIANA BERNER              55  F GROV SCR
AGE GROUP: 60-64
1   DOTTY STEENSON            61  F GRBG 1:25.19
AGE GROUP: 65-69
1   ELAINE KUZMA              65  F ERIE 2:30.11
            1:07.95   1:22.16                                                                   
2   PATRICIA HART             65  F GRBG 2:36.54
            1:18.32   1:18.22                                                                   
AGE GROUP: 70-74
1   ALICE SLUSS               71  F AVY  2:17.95
             :54.52   1:23.43                                                                   
MALE RESULTS:
AGE GROUP: 25-29
1   MIKE KERN                 25  M ERIE 1:13.18
             :35.33    :37.85                                                                   
    BOB WALBURG               29  M JMST SCR
AGE GROUP: 30-34
1   NICK WEIS                 32  M BDFD 1:01.67
2   ROB REDA                  31  M GRBG 1:08.63
3   SCOTT MEKUS               31  M JMST 1:24.90
             :38.65    :46.25                                                                   
    DAN CONFER                33  M BDFD SCR
    TIM RYAN                  34  M ERIE SCR
             :46.15                                                                             
AGE GROUP: 35-39
1   KEVIN LOUIS               38  M ERIE 1:02.59
2   BRAD SLUSS                35  M AVY  1:05.56
3   RANDY SHERRICK            39  M JMST 1:16.53
    JIM SKIRBOLL              37  M SHY  SCR
AGE GROUP: 40-44
1   TOM ZEHMISCH              44  M GROV 1:04.12
2   JEFF CHERESON             42  M ERIE 1:16.13
3   JAMES ZAHN                43  M GROV 1:24.72
    DAVE CONFER               41  M BDFD SCR
    GREG PHILLIPS             43  M ERIE SCR
AGE GROUP: 45-49
1   SCOTT GARSO               45  M AVY  1:07.04
2   CHARLIE DAILEY            45  M ERIE 1:07.12
3   GREG TOWER                49  M ERIE 1:24.03
             :39.61    :44.42                                                                   
AGE GROUP: 50-54
1   ANDRE WEISBROD            53  M SEWY 1:09.66
2   TOM MANN                  54  M JMST 1:13.62
             :33.82    :39.80                                                                   
3   DAVID YOUNG               50  M JMST 1:25.19
             :39.44    :45.75                                                                   
4   JIM VANBUSKIRK            50  M SEWY 1:27.33
             :43.38    :43.95                                                                   
    MARK LIVEZEY              51  M GROV SCR
    JIM DUPREE                54  M GROV SCR
AGE GROUP: 55-59
1   BOB CONCILUS              55  M MDVL 1:20.77
2   DAVID ACKER               57  M ERIE 2:39.61
            1:14.97   1:24.64                                                                   
AGE GROUP: 70-74
1   FRANK KUZMA               70  M ERIE 1:59.54
            1:05.67    :53.87                                                                   
    JIM LONGNECKER            70  M GROV SCR
AGE GROUP: 75-79
1   BILL HOGENMILLER          79  M ERIE 2:03.75
2   BILL KENNEDY              75  M MDVL 2:23.35
            1:05.29   1:18.06                                                                   
AGE GROUP: 85-89
1   EMIL DAESCHNER            85  M ERIE 2:24.77
            1:13.96   1:10.81                                                                   
 
--------------------
EV #3 M/F 200YD BREASTSTROKE
--------------------
 
FEMALE RESULTS:
AGE GROUP: 25-29
1   LAUREN KUHN               28  F GROV 2:37.78
             :36.01    :40.50    :41.04    :40.23                                               
    WENDY MATTHEWS            29  F GROV SCR
AGE GROUP: 30-34
    ELLEN BANICK KELLAR       30  F GROV SCR
AGE GROUP: 35-39
1   BRENDA FREEMAN            37  F AVY  3:05.78
             :42.36    :47.37    :48.06    :47.99                                               
2   LAURI WROBLEWSKI          38  F SEWY 3:11.75
                  :   2:21.03    :50.72                                                         
AGE GROUP: 40-44
1   ANNE LA ROCHELLE          43  F MDVL 4:12.13
AGE GROUP: 45-49
1   PATTY BROWN               45  F GROV 3:40.64
             :49.03    :54.93    :58.05    :58.63                                               
AGE GROUP: 50-54
1   KATHY HOLTER              51  F SHY  4:16.08
             :58.94   1:04.80   1:04.81   1:07.53                                               
AGE GROUP: 65-69
1   PATRICIA HART             65  F GRBG 5:51.50
            1:21.11   1:32.97   1:31.88   1:25.54                                               
    MARYLEE MEDVE             67  F SHY  SCR
MALE RESULTS:
AGE GROUP: 35-39
1   BILL POWERS               38  M ESPY 2:25.06
             :32.73    :36.61    :37.64    :38.08                                               
2   CHRIS JOHNSON             35  M JMST 2:30.09
             :34.67    :38.01    :39.13    :38.28                                               
3   RONALD JACOBS             39  M SEWY 2:47.00
             :39.73    :45.22    :43.26    :38.79                                               
AGE GROUP: 40-44
1   PRESTON TEST              41  M SEWY 2:49.17
2   MARK KUCHERER             41  M CLFD 3:21.72
             :44.86    :51.35    :52.73    :52.78                                               
AGE GROUP: 45-49
1   LOREN HERSHBERGER         46  M HLBG 2:49.05
             :37.19    :42.37    :46.48    :43.01                                               
AGE GROUP: 50-54
1   BILL LAWRENCE             50  M MDVL 2:54.28
             :37.53    :44.57    :46.05    :46.13                                               
2   DAN ANDRUS                54  M GRBG 3:32.24
             :46.03    :52.97    :55.87    :57.37                                               
AGE GROUP: 55-59
1   MARK BARNHART             56  M GRBG 3:14.37
             :46.14    :50.20    :49.70    :48.33                                               
AGE GROUP: 65-69
1   ROGER BROCKENBROUGH       69  M ESPY 4:16.53
            1:02.89   1:03.94   1:04.19   1:05.51                                               
2   BILL SACHSE               67  M BDFD 5:39.15
            1:17.90   1:27.92   1:29.47   1:23.86                                               
AGE GROUP: 70-74
1   BEN PAMULA                73  M ERIE 5:32.45
    CHET HEARN                70  M ERIE SCR
            1:11.92   1:25.48   1:28.77                                                         
 
--------------------
EV #4 M/F 50YD BUTTERFLY
--------------------
 
FEMALE RESULTS:
AGE GROUP: 20-24
1   LEIGH MATHER              24  F SEWY :29.62
2   CATHERINE KERN            23  F ERIE :45.42
AGE GROUP: 25-29
1   DANIELLE ANDELORA         28  F JMST :35.39
    JESSICA PLATZ             26  F ECYM SCR
AGE GROUP: 30-34
    JUDY MARSH                31  F JMST SCR
AGE GROUP: 40-44
1   KIT CONCILUS              42  F MDVL :35.73
    NATASHA AQUE              40  F GROV SCR
AGE GROUP: 45-49
1   PATTY BROWN               45  F GROV :44.85
    KIM GOLDSTROHM            45  F GRBG SCR
    CAROL METZGER             46  F SEWY SCR
AGE GROUP: 50-54
    KATHY SCHRECKENGOST       54  F ERIE SCR
AGE GROUP: 60-64
    DOTTY STEENSON            61  F GRBG SCR
AGE GROUP: 65-69
1   ELAINE KUZMA              65  F ERIE 1:24.44
2   PATRICIA HART             65  F GRBG 1:40.01
AGE GROUP: 70-74
1   ALICE SLUSS               71  F AVY  :56.59
AGE GROUP: 80-84
1   BETTY PRYCL               81  F GRBG 1:22.68
MALE RESULTS:
AGE GROUP: 25-29
1   MIKE KERN                 25  M ERIE :31.02
    BOB WALBURG               29  M JMST SCR
    J C PARIS                 25  M SHY  SCR
AGE GROUP: 30-34
1   BILL WHITE                32  M SEWY :25.57
2   NICK WEIS                 32  M BDFD :26.23
3   ROB REDA                  31  M GRBG :29.24
4   SCOTT MEKUS               31  M JMST :40.29
    TIM RYAN                  34  M ERIE SCR
    DAN CONFER                33  M BDFD SCR
AGE GROUP: 35-39
1   BILL POWERS               38  M ESPY :26.74
2   BRAD SLUSS                35  M AVY  :26.85
3   KEVIN LOUIS               38  M ERIE :28.08
4   CHRIS JOHNSON             35  M JMST :31.16
    JIM SKIRBOLL              37  M SHY  SCR
AGE GROUP: 40-44
1   TOM ZEHMISCH              44  M GROV :28.16
2   PRESTON TEST              41  M SEWY :28.61
3   JAMES ZAHN                43  M GROV :41.61
    DAVE CONFER               41  M BDFD SCR
    GREG PHILLIPS             43  M ERIE SCR
    MICHELE CHERESON          41  F ERIE SCR
AGE GROUP: 45-49
1   CHARLIE DAILEY            45  M ERIE :28.78
2   SCOTT GARSO               45  M AVY  :29.31
AGE GROUP: 50-54
1   TOM MANN                  54  M JMST :30.01
2   BILL LAWRENCE             50  M MDVL :33.17
    JIM DUPREE                54  M GROV SCR
AGE GROUP: 55-59
1   BOB CONCILUS              55  M MDVL :35.35
2   DAVID ACKER               57  M ERIE 1:24.63
AGE GROUP: 60-64
    MEL TREFONOFF             61  M ERIE SCR
AGE GROUP: 65-69
1   BILL SACHSE               67  M BDFD 1:04.95
AGE GROUP: 70-74
1   BEN PAMULA                73  M ERIE 1:08.85
2   FRANK KUZMA               70  M ERIE 1:21.99
    JIM LONGNECKER            70  M GROV SCR
 
--------------------
EV #5 M/F 100YD BACKSTROKE
--------------------
 
FEMALE RESULTS:
AGE GROUP: 25-29
1   DANIELLE ANDELORA         28  F JMST 1:15.88
             :36.95    :38.93                                                                   
2   SHANNAN WINKLEBLECH       28  F MCKP 1:50.51
                  :   1:50.51                                                                   
    WENDY MATTHEWS            29  F GROV SCR
AGE GROUP: 30-34
1   JUDY MARSH                31  F JMST 1:20.33
             :39.56    :40.77                                                                   
AGE GROUP: 35-39
1   BRENDA FREEMAN            37  F AVY  1:20.32
             :37.26    :43.06                                                                   
2   LAURI WROBLEWSKI          38  F SEWY 1:28.31
                  :   1:28.31                                                                   
3   NINA BELL                 36  F MDVL 1:40.83
             :50.52    :50.31                                                                   
AGE GROUP: 40-44
1   JANE GREGG                41  F GROV 1:32.09
             :44.89    :47.20                                                                   
2   ANNE LA ROCHELLE          43  F MDVL 2:08.82
                  :   2:08.82                                                                   
AGE GROUP: 45-49
1   NORA HIGGINS              47  F GRBG 1:53.26
             :54.66    :58.60                                                                   
2   MARTHA YOUNG              48  F JMST 1:58.35
             :57.14   1:01.21                                                                   
AGE GROUP: 50-54
1   KATHY HOLTER              51  F SHY  2:06.88
            1:04.67   1:02.21                                                                   
AGE GROUP: 65-69
    MARYLEE MEDVE             67  F SHY  SCR
MALE RESULTS:
AGE GROUP: 25-29
1   MIKE KERN                 25  M ERIE 1:28.36
             :44.72    :43.64                                                                   
AGE GROUP: 30-34
1   ROB REDA                  31  M GRBG 1:08.53
             :33.23    :35.30                                                                   
AGE GROUP: 35-39
    RONALD JACOBS             39  M SEWY SCR
    JIM SKIRBOLL              37  M SHY  SCR
AGE GROUP: 45-49
1   NEIL WALLACE              46  M GROV 1:02.35
             :30.39    :31.96                                                                   
2   LOREN HERSHBERGER         46  M HLBG 1:22.15
                  :   1:22.15                                                                   
3   GREG TOWER                49  M ERIE 1:32.81
             :45.31    :47.50                                                                   
    JOHN BAUMAN               45  M ERIE SCR
AGE GROUP: 50-54
1   JIM THORNTON              50  M SEWY 1:03.88
             :31.34    :32.54                                                                   
2   ANDRE WEISBROD            53  M SEWY 1:12.74
             :33.37    :39.37                                                                   
3   DAVID YOUNG               50  M JMST 1:22.12
             :40.38    :41.74                                                                   
4   JIM VANBUSKIRK            50  M SEWY 1:36.90
             :46.43    :50.47                                                                   
    MARK LIVEZEY              51  M GROV SCR
             :50.52                                                                             
AGE GROUP: 55-59
1   MARK BARNHART             56  M GRBG 1:38.39
             :48.19    :50.20                                                                   
    PETER LAUER               59  M GROV SCR
             :44.72                                                                             
    BOB CONCILUS              55  M MDVL SCR
AGE GROUP: 70-74
    CHET HEARN                70  M ERIE SCR
AGE GROUP: 75-79
1   BILL KENNEDY              75  M MDVL 2:41.30
            1:19.35   1:21.95                                                                   
2   BERNIE KISIEL             77  M ERIE 2:53.39
            1:19.66   1:33.73                                                                   
 
--------------------
EV #6 M/F 25YD FREESTYLE
--------------------
 
FEMALE RESULTS:
AGE GROUP: 20-24
1   LEIGH MATHER              24  F SEWY :12.96
2   CATHERINE KERN            23  F ERIE :15.25
AGE GROUP: 25-29
1   ERIKA BECKSTROM           29  F JMST :13.56
    JESSICA PLATZ             26  F ECYM SCR
AGE GROUP: 30-34
1   KIM BECKSTROM             32  F JMST :14.16
    ELLEN BANICK KELLAR       30  F GROV SCR
AGE GROUP: 35-39
1   ANDREA CARR               35  F JMST :15.62
AGE GROUP: 40-44
1   JANE GREGG                41  F GROV :14.72
2   JUDY BAKER                42  F ECYM :17.53
    NATASHA AQUE              40  F GROV SCR
AGE GROUP: 45-49
1   LINDA BAKER               45  F ECYM :14.02
    KIM GOLDSTROHM            45  F GRBG SCR
    CAROL METZGER             46  F SEWY SCR
AGE GROUP: 50-54
1   KATHY HOLTER              51  F SHY  :24.11
    KATHY SCHRECKENGOST       54  F ERIE SCR
AGE GROUP: 55-59
    DIANA BERNER              55  F GROV SCR
AGE GROUP: 65-69
1   ELAINE KUZMA              65  F ERIE :23.31
2   PATRICIA HART             65  F GRBG :27.00
    MARYLEE MEDVE             67  F SHY  SCR
AGE GROUP: 70-74
1   CARRIE PLUMBO             71  F AVY  :24.93
AGE GROUP: 80-84
1   BETTY PRYCL               81  F GRBG :24.03
MALE RESULTS:
AGE GROUP: 25-29
1   SCOTTY CASTEEL            27  M UNIO :16.41
    J C PARIS                 25  M SHY  SCR
    DAN PRUZINSKY             27  M GRBG SCR
    BOB WALBURG               29  M JMST SCR
AGE GROUP: 30-34
1   NICK WEIS                 32  M BDFD :11.15
2   SCOTT MEKUS               31  M JMST :13.78
    DAN CONFER                33  M BDFD SCR
AGE GROUP: 35-39
1   RANDY SHERRICK            39  M JMST :12.72
2   TOM TRINCH                35  M GROV :14.64
3   JIM GRAHAM                35  M GROV :14.72
AGE GROUP: 40-44
1   PRESTON TEST              41  M SEWY :10.72
2   TOM ZEHMISCH              44  M GROV :11.68
3   JAMES ZAHN                43  M GROV :13.10
4   JEFF CHERESON             42  M ERIE :13.13
5   MICHELE CHERESON          41  F ERIE :17.52
    DAVE CONFER               41  M BDFD SCR
    GREG PHILLIPS             43  M ERIE SCR
    RICK STACHEL              42  M SHY  SCR
AGE GROUP: 45-49
1   SCOTT GARSO               45  M AVY  :11.59
    JOHN BAUMAN               45  M ERIE SCR
    DANNY HUSTON              47  M AVY  SCR
AGE GROUP: 50-54
1   JIM THORNTON              50  M SEWY :11.03
2   JIM VANBUSKIRK            50  M SEWY :13.34
    MARK LIVEZEY              51  M GROV SCR
    JIM DUPREE                54  M GROV SCR
AGE GROUP: 55-59
1   PETER LAUER               59  M GROV :15.07
2   DAVID ACKER               57  M ERIE :21.28
AGE GROUP: 60-64
    MEL TREFONOFF             61  M ERIE SCR
AGE GROUP: 65-69
1   ROGER BROCKENBROUGH       69  M ESPY :19.25
AGE GROUP: 70-74
1   FRANK KUZMA               70  M ERIE :18.34
2   GEORGE PLUMBO             74  M AVY  :23.12
AGE GROUP: 75-79
1   BILL HOGENMILLER          79  M ERIE :16.17
2   BILL KENNEDY              75  M MDVL :20.60
3   BERNIE KISIEL             77  M ERIE :22.16
AGE GROUP: 85-89
1   EMIL DAESCHNER            85  M ERIE :24.98
 
--------------------
EV #7 M/F 100YD BUTTERFLY
--------------------
 
FEMALE RESULTS:
AGE GROUP: 25-29
1   LAUREN KUHN               28  F GROV 1:14.27
             :34.78    :39.49                                                                   
AGE GROUP: 30-34
    MARLYN JENSEN             32  F GROV SCR
             :49.93                                                                             
AGE GROUP: 35-39
1   BRENDA FREEMAN            37  F AVY  1:21.54
             :38.67    :42.87                                                                   
2   LAURI WROBLEWSKI          38  F SEWY 1:25.70
             :39.74    :45.96                                                                   
AGE GROUP: 45-49
1   PATTY BROWN               45  F GROV 1:41.66
             :45.77    :55.89                                                                   
2   NORA HIGGINS              47  F GRBG 1:50.23
3   MARTHA YOUNG              48  F JMST 2:08.04
             :59.19   1:08.85                                                                   
AGE GROUP: 50-54
1   SHERRY MASON              50  F MDVL 1:53.35
             :52.38   1:00.97                                                                   
MALE RESULTS:
AGE GROUP: 25-29
    J C PARIS                 25  M SHY  SCR
             :27.88                                                                             
    DAN PRUZINSKY             27  M GRBG SCR
AGE GROUP: 30-34
1   BILL WHITE                32  M SEWY :56.17
             :26.41    :29.76                                                                   
AGE GROUP: 35-39
1   BILL POWERS               38  M ESPY :58.33
             :27.46    :30.87                                                                   
2   CHRIS JOHNSON             35  M JMST 1:14.57
             :33.63    :40.94                                                                   
    JIM SKIRBOLL              37  M SHY  SCR
AGE GROUP: 40-44
1   MARK KUCHERER             41  M CLFD 1:21.44
             :37.30    :44.14                                                                   
AGE GROUP: 45-49
1   CHARLIE DAILEY            45  M ERIE 1:09.20
             :31.06    :38.14                                                                   
2   GREG TOWER                49  M ERIE 1:34.05
             :41.83    :52.22                                                                   
AGE GROUP: 50-54
1   BILL LAWRENCE             50  M MDVL 1:19.28
             :36.95    :42.33                                                                   
2   DAN ANDRUS                54  M GRBG 1:34.09
             :43.33    :50.76                                                                   
3   DAVID YOUNG               50  M JMST 1:44.68
             :48.81    :55.87                                                                   
AGE GROUP: 70-74
1   FRANK KUZMA               70  M ERIE 3:09.84
            1:30.79   1:39.05                                                                   
 
--------------------
EV #8 M/F 50YD BACKSTROKE
--------------------
 
FEMALE RESULTS:
AGE GROUP: 25-29
1   DANIELLE ANDELORA         28  F JMST :35.59
2   ERIKA BECKSTROM           29  F JMST :38.75
3   SHANNAN WINKLEBLECH       28  F MCKP :52.45
    JESSICA PLATZ             26  F ECYM SCR
    WENDY MATTHEWS            29  F GROV SCR
AGE GROUP: 30-34
1   JUDY MARSH                31  F JMST :37.29
    MARLYN JENSEN             32  F GROV SCR
AGE GROUP: 35-39
1   NINA BELL                 36  F MDVL :46.66
AGE GROUP: 40-44
1   ANNE LA ROCHELLE          43  F MDVL :56.33
2   MICHELE CHERESON          41  F ERIE :57.91
    JUDY BAKER                42  F ECYM SCR
    NATASHA AQUE              40  F GROV SCR
AGE GROUP: 50-54
1   SHERRY MASON              50  F MDVL :52.50
2   KATHY HOLTER              51  F SHY  1:06.85
AGE GROUP: 55-59
1   EVA WHITBECK              58  F MDVL :47.25
    DIANA BERNER              55  F GROV SCR
AGE GROUP: 60-64
    DOTTY STEENSON            61  F GRBG SCR
AGE GROUP: 70-74
1   ALICE SLUSS               71  F AVY  :48.93
2   CARRIE PLUMBO             71  F AVY  1:10.81
AGE GROUP: 80-84
1   BETTY PRYCL               81  F GRBG 1:28.29
MALE RESULTS:
AGE GROUP: 25-29
1   SCOTTY CASTEEL            27  M UNIO :49.47
AGE GROUP: 30-34
1   ROB REDA                  31  M GRBG :30.85
2   SCOTT MEKUS               31  M JMST :44.86
AGE GROUP: 35-39
1   BRAD SLUSS                35  M AVY  :30.46
2   RANDY SHERRICK            39  M JMST :38.87
3   KEVIN LOUIS               38  M ERIE :41.80
    RONALD JACOBS             39  M SEWY SCR
AGE GROUP: 40-44
1   PRESTON TEST              41  M SEWY :31.81
2   JEFF CHERESON             42  M ERIE :35.50
    RICK STACHEL              42  M SHY  SCR
AGE GROUP: 45-49
1   NEIL WALLACE              46  M GROV :29.03
2   LOREN HERSHBERGER         46  M HLBG :36.71
AGE GROUP: 50-54
1   TOM MANN                  54  M JMST :35.21
    JIM DUPREE                54  M GROV SCR
    MARK LIVEZEY              51  M GROV SCR
AGE GROUP: 55-59
1   MARK BARNHART             56  M GRBG :44.20
2   DAVID ACKER               57  M ERIE 1:08.40
    BOB CONCILUS              55  M MDVL SCR
    PETER LAUER               59  M GROV SCR
AGE GROUP: 60-64
    MEL TREFONOFF             61  M ERIE SCR
AGE GROUP: 70-74
    JIM LONGNECKER            70  M GROV SCR
AGE GROUP: 75-79
1   BILL HOGENMILLER          79  M ERIE 1:02.83
2   BERNIE KISIEL             77  M ERIE 1:07.70
AGE GROUP: 85-89
1   EMIL DAESCHNER            85  M ERIE 1:03.67
 
--------------------
EV #9 M/F 200YD FREESTYLE
--------------------
 
FEMALE RESULTS:
AGE GROUP: 20-24
1   CATHERINE KERN            23  F ERIE 3:00.72
             :39.21    :45.95    :48.79    :46.77                                               
    LEIGH MATHER              24  F SEWY SCR
             :28.90    :30.81    :31.63                                                         
AGE GROUP: 25-29
1   SHANNAN WINKLEBLECH       28  F MCKP 3:45.76
             :54.41    :57.77    :57.30    :56.28                                               
    WENDY MATTHEWS            29  F GROV SCR
AGE GROUP: 30-34
1   MARLYN JENSEN             32  F GROV 3:02.50
             :40.43    :46.41    :47.37    :48.29                                               
    ELLEN BANICK KELLAR       30  F GROV SCR
AGE GROUP: 35-39
1   BRENDA FREEMAN            37  F AVY  2:28.81
             :32.98    :36.63    :39.23    :39.97                                               
2   NINA BELL                 36  F MDVL 2:49.75
             :38.33    :43.73    :44.71    :42.98                                               
3   ANDREA CARR               35  F JMST 3:02.38
             :40.17    :47.00    :47.31    :47.90                                               
AGE GROUP: 40-44
1   JANE GREGG                41  F GROV 2:48.57
             :39.19    :42.56    :44.00    :42.82                                               
    KIT CONCILUS              42  F MDVL SCR
             :48.25    :57.40    :58.77                                                         
AGE GROUP: 45-49
1   PATTY BROWN               45  F GROV 3:18.32
             :42.88    :50.92    :53.31    :51.21                                               
2   MARTHA YOUNG              48  F JMST 3:29.71
             :47.74    :52.84    :54.41    :54.72                                               
    KIM GOLDSTROHM            45  F GRBG SCR
AGE GROUP: 50-54
1   SHERRY MASON              50  F MDVL 3:26.47
             :45.16    :52.85    :54.58    :53.88                                               
    KATHY SCHRECKENGOST       54  F ERIE SCR
AGE GROUP: 60-64
    DOTTY STEENSON            61  F GRBG SCR
AGE GROUP: 65-69
1   ELAINE KUZMA              65  F ERIE 4:37.12
            1:01.09   1:11.42   1:14.53   1:10.08                                               
    MARYLEE MEDVE             67  F SHY  SCR
AGE GROUP: 70-74
1   CARRIE PLUMBO             71  F AVY  5:11.94
            1:07.05   1:22.04   1:24.45   1:18.40                                               
MALE RESULTS:
AGE GROUP: 30-34
1   BILL WHITE                32  M SEWY 1:54.58
             :26.91    :28.73    :29.32    :29.62                                               
    TIM RYAN                  34  M ERIE SCR
AGE GROUP: 35-39
1   KEVIN LOUIS               38  M ERIE 2:00.86
             :28.56    :30.83    :30.24    :31.23                                               
2   JIM GRAHAM                35  M GROV 3:07.65
             :42.59    :47.23    :49.90    :47.93                                               
AGE GROUP: 40-44
1   TOM ZEHMISCH              44  M GROV 2:07.06
                      1:00.98    :33.37    :32.71                                               
2   MARK KUCHERER             41  M CLFD 2:28.11
             :34.53    :38.49    :39.71    :35.38                                               
3   JAMES ZAHN                43  M GROV 2:50.76
             :37.13    :41.24    :45.90    :46.49                                               
    GREG PHILLIPS             43  M ERIE SCR
AGE GROUP: 45-49
1   NEIL WALLACE              46  M GROV 2:08.69
             :29.76    :32.54    :33.18    :33.21                                               
2   SCOTT GARSO               45  M AVY  2:22.61
             :31.89    :36.19    :38.10    :36.43                                               
3   GREG TOWER                49  M ERIE 2:30.50
             :35.76    :37.86    :38.92    :37.96                                               
4   LOREN HERSHBERGER         46  M HLBG 2:37.88
             :32.70    :39.03    :41.53    :44.62                                               
    CHARLIE DAILEY            45  M ERIE SCR
    JOHN BAUMAN               45  M ERIE SCR
AGE GROUP: 50-54
1   JIM THORNTON              50  M SEWY 1:56.07
             :28.02    :28.94    :29.39    :29.72                                               
2   ANDRE WEISBROD            53  M SEWY 2:28.40
             :35.45    :39.25    :38.29    :35.41                                               
3   JIM VANBUSKIRK            50  M SEWY 2:47.47
             :36.61    :40.79    :43.95    :46.12                                               
4   DAVID YOUNG               50  M JMST 2:50.64
             :39.40    :44.08    :44.73    :42.43                                               
AGE GROUP: 55-59
1   PETER LAUER               59  M GROV 2:41.02
             :37.56    :40.32    :41.72    :41.42                                               
AGE GROUP: 65-69
1   ROGER BROCKENBROUGH       69  M ESPY 3:38.49
2   BILL SACHSE               67  M BDFD 4:27.33
             :59.45   4:27.33                                                                   
AGE GROUP: 70-74
    CHET HEARN                70  M ERIE SCR
 
--------------------
EV #10 M/F 25YD BREASTSTROKE
--------------------
 
FEMALE RESULTS:
AGE GROUP: 25-29
1   LAUREN KUHN               28  F GROV :14.93
AGE GROUP: 30-34
1   KIM BECKSTROM             32  F JMST :18.56
    ELLEN BANICK KELLAR       30  F GROV SCR
AGE GROUP: 35-39
1   LAURI WROBLEWSKI          38  F SEWY :18.85
2   ANDREA CARR               35  F JMST :20.90
AGE GROUP: 40-44
1   JANE GREGG                41  F GROV :21.00
    MICHELE CHERESON          41  F ERIE SCR
AGE GROUP: 45-49
1   LINDA BAKER               45  F ECYM :18.16
2   NORA HIGGINS              47  F GRBG :25.06
    CAROL METZGER             46  F SEWY SCR
AGE GROUP: 55-59
    DIANA BERNER              55  F GROV SCR
AGE GROUP: 70-74
1   ALICE SLUSS               71  F AVY  :29.47
2   CARRIE PLUMBO             71  F AVY  :32.44
AGE GROUP: 80-84
1   BETTY PRYCL               81  F GRBG :31.43
MALE RESULTS:
AGE GROUP: 25-29
1   MIKE KERN                 25  M ERIE :14.87
2   SCOTTY CASTEEL            27  M UNIO :23.53
    DAN PRUZINSKY             27  M GRBG SCR
AGE GROUP: 30-34
1   BILL WHITE                32  M SEWY :12.96
AGE GROUP: 35-39
1   BILL POWERS               38  M ESPY :13.53
2   CHRIS JOHNSON             35  M JMST :13.80
3   RONALD JACOBS             39  M SEWY :14.09
4   BRAD SLUSS                35  M AVY  :14.28
5   RANDY SHERRICK            39  M JMST :16.47
AGE GROUP: 40-44
    JEFF CHERESON             42  M ERIE SCR
    RICK STACHEL              42  M SHY  SCR
AGE GROUP: 45-49
    DANNY HUSTON              47  M AVY  SCR
AGE GROUP: 50-54
1   TOM MANN                  54  M JMST :15.07
2   BILL LAWRENCE             50  M MDVL :15.16
3   DAN ANDRUS                54  M GRBG :15.95
AGE GROUP: 55-59
1   MARK BARNHART             56  M GRBG :18.31
AGE GROUP: 60-64
    MEL TREFONOFF             61  M ERIE SCR
AGE GROUP: 65-69
1   ROGER BROCKENBROUGH       69  M ESPY :26.50
2   BILL SACHSE               67  M BDFD :30.47
AGE GROUP: 70-74
1   BEN PAMULA                73  M ERIE :27.63
    CHET HEARN                70  M ERIE SCR
    GEORGE PLUMBO             74  M AVY  SCR
AGE GROUP: 75-79
1   BILL KENNEDY              75  M MDVL :23.32
2   BILL HOGENMILLER          79  M ERIE :23.47
3   BERNIE KISIEL             77  M ERIE :35.76
AGE GROUP: 85-89
1   EMIL DAESCHNER            85  M ERIE :24.71
 
--------------------
EV #11 MIXED 200YD MEDLEY RELAY
--------------------
 
AGE GROUP:  100
1   JAMESTOWN A              137  X JMST 2:38.00
  RANDY SHERRICK  39M, KIM BECKSTROM  32F, SCOTT MEKUS  31M, ANDREA CARR  35F
             :38.31    :41.10    :41.84    :36.75                                               
AGE GROUP:  140
1   SEWICKLEY A             142   X SEWY 2:03.66
  LAURI WROBLEWSKI  38F, LEIGH MATHER  24F, PETE TEST  41M, RONALD JACOBS  39M
             :31.46    :30.83    :29.92    :31.45                                               
2   JAMESTOWN B             149   X JMST 2:13.07
  TOM MANN  54M, CHRIS JOHNSON  35M, ERIKA BECKSTROM  29F, JUDY MARSH  31F
             :34.60    :31.31    :35.55    :31.61                                               
AGE GROUP:  180
1   ERIE A                  198   X ERIE 3:25.10
  ELAINE KUZMA  65F, EMIL DAESCHNER  85M, MIKE KERN  25M, CATHERINE KERN  23F
            1:20.13    :58.85    :32.23    :33.89                                               
AGE GROUP:  220
1   MEADVILLE A             226   X MDVL 3:10.61
  EVA WHITBECK  58F, BILL KENNEDY  75M, BILL LAWRENCE  50M, ANNE LA ROCHELLE  43F
             :47.85    :58.39    :35.52    :48.85                                               
 
--------------------
EV #12 M/F 400YD INDIVIDUAL MEDLEY
--------------------
 
FEMALE RESULTS:
AGE GROUP: 30-34
1   MARLYN JENSEN             32  F GROV 7:02.69
             :45.72    :54.12    :54.78    :53.62   1:03.97   1:02.34    :45.32                 
             :42.82                                                                             
AGE GROUP: 35-39
1   NINA BELL                 36  F MDVL 7:00.79
             :49.73    :57.20    :55.69    :53.40    :56.87    :59.67    :44.58                 
             :43.65                                                                             
AGE GROUP: 45-49
1   NORA HIGGINS              47  F GRBG 8:50.31
             :53.29   1:05.13   1:10.20   1:09.63   1:16.79   1:20.07   1:55.23                 
AGE GROUP: 50-54
1   SHERRY MASON              50  F MDVL 8:07.03
             :52.81   1:04.19   1:02.99   1:00.76   1:07.94   1:05.00    :55.60                 
             :57.74                                                                             
    KATHY SCHRECKENGOST       54  F ERIE SCR
MALE RESULTS:
AGE GROUP: 25-29
    DAN PRUZINSKY             27  M GRBG SCR
AGE GROUP: 30-34
    TIM RYAN                  34  M ERIE SCR
AGE GROUP: 40-44
1   MARK KUCHERER             41  M CLFD 6:11.69
             :38.42    :46.84    :50.38    :47.26    :54.08    :53.01    :42.57                 
             :39.13                                                                             
AGE GROUP: 45-49
    JOHN BAUMAN               45  M ERIE SCR
AGE GROUP: 50-54
1   JIM THORNTON              50  M SEWY 5:16.78
             :31.62    :36.77    :44.36    :42.30    :47.42    :47.32    :34.22                 
             :32.77                                                                             
2   ANDRE WEISBROD            53  M SEWY 6:14.19
             :42.84    :52.30    :45.01    :46.18    :56.19    :54.34    :39.88                 
             :37.45                                                                             
3   DAN ANDRUS                54  M GRBG 7:32.32
             :47.55   1:01.48   1:04.37   1:03.82   1:04.22    :59.11    :48.53                 
             :43.24                                                                             
AGE GROUP: 70-74
1   BEN PAMULA                73  M ERIE 11:09.35
            1:20.84   1:36.93   1:21.08   1:18.49   1:30.75   1:38.65   1:11.08                 
            1:11.53                                                                             
    JIM LONGNECKER            70  M GROV SCR
        ";
print	hr,
        br,
	$q->end_html;
exit;
