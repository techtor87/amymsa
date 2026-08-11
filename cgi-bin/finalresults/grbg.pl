#!/usr/bin/perl

# template
# for final results 
# 

use CGI qw(:standard);
$q = new CGI;
$script = 'grbg.pl';

# HTML VARIABLES
$color = '../gifiles/green.gif';
$title = '';
$frpanel = 'frpanel.pl';

# BEGIN HTML
print	$q->header(),
	"<body background = $color>",
	$q->start_html(-title=>$title),
	$q->center,
        a({-href=>$frpanel},h4('Return')),
        hr;     
print pre,b,"

GREENSBURG YMCA
SUNDAY, NOVEMBER 21, 1999  Revised 12/19/99
                            1
--------------------
EV #2 M/F 100YD FREESTYLE
--------------------

                     FEMALE RESULTS:
					 
       AGE GROUP: 20-24
1   AUTUMN SMITH            21    F SH   1:05.66
       AGE GROUP: 25-29
1   SHAUNA ZUKOWSKI         29    F NKEN 1:02.09
2   LAURIE SHOEMAKER        25    F ESPY 1:16.81
       AGE GROUP: 30-34
1   CAROL IDE               33    F SH   1:02.80
2   MELANIE VARNER          33    F BDFD 1:04.34
3   JENNIFER LONG           34    F HLBG 1:07.66
4   KELLI MCINTYRE          30    F ESPY 1:18.93
       AGE GROUP: 35-39
1   JULIA GANE              35    F LIGV 1:13.74
2   ANNE KELLY              38    F SH   1:14.10
       AGE GROUP: 40-44
1   ROSANNA SIKORA          44    F CUMB 1:07.93
2   PAM NENNO               42    F ESPY 1:17.73
3   DONNA BROWN             40    F CUMB 1:25.18
       AGE GROUP: 45-49
1   KAREN KAIGHIN           47    F SH   1:23.75
2   THERESA LETKIEWICZ      45    F ERIE 1:33.01
3   KATHLEEN ALTER          49    F NKEN 1:52.05
       AGE GROUP: 50-54
1   KATHLEEN NAGY KEMP       50    F GRBG 1:22.11
2   KATHY SCHRECKENGOST     51    F ERIE 1:25.65
       AGE GROUP: 55-59
1   ELSIE SENSENICH         59    F SH   1:35.44
2   MARIANNE DECARO         57    F GRBG 1:45.56
3   MARTHA WILCOX           55    F BDFD 1:48.96
    AMY WORKMAN             58    F CUMB SCR
       AGE GROUP: 60-64
1   SUSIE GOLDMAN           60    F SH   1:32.91
2   SUE WEBER               60    F ERIE 1:36.00
3   CHAR ST.AMAND       62    F CUMB 1:54.28
4   PAT HART           62    F GRBG 2:16.20
       AGE GROUP: 65-69
1   CARRIE PLUMBO           68    F NKEN 2:17.36
    ALICE SLUSS             68    F NKEN SCR
       AGE GROUP: 70-74
1   PHYL CHARNES            71    F HCY  2:14.95
       AGE GROUP: 75-79
1   BETTY ROBINSON          77    F CUMB 2:10.00

                       MALE RESULTS:
					   
       AGE GROUP: 18-19
1   AARON BELL              19    M SH   :50.65
       AGE GROUP: 20-24
1   MIKE KELTON             23    M SEW  :52.11
2   MATT SWENSSON           24    M SH   :53.60
       AGE GROUP: 25-29
1   BRAD ZUKOWSKI           28    M NKEN :54.24
       AGE GROUP: 30-34
1   BRAD SLUSS              32    M NKEN :59.66
2   TIM RYAN                31    M ERIE 1:01.31
3   DAVID BRUGGER           34    M DOWN 1:01.53
       AGE GROUP: 35-39
1   FRANK CICCO             39    M BUTL :57.25
2   BRIAN HASSLINGER        35    M CUMB :57.58
3   ADAM BARON              37    M GRBG 1:00.28
4   ROSS MONROE             36    M CUMB 1:02.59
5   ARDALAN SADEGHI         39    M SH   1:04.16
       AGE GROUP: 40-44
