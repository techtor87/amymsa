#!/usr/bin/perl

# sru.pl   For slippery Rock U.
# for final results 
# 

use CGI qw(:standard);
$q = new CGI;
$script = 'sru.pl';

# HTML VARIABLES
$color = '../../gifiles/green.gif';
$title = ' ';
$frpanel = 'frpanel.pl';

# BEGIN HTML
print	$q->header(),
	"<body background = $color>",
	$q->start_html(-title=>$title),
	$q->center,
        a({-href=>$frpanel},h4('Return')),
        hr;     
print pre,b,"

SLIPPERY ROCK
DECEMBER 12, 1999 

CORRECTED JAN 14, 2000
--------------------
EV #1 M/F 200YD FREESTYLE RELAY
--------------------
FEMALE RESULTS:
AGE GROUP: 140
 1  grove city      B       150 F GCY          2:20.60
      Marlyn Jensen 29 F, Patty Brown 42 F, Cindy Magee 41 F
      Jane Gregg 38 F
AGE GROUP: 180
 1  erie         C       186 F ERIE         2:43.15
      Cheri Rambish 43 F, Gaye Domsic 47 F, Rana Evanoff 45 F
      Kathy Schreckengost 51 F
AGE GROUP: 220
 1  erie         B       232 F ERIE         3:08.37
      Joyce Quadri 65 F, Elaine Kuzma 62 F, Sue Weber 60 F
      Theresa Letkiewicz 45 F
MALE RESULTS:
AGE GROUP: 100
 1  sewickley      A       136 M SEWY         1:34.40
      Evan Smith 30 M, Jim Thornton 47 M, Ronald Jacobs 36 M, Mike Kelton 23 M
AGE GROUP: 140
 1  butler        A       141 M BUTL         1:41.84
 2  corry        A       152 M CORY         1:55.52
      Jack McIntyre 53 M, Shane McIntyre 30 M, Rich Zarger 40 M
      Larry Labowski 29 M
 3  greensburg      A       178 M GRBG         2:00.36
      Steve Love 45 M, Mark Barnhart 53 M, Doug Hagy 42 M, Adam Baron 37 M
AGE GROUP: 180
 1  grove city      A       185 M GCY          2:03.30
      James Land 40 M, Tom Haralam 47 M, Peter Lauer 56 M
      Dan Fergusod 42 M
 2  erie         A       190 M ERIE         2:21.53
      Ben Pamula 70 M, Dario Kis 18 M, Ray Buyce 60 M, charlie dailey 42 M
 3  New Ken       A       217 M NKEN         2:49.16
      Randy Campana 40 M, Brad Sluss 32 M, George Plumbo 72 M
      Jack Conry 73 M
AGE GROUP: 260
 1  erie         D       261 M ERIE         2:40.34
      Emil Daeschner 82 M, Frank Kuzma 67 M, Chet Hearn 67 M
      Greg Tower 46 M
--------------------
EV #2 M/F 100YD INDIVIDUAL MEDLEY
--------------------
FEMALE RESULTS:
AGE GROUP: 20-24
1   AUTUMN SMITH            21    F SH   1:18.59
2   CHRISTIE CHAPMAN        22    F NKEN 1:37.30
AGE GROUP: 25-29
1   LAURA BROCKENBROUGH     28    F ESPY 1:11.98
2   AMY HUGHEY              25    F ERIE 1:24.05
AGE GROUP: 30-34
1   MELANIE VARNER          33    F BRFD 1:13.11
2   CAROL IDE               33    F SH   1:15.82
3   WYNNE EVERETT           30    F NKEN 1:28.25
    KELLI MCINTYRE          30    F ESPY SCR    
AGE GROUP: 35-39
1   GRACE BOJARSKI          39    F ERYM 1:22.12
2   JONI VANDERBILT         38    F SH   1:26.72
3   ANNE KELLY              38    F SH   1:29.88
4   SUE JEFFRIES            39    F NKEN 1:31.38
5   RENEE SIMON             36    F ERYM 1:32.54
    TINA YANDE              35    F HLBG SCR    
AGE GROUP: 40-44
1   CHERI RAMBISH           43    F ERIE 1:26.95
2   GRETCHEN DONALDSON      43    F SEWY 1:32.84
3   PATTY BROWN             42    F GROV 1:37.87
    LAURIE ROBINSON         43    F CUMB SCR    
    DONNA BROWN             40    F CUMB SCR    
    PAM NENNO               42    F ESPY SCR    
AGE GROUP: 45-49
1   MARTHA YOUNG            45    F JMST 1:48.78
    SOLVEIG GRUBER          48    F CUMB SCR    
AGE GROUP: 50-54
1   KATHLEEN NAGY KEMP      50    F GRBG 1:31.85
AGE GROUP: 55-59
1   JUDY SPAHR              59    F SH   2:02.03
2   MARTHA WILCOX           55    F BRFD 2:13.29
AGE GROUP: 60-64
1   MARYLEE MEDVE           64    F CUMB 1:53.85
AGE GROUP: 65-69
1   SALLY MARTIN            69    F SH   1:56.10
AGE GROUP: 75-79
1   BETTY PRYCL             78    F GRBG 2:28.51
MALE RESULTS:
AGE GROUP: 18-19
1   AARON BELL              19    M SH   1:00.39
AGE GROUP: 20-24
    MIKE KERN               20    M ERYM SCR    
AGE GROUP: 25-29
1   BRAD ZUKOWSKI           29    M NKEN 1:00.56
2   LARRY LABOWSKI          29    M CORY 1:07.72
    SHAWN WALSH             26    M ERIE SCR    
