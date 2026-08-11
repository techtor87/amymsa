#!/usr/bin/perl

# template
# for final results 
# 

use CGI qw(:standard);
$q = new CGI;
$script = 'hlbg.pl';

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

HOLLIDAYSBURG YMCA MASTERS SWIMMING MEET
MARCH 5, 2000
--------------------
EV #1 M/F 200YD MEDLEY RELAY
--------------------

FEMALE RESULTS:

AGE GROUP: 100+
1   SOUTHHILLS A            127   F SHY  2:14.77
           Carol Ide 33 F, Anne Tilley 34 F
           Joni VanderBilt 38 F, Nikki Clifford 22 F
AGE GROUP: 140+
1   CUMBERLAND B            165   F CUMB 2:33.21
           Rebecca Manger 30 F, Solveig Gruber 48 F
           Donna Brown 40 F, Rosanna Sikora 44 F
		   
MALE RESULTS:

1   HOLLIDAYSBURG A         176   M HLBG 2:12.47
           Dave Gorman 40 M, Don Fagan 44 M,
           Frank Hartye 51 M, James Bowlware 40 M
AGE GROUP: 220+
1   CUMBERLAND A            225   M CUMB 2:42.99
           Rob Gardner 58 M, Bill Workman 58 M
           Brian Held 43 M, Al Puhalla 66 M
2   ERIE YMCA A             226   M ERIE 2:44.15
           Frank Kuzma 67 M, Chet Hearn 67 M,
           Tim Ryan 31 M, Warren Weber 61 M
		   
--------------------
EV #2 M/F 100YD FREESTYLE
--------------------

FEMALE RESULTS:

AGE GROUP: 20-24
1   NIKKI CLIFFORD          22    F SHY  :56.44
AGE GROUP: 25-29
1   HEIDI SOLDNER           27    F HLBG 1:17.87
AGE GROUP: 30-34
1   MELANIE VARNER          33    F BDFD 1:01.59
2   CAROL IDE               33    F SHY  1:04.23
3   REBECCA MANGER          30    F CUMB 1:05.53
4   ANNE TILLEY             34    F SHY  1:07.01
5   CHERYL KINNEY           34    F AACM 1:37.54
AGE GROUP: 35-39
1   TINA YANDE              35    F HLBG 1:09.91
2   JONI VANDERBILT         38    F SHY  1:13.29
AGE GROUP: 40-44
1   JANE SHEFFIELD          41    F HLBG 1:06.95
2   WENDY MAZZINI           44    F MCKP 1:07.78
3   THERESA HOOD            41    F SHY  1:21.40
4   DONNA BROWN             40    F CUMB 1:24.65
    MELISSA SHAW            42    F NKEN SCR
AGE GROUP: 45-49
1   SOLVEIG GRUBER          48    F CUMB 1:14.93
2   RANA EVANOFF            45    F ERIE 1:27.01
3   GAYE DOMSIC             47    F ERIE 1:48.01
AGE GROUP: 50-54
1   KATHLEEN NAGY KEMP      50    F GRBG 1:19.50
AGE GROUP: 55-59
1   AMY WORKMAN             58    F CUMB 1:27.88
2   MARTHA WILCOX           55    F BDFD 1:49.52
    MARIANNE DECARO         56    F GRBG SCR
AGE GROUP: 60-64
1   ELAINE KUZMA            62    F ERIE 2:01.50
2   PATRICIA HART           62    F GRBG 2:27.16
    CHARLENE ST.AMAND       62    F CUMB SCR
AGE GROUP: 75-79
1   BETTY PRYCL             78    F GRBG 1:52.56
2   BETTY ROBINSON          77    F CUMB 2:10.62

MALE RESULTS:

AGE GROUP: 18-19
1   NEIL GIOIOSA            19    M HLBG 1:13.12
AGE GROUP: 25-29
1   KEVIN MACINA            26    M ESPY 1:01.64
AGE GROUP: 30-34
    BRAD SLUSS              32    M NKEN SCR