1   KENT RAFFERTY           41    M SEW  :54.60
2   BRUCE ZIEGLER           41    M BUTL :55.63
3   MARK WAGNER             40    M SH   :58.45
4   RANDY WYMER             43    M BUTL :58.85
5   DAVE GORMAN             40    M HLBG 1:05.49
6   DON KIMBLE              40    M CUMB 1:08.64
7   RANDY CAMPANA           40    M NKEN 1:11.78
8   BRIAN HELD              43    M CUMB 1:11.93
9   JAMES ZAHN              40    M GCY  1:14.36
00  TIM LONG                41    M HLBG 1:16.67
11  MEL BOHINCE            42    M ESPY 1:17.39
22  DOUG HAGY               42    M GRBG 1:22.43
33  TOM NENNO               42    M ESPY 1:29.48
       AGE GROUP: 45-49
1   DICK LYNN               46    M SH   :58.00
2   GARY MATYKO             47    M SH   :58.81
3   STEVE STOCKSDALE        45    M SH   1:01.55
4   LEE GUSTAFSON           48    M HCY  1:01.97
5   RON JOHNSTON            45    M HLBG 1:02.95
6   GREG TOWER              46    M ERIE 1:08.63
7   BARRY SHIELDS           47    M SH   1:08.76
8   FRANK CLARK             46    M CUMB 1:09.05
9   TOM HARALAM             47    M GCY  1:10.55
       AGE GROUP: 50-54
1   DALE SIRINEK            54    M SEW  1:02.85
2   BOB PESCATORE           51    M LIGV 1:26.19
    MIKE HEALEY             51    M SH   SCR
       AGE GROUP: 55-59
1   BOB CASEY            55    M SH   :59.90
2   BOB GARDNER             57    M CUMB 1:10.65
3   DAVID ROBINSON          59    M SH   1:18.15
4   RICHARD ROSENZWEIG      59    M SH   1:21.19
       AGE GROUP: 60-64
1   PAUL CASTRONOVO         61    M SEW  1:08.23
2   JIMMY GOLDMAN           62    M SH   1:17.81
3   GLENN STEHLE            64    M SH   1:25.73
       AGE GROUP: 65-69
1   CHET HEARN              67    M ERIE 1:13.21
2   AL PUHALLA              65    M CUMB 1:17.93
3   FRANK KUZMA             67    M ERIE 1:41.43
4   JACK CRIBBS             66    M GRBG 1:55.83
       AGE GROUP: 70-74
1   CHARLES HAWKINS         70    M GRBG 1:44.46
2   JACK CONRY              73    M NKEN 1:51.25
       AGE GROUP: 80-84
1   BEDE HINES              81    M HLBG 2:21.50

--------------------
EV #3 M/F 200YD BUTTERFLY
--------------------

                     FEMALE RESULTS:
					 
       AGE GROUP: 35-39
1   JONI VANDERBILT         38    F SH   3:16.95
       AGE GROUP: 45-49
1   SOLVEIG GRUBER          48    F CUMB 3:58.12
2   VICKI DILL              47    F SEW  3:59.78
       AGE GROUP: 75-79
1   BETTY PRYCL             78    F GRBG 6:42.60

                       MALE RESULTS:
					   
       AGE GROUP: 35-39
1   RONALD JACOBS           36    M SEW  2:38.85
2   MARK KUCHERER           38    M CLFD 2:54.70
       AGE GROUP: 40-44
1   DAVE GORMAN             40    M HLBG 2:52.89
       AGE GROUP: 45-49
1   LEE GUSTAFSON           48    M HCY  2:36.61
       AGE GROUP: 50-54
1   MARK BARNHART           53    M GRBG 3:14.42
2   ANDRE WEISBROD          50    M SEW  3:27.64
       AGE GROUP: 55-59
1   KEN KANTROWITZ          59    M SH   4:00.49
    PAT MADDEN              59    M SH   SCR
       AGE GROUP: 60-64
1   BILL SACHSE             64    M BDFD 4:59.28

--------------------
EV #4 M/F 25YD BACKSTROKE
--------------------

                     FEMALE RESULTS:
					 
       AGE GROUP: 20-24
1   CHRISTIE CHAPMAN         22    F NKEN :20.63
       AGE GROUP: 25-29
1   LESLIE BRODNICK         25    F SH   :19.40
       AGE GROUP: 30-34
1   TRICIA RAINES            30    F SH   :15.81
2   KIM GREGOROWICZ         30    F GRBG :16.00
3   MELANIE VARNER          33    F BDFD :17.38
4   WYNNE EVERETT           30    F NKEN :19.93
       AGE GROUP: 35-39
1   SUE JEFFRIES            39    F NKEN :18.12
2   TINA YANDE              35    F HLBG :22.85
    JULIA GANE              35    F LIGV SCR
       AGE GROUP: 40-44