AGE GROUP: 30-34
1   EVAN SMITH              30    M SEWY 1:00.69
2   TOM MCDONALD            33    M SH   1:00.70
3   DAN CONFER              30    M BRFD 1:02.61
4   BRAD SLUSS              32    M NKEN 1:02.91
5   CHARLES FELLER          34    M SH   1:03.25
6   DAVID BRUGGER           34    M DOWN 1:09.43
7   TIM RYAN                31    M ERIE 1:11.00
    SHANE MCINTYRE          30    M CORY SCR    
    JOSH DENNE              30    M ESPY SCR    
AGE GROUP: 35-39
1   FRANK CICCO             39    M BUTL 1:07.00
2   RICK STACHEL            39    M DOWN 1:16.93
    DAVE CONFER             38    M BRFD SCR    
AGE GROUP: 40-44
1   RON MOROSKY             42    M SH   1:02.37
2   RICH ALEXANDER          44    M SH   1:05.72
3   MIKE GAVIN              44    M SH   1:08.44
4   DENNIS JACK             40    M BUTL 1:11.27
5   RANDY WYMER             43    M BUTL 1:12.53
6   CHARLIE DAILEY          42    M GCY  1:13.02
7   GREG LILLY              44    M JOHN 1:25.10
    BRIAN HELD              43    M CUMB SCR    
    RICH ZARGER             40    M CORY SCR    
AGE GROUP: 45-49
1   JIM THORNTON            47    M SEWY 1:02.57
2   GARY MATYKO             47    M SH   1:04.31
3   STEVE MUTHLER           48    M LHVN 1:06.82
4   RICK THAYER             46    M SEWY 1:12.48
5   GREG TOWER              46    M ERIE 1:23.12
6   DAVID YOUNG             47    M JMST 1:29.33
    TOM SAGINAK             45    M GROV SCR    
    RON JOHNSTON            45    M HLBG SCR    
AGE GROUP: 50-54
1   ANDRE WEISBROD          50    M SEWY 1:11.24
2   GREG BELL               51    M SH   1:11.80
    WILLIAM HERZER          52    M SH   SCR    
    JACK MCINTYRE           53    M CORY SCR    
AGE GROUP: 55-59
    PAT MADDEN              59    M SH   SCR    
AGE GROUP: 60-64
1   RAY BUYCE               60    M ERIE 1:36.91
2   WARREN WEBER            61    M ERIE 1:52.36
AGE GROUP: 65-69
1   JIM LONGNECKER          67    M GROV 1:23.82
2   FRANK KUZMA             67    M ERIE 2:19.71
AGE GROUP: 70-74
1   THOMAS SMITH            72    M SH   1:26.56
2   GUS DIEHL               70    M BRFD 1:33.72
3   BEN PAMULA              70    M ERIE 2:12.88
4   BILL KENNEDY            72    M MDVL 2:19.35
--------------------
EV #3 M/F 200YD BREASTSTROKE
--------------------
FEMALE RESULTS:
AGE GROUP: 20-24
1   CHRISTIE CHAPMAN        22    F NKEN 3:21.18
AGE GROUP: 25-29
1   LAURIE SHOEMAKER        25    F ESPY 3:12.88
AGE GROUP: 30-34
1   MELANIE VARNER          33    F BRFD 3:07.02
    TRICIA RAINES           30    F SH   SCR    
AGE GROUP: 35-39
    TINA YANDE              35    F HLBG SCR    
AGE GROUP: 40-44
1   CHERI RAMBISH           43    F ERIE 3:33.64
2   MELISSA SHAW            42    F NKEN 3:40.41
AGE GROUP: 45-49
1   RANA EVANOFF            45    F ERIE 3:31.87
2   THERESA LETKIEWICZ      45    F ERIE 3:50.37
3   KATHY HOLTER            48    F SH   4:08.03
AGE GROUP: 50-54
1   KATHY SCHRECKENGOST     51    F ERIE 3:50.48
AGE GROUP: 55-59
1   MARIANNE DECARO         57    F GRBG 4:29.34
AGE GROUP: 60-64
1   SUE WEBER               60    F ERIE 4:05.72
AGE GROUP: 75-79
1   BETTY PRYCL             78    F GRBG 6:08.60
MALE RESULTS:
AGE GROUP: 18-19
1   DARIO KIS               18    M ERIE 2:59.59
AGE GROUP: 20-24
    MIKE KERN               20    M ERYM SCR    
AGE GROUP: 25-29
1   LARRY LABOWSKI          29    M CORY 2:55.85
AGE GROUP: 35-39
1   RONALD JACOBS           36    M SEWY 2:37.82
2   GLENN BATTLE            38    M SH   2:41.58
AGE GROUP: 40-44
1   TIM BRESLIN             43    M DOWN 2:46.41
2   JOHN BROCKENBROUGH      41    M ESPY 2:57.35
3   CHARLIE DAILEY          42    M GCY  3:01.73
    MARK WAGNER             40    M SH   SCR    
AGE GROUP: 45-49
1   GARY MATYKO             47    M SH   2:36.27
2   STEVE LOVE              45    M GRBG 2:53.58
3   STEVE MUTHLER           48    M LHVN 2:59.13
4   GREG TOWER              46    M ERIE 3:40.24
    NED CAUGHEY             48    M LIGV SCR    
    RON JOHNSTON            45    M HLBG SCR    
AGE GROUP: 50-54
1   MARK BARNHART           53    M GRBG 3:06.94
2   OMER AKIN               53    M SH   3:13.74
3   DALE SIRINEK            54    M SEWY 3:16.50
4   KEN FROMNECHT           50    M BRFD 4:01.70
AGE GROUP: 55-59
1   KEN KANTROWITZ          59    M SH   4:16.70
    BILL GOODWIN            57    M SEWY SCR    