AGE GROUP: 35-39
1   ROSS MONROE             36    M CUMB 1:02.69
2   BART GARLICK            38    M LH   1:02.74
AGE GROUP: 40-44
1   DAVE GORMAN             40    M HLBG 1:01.35
2   JAMES BOWLWARE          40    M HLBG 1:05.80
3   RANDY CAMPANA           40    M NKEN 1:08.15
4   JAMES ZAHN              40    M GRCY 1:09.79
5   DON FAGAN               44    M HLBG 1:09.96
6   TIM LONG                42    M HLBG 1:11.22
7   GREG LILLY              44    M JNST 1:15.26
AGE GROUP: 45-49
1   RON JOHNSTON            45    M HLBG 1:01.19
2   TOM SAGINAK             45    M GRCY 1:04.49
    ALAN SILLIKER           49    M BDFD SCR
AGE GROUP: 50-54
1   FRANK HARTYE            51    M HLBG :54.60
AGE GROUP: 55-59
1   ROB GARDNER             58    M CUMB 1:12.21
2   BILL WORKMAN            58    M CUMB 1:37.26
AGE GROUP: 60-64
1   ADIE STEVENS            63    M SHY  1:13.66
AGE GROUP: 65-69
1   CHET HEARN              67    M ERIE 1:12.16
2   AL PUHALLA              66    M CUMB 1:19.43
3   JACK CRIBBS             66    M GRBG 2:04.64
AGE GROUP: 70-74
1   OLIVER GOODMAN          71    M LH   1:38.32
2   CHARLES HAWKINS         70    M GRBG 1:47.65
3   JACK CONRY              73    M NKEN 1:49.71
AGE GROUP: 80-84
1   BEDE HINES              81    M HLBG 2:16.82

--------------------
EV #3 M/F 200YD BUTTERFLY
--------------------

FEMALE RESULTS:

AGE GROUP: 40-44
1   ROSANNA SIKORA          44    F CUMB 2:59.91

MALE RESULTS:

AGE GROUP: 30-34
1   TIM RYAN                31    M ERIE 2:26.96
AGE GROUP: 35-39
1   MARK KUCHERER           38    M CLFD 2:56.39
AGE GROUP: 40-44
1   MARK WAGNER             40    M SHY  2:27.60
2   BRIAN HELD              43    M CUMB 3:19.49
AGE GROUP: 45-49
1   GREG TOWER              46    M ERIE 3:34.60
AGE GROUP: 50-54
1   MARK BARNHART           53    M GRBG 3:22.66
AGE GROUP: 60-64
1   BILL SACHSE             64    M BDFD 5:32.46
AGE GROUP: 65-69
1   FRANK KUZMA             67    M ERIE 6:04.67

--------------------
EV #4 M/F 25YD BACKSTROKE
--------------------

FEMALE RESULTS:

AGE GROUP: 20-24
    AUTUMN SMITH            21    F SHY  SCR
AGE GROUP: 25-29
1   SHANNON WINKLEBLECH     26    F MCKP :20.00
2   ALEOTA BOOKER           25    F MCKP :20.36
AGE GROUP: 30-34
1   CAROL IDE               33    F SHY  :18.91
2   WYNNE EVERETT           30    F NKEN :20.31
AGE GROUP: 35-39
1   JONI VANDERBILT         38    F SHY  :21.65
AGE GROUP: 40-44
1   LAURIE ROBINSON         43    F CUMB :16.09
2   NANCY GORINSKI          44    F GRBG :16.19
3   THERESA HOOD            41    F SHY  :22.86
4   BIRDIE HULLEY           41    F ERIE :28.78
AGE GROUP: 45-49
1   KATHLEEN ALTER          49    F NKEN :18.31
2   RANA EVANOFF            45    F ERIE :19.94
3   KATHY HOLTER            48    F SHY  :27.67
4   GAYE DOMSIC             47    F ERIE :28.95
    THERESA LETKIEWICZ      45    F ERIE SCR