1   NANCY GORINSKI          44    F GRBG :15.54
2   LAURIE ROBINSON         43    F CUMB :16.28
3   KIM PHILLIPS            41    F LIGV :19.44
4   CINDY MAGEE             41    F GCY  :20.14
5   PAM NENNO               42    F ESPY :20.39
       AGE GROUP: 45-49
1   THERESA LETKIEWICZ      45    F ERIE :21.93
2   EMMYLOU NOEL            46    F GYST :26.05
       AGE GROUP: 50-54
1   KATHY SCHRECKENGOST     51    F ERIE :22.15
       AGE GROUP: 55-59
1   MARTHA WILCOX           55    F BDFD :28.21
    AMY WORKMAN             58    F CUMB SCR
    ELSIE SENSENICH         59    F SH   SCR
       AGE GROUP: 60-64
1   SUE WEBER               60    F ERIE :25.13
2   CHAR ST.AMAND       62    F CUMB :26.56
       AGE GROUP: 65-69
1   ALICE SLUSS             68    F NKEN :21.13
2   CARRIE PLUMBO           68    F NKEN :28.47
       AGE GROUP: 70-74
1   PHYL CHARNES            71    F HCY  :23.01
2   PEG MENGES              73    F CUMB :25.64
       AGE GROUP: 75-79
1   LOUISE CARROLL          75    F GRBG :31.16

                       MALE RESULTS:
					   
       AGE GROUP: 20-24
1   MIKE KELTON             23    M SEW  :12.46
       AGE GROUP: 25-29
1   BRAD ZUKOWSKI           28    M NKEN :13.77
       AGE GROUP: 30-34
1   DAVID BRUGGER           34    M DOWN :14.89
2   JOSH DENNE              30    M ESPY :21.46
       AGE GROUP: 35-39
1   ADAM BARON              37    M GRBG :14.85
       AGE GROUP: 40-44
1   RANDY CAMPANA           40    M NKEN :17.33
2   JAMES ZAHN              40    M GCY  :18.51
3   DOUG HAGY               42    M GRBG :18.84
4   TOM NENNO               42    M ESPY :20.92
    TIM LONG                41    M HLBG SCR
       AGE GROUP: 45-49
1   STEVE STOCKSDALE        45    M SH   :13.03
2   STEVE LOVE              45    M GRBG :14.99
3   TOM HARALAM             47    M GCY  :17.95
       AGE GROUP: 50-54
1   ANDRE WEISBROD          50    M SEW  :13.78
2   GREG BELL               51    M SH   :16.01
3   BOB PESCATORE           51    M LIGV :21.75
    WILLIAM HERZER          52    M SH   SCR
       AGE GROUP: 55-59
1   DAVID ROBINSON          59    M SH   :16.94
2   KEN KANTROWITZ          59    M SH   :24.10
3   RAY SCHRECKENGOST       56    M ERIE :25.69
    PAT MADDEN              59    M SH   SCR
       AGE GROUP: 60-64
1   GLENN STEHLE            64    M SH   :20.15
2   WARREN WEBER            61    M ERIE :21.00
       AGE GROUP: 65-69
1   JIM LONGNECKER          67    M GCY  :17.12
2   FRANK KUZMA             67    M ERIE :23.56
3   JACK CRIBBS             66    M GRBG :26.76
       AGE GROUP: 70-74
1   BEN PAMULA              70    M ERIE :23.86
2   CHARLES HAWKINS         70    M GRBG :26.30
       AGE GROUP: 80-84
1   EMIL DAESCHNER          82    M ERIE :28.07
2   BEDE HINES              81    M HLBG :40.00

--------------------
EV #5 M/F 100YD BREASTSTROKE
--------------------

                     FEMALE RESULTS:
					 
       AGE GROUP: 20-24
1   AUTUMN SMITH            21    F SH   1:30.26
2   CHRISTIE CHAPMAN         22    F NKEN 1:31.43
       AGE GROUP: 25-29
1   LAURIE SHOEMAKER        25    F ESPY 1:29.41
       AGE GROUP: 30-34
1   TRICIA RAINES            30    F SH   1:25.64
2   WYNNE EVERETT           30    F NKEN 1:33.47
3   KELLI MCINTYRE          30    F ESPY 1:43.62
       AGE GROUP: 35-39
1   TINA YANDE              35    F HLBG 1:24.04
       AGE GROUP: 40-44
