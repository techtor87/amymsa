#!/usr/bin/perl

# bdfd.pl
# 

use CGI qw(:standard);
$q = new CGI;
$script = 'bdfd.pl';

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

BRADFORD MASTERS SWIMMEET 2000
2/6/00
--------------------
EV #1 M/F 200YD FREESTYLE RELAY
--------------------

FEMALE RESULTS:
AGE GROUP:  180
1   ERIE C                  206   F ERIE 3:15.60

MALE RESULTS:
AGE GROUP:  220
1   ERIE A                  220   M ERIE 2:15.89
AGE GROUP:  260
1   ERIE B                  293   M ERIE 3:21.04

--------------------
EV #2 M/F 100YD INDIVIDUAL MEDLEY
--------------------

FEMALE RESULTS:
AGE GROUP: 30-34
1   MELANIE VARNER          33    F BDFD 1:12.41
2   CAROL IDE               33    F SH   1:15.74
3   WYNNE EVERETT           30    F NKEN 1:22.55
AGE GROUP: 35-39
1   JONI VANDERBILT         38    F SH   1:27.61
AGE GROUP: 40-44
1   CHERI RAMBISH           43    F ERIE 1:25.70
2   MELISSA SHAW            42    F NKEN 1:26.97
AGE GROUP: 45-49
1   RANA EVANOFF            45    F ERIE 1:34.36
2   MARTHA YOUNG            45    F JMST 1:48.92
AGE GROUP: 55-59
1   MARTHA WILCOX           55    F BDFD 2:14.09
AGE GROUP: 60-64
1   ELAINE KUZMA            62    F ERIE 2:29.75

MALE RESULTS:
AGE GROUP: 20-24
1   IAN DAVIS               23    M ERIE 1:15.10
AGE GROUP: 30-34
1   BRIAN EDMINSTER         30    M BDFD 1:00.95
2   DAN CONFER              30    M BDFD 1:01.32
AGE GROUP: 35-39
1   DAVE CONFER             38    M BDFD 1:10.49
AGE GROUP: 45-49
1   BILL LAWRENCE           47    M MDVL 1:11.50
2   ALAN SILLIKER           49    M BDFD 1:17.69
3   FRED EVANOFF            46    M ERIE 1:20.73
4   DAVID YOUNG             47    M JMST 1:29.94
AGE GROUP: 50-54
1   TOM MANN                51    M JMST 1:13.62
AGE GROUP: 55-59
1   PAT MADDEN              59    M SH   1:29.92
AGE GROUP: 60-64
1   BILL RADACK             62    M JMST 1:17.49
AGE GROUP: 65-69
1   FRANK KUZMA             67    M ERIE 2:19.90
AGE GROUP: 70-74
1   GUS DIEHL               70    M BDFD 1:31.43
2   BEN PAMULA              70    M ERIE 2:14.35

--------------------
EV #3 M/F 200YD BREASTSTROKE
--------------------

FEMALE RESULTS:
AGE GROUP: 20-24
1   CHRISTIE CHAPMAN        22    F NKEN 3:26.63
AGE GROUP: 45-49
1   RANA EVANOFF            45    F ERIE 3:31.10
2   KATHY HOLTER            48    F SH   4:12.67
AGE GROUP: 60-64
1   ELAINE KUZMA            62    F ERIE 6:10.10

MALE RESULTS:
AGE GROUP: 20-24
1   IAN DAVIS               23    M ERIE 3:07.85
AGE GROUP: 30-34
1   TIM RYAN                31    M ERIE 2:57.37
AGE GROUP: 35-39
1   MARK KUCHERER           38    M CLFD 3:16.35
AGE GROUP: 45-49
1   GREG TOWER              46    M ERIE 3:39.15
AGE GROUP: 50-54
1   TOM ZELEHOSKI           50    M BDFD 3:39.44
AGE GROUP: 60-64
1   BILL SACHSE             63    M BDFD 4:50.00
AGE GROUP: 65-69
1   CHET HEARN              67    M ERIE 3:22.75
AGE GROUP: 70-74
1   BEN PAMULA              70    M ERIE 5:42.99
AGE GROUP: 80-84
1   EMIL DAESCHNER          82    M ERIE 5:01.77

--------------------
EV #4 M/F 50YD BUTTERFLY
--------------------