AGE GROUP: 60-64
1   ROGER BROCKENBROUGH     63    M ESPY 3:56.00
2   BILL SACHSE             64    M BRFD 4:58.72
AGE GROUP: 65-69
1   CHET HEARN              67    M ERIE 3:21.83
AGE GROUP: 70-74
1   BEN PAMULA              70    M ERIE 5:38.28
AGE GROUP: 75-79
    MORRIS SHRATTER         75    M SH   SCR    
AGE GROUP: 80-84
1   EMIL DAESCHNER          82    M ERIE 5:02.84
--------------------
EV #4 M/F 50YD BUTTERFLY
--------------------
FEMALE RESULTS:
AGE GROUP: 20-24
1   AUTUMN SMITH            21    F SH   :31.60
AGE GROUP: 25-29
1   MARLYN JENSEN           29    F GROV :32.91
2   SHAUNA ZUKOWSKI         29    F NKEN :33.53
3   LAURIE SHOEMAKER        25    F ESPY :37.55
AGE GROUP: 30-34
1   MELANIE VARNER          33    F BRFD :31.61
2   CAROL IDE               33    F SH   :33.54
    KELLI MCINTYRE          30    F ESPY SCR    
AGE GROUP: 35-39
1   GRACE BOJARSKI          39    F ERYM :37.56
2   JONI VANDERBILT         38    F SH   :40.20
3   RENEE SIMON             36    F ERYM :43.28
    TINA YANDE              35    F HLBG SCR    
AGE GROUP: 40-44
1   ROSANNA SIKORA          44    F CUMB :35.30
2   PATTY BROWN             42    F GROV :45.95
    DONNA BROWN             40    F CUMB SCR    
    PAM NENNO               42    F ESPY SCR    
AGE GROUP: 45-49
1   RANA EVANOFF            45    F ERIE :44.26
    SOLVEIG GRUBER          48    F CUMB SCR    
AGE GROUP: 50-54
1   KATHLEEN NAGY KEMP      50    F GRBG :41.83
AGE GROUP: 55-59
1   JUDY SPAHR              59    F SH   :54.35
AGE GROUP: 60-64
1   ELAINE KUZMA            62    F ERIE 1:20.43
AGE GROUP: 65-69
1   ALICE SLUSS             68    F NKEN :47.77
2   SALLY MARTIN            69    F SH   :55.76
MALE RESULTS:
AGE GROUP: 20-24
1   MIKE KELTON             23    M SEWY :24.25
    MIKE KERN               20    M ERYM SCR    
AGE GROUP: 25-29
1   BRAD ZUKOWSKI           29    M NKEN :25.51
2   LARRY LABOWSKI          29    M CORY :28.70
    SHAWN WALSH             26    M ERIE SCR    
AGE GROUP: 30-34
1   DAN CONFER              30    M BRFD :26.16
2   TOM MCDONALD            33    M SH   :26.33
3   CHARLES FELLER          34    M SH   :27.19
4   DAVID BRUGGER           34    M DOWN :29.37
5   TIM RYAN                31    M ERIE :29.41
    SHANE MCINTYRE          30    M CORY SCR    
AGE GROUP: 35-39
1   ADAM BARON              37    M GRBG :27.11
1   WAYNE PARMENTER         36    M ERYM :27.11
3   FRANK CICCO             39    M BUTL :29.26
4   RICK STACHEL            39    M DOWN :32.44
    BART GARLICK            38    M LHVN SCR    
    DAVE CONFER             38    M BRFD SCR    
AGE GROUP: 40-44
1   DENNIS JACK             40    M BUTL :29.50
2   RANDY WYMER             43    M BUTL :32.42
3   CHARLIE DAILEY          42    M ERIE :35.67
4   GREG LILLY              44    M JOHN :39.52
    RICH ALEXANDER          44    M SH   SCR    
    MARK WAGNER             40    M SH   SCR    
    BRIAN HELD              43    M CUMB SCR    
    RICH ZARGER             40    M CORY SCR    
AGE GROUP: 45-49
1   GARY MATYKO             47    M SH   :28.70
2   STEVE LOVE              45    M GRBG :29.93
3   GREG TOWER              46    M ERIE :36.32
    RON JOHNSTON            45    M HLBG SCR    
AGE GROUP: 50-54
1   WILLIAM HERZER          52    M SH   :29.29
2   GREG BELL               51    M SH   :30.77
3   DALE SIRINEK            54    M SEWY :30.81
4   TOM MANN                51    M JMST :31.40
    JACK MCINTYRE           53    M CORY SCR    
AGE GROUP: 55-59
1   BOB CASEY               55    M SH   :30.74
    COLE BROWN              59    M CUMB SCR    
AGE GROUP: 60-64
1   BILL RADACK             62    M JMST :34.40
2   PAUL CASTRONOVO         61    M SEWY :38.15
3   WARREN WEBER            61    M ERIE :49.94
4   BILL SACHSE             64    M BRFD :59.04
    RICHARD HUNKLER         64    M CUMB SCR    
AGE GROUP: 65-69
1   JIM LONGNECKER          67    M GROV :37.71
AGE GROUP: 70-74
1   THOMAS SMITH            72    M SH   :38.25
2   BEN PAMULA              70    M ERIE 1:09.87
--------------------
EV #5 M/F 100YD BACKSTROKE
--------------------
FEMALE RESULTS:
AGE GROUP: 20-24
1   CHRISTIE CHAPMAN        22    F NKEN 1:47.04
AGE GROUP: 25-29
1   LAURA BROCKENBROUGH     28    F ESPY 1:08.70
2   AMY HUGHEY              25    F ERIE 1:21.26
AGE GROUP: 30-34
1   WYNNE EVERETT           30    F NKEN 1:30.93
    TRICIA RAINES          30    F SH   SCR    