1   LAURIE ROBINSON         43    F CUMB 1:22.10
2   ROSANNA SIKORA          44    F CUMB 1:29.78
3   DONNA BROWN             40    F CUMB 1:43.37
       AGE GROUP: 45-49
1   THERESA LETKIEWICZ      45    F ERIE 1:51.24
2   KATHY HOLTER            48    F SH   2:00.64
       AGE GROUP: 55-59
1   MARIANNE DECARO         57    F GRBG 2:06.66
       AGE GROUP: 60-64
1   ELAINE KUZMA            62    F ERIE 2:47.97
2   PAT HART           62    F GRBG 3:31.01
       AGE GROUP: 65-69
1   CARRIE PLUMBO           68    F NKEN 2:54.91
       AGE GROUP: 70-74
1   PEG MENGES              73    F CUMB 2:18.09
2   BETTY SCHULTE           74    F GRBG 2:29.27

                       MALE RESULTS:
					   
       AGE GROUP: 30-34
    BRAD SLUSS              32    M NKEN DQ
       AGE GROUP: 35-39
1   FRANK CICCO             39    M BUTL 1:19.36
2   ROSS MONROE             36    M CUMB 1:21.51
3   BRIAN HASSLINGER        35    M CUMB 1:23.91
4   FRANCOIS DARY           36    M LIGV 1:34.77
       AGE GROUP: 40-44
1   BRUCE ZIEGLER           41    M BUTL 1:10.25
2   MARK WAGNER             40    M SH   1:11.09
3   MIKE GAVIN              44    M SH   1:14.10
4   BRIAN HELD              43    M CUMB 1:25.53
5   DON KIMBLE              40    M CUMB 1:33.85
    BOB JENNER              44    M SH   SCR
       AGE GROUP: 45-49
1   GARY MATYKO             47    M SH   1:12.59
2   GARY ABBATE             45    M HCY  1:15.71
3   FRANK CLARK             46    M CUMB 1:33.74
4   GREG TOWER              46    M ERIE 1:40.90
       AGE GROUP: 50-54
1   GREG BELL               51    M SH   1:20.66
       AGE GROUP: 55-59
1   BOB GARDNER             57    M CUMB 1:32.35
    PAT MADDEN              59    M SH   SCR
       AGE GROUP: 60-64
1   BILL SACHSE             64    M BDFD 2:08.56
       AGE GROUP: 65-69
1   CHET HEARN              67    M ERIE 1:33.49
2   FRANK KUZMA             67    M ERIE 2:25.27
       AGE GROUP: 70-74
1   JACK CONRY              73    M NKEN 2:24.10
2   BEN PAMULA              70    M ERIE 2:28.86
       AGE GROUP: 75-79
1   MORRIS SHRATTER         75    M SH   1:40.51
       AGE GROUP: 80-84
1   EMIL DAESCHNER          82    M ERIE 2:16.75

--------------------
EV #6 M/F 50YD FREESTYLE
--------------------

                     FEMALE RESULTS:
					 
       AGE GROUP: 20-24
1   CHRISTIE CHAPMAN         22    F NKEN :34.55
       AGE GROUP: 25-29
1   SHAUNA ZUKOWSKI         29    F NKEN :28.28
2   LAURIE SHOEMAKER        25    F ESPY :34.24
3   LESLIE BRODNICK         25    F SH   :35.82
       AGE GROUP: 30-34
1   MELANIE VARNER          33    F BDFD :27.45
2   CAROL IDE               33    F SH   :28.48
3   JENNIFER LONG           34    F HLBG :30.10
       AGE GROUP: 35-39
1   JULIA GANE              35    F LIGV :30.77
2   SUE JEFFRIES            39    F NKEN :32.22
       AGE GROUP: 40-44
1   MELISSA SHAW            42    F NKEN :32.52
2   PAM NENNO               42    F ESPY :34.20
3   KIM PHILLIPS            41    F LIGV :38.43
4   CINDY MAGEE             41    F GCY  :39.47
       AGE GROUP: 45-49
1   KATHLEEN ALTER          49    F NKEN :34.97
2   THERESA LETKIEWICZ      45    F ERIE :42.44
3   EMMYLOU NOEL            46    F GYST :48.88
       AGE GROUP: 50-54
1   KATHLEEN NAGY KEMP       50    F GRBG :34.57
       AGE GROUP: 55-59
1   MARTHA WILCOX           55    F BDFD :48.00
2   MARIANNE DECARO         57    F GRBG :48.28
       AGE GROUP: 60-64