FEMALE RESULTS:
AGE GROUP: 20-24
1   CHRISTIE CHAPMAN        22    F NKEN :44.90
AGE GROUP: 30-34
1   MELANIE VARNER          33    F BDFD :32.00
2   CAROL IDE               33    F SH   :34.05
AGE GROUP: 35-39
1   JEAN ZARGER             37    F CORY :30.85
2   JONI VANDERBILT         38    F SH   :39.77
AGE GROUP: 40-44
1   CHERI RAMBISH           43    F ERIE :37.03
2   MELISSA SHAW            42    F NKEN :38.82
3   ANGELA SORG             44    F BDFD :53.60
AGE GROUP: 45-49
1   KATHLEEN ALTER          49    F NKEN :37.44
2   RANA EVANOFF            45    F ERIE :42.05
3   MARTHA YOUNG            45    F JMST :50.90
AGE GROUP: 60-64
1   ELAINE KUZMA            62    F ERIE 1:18.50

MALE RESULTS:
AGE GROUP: 30-34
1   DAN CONFER              30    M BDFD :26.33
AGE GROUP: 35-39
1   DAVE CONFER             38    M BDFD :28.66
AGE GROUP: 45-49
1   STEVE MUTHLER           48    M LKHV :28.34
2   BILL LAWRENCE           47    M MDVL :32.33
3   ALAN SILLIKER           49    M BDFD :34.40
AGE GROUP: 50-54
1   TOM MANN                51    M JMST :31.67
AGE GROUP: 60-64
1   GLENN STEHLE            64    M SH   :44.90
2   WARREN WEBER            61    M ERIE :49.68
3   BILL SACHSE             63    M BDFD :54.20
AGE GROUP: 65-69
1   FRANK KUZMA             67    M ERIE 1:26.94

--------------------
EV #5 M/F 100YD BACKSTROKE
--------------------

FEMALE RESULTS:
AGE GROUP: 30-34
1   WYNNE EVERETT           30    F NKEN 1:30.83
AGE GROUP: 40-44
1   CHERI RAMBISH           43    F ERIE 1:28.04
AGE GROUP: 45-49
1   KATHY HOLTER            48    F SH   2:04.90
AGE GROUP: 60-64
1   ELAINE KUZMA            62    F ERIE 2:35.90
AGE GROUP: 70-74
1   JUDY YOUNG              73    F JMST 1:56.79

MALE RESULTS:
AGE GROUP: 30-34
1   BRIAN EDMINSTER         30    M BDFD 1:08.34
AGE GROUP: 45-49
1   DAVID YOUNG             47    M JMST 1:24.55
2   GREG TOWER              46    M ERIE 1:24.76
3   ALAN SILLIKER           49    M BDFD 1:24.92
AGE GROUP: 55-59
1   PAT MADDEN              59    M SH   1:39.94
AGE GROUP: 60-64
1   BILL RADACK             62    M JMST 1:21.78
AGE GROUP: 65-69
1   FRANK KUZMA             67    M ERIE 2:07.15
2   JACK CRIBBS             66    M GRBG 2:16.21
AGE GROUP: 70-74
1   GUS DIEHL               70    M BDFD 1:34.35
2   BEN PAMULA              70    M ERIE 1:56.30
3   CHARLES HAWKINS         70    M GRBG 2:09.78

--------------------
EV #6 M/F 25YD FREESTYLE
--------------------

FEMALE RESULTS:
AGE GROUP: 30-34
1   MELANIE VARNER          33    F BDFD :12.50
2   CAROL IDE               33    F SH   :13.56
AGE GROUP: 40-44
1   MICHELLE MCMURTRIE      41    F BDFD :14.07
2   ANGELA SORG             44    F BDFD :18.84
3   BIRDIE HULLEY           41    F ERIE :22.50
AGE GROUP: 45-49
1   KATHLEEN ALTER          49    F NKEN :15.70
2   KAREN BENJAMIN          45    F BDFD :16.00
3   RANA EVANOFF            45    F ERIE :17.20
4   MARTHA YOUNG            45    F JMST :18.96
5   KATHY HOLTER            48    F SH   :23.91
AGE GROUP: 55-59
1   MARTHA WILCOX           55    F BDFD :21.18
AGE GROUP: 60-64
1   SUE WEBER               60    F ERIE :18.33
AGE GROUP: 70-74
1   JUDY YOUNG              73    F JMST :20.16
2   RITA DIEHL              70    F BDFD :25.54