AGE GROUP: 35-39
1   GRACE BOJARSKI          39    F ERYM 1:21.23
2   RENEE SIMON             36    F ERYM 1:36.72
    TINA YANDE              35    F HLBG SCR    
AGE GROUP: 40-44
1   ROSANNA SIKORA          44    F CUMB 1:20.42
2   MELISSA SHAW            42    F NKEN 1:33.86
    JANET MCDONOUGH         41    F SH   SCR    
    LAURIE ROBINSON         43    F CUMB SCR    
    DONNA BROWN             40    F CUMB SCR    
AGE GROUP: 45-49
1   THERESA LETKIEWICZ      45    F ERIE 1:48.09
2   MARTHA YOUNG            45    F JMST 1:49.17
3   KATHY HOLTER            48    F SH   1:58.63
    SOLVEIG GRUBER          48    F CUMB SCR    
AGE GROUP: 60-64
1   MARYLEE MEDVE           64    F CUMB 1:55.36
2   SUE WEBER               60    F ERIE 2:12.56
AGE GROUP: 75-79
1   BETTY PRYCL             78    F GRBG 2:42.87
MALE RESULTS:
AGE GROUP: 18-19
1   AARON BELL              19    M SH   :59.09
AGE GROUP: 20-24
1   MIKE KELTON             23    M SEWY :57.96
AGE GROUP: 25-29
1   LARRY LABOWSKI          29    M CORY 1:07.28
AGE GROUP: 30-34
1   BRAD SLUSS              32    M NKEN 1:05.19
2   CHARLES FELLER          34    M SH   1:08.64
3   TIM RYAN                31    M ERIE 1:13.58
AGE GROUP: 35-39
1   GLENN BATTLE            38    M SH   :59.59
2   RONALD JACOBS           36    M SEWY 1:10.53
3   ARDALAN SADEGHI         39    M SH   1:14.59
4   MARK KUCHERER           38    M CLFD 1:16.34
AGE GROUP: 40-44
1   GREG LILLY              44    M JOHN 1:27.32
    MARK WAGNER             40    M SH   SCR    
AGE GROUP: 45-49
1   JIM THORNTON            47    M SEWY 1:03.12
2   STEVE MUTHLER           48    M LHVN 1:10.00
3   GARY MATYKO             47    M SH   1:11.88
4   DAVID YOUNG             47    M JMST 1:22.46
    RON JOHNSTON            45    M HLBG SCR    
    NED CAUGHEY             48    M LIGV SCR    
AGE GROUP: 50-54
1   ANDRE WEISBROD          50    M SEWY 1:08.77
2   MARK BARNHART           53    M GRBG 1:28.00
3   OMER AKIN               53    M SH   1:28.15
    BOB PESCATORE           50    M LIGV SCR    
AGE GROUP: 55-59
1   KEN KANTROWITZ          59    M SH   2:04.56
    PAT MADDEN              59    M SH   SCR    
AGE GROUP: 65-69
1   FRANK KUZMA             67    M ERIE 2:02.49
2   JACK CRIBBS             66    M GRBG 2:11.94
AGE GROUP: 70-74
1   GUS DIEHL               70    M BRFD 1:31.62
2   BEN PAMULA              70    M ERIE 2:02.03
3   CHARLES HAWKINS         70    M GRBG 2:09.49
--------------------
EV #6 M/F 25YD FREESTYLE
--------------------
FEMALE RESULTS:
AGE GROUP: 25-29
1   SHAUNA ZUKOWSKI         29    F NKEN :12.77
2   LAURIE SHOEMAKER        25    F ESPY :14.45
3   MARLYN JENSEN           29    F GROV :14.46
AGE GROUP: 30-34
1   MELANIE VARNER          33    F BRFD :12.14
AGE GROUP: 35-39
1   SUE JEFFRIES            39    F NKEN :13.87
2   GRACE BOJARSKI          39    F ERYM :14.08
3   JANE GREGG              38    F GROV :14.64
4   RENEE SIMON             36    F ERYM :15.44
    ANNE KELLY              38    F SH   SCR    
AGE GROUP: 40-44
1   NANCY GORINSKI          44    F GRBG :13.53
2   GRETCHEN DONALDSON      43    F SEWY :14.13
3   CINDY MAGEE             41    F GROV :16.51
4   BIRDIE HULLEY           41    F ERIE :26.12
    PAM NENNO               42    F ESPY SCR    
AGE GROUP: 45-49
1   RANA EVANOFF            45    F ERIE :16.34
2   THERESA LETKIEWICZ      45    F ERIE :17.47
3   GAYE DOMSIC             47    F ERIE :20.25
    SHIRLEY MAKUTA          48    F NKEN SCR    
AGE GROUP: 50-54
1   KATHLEEN NAGY KEMP      50    F GRBG :15.60
2   KATHY SCHRECKENGOST     51    F ERIE :15.67
AGE GROUP: 55-59
1   MARTHA WILCOX           55    F BRFD :21.46
AGE GROUP: 60-64
1   SUE WEBER               60    F ERIE :19.18
AGE GROUP: 65-69
1   ALICE SLUSS             68    F NKEN :15.83
2   JOYCE QUADRI            65    F ERIE :24.42
3   JOANNE GAYLORD          69    F GROV :36.72
AGE GROUP: 70-74
1   RITA DIEHL              70    F BRFD :23.96
MALE RESULTS:
AGE GROUP: 18-19
1   DARIO KIS               18    M ERIE :12.46
AGE GROUP: 25-29
1   BRAD ZUKOWSKI           29    M NKEN :10.75
AGE GROUP: 30-34
1   DAN CONFER              30    M BRFD :10.64
2   EVAN SMITH              30    M SEWY :11.05
    JOSH DENNE              30    M ESPY SCR    
    SHANE MCINTYRE          30    M CORY SCR    