1   ELAINE KUZMA            62    F ERIE :50.29
2   CHAR ST.AMAND       62    F CUMB :51.87
3   PAT HART           62    F GRBG 1:03.86
       AGE GROUP: 65-69
1   ALICE SLUSS             68    F NKEN :37.64
       AGE GROUP: 70-74
1   PHYL CHARNES            71    F HCY  :52.75
       AGE GROUP: 75-79
1   BETTY PRYCL             78    F GRBG :51.35
2   LOUISE CARROLL          75    F GRBG 1:01.66
    WILLA THOMAS            78    F SH   SCR
	
                       MALE RESULTS:
					   
       AGE GROUP: 18-19
1   AARON BELL              19    M SH   :23.31
       AGE GROUP: 25-29
1   BRAD ZUKOWSKI           28    M NKEN :23.62
       AGE GROUP: 30-34
1   DAVID BRUGGER           34    M DOWN :26.28
2   TIM RYAN                31    M ERIE :28.37
3   JOSH DENNE              30    M ESPY :34.38
       AGE GROUP: 35-39
1   RONALD JACOBS           36    M SEW  :24.85
2   FRANK CICCO             39    M BUTL :25.55
3   ADAM BARON              37    M GRBG :25.62
4   ROSS MONROE             36    M CUMB :28.46
       AGE GROUP: 40-44
1   BRUCE ZIEGLER           41    M BUTL :24.51
2   KENT RAFFERTY           41    M SEW  :24.91
3   MARK WAGNER             40    M SH   :27.49
4   DON KIMBLE              40    M CUMB :29.34
5   TIM LONG                41    M HLBG :29.60
6   RANDY CAMPANA           40    M NKEN :30.14
7   JAMES ZAHN              40    M GCY  :31.84
8   MEL BOHINCE             42    M ESPY :32.33
9   DOUG HAGY               42    M GRBG :33.19
00  TOM NENNO               42    M ESPY :35.85
       AGE GROUP: 45-49
1   GARY MATYKO             47    M SH   :26.11
2   LEE GUSTAFSON           48    M HCY  :26.30
3   RON JOHNSTON            45    M HLBG :27.60
4   TOM HARALAM             47    M GCY  :30.46
    BARRY SHIELDS           47    M SH   SCR
       AGE GROUP: 50-54
1   DALE SIRINEK            54    M SEW  :27.64
2   BOB PESCATORE           51    M LIGV :34.65
       AGE GROUP: 55-59
1   BOB CASEY            55    M SH   :27.50
2   RICHARD ROSENZWEIG      59    M SH   :33.32
    RAY SCHRECKENGOST       56    M ERIE SCR
       AGE GROUP: 60-64
1   PAUL CASTRONOVO         61    M SEW  :29.53
2   WARREN WEBER            61    M ERIE :33.10
3   GLENN STEHLE            64    M SH   :34.98
       AGE GROUP: 65-69
1   AL PUHALLA              65    M CUMB :34.01
2   FRANK KUZMA             67    M ERIE :44.53
3   JACK CRIBBS             66    M GRBG :51.44
       AGE GROUP: 70-74
1   CHARLES HAWKINS         70    M GRBG :44.62
2   JACK CONRY              73    M NKEN :48.38
3   GEORGE PLUMBO           71    M NKEN :53.14
       AGE GROUP: 80-84
1   EMIL DAESCHNER          82    M ERIE :53.58
2   BEDE HINES              81    M HLBG :58.39

--------------------
EV #7 M/F 200YD BACKSTROKE
--------------------

                     FEMALE RESULTS:
					 
       AGE GROUP: 30-34
1   KIM GREGOROWICZ         30    F GRBG 2:55.65
       AGE GROUP: 35-39
1   JONI VANDERBILT         38    F SH   3:21.01
       AGE GROUP: 40-44
1   LAURIE ROBINSON         43    F CUMB 2:42.32
2   CHERI RAMBISH           43    F ERIE 3:07.58
3   MELISSA SHAW            42    F NKEN 3:20.56
4   DONNA BROWN             40    F CUMB 3:38.05
       AGE GROUP: 45-49
1   SOLVEIG GRUBER          48    F CUMB 3:27.88
2   VICKI DILL              47    F SEW  3:44.78
3   KATHY HOLTER            48    F SH   4:18.55
       AGE GROUP: 60-64
1   SUE WEBER               60    F ERIE 4:43.75
       AGE GROUP: 70-74
1   PEG MENGES              73    F CUMB 4:22.66
2   PHYL CHARNES            71    F HCY  4:40.67
3   BETTY SCHULTE           74    F GRBG 5:19.52
       AGE GROUP: 75-79