AGE GROUP: 55-59
1   AMY WORKMAN             58    F CUMB :23.01
2   MARTHA WILCOX           55    F BDFD :29.15
AGE GROUP: 60-64
1   PATRICIA HART           62    F GRBG :34.84
    CHARLENE ST.AMAND       62    F CUMB SCR
    SUE WEBER               60    F ERIE SCR
AGE GROUP: 65-69
1   SHEILA GILDEA           69    F HLBG :26.19
2   CARRIE PLUMBO           68    F NKEN :29.00
AGE GROUP: 75-79
1   BETTY ROBINSON          77    F CUMB :28.21
2   BETTY PRYCL             78    F GRBG :36.37

MALE RESULTS:

AGE GROUP: 20-24
1   IAN DAVIS               23    M ERIE :16.33
AGE GROUP: 40-44
1   JAMES ZAHN              40    M GRCY :17.95
2   RANDY CAMPANA           40    M NKEN :18.79
AGE GROUP: 45-49
1   STEVE MUTHLER           48    M LH   :15.22
AGE GROUP: 50-54
1   GREG BELL               51    M SHY  :16.17
AGE GROUP: 60-64
1   WARREN WEBER            61    M ERIE :23.61
AGE GROUP: 65-69
1   FRANK KUZMA             67    M ERIE :23.04
2   JACK CRIBBS             66    M GRBG :27.50
AGE GROUP: 70-74
1   CHARLES HAWKINS         70    M GRBG :28.18
AGE GROUP: 80-84
1   BEDE HINES              81    M HLBG :39.17

--------------------
EV #5 M/F 100YD BREASTSTROKE
--------------------

FEMALE RESULTS:

AGE GROUP: 20-24
1   NIKKI CLIFFORD          22    F SHY  1:14.82
AGE GROUP: 25-29
1   HEIDI SOLDNER           27    F HLBG 1:39.93
AGE GROUP: 30-34
1   ANNE TILLEY             34    F SHY  1:20.54
2   MELANIE VARNER          33    F BDFD 1:22.20
3   JENNIFER LONG           34    F HLBG 1:23.01
4   REBECCA MANGER          30    F CUMB 1:23.97
5   WYNNE EVERETT           30    F NKEN 1:34.52
AGE GROUP: 35-39
1   TINA YANDE              35    F HLBG 1:20.42
AGE GROUP: 40-44
1   NANCY GORINSKI          44    F GRBG 1:18.49
2   LAURIE ROBINSON         43    F CUMB 1:20.82
3   BIRDIE HULLEY           41    F ERIE 2:14.91
    MELISSA SHAW            42    F NKEN SCR
AGE GROUP: 45-49
1   RANA EVANOFF            45    F ERIE 1:36.30
2   KATHY HOLTER            48    F SHY  2:00.78
    THERESA LETKIEWICZ      45    F ERIE SCR
AGE GROUP: 50-54
1   KATHLEEN NAGY KEMP      50    F GRBG 1:37.15
AGE GROUP: 55-59
    MARIANNE DECARO         56    F GRBG SCR
AGE GROUP: 60-64
1   ELAINE KUZMA            62    F ERIE 2:44.59
AGE GROUP: 65-69
1   CARRIE PLUMBO           68    F NKEN 2:51.90

MALE RESULTS:

AGE GROUP: 20-24
1   IAN DAVIS               23    M ERIE 1:17.14
AGE GROUP: 25-29
    KEVIN MACINA            26    M ESPY DQ
AGE GROUP: 30-34
    BRAD SLUSS              32    M NKEN SCR
AGE GROUP: 35-39
1   ROSS MONROE             36    M CUMB 1:20.90
AGE GROUP: 40-44
1   MARK WAGNER             40    M SHY  1:09.41
2   LOREN HERSHBERGER       43    M HLBG 1:13.58
3   DON FAGAN               44    M HLBG 1:27.81
AGE GROUP: 45-49
    ALAN SILLIKER           49    M BDFD SCR