AGE GROUP: 35-39
1   WAYNE PARMENTER         36    M ERYM :10.96
2   ADAM BARON              37    M GRBG :11.05
3   RICK STACHEL            39    M DOWN :12.45
4   FRANK CICCO             39    M BUTL :12.48
    DAVE CONFER             38    M BRFD SCR    
AGE GROUP: 40-44
1   BRUCE ZIEGLER           41    M BUTL :11.17
2   DALE WAGNER             43    M SH   :11.36
3   DENNIS JACK             40    M BUTL :12.41
4   JAMES ZAHN              40    M GROV :13.12
5   RANDY CAMPANA           40    M NKEN :13.16
6   DOUG HAGY               42    M GRBG :14.03
7   DAN FERGUSOD            42    M GROV :14.15
8   TIM BRESLIN             43    M DOWN :15.23
    TOM NENNO               42    M ESPY SCR    
    RICH ZARGER             40    M CORY SCR    
AGE GROUP: 45-49
1   JIM THORNTON            47    M SEWY :11.30
2   RICK THAYER             46    M CUMB :11.96
3   DICK LYNN               46    M SH   :12.07
4   FRANK BOYLE             49    M SH   :12.82
5   TOM HARALAM             47    M GROV :13.57
    TOM SAGINAK             45    M GROV SCR    
AGE GROUP: 50-54
1   TOM MANN                51    M JMST :12.66
    JACK MCINTYRE           53    M CORY SCR    
AGE GROUP: 55-59
1   PETER LAUER             56    M GROV :14.39
2   RAY SCHRECKENGOST       56    M ERIE :18.32
    BILL GOODWIN            57    M SEWY SCR    
    COLE BROWN              59    M CUMB SCR    
AGE GROUP: 60-64
1   BILL RADACK             62    M JMST :12.83
2   WARREN WEBER            61    M ERIE :14.50
3   RAY BUYCE               60    M ERIE :16.19
4   ROGER BROCKENBROUGH     63    M ESPY :16.92
AGE GROUP: 65-69
1   CHET HEARN              67    M ERIE :14.65
2   JACK CRIBBS             66    M GRBG :23.21
AGE GROUP: 70-74
1   CHARLES HAWKINS         70    M GRBG :20.30
2   JACK CONRY              73    M NKEN :20.36
3   GEORGE PLUMBO           72    M NKEN :21.79
    THOMAS SMITH            72    M SH   SCR    
AGE GROUP: 75-79
1   EBER GAYLORD            77    M GROV :25.95
AGE GROUP: 80-84
1   EMIL DAESCHNER          82    M ERIE :25.10
--------------------
EV #7 M/F 100YD BUTTERFLY
--------------------
FEMALE RESULTS:
AGE GROUP: 20-24
1   AUTUMN SMITH            21    F SH   1:15.90
AGE GROUP: 30-34
1   CAROL IDE               33    F SH   1:19.04
AGE GROUP: 45-49
1   KATHLEEN ALTER          49    F NKEN 1:40.22
2   MARTHA YOUNG            45    F JMST 2:04.49
    SOLVEIG GRUBER          48    F CUMB SCR    
AGE GROUP: 60-64
1   ELAINE KUZMA            62    F ERIE 3:18.00
AGE GROUP: 65-69
1   SALLY MARTIN            69    F SH   2:25.20
AGE GROUP: 70-74
1   PEG MENGES              73    F CUMB 2:15.03
AGE GROUP: 75-79
1   BETTY PRYCL             78    F GRBG 3:07.26
MALE RESULTS:
AGE GROUP: 25-29
    SHAWN WALSH             26    M ERIE SCR    
AGE GROUP: 30-34
1   EVAN SMITH              30    M SEWY :56.38
    CHARLES FELLER          34    M SH   SCR    
AGE GROUP: 35-39
1   GLENN BATTLE            38    M SH   :59.83
2   MARK KUCHERER           38    M CLFD 1:14.50
AGE GROUP: 40-44
1   DENNIS JACK             40    M BUTL 1:07.24
2   JOHN BROCKENBROUGH      41    M ESPY 1:23.72
    RANDY WYMER             43    M BUTL SCR    
AGE GROUP: 45-49
1   STEVE MUTHLER           48    M LHVN 1:15.82
2   DAVID YOUNG             47    M JMST 1:43.56
    NED CAUGHEY             48    M LIGV SCR    
AGE GROUP: 50-54
1   DALE SIRINEK            54    M SEWY 1:18.96
2   ANDRE WEISBROD          50    M SEWY 1:22.46
AGE GROUP: 55-59
1   BOB CASEY               55    M SH   1:10.56
    PAT MADDEN              59    M SH   SCR    
AGE GROUP: 60-64
    BILL SACHSE             64    M BRFD SCR    
AGE GROUP: 65-69
1   JIM LONGNECKER          67    M GROV 1:29.15
--------------------
EV #8 M/F 50YD BACKSTROKE
--------------------
FEMALE RESULTS:
AGE GROUP: 25-29
1   LAURA BROCKENBROUGH     28    F ESPY :31.92
2   SHAUNA ZUKOWSKI         29    F NKEN :35.46
3   AMY HUGHEY              25    F ERIE :37.15
AGE GROUP: 30-34
1   WYNNE EVERETT           30    F NKEN :41.48
    TRICIA RAINES           30    F SH   SCR    
    KELLI MCINTYRE          30    F ESPY SCR    