1   BETTY ROBINSON          77    F CUMB 5:05.38
2   BETTY PRYCL             78    F GRBG 6:05.25

                       MALE RESULTS:
					   
       AGE GROUP: 18-19
1   AARON BELL              19    M SH   2:05.37
       AGE GROUP: 20-24
1   MIKE KELTON             23    M SEW  2:13.39
       AGE GROUP: 35-39
1   MARK KUCHERER           38    M CLFD 2:54.78
       AGE GROUP: 40-44
1   BRIAN HELD              43    M CUMB 3:01.00
       AGE GROUP: 45-49
1   STEVE LOVE              45    M GRBG 2:31.48
2   FRANK CLARK             46    M CUMB 3:08.16
       AGE GROUP: 50-54
1   ANDRE WEISBROD          50    M SEW  2:41.95
2   MARK BARNHART           53    M GRBG 3:14.73
       AGE GROUP: 55-59
1   BOB GARDNER             57    M CUMB 3:06.40
       AGE GROUP: 65-69
1   JIM LONGNECKER          67    M GCY  3:24.43
       AGE GROUP: 70-74
1   BEN PAMULA              70    M ERIE 4:33.39

--------------------
EV #8 M/F 50YD BREASTSTROKE
--------------------

                     FEMALE RESULTS:
					 
       AGE GROUP: 20-24
1   AUTUMN SMITH            21    F SH   :40.76
2   CHRISTIE CHAPMAN         22    F NKEN :41.95
       AGE GROUP: 25-29
1   SHAUNA ZUKOWSKI         29    F NKEN :38.40
2   LAURIE SHOEMAKER        25    F ESPY :41.14
3   LESLIE BRODNICK         25    F SH   :44.39
       AGE GROUP: 30-34
1   MELANIE VARNER          33    F BDFD :37.18
2   JENNIFER LONG           34    F HLBG :39.31
3   CAROL IDE               33    F SH   :39.72
4   WYNNE EVERETT           30    F NKEN :43.15
       AGE GROUP: 35-39
1   TINA YANDE              35    F HLBG :39.26
2   ANNE KELLY              38    F SH   :40.54
3   SUE JEFFRIES            39    F NKEN :42.13
       AGE GROUP: 40-44
1   NANCY GORINSKI          44    F GRBG :37.09
2   LAURIE ROBINSON         43    F CUMB :37.77
3   KIM PHILLIPS            41    F LIGV :47.22
       AGE GROUP: 45-49
1   KATHLEEN ALTER          49    F NKEN :46.72
2   KATHY HOLTER            48    F SH   :56.97
3   EMMYLOU NOEL            46    F GYST 1:01.14
       AGE GROUP: 50-54
1   KATHY SCHRECKENGOST     51    F ERIE :47.95
       AGE GROUP: 55-59
1   MARIANNE DECARO         57    F GRBG :57.27
       AGE GROUP: 60-64
1   ELAINE KUZMA            62    F ERIE 1:20.16
       AGE GROUP: 65-69
1   CARRIE PLUMBO           68    F NKEN 1:15.98
       AGE GROUP: 70-74
1   PEG MENGES              73    F CUMB 1:04.89
2   BETTY SCHULTE           74    F GRBG 1:12.04
       AGE GROUP: 75-79
1   BETTY PRYCL             78    F GRBG 1:10.27
2   BETTY ROBINSON          77    F CUMB 1:14.46
3   LOUISE CARROLL          75    F GRBG 1:20.66

                       MALE RESULTS:
					   
       AGE GROUP: 30-34
1   BRAD SLUSS              32    M NKEN :33.71
2   JOSH DENNE              30    M ESPY :43.74
       AGE GROUP: 35-39
1   RONALD JACOBS           36    M SEW  :32.28
2   BRIAN HASSLINGER        35    M CUMB :38.46
3   FRANCOIS DARY           36    M LIGV :40.30
       AGE GROUP: 40-44
1   MARK WAGNER             40    M SH   :33.05
2   DON KIMBLE              40    M CUMB :41.48
       AGE GROUP: 45-49
1   GARY ABBATE             45    M HCY  :33.56
2   STEVE LOVE              45    M GRBG :36.86
3   RON JOHNSTON            45    M HLBG :41.46
       AGE GROUP: 50-54
1   GREG BELL               51    M SH   :36.40
2   MARK BARNHART           53    M GRBG :40.13
3   BOB PESCATORE           51    M LIGV :44.35
       AGE GROUP: 55-59