MALE RESULTS:
AGE GROUP: 30-34
1   DAN CONFER              30    M BDFD :10.73
AGE GROUP: 35-39
1   DAVE CONFER             38    M BDFD :11.65
AGE GROUP: 45-49
1   BILL LAWRENCE           47    M MDVL :12.24
2   FRED EVANOFF            46    M ERIE :12.98
AGE GROUP: 50-54
1   TOM MANN                51    M JMST :12.85
2   TOM ZELEHOSKI           50    M BDFD :13.94
3   DAVE PASCALE            50    M BDFD :21.45
AGE GROUP: 60-64
1   BILL RADACK             62    M JMST :13.19
2   WARREN WEBER            61    M ERIE :14.12
3   GLENN STEHLE            64    M SH   :14.44
AGE GROUP: 65-69
1   CHET HEARN              67    M ERIE :15.22
2   JACK CRIBBS             66    M GRBG :22.78
AGE GROUP: 70-74
1   GUS DIEHL               70    M BDFD :12.60
2   BERNIE KISIEL           74    M ERIE :19.86
3   CHARLES HAWKINS         70    M GRBG :21.37
AGE GROUP: 80-84
1   EMIL DAESCHNER          82    M ERIE :23.26

--------------------
EV #7 M/F 100YD BUTTERFLY
--------------------

FEMALE RESULTS:
AGE GROUP: 20-24
1   CHRISTIE CHAPMAN        22    F NKEN 1:48.69
AGE GROUP: 40-44
1   MELISSA SHAW            42    F NKEN 1:32.10
2   CHERI RAMBISH           43    F ERIE 1:33.91

MALE RESULTS:
AGE GROUP: 30-34
1   DAN CONFER              30    M BDFD 1:01.36
2   BRIAN EDMINSTER         30    M BDFD 1:04.96
3   TIM RYAN                31    M ERIE 1:08.44
AGE GROUP: 35-39
1   DAVE CONFER             38    M BDFD 1:09.54
2   MARK KUCHERER           38    M CLFD 1:10.60
AGE GROUP: 45-49
1   GREG TOWER              46    M ERIE 1:33.56
AGE GROUP: 55-59
1   PAT MADDEN              59    M SH   1:37.89
AGE GROUP: 60-64
1   BILL SACHSE             63    M BDFD 2:16.44

--------------------
EV #8 M/F 50YD BACKSTROKE
--------------------

FEMALE RESULTS:
AGE GROUP: 30-34
1   WYNNE EVERETT           30    F NKEN :42.15
AGE GROUP: 35-39
1   JONI VANDERBILT         38    F SH   :46.28
AGE GROUP: 40-44
1   BIRDIE HULLEY           41    F ERIE 1:06.05
AGE GROUP: 45-49
1   KATHLEEN ALTER          49    F NKEN :43.06
2   MARTHA YOUNG            45    F JMST :53.57
3   KATHY HOLTER            48    F SH   :58.99
AGE GROUP: 55-59
1   MARTHA WILCOX           55    F BDFD 1:01.66
AGE GROUP: 60-64
1   SUE WEBER               60    F ERIE :56.23
AGE GROUP: 70-74
1   JUDY YOUNG              73    F JMST :52.32
2   RITA DIEHL              70    F BDFD 1:25.25
AGE GROUP: 75-79
1   BETTY PRYCL             78    F GRBG 1:21.78

MALE RESULTS:
AGE GROUP: 20-24
1   IAN DAVIS               23    M ERIE :37.10
AGE GROUP: 45-49
1   STEVE MUTHLER           48    M LKHV :33.12
2   BILL LAWRENCE           47    M MDVL :36.19
3   FRED EVANOFF            46    M ERIE :37.15
4   DAVID YOUNG             47    M JMST :37.22
5   ALAN SILLIKER           49    M BDFD :39.63
AGE GROUP: 55-59
1   PAT MADDEN              59    M SH   :46.13
AGE GROUP: 60-64
1   BILL RADACK             62    M JMST :35.18
AGE GROUP: 65-69
1   FRANK KUZMA             67    M ERIE :53.72
2   JACK CRIBBS             66    M GRBG 1:01.06
AGE GROUP: 70-74
1   GUS DIEHL               70    M BDFD :41.49
2   BEN PAMULA              70    M ERIE :53.09
3   BERNIE KISIEL           74    M ERIE :56.60
4   CHARLES HAWKINS         70    M GRBG :59.73
AGE GROUP: 80-84
1   EMIL DAESCHNER          82    M ERIE 1:00.59