AGE GROUP: 50-54
1   GREG BELL               51    M SHY  1:23.56
AGE GROUP: 55-59
1   ROB GARDNER             58    M CUMB 1:35.88
2   BILL WORKMAN            58    M CUMB 1:45.81
AGE GROUP: 60-64
1   BILL SACHSE             64    M BDFD 2:17.19
AGE GROUP: 65-69
1   CHET HEARN              67    M ERIE 1:31.99
2   AL PUHALLA              66    M CUMB 1:55.74
AGE GROUP: 70-74
1   JACK CONRY              73    M NKEN 2:25.55

--------------------
EV #6 M/F 50YD FREESTYLE
--------------------

FEMALE RESULTS:

AGE GROUP: 25-29
1   ALEOTA BOOKER           25    F MCKP :34.04
2   HEIDI SOLDNER           27    F HLBG :35.46
AGE GROUP: 30-34
1   MELANIE VARNER          33    F BDFD :27.29
2   CAROL IDE               33    F SHY  :28.23
3   REBECCA MANGER          30    F CUMB :29.71
4   JENNIFER LONG           34    F HLBG :30.33
5   CHERYL KINNEY           34    F AACM :44.86
AGE GROUP: 35-39
1   JONI VANDERBILT         38    F SHY  :33.03
AGE GROUP: 40-44
1   NANCY GORINSKI          44    F GRBG :29.91
2   ROSANNA SIKORA          44    F CUMB :31.49
3   THERESA HOOD            41    F SHY  :32.62
4   DONNA BROWN             40    F CUMB :34.91
5   BIRDIE HULLEY           41    F ERIE :54.91
AGE GROUP: 45-49
1   SOLVEIG GRUBER          48    F CUMB :33.63
2   KATHLEEN ALTER          49    F NKEN :34.48
3   GAYE DOMSIC             47    F ERIE :46.99
    THERESA LETKIEWICZ      45    F ERIE SCR
AGE GROUP: 55-59
1   AMY WORKMAN             58    F CUMB :37.71
2   MARTHA WILCOX           55    F BDFD :48.61
AGE GROUP: 60-64
1   PATRICIA HART           62    F GRBG 1:07.39
    SUE WEBER               60    F ERIE SCR
    CHARLENE ST.AMAND       62    F CUMB SCR
AGE GROUP: 75-79
1   BETTY PRYCL             78    F GRBG :51.40

MALE RESULTS:

AGE GROUP: 18-19
1   NEIL GIOIOSA            19    M HLBG :30.20
AGE GROUP: 20-24
1   IAN DAVIS               23    M ERIE :28.37
AGE GROUP: 25-29
1   KEVIN MACINA            26    M ESPY :28.82
AGE GROUP: 35-39
1   BART GARLICK            38    M LH   :27.49
AGE GROUP: 40-44
1   JAMES BOWLWARE          40    M HLBG :29.17
2   TIM LONG                42    M HLBG :29.50
3   JAMES ZAHN              40    M GRCY :29.55
4   RANDY CAMPANA           40    M NKEN :30.30
5   DON FAGAN               44    M HLBG :30.97
6   BRIAN HELD              43    M CUMB :31.34
7   GREG LILLY              44    M JNST :33.45
AGE GROUP: 45-49
1   STEVE MUTHLER           48    M LH   :26.42
2   RON JOHNSTON            45    M HLBG :27.81
3   GREG TOWER              46    M ERIE :29.85
    TOM SAGINAK             45    M GRCY SCR
    ALAN SILLIKER           49    M BDFD SCR
AGE GROUP: 50-54
1   MARK BARNHART           53    M GRBG :36.15
AGE GROUP: 55-59
1   BILL WORKMAN            58    M CUMB :44.71
AGE GROUP: 60-64
1   ADIE STEVENS            63    M SHY  :32.77
2   WARREN WEBER            61    M ERIE :33.11
AGE GROUP: 65-69
1   AL PUHALLA              66    M CUMB :33.89
2   FRANK KUZMA             67    M ERIE :43.70
3   JACK CRIBBS             66    M GRBG :52.36
AGE GROUP: 70-74
1   OLIVER GOODMAN          71    M LH   :40.15
2   CHARLES HAWKINS         70    M GRBG :45.09
3   JACK CONRY              73    M NKEN :48.14
4   GEORGE PLUMBO           71    M NKEN :53.42
AGE GROUP: 80-84
1   BEDE HINES              81    M HLBG :59.77