1   RAY SCHRECKENGOST       56    M ERIE 1:11.96
       AGE GROUP: 60-64
1   PAUL CASTRONOVO         61    M SEW  :41.49
2   BILL SACHSE             64    M BDFD :57.73
       AGE GROUP: 65-69
1   CHET HEARN              67    M ERIE :44.31
2   JACK CRIBBS             66    M GRBG 1:16.48
       AGE GROUP: 70-74
1   JACK CONRY              73    M NKEN :57.34
2   GEORGE PLUMBO           71    M NKEN 1:06.67
       AGE GROUP: 75-79
1   MORRIS SHRATTER         75    M SH   :44.75
       AGE GROUP: 80-84
1   EMIL DAESCHNER          82    M ERIE :58.43

--------------------
EV #9 M/F 200YD INDIVIDUAL MEDLEY
--------------------

                     FEMALE RESULTS:
					 
       AGE GROUP: 30-34
1   TRICIA RAINES            30    F SH   2:45.22
2   KIM GREGOROWICZ         30    F GRBG 2:53.19
       AGE GROUP: 35-39
1   TINA YANDE              35    F HLBG 2:50.56
       AGE GROUP: 40-44
1   ROSANNA SIKORA          44    F CUMB 2:47.69
2   CHERI RAMBISH           43    F ERIE 3:08.64
3   MELISSA SHAW            42    F NKEN 3:10.48
4   DONNA BROWN             40    F CUMB 3:29.22
       AGE GROUP: 45-49
1   VICKI DILL              47    F SEW  3:40.44
       AGE GROUP: 50-54
1   KATHLEEN NAGY KEMP       50    F GRBG 3:34.67
2   KATHY SCHRECKENGOST     51    F ERIE 3:44.19
       AGE GROUP: 60-64
1   ELAINE KUZMA            62    F ERIE 5:29.15
2   PAT HART           62    F GRBG 6:25.09

                       MALE RESULTS:
					   
       AGE GROUP: 30-34
1   TIM RYAN                31    M ERIE 2:30.35
       AGE GROUP: 35-39
1   RONALD JACOBS           36    M SEW  2:29.00
2   MARK KUCHERER           38    M CLFD 2:54.06
       AGE GROUP: 40-44
1   DAVE GORMAN             40    M HLBG 2:46.61
    SCOTT BURLESON          43    M CUMB SCR
       AGE GROUP: 45-49
1   GARY MATYKO             47    M SH   2:20.08
2   LEE GUSTAFSON           48    M HCY  2:33.81
3   GARY ABBATE             45    M HCY  2:44.80
4   RON JOHNSTON            45    M HLBG 3:00.62
5   FRANK CLARK             46    M CUMB 3:06.69
       AGE GROUP: 50-54
1   DALE SIRINEK            54    M SEW  2:56.00
       AGE GROUP: 55-59
1   BOB GARDNER             57    M CUMB 3:06.64
       AGE GROUP: 70-74
1   BEN PAMULA              70    M ERIE 5:13.19

--------------------
EV #10 M/F 25YD BUTTERFLY
--------------------

                     FEMALE RESULTS:
					 
       AGE GROUP: 25-29
1   SHAUNA ZUKOWSKI         29    F NKEN :15.23
2   LESLIE BRODNICK         25    F SH   :20.50
       AGE GROUP: 30-34
1   KIM GREGOROWICZ         30    F GRBG :15.49
2   WYNNE EVERETT           30    F NKEN :17.65
       AGE GROUP: 35-39
1   SUE JEFFRIES            39    F NKEN :16.69
2   JONI VANDERBILT         38    F SH   :17.41
    JULIA GANE              35    F LIGV SCR
       AGE GROUP: 40-44
1   NANCY GORINSKI          44    F GRBG :15.37
2   CHERI RAMBISH           43    F ERIE :17.00
    PAM NENNO               42    F ESPY SCR
       AGE GROUP: 45-49
1   SOLVEIG GRUBER          48    F CUMB :18.12
2   KATHY HOLTER            48    F SH   :31.04
       AGE GROUP: 55-59
1   MARTHA WILCOX           55    F BDFD :29.66
    AMY WORKMAN             58    F CUMB SCR
       AGE GROUP: 60-64
1   SUE WEBER               60    F ERIE :24.58
2   CHAR ST.AMAND       62    F CUMB :27.20
       AGE GROUP: 65-69
1   ALICE SLUSS             68    F NKEN :18.96
       AGE GROUP: 70-74