AGE GROUP: 35-39
1   SUE JEFFRIES            39    F NKEN :41.09
2   JUDY BAKER              39    F BRFD :42.75
    ANNE KELLY              38    F SH   SCR    
AGE GROUP: 40-44
1   NANCY GORINSKI          44    F GRBG :34.68
2   CHERI RAMBISH           43    F ERIE :39.86
3   GRETCHEN DONALDSON      43    F SEWY :40.02
4   MELISSA SHAW            42    F NKEN :41.86
5   PATTY BROWN             42    F GROV :47.23
6   CINDY MAGEE             41    F GROV :47.29
7   BIRDIE HULLEY           41    F ERIE 1:01.53
    JANET MCDONOUGH         41    F SH   SCR    
    LAURIE ROBINSON         43    F CUMB SCR    
AGE GROUP: 45-49
1   KATHY HOLTER            48    F SH   :54.46
2   MARTHA YOUNG            45    F JMST :56.25
3   GAYE DOMSIC             47    F ERIE 1:05.89
    SHIRLEY MAKUTA          48    F NKEN SCR    
    THERESA LETKIEWICZ      45    F ERIE SCR    
AGE GROUP: 50-54
1   KATHY SCHRECKENGOST     51    F ERIE :51.58
AGE GROUP: 55-59
1   JUDY SPAHR              59    F SH   :57.66
2   MARTHA WILCOX           55    F BRFD 1:01.24
3   MARIANNE DECARO         57    F GRBG 1:03.98
AGE GROUP: 60-64
1   MARYLEE MEDVE           64    F CUMB :53.07
2   SUE WEBER               60    F ERIE :57.79
AGE GROUP: 65-69
1   ALICE SLUSS             68    F NKEN :47.94
2   CARRIE PLUMBO           68    F NKEN 1:04.58
    JOYCE QUADRI            65    F ERIE SCR    
AGE GROUP: 70-74
1   PEG MENGES              73    F CUMB :56.07
2   RITA DIEHL              70    F BRFD 1:16.88
MALE RESULTS:
AGE GROUP: 18-19
1   AARON BELL              19    M SH   :28.13
2   DARIO KIS               18    M ERIE :39.93
AGE GROUP: 20-24
1   MIKE KELTON             23    M SEWY :26.97
AGE GROUP: 25-29
    SHAWN WALSH             26    M ERIE SCR    
AGE GROUP: 30-34
1   TOM MCDONALD            33    M SH   :28.38
2   DAN CONFER              30    M BRFD :28.95
3   DAVID BRUGGER           34    M DOWN :32.76
4   TIM RYAN                31    M ERIE :32.98
    JOSH DENNE              30    M ESPY SCR    
    SHANE MCINTYRE          30    M CORY SCR    
AGE GROUP: 35-39
1   RONALD JACOBS           36    M SEWY :31.39
2   ADAM BARON              37    M GRBG :32.98
3   RICK STACHEL            39    M DOWN :35.32
    DAVE CONFER             38    M BRFD SCR    
    BART GARLICK            38    M LHVN SCR    
AGE GROUP: 40-44
1   RANDY CAMPANA           40    M NKEN :40.53
    BRIAN HELD              43    M CUMB SCR    
    RICH ZARGER             40    M CORY SCR    
    TOM NENNO               42    M ESPY SCR    
AGE GROUP: 45-49
1   STEVE LOVE              45    M GRBG :31.72
2   DAVID YOUNG             47    M JMST :39.64
3   GREG TOWER              46    M ERIE :40.03
4   TOM HARALAM             47    M GROV :40.69
AGE GROUP: 50-54
1   GREG BELL               51    M SH   :34.73
2   OMER AKIN               53    M SH   :39.51
3   MARK BARNHART           53    M GRBG :40.45
4   KEN FROMNECHT           50    M BRFD :50.68
    WILLIAM HERZER          52    M SH   SCR    
    TOM MANN                51    M JMST SCR    
    JACK MCINTYRE           53    M CORY SCR    
    BOB PESCATORE           50    M LIGV SCR    
AGE GROUP: 55-59
1   PETER LAUER             56    M GROV :43.71
2   KEN KANTROWITZ          59    M SH   :54.62
3   RAY SCHRECKENGOST       56    M ERIE :58.69
    COLE BROWN              59    M CUMB SCR    
    PAT MADDEN              59    M SH   SCR    
AGE GROUP: 60-64
1   BILL RADACK             62    M JMST :34.34
2   RAY BUYCE               60    M ERIE :40.45
3   PAUL CASTRONOVO         61    M SEWY :42.53
4   WARREN WEBER            61    M ERIE :52.61
    RICHARD HUNKLER         64    M CUMB SCR    
AGE GROUP: 65-69
1   FRANK KUZMA             67    M ERIE :53.79
2   JACK CRIBBS             66    M GRBG :59.99
AGE GROUP: 70-74
1   CHARLES HAWKINS         70    M GRBG :58.74
2   GUS DIEHL               70    M BRFD 1:01.24
3   JACK CONRY              73    M NKEN 1:07.94
4   BILL KENNEDY            72    M MDVL 1:09.18
AGE GROUP: 80-84
1   EMIL DAESCHNER          82    M ERIE 1:04.89
--------------------
EV #9 M/F 200YD FREESTYLE
--------------------
FEMALE RESULTS:
AGE GROUP: 20-24
1   AUTUMN SMITH            21    F SH   2:35.33
2   CHRISTIE CHAPMAN        22    F NKEN 3:26.53
AGE GROUP: 25-29
1   AMY HUGHEY              25    F ERIE 2:39.67
AGE GROUP: 30-34
    TRICIA RAINES           30    F SH   SCR    