--------------------
EV #7 M/F 200YD BACKSTROKE
--------------------

FEMALE RESULTS:

AGE GROUP: 25-29
1   SHANNON WINKLEBLECH     26    F MCKP 3:48.65
AGE GROUP: 40-44
1   LAURIE ROBINSON         43    F CUMB 2:36.50
2   ROSANNA SIKORA          44    F CUMB 2:52.90
3   DONNA BROWN             40    F CUMB 3:39.15
AGE GROUP: 45-49
1   KATHY HOLTER            48    F SHY  4:14.07
AGE GROUP: 65-69
1   CARRIE PLUMBO           68    F NKEN 5:23.58
AGE GROUP: 75-79
1   BETTY ROBINSON          77    F CUMB 5:10.53

MALE RESULTS:

AGE GROUP: 30-34
1   TIM RYAN                31    M ERIE 2:31.36
AGE GROUP: 35-39
1   MARK KUCHERER           38    M CLFD 2:45.11
AGE GROUP: 40-44
1   MARK WAGNER             40    M SHY  2:34.32
AGE GROUP: 45-49
1   GREG TOWER              46    M ERIE 3:11.99
AGE GROUP: 50-54
1   MARK BARNHART           53    M GRBG 3:11.17
AGE GROUP: 55-59
1   ROB GARDNER             58    M CUMB 3:03.41
AGE GROUP: 65-69
1   CHET HEARN              67    M ERIE 3:10.69

--------------------
EV #8 M/F 50YD BREASTSTROKE
--------------------

FEMALE RESULTS:

AGE GROUP: 25-29
1   ALEOTA BOOKER           25    F MCKP :44.37
2   HEIDI SOLDNER           27    F HLBG :46.66
AGE GROUP: 30-34
1   MELANIE VARNER          33    F BDFD :36.02
2   ANNE TILLEY             34    F SHY  :37.12
3   JENNIFER LONG           34    F HLBG :38.55
4   REBECCA MANGER          30    F CUMB :39.16
5   WYNNE EVERETT           30    F NKEN :43.28
AGE GROUP: 35-39
1   TINA YANDE              35    F HLBG :37.33
AGE GROUP: 40-44
1   NANCY GORINSKI          44    F GRBG :36.63
2   ROSANNA SIKORA          44    F CUMB :41.92
3   BIRDIE HULLEY           41    F ERIE :56.73
AGE GROUP: 45-49
1   RANA EVANOFF            45    F ERIE :43.10
2   SOLVEIG GRUBER          48    F CUMB :43.51
3   KATHLEEN ALTER          49    F NKEN :44.45
4   GAYE DOMSIC             47    F ERIE :57.41
    KATHY HOLTER            48    F SHY  SCR
    THERESA LETKIEWICZ      45    F ERIE SCR
AGE GROUP: 50-54
1   KATHLEEN NAGY KEMP      50    F GRBG :41.89
AGE GROUP: 55-59
1   AMY WORKMAN             58    F CUMB :53.68
    MARIANNE DECARO         56    F GRBG SCR
AGE GROUP: 60-64
1   ELAINE KUZMA            62    F ERIE 1:16.35
2   PATRICIA HART           62    F GRBG 1:39.58
    SUE WEBER               60    F ERIE SCR
AGE GROUP: 65-69
1   SHEILA GILDEA           69    F HLBG :58.41
2   CARRIE PLUMBO           68    F NKEN 1:17.77
AGE GROUP: 75-79
1   BETTY PRYCL             78    F GRBG 1:08.07