1   BETTY SCHULTE           74    F GRBG :35.75
       AGE GROUP: 75-79
1   BETTY ROBINSON          77    F CUMB :29.83
       AGE GROUP: 65-69
    SALLY MARTIN            69    F SH   SCR
	
                       MALE RESULTS:
					   
       AGE GROUP: 20-24
1   MIKE KELTON             23    M SEW  :11.22
       AGE GROUP: 25-29
1   BRAD ZUKOWSKI           28    M NKEN :11.79
       AGE GROUP: 30-34
1   BRAD SLUSS              32    M NKEN :12.53
       AGE GROUP: 35-39
1   ADAM BARON              37    M GRBG :12.92
2   FRANCOIS DARY           36    M LIGV :17.48
       AGE GROUP: 40-44
1   KENT RAFFERTY           41    M SEW  :12.57
2   BOB JENNER              44    M SH   :15.05
       AGE GROUP: 45-49
1   GREG TOWER              46    M ERIE :15.34
       AGE GROUP: 50-54
1   GREG BELL               51    M SH   :13.74
       AGE GROUP: 55-59
1   KEN KANTROWITZ          59    M SH   :15.88
       AGE GROUP: 60-64
1   WARREN WEBER            61    M ERIE :20.08
2   GLENN STEHLE            64    M SH   :20.64
3   BILL SACHSE             64    M BDFD :22.34
       AGE GROUP: 65-69
1   JIM LONGNECKER          67    M GCY  :16.68
2   AL PUHALLA              65    M CUMB :19.05
       AGE GROUP: 70-74
1   CHARLES HAWKINS         70    M GRBG :27.55

--------------------
EV #12 M/F 500YD FREESTYLE
--------------------

                     FEMALE RESULTS:
					 
       AGE GROUP: 20-24
1   AUTUMN SMITH            21    F SH   7:04.78
       AGE GROUP: 30-34
1   CAROL IDE               33    F SH   6:16.30
2   TRICIA RAINES            30    F SH   6:27.03
3   JENNIFER LONG           34    F HLBG 6:31.30
       AGE GROUP: 35-39
1   JONI VANDERBILT         38    F SH   7:16.44
       AGE GROUP: 40-44
1   ROSANNA SIKORA          44    F CUMB 6:29.27
2   MELISSA SHAW            42    F NKEN 7:57.89
3   CHERI RAMBISH           43    F ERIE 7:59.36
4   NANCY GORINSKI          44    F GRBG 8:07.92
       AGE GROUP: 45-49
1   SOLVEIG GRUBER          48    F CUMB 7:29.65
2   VICKI DILL              47    F SEW  8:22.65
3   KATHLEEN ALTER          49    F NKEN 9:15.22
       AGE GROUP: 50-54
1   KATHLEEN NAGY KEMP       50    F GRBG 9:31.30

                       MALE RESULTS:
					   
       AGE GROUP: 30-34
1   TIM RYAN                31    M ERIE 5:52.12
2   DAVID BRUGGER           34    M DOWN 6:41.50
       AGE GROUP: 35-39
1   MARK KUCHERER           38    M CLFD 6:29.69
2   BRIAN HASSLINGER        35    M CUMB 6:30.13
3   ROSS MONROE             36    M CUMB 6:34.16
       AGE GROUP: 40-44
1   KENT RAFFERTY           41    M SEW  5:40.60
2   DAVE GORMAN             40    M HLBG 6:00.20
3   BRIAN HELD              43    M CUMB 7:07.64
4   RANDY CAMPANA           40    M NKEN 7:26.49
       AGE GROUP: 45-49
1   STEVE LOVE              45    M GRBG 6:07.73
2   GREG TOWER              46    M ERIE 7:04.51
       AGE GROUP: 50-54
1   ANDRE WEISBROD          50    M SEW  6:50.39
2   DALE SIRINEK            54    M SEW  6:51.73
3   MARK BARNHART           53    M GRBG 7:48.83
       AGE GROUP: 55-59
1   KEN KANTROWITZ          59    M SH   9:44.35
       AGE GROUP: 60-64
1   PAUL CASTRONOVO         61    M SEW  7:13.24
2   WARREN WEBER            61    M ERIE 9:48.19
       AGE GROUP: 65-69
1   CHET HEARN              67    M ERIE 7:40.94
2   JIM LONGNECKER          67    M GCY  8:03.78

";
print	"<center>",   
        a({-href=>$frpanel},h4('Return')),
	"</center>",
	$q->end_html;
exit;