AGE GROUP: 35-39
1   JONI VANDERBILT         38    F SH   2:40.73
2   JANE GREGG              38    F GROV 3:00.75
AGE GROUP: 40-44
1   ROSANNA SIKORA          44    F CUMB 2:29.98
2   LINDA BAKER             42    F BRFD 2:39.68
3   MELISSA SHAW            42    F NKEN 2:53.20
    DONNA BROWN             40    F CUMB SCR    
    PAM NENNO               42    F ESPY SCR    
AGE GROUP: 45-49
1   KATHLEEN ALTER          49    F NKEN 3:08.09
2   GAYE DOMSIC             47    F ERIE 4:01.77
    SHIRLEY MAKUTA          48    F NKEN SCR    
AGE GROUP: 50-54
1   KATHLEEN NAGY KEMP      50    F GRBG 3:14.96
AGE GROUP: 55-59
1   MARIANNE DECARO         57    F GRBG 3:55.94
2   JUDY SPAHR              59    F SH   4:07.57
AGE GROUP: 60-64
1   MARYLEE MEDVE           64    F CUMB 3:25.46
AGE GROUP: 65-69
1   SALLY MARTIN            69    F SH   3:35.95
2   CARRIE PLUMBO           68    F NKEN 4:55.80
AGE GROUP: 70-74
1   PEG MENGES              73    F CUMB 3:54.54
2   RITA DIEHL              70    F BRFD 5:11.26
MALE RESULTS:
AGE GROUP: 18-19
    AARON BELL              19    M SH   SCR    
AGE GROUP: 25-29
1   BRAD ZUKOWSKI           29    M NKEN 2:11.05
AGE GROUP: 30-34
1   EVAN SMITH              30    M SEWY 1:59.06
2   BRAD SLUSS              32    M NKEN 2:07.92
3   DAVID BRUGGER           34    M DOWN 2:18.73
AGE GROUP: 35-39
1   GLENN BATTLE            38    M SH   1:59.64
2   ARDALAN SADEGHI         39    M SH   2:21.85
3   MARK KUCHERER           38    M CLFD 2:29.67
4   ADAM BARON              37    M GRBG 2:29.81
    FRANK CICCO             39    M BUTL SCR    
AGE GROUP: 40-44
1   JOHN BROCKENBROUGH      41    M ESPY 2:13.87
2   RANDY CAMPANA           40    M NKEN 2:40.30
3   GREG LILLY              44    M JOHN 2:49.46
4   JAMES ZAHN              40    M GROV 3:05.12
5   DOUG HAGY               42    M GRBG 3:07.28
6   DAN FERGUSOD            42    M GROV 3:23.62
    TIM BRESLIN             43    M DOWN SCR    
AGE GROUP: 45-49
1   DICK LYNN               46    M SH   2:19.31
2   FRANK BOYLE             49    M SH   2:45.74
3   TOM HARALAM             47    M GROV 2:50.70
    TOM SAGINAK             45    M GROV SCR    
    NED CAUGHEY             48    M LIGV SCR    
AGE GROUP: 50-54
1   ANDRE WEISBROD          50    M SEWY 2:28.19
2   GREG BELL               51    M SH   2:36.30
3   KEN FROMNECHT           50    M BRFD 3:13.40
AGE GROUP: 55-59
1   PETER LAUER             56    M GROV 2:33.42
    BILL GOODWIN            57    M SEWY SCR    
    BOB CASEY               55    M SH   SCR    
AGE GROUP: 60-64
1   PAUL CASTRONOVO         61    M SEWY 2:35.08
2   ROGER BROCKENBROUGH     63    M ESPY 3:23.58
AGE GROUP: 65-69
1   CHET HEARN              67    M ERIE 2:43.67
2   JIM LONGNECKER          67    M GROV 2:51.69
AGE GROUP: 70-74
1   GUS DIEHL               70    M BRFD 3:04.92
2   JACK CONRY              73    M NKEN 4:35.94
--------------------
EV #10 M/F 25YD BREASTSTROKE
--------------------
FEMALE RESULTS:
AGE GROUP: 25-29
1   SHAUNA ZUKOWSKI         29    F NKEN :17.35
2   LAURIE SHOEMAKER        25    F ESPY :17.97
AGE GROUP: 30-34
1   WYNNE EVERETT           30    F NKEN :18.11
    KELLI MCINTYRE          30    F ESPY SCR    
AGE GROUP: 35-39
1   SUE JEFFRIES            39    F NKEN :19.14
    ANNE KELLY              38    F SH   SCR    
    JUDY BAKER              39    F BRFD SCR    
AGE GROUP: 40-44
1   NANCY GORINSKI          44    F GRBG :16.46
2   PATTY BROWN             42    F GROV :21.44
    LAURIE ROBINSON         43    F CUMB SCR    
    LINDA BAKER             42    F BRFD SCR    
AGE GROUP: 45-49
1   RANA EVANOFF            45    F ERIE :20.20
2   KATHLEEN ALTER          49    F NKEN :20.52
3   KATHY HOLTER            48    F SH   :25.91
4   GAYE DOMSIC             47    F ERIE :26.40
    SHIRLEY MAKUTA          48    F NKEN SCR    