MALE RESULTS:

AGE GROUP: 20-24
1   IAN DAVIS               23    M ERIE :34.74
AGE GROUP: 25-29
1   KEVIN MACINA            26    M ESPY :40.99
AGE GROUP: 35-39
1   BART GARLICK            38    M LH   :33.61
2   ROSS MONROE             36    M CUMB :36.42
AGE GROUP: 40-44
1   LOREN HERSHBERGER       43    M HLBG :32.19
2   MARK WAGNER             40    M SHY  :32.30
3   DON FAGAN               44    M HLBG :38.59
4   BRIAN HELD              43    M CUMB :38.75
    JAMES ZAHN              40    M GRCY DQ
AGE GROUP: 45-49
1   RON JOHNSTON            45    M HLBG :40.76
    STEVE MUTHLER           48    M LH   SCR
AGE GROUP: 50-54
1   GREG BELL               51    M SHY  :36.85
AGE GROUP: 60-64
1   BILL SACHSE             64    M BDFD :58.14
2   WARREN WEBER            61    M ERIE 1:02.34
AGE GROUP: 65-69
1   CHET HEARN              67    M ERIE :42.48
2   AL PUHALLA              66    M CUMB :48.22
3   JACK CRIBBS             66    M GRBG 1:12.09
AGE GROUP: 70-74
1   OLIVER GOODMAN          71    M LH   :48.37
2   JACK CONRY              73    M NKEN :58.32
3   GEORGE PLUMBO           71    M NKEN 1:14.11

--------------------
EV #9 M/F 200YD INDIVIDUAL MEDLEY
--------------------

FEMALE RESULTS:

AGE GROUP: 20-24
1   NIKKI CLIFFORD          22    F SHY  2:17.93
AGE GROUP: 25-29
1   SHANNON WINKLEBLECH     26    F MCKP 3:54.65
AGE GROUP: 35-39
1   TINA YANDE              35    F HLBG 2:45.85
2   JONI VANDERBILT         38    F SHY  3:04.81
AGE GROUP: 40-44
1   LAURIE ROBINSON         43    F CUMB 2:39.30
2   DONNA BROWN             40    F CUMB 3:31.69
    WENDY MAZZINI           44    F MCKP DQ
    MELISSA SHAW            42    F NKEN SCR
AGE GROUP: 45-49
1   SOLVEIG GRUBER          48    F CUMB 3:14.35
AGE GROUP: 60-64
1   ELAINE KUZMA            62    F ERIE 5:34.69

MALE RESULTS:

AGE GROUP: 30-34
    TIM RYAN                31    M ERIE DQ
AGE GROUP: 35-39
1   MARK KUCHERER           38    M CLFD 2:43.57
AGE GROUP: 40-44
1   DAVE GORMAN             40    M HLBG 2:47.86
2   BRIAN HELD              43    M CUMB 2:59.19
3   GREG LILLY              44    M JNST 3:12.62
AGE GROUP: 45-49
1   RON JOHNSTON            45    M HLBG 2:54.89
AGE GROUP: 50-54
1   MARK BARNHART           53    M GRBG 3:09.60
AGE GROUP: 55-59
1   ROB GARDNER             58    M CUMB 3:06.39
2   BILL WORKMAN            58    M CUMB 3:59.98
AGE GROUP: 65-69
1   FRANK KUZMA             67    M ERIE 5:13.29

--------------------
EV #10 M/F 25YD BUTTERFLY
--------------------

FEMALE RESULTS:

AGE GROUP: 20-24
    AUTUMN SMITH            21    F SHY  SCR