--------------------
EV #9 M/F 200YD FREESTYLE
--------------------

FEMALE RESULTS:
AGE GROUP: 30-34
1   CAROL IDE               33    F SH   2:24.23
AGE GROUP: 35-39
1   JONI VANDERBILT         38    F SH   2:42.13
AGE GROUP: 60-64
1   SUE WEBER               60    F ERIE 3:50.03
AGE GROUP: 70-74
1   JUDY YOUNG              73    F JMST 3:45.82
2   RITA DIEHL              70    F BDFD 5:10.98
AGE GROUP: 75-79
1   BETTY PRYCL             78    F GRBG 4:38.59

MALE RESULTS:
AGE GROUP: 20-24
1   IAN DAVIS               23    M ERIE 3:11.50
AGE GROUP: 30-34
1   TIM RYAN                31    M ERIE 2:09.71
AGE GROUP: 35-39
1   MARK KUCHERER           38    M CLFD 2:26.68
AGE GROUP: 45-49
1   STEVE MUTHLER           48    M LKHV 2:08.99
2   DAVID YOUNG             47    M JMST 2:50.00
3   FRED EVANOFF            46    M ERIE 2:52.31
AGE GROUP: 50-54
1   TOM ZELEHOSKI           50    M BDFD 2:52.73
AGE GROUP: 60-64
1   WARREN WEBER            61    M ERIE 3:33.39
AGE GROUP: 65-69
1   CHET HEARN              67    M ERIE 2:48.10

--------------------
EV #10 M/F 25YD BREASTSTROKE
--------------------

FEMALE RESULTS:
AGE GROUP: 20-24
1   CHRISTIE CHAPMAN        22    F NKEN :25.74
AGE GROUP: 30-34
1   MELANIE VARNER          33    F BDFD :16.82
2   WYNNE EVERETT           30    F NKEN :19.20
AGE GROUP: 40-44
1   MICHELLE MCMURTRIE      41    F BDFD :20.53
2   BIRDIE HULLEY           41    F ERIE :26.48
AGE GROUP: 45-49
1   KATHLEEN ALTER          49    F NKEN :20.71
2   KAREN BENJAMIN          45    F BDFD :29.57
AGE GROUP: 55-59
1   MARTHA WILCOX           55    F BDFD :33.90
AGE GROUP: 60-64
1   SUE WEBER               60    F ERIE :23.63
AGE GROUP: 70-74
1   RITA DIEHL              70    F BDFD :36.49

MALE RESULTS:
AGE GROUP: 30-34
1   BRIAN EDMINSTER         30    M BDFD :14.03
AGE GROUP: 50-54
1   TOM MANN                51    M JMST :15.41
2   TOM ZELEHOSKI           50    M BDFD :18.40
AGE GROUP: 60-64
1   BILL SACHSE             63    M BDFD :25.31
2   WARREN WEBER            61    M ERIE :27.31
AGE GROUP: 65-69
1   CHET HEARN              67    M ERIE :18.87
2   JACK CRIBBS             66    M GRBG :31.70
AGE GROUP: 70-74
1   CHARLES HAWKINS         70    M GRBG :30.90
AGE GROUP: 80-84
1   EMIL DAESCHNER          82    M ERIE :24.95

--------------------
EV #11 MIXED 200YD MEDLEY RELAY
--------------------

AGE GROUP:  140
1   BRADFORD A              142   X BDFD 2:06.28
AGE GROUP:  180
1   ERIE AA                 197   X ERIE 3:03.76

--------------------
EV #12 M/F 400YD INDIVIDUAL MEDLEY
--------------------

FEMALE RESULTS:
AGE GROUP: 40-44
1   MELISSA SHAW            42    F NKEN 7:00.90
AGE GROUP: 75-79
1   BETTY PRYCL             78    F GRBG 12:05.78

MALE RESULTS:
AGE GROUP: 30-34
1   TIM RYAN                31    M ERIE 5:17.05
AGE GROUP: 35-39
1   MARK KUCHERER           38    M CLFD 5:55.49
AGE GROUP: 45-49
1   STEVE MUTHLER           48    M LKHV 5:49.30
2   GREG TOWER              46    M ERIE 7:05.20

";
print	"<center>",   
        a({-href=>$frpanel},h4('Return')),
	"</center>",
	$q->end_html;
exit;