AGE GROUP: 55-59
1   MARIANNE DECARO         57    F GRBG :25.89
2   MARTHA WILCOX           55    F BRFD :34.17
AGE GROUP: 60-64
1   ELAINE KUZMA            62    F ERIE :37.96
AGE GROUP: 65-69
1   ALICE SLUSS             68    F NKEN :28.49
2   CARRIE PLUMBO           68    F NKEN :32.36
3   JOANNE GAYLORD          69    F GROV 1:05.22
AGE GROUP: 70-74
1   RITA DIEHL              70    F BRFD :35.44
MALE RESULTS:
AGE GROUP: 18-19
1   DARIO KIS               18    M ERIE :15.83
AGE GROUP: 20-24
    MIKE KERN               20    M ERYM SCR    
AGE GROUP: 30-34
    JOSH DENNE              30    M ESPY SCR    
AGE GROUP: 35-39
1   BART GARLICK            38    M LHVN :35.44
AGE GROUP: 40-44
1   JAMES ZAHN              40    M GROV :19.42
2   RANDY CAMPANA           40    M NKEN :20.53
    RICH ALEXANDER          44    M SH   SCR    
    TIM BRESLIN             43    M DOWN SCR    
    TOM NENNO               42    M ESPY SCR    
AGE GROUP: 45-49
    DICK LYNN               46    M SH   SCR    
    FRANK BOYLE             49    M SH   SCR    
AGE GROUP: 50-54
1   DALE SIRINEK            54    M SEWY :16.02
    TOM MANN                51    M JMST SCR    
    BOB PESCATORE           50    M LIGV SCR    
AGE GROUP: 55-59
1   RAY SCHRECKENGOST       56    M ERIE :28.25
    BILL GOODWIN            57    M SEWY SCR    
    COLE BROWN              59    M CUMB SCR    
AGE GROUP: 60-64
1   BILL RADACK             62    M JMST :17.36
2   PAUL CASTRONOVO         61    M SEWY :17.53
3   RAY BUYCE               60    M ERIE :22.73
4   ROGER BROCKENBROUGH     63    M ESPY :23.05
5   BILL SACHSE             64    M BRFD :26.59
AGE GROUP: 65-69
1   CHET HEARN              67    M ERIE :19.45
2   JACK CRIBBS             66    M GRBG :32.57
AGE GROUP: 70-74
1   GEORGE PLUMBO           72    M NKEN :28.04
2   CHARLES HAWKINS         70    M GRBG :34.13
    BILL KENNEDY            72    M MDVL SCR    
    JACK CONRY              73    M NKEN SCR    
AGE GROUP: 75-79
1   EBER GAYLORD            77    M GROV :35.22
    MORRIS SHRATTER         75    M SH   SCR    
AGE GROUP: 80-84
1   EMIL DAESCHNER          82    M ERIE :23.91
--------------------
EV #11 MIXED 200YD MEDLEY RELAY
--------------------
AGE GROUP: 100
 1  ERIE         B       121 X ERIE         2:34.50
      Amy Hughey 25 F, Dario Kis 18 M, Tim Ryan 31 M, Gaye Domsic 47 F
AGE GROUP: 220
 1  ERIE         A       222 X ERIE         3:03.12
      Frank Kuzma 67 M, Chet Hearn 67 M, Cheri Rambish 43 F
      Rana Evanoff 45 F
AGE GROUP: 260
 1  ERIE         C       265 X ERIE         4:17.54
      Ben Pamula 70 M, Emil Daeschner 82 M, Kathy Schreckengost 51 F
      Elaine Kuzma 62 F
--------------------
EV #12 M/F 400YD INDIVIDUAL MEDLEY
--------------------
FEMALE RESULTS:
AGE GROUP: 25-29
1   LAURA BROCKENBROUGH     28    F ESPY 5:29.90
AGE GROUP: 30-34
1   CAROL IDE               33    F SH   5:52.32
AGE GROUP: 35-39
1   JONI VANDERBILT         38    F SH   6:34.43
    JUDY BAKER              39    F BRFD SCR    
AGE GROUP: 40-44
1   ROSANNA SIKORA          44    F CUMB 5:48.56
2   NANCY GORINSKI          44    F GRBG 5:59.09
3   CHERI RAMBISH           43    F ERIE 7:03.78
    LINDA BAKER             42    F BRFD SCR    
AGE GROUP: 45-49
1   KATHLEEN ALTER          49    F NKEN 7:29.01
AGE GROUP: 50-54
1   KATHY SCHRECKENGOST     51    F ERIE 8:00.59
AGE GROUP: 60-64
1   ELAINE KUZMA            62    F ERIE 11:55.64
AGE GROUP: 70-74
1   PEG MENGES              73    F CUMB 9:39.82
MALE RESULTS:
AGE GROUP: 35-39
1   MARK KUCHERER           38    M CLFD 5:45.00
    RONALD JACOBS           36    M SEWY SCR    
AGE GROUP: 40-44
1   JOHN BROCKENBROUGH      41    M ESPY 5:40.04
    BRIAN HELD              43    M CUMB SCR    
AGE GROUP: 45-49
1   JIM THORNTON            47    M SEWY 5:09.25
2   STEVE LOVE              45    M GRBG 5:28.48
AGE GROUP: 50-54
1   OMER AKIN               53    M SH   6:25.00
2   MARK BARNHART           53    M GRBG 6:28.22
3   KEN FROMNECHT           50    M BRFD 8:42.09
AGE GROUP: 55-59
1   KEN KANTROWITZ          59    M SH   8:51.70
AGE GROUP: 65-69
1   FRANK KUZMA             67    M ERIE 11:44.81
.
";
print	"<center>",   
        a({-href=>$frpanel},h4('Return')),
	"</center>",
	$q->end_html;
exit;