AGE GROUP: 25-29
1   ALEOTA BOOKER           25    F MCKP :17.89
AGE GROUP: 30-34
1   WYNNE EVERETT           30    F NKEN :17.93
2   CHERYL KINNEY           34    F AACM :25.41
AGE GROUP: 35-39
1   NADINE DELOZIER         37    F HLBG :16.89
AGE GROUP: 40-44
1   WENDY MAZZINI           44    F MCKP :15.65
AGE GROUP: 45-49
1   KATHLEEN ALTER          49    F NKEN :15.91
AGE GROUP: 50-54
1   KATHLEEN NAGY KEMP      50    F GRBG :16.35
AGE GROUP: 55-59
1   MARTHA WILCOX           55    F BDFD :29.16
AGE GROUP: 60-64
    SUE WEBER               60    F ERIE SCR
    CHARLENE ST.AMAND       62    F CUMB SCR
AGE GROUP: 65-69
1   SHEILA GILDEA           69    F HLBG :31.83
AGE GROUP: 75-79
1   BETTY ROBINSON          77    F CUMB :29.70

MALE RESULTS:

AGE GROUP: 30-34
    BRAD SLUSS              32    M NKEN SCR
AGE GROUP: 35-39
1   BART GARLICK            38    M LH   :13.37
AGE GROUP: 45-49
1   RON JOHNSTON            45    M HLBG :15.69
    STEVE MUTHLER           48    M LH   SCR
AGE GROUP: 50-54
1   GREG BELL               51    M SHY  :14.20
AGE GROUP: 60-64
1   WARREN WEBER            61    M ERIE :20.61
2   BILL SACHSE             64    M BDFD :23.57
AGE GROUP: 70-74
1   CHARLES HAWKINS         70    M GRBG :28.39
AGE GROUP: 80-84
1   BEDE HINES              81    M HLBG :33.27

--------------------
EV #11 MIXED 200YD FREESTYLE RELAY
--------------------

AGE GROUP: 180+
1   CUMBERLAND A            199   X CUMB 2:08.64
           Laurie Robinson 43 F, Al Puhalla 66 M
           Rob Gardner 58 M, Rebecca Manger 30 F
AGE GROUP: 140+
1   ERIE YMCA A             157   X ERIE 2:37.49
           Birdie Hulley 41 F, Ian Davis 23 M
           Rana Evanoff 45 F, Greg Tower 46 M
AGE GROUP: 220+
1   ERIE YMCA B             237   X ERIE 3:08.39
           Elaine Kuzma 62 F, Gaye Domsic 47 F
           Warren Weber 61 M, Frank Kuzma 67 M
		   
--------------------
EV #12 M/F 500YD FREESTYLE
--------------------

FEMALE RESULTS:

AGE GROUP: 20-24
    NIKKI CLIFFORD          22    F SHY  SCR
AGE GROUP: 25-29
1   SHANNON WINKLEBLECH     26    F MCKP 9:02.34
AGE GROUP: 30-34
1   JENNIFER LONG           34    F HLBG 6:30.79
2   CHERYL KINNEY           34    F AACM 10:25.19
    CAROL IDE               33    F SHY  SCR
    ANNE TILLEY             34    F SHY  SCR
AGE GROUP: 40-44
1   WENDY MAZZINI           44    F MCKP 6:59.63
    MELISSA SHAW            42    F NKEN SCR
AGE GROUP: 55-59
    MARIANNE DECARO         56    F GRBG SCR
	
MALE RESULTS:

AGE GROUP: 30-34
1   TIM RYAN                31    M ERIE 5:45.49
AGE GROUP: 35-39
1   MARK KUCHERER           38    M CLFD 6:19.41
2   ROSS MONROE             36    M CUMB 6:37.62
AGE GROUP: 40-44
1   DAVE GORMAN             40    M HLBG 6:03.95
2   RANDY CAMPANA           40    M NKEN 7:09.23
3   JAMES BOWLWARE          40    M HLBG 7:52.53
    GREG LILLY              44    M JNST SCR
AGE GROUP: 45-49
1   GREG TOWER              46    M ERIE 6:54.69
    TOM SAGINAK             45    M GRCY SCR
AGE GROUP: 50-54
1   FRANK HARTYE            51    M HLBG 5:44.82

";
print	"<center>",   
        a({-href=>$frpanel},h4('Return')),
	"</center>",
	$q->end_html;
exit;












