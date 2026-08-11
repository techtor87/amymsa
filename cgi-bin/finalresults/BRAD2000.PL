#!/usr/bin/perl 

# brad2000.pl
# Template for final results 
# 

use CGI qw(:standard);
$q = new CGI;

# HTML VARIABLES
$color = '../../gifiles/green.gif';
$title = 'Bradford YMCA Meet';
$frpanel = 'frpanel.pl';

# BEGIN HTML
print	$q->header(),
	"<body background = $color>",
	$q->start_html(-title=>$title),
	$q->center,
        a({-href=>$frpanel},h4('Return')),
        hr;     
print   pre,
        b,
        "
BRADFORD YMCA
SUNDAY, FEBRUARY 4, 2001

--------------------
EV #1 M/F 200YD MEDLEY RELAY
--------------------

FEMALE RESULTS:
AGE GROUP:  180
1   ERIE D                  190   F ERIE 3:06.73
  KATHY SCHRECKENGOST  52F, RANA EVANOFF  46F, MAUREEN DWYER  50F, BIRDIE HULLEY  42F
    ERIE E                  195   F ERIE SCR
  BARB HALMI  52F, MAUREEN DWYER  50F, JAN SWENY  47F, SUE TOWER  46F

MALE RESULTS:
AGE GROUP:  140
1   ERIE C                  162   M ERIE 2:12.53
  GARY BROTHERSON  46M, CHARLIE DAILEY  43M, GREG PHILLIPS  41M, TIM RYAN  32M
AGE GROUP:  220
1   ERIE B                  228   M ERIE 2:52.70
  FRANK KUZMA  68M, RAY BUYCE  61M, JOHN DAUBER  52M, FRED EVANOFF  47M
AGE GROUP:  260
1   ERIE A                  269   M ERIE 3:35.37
  EMIL DAESCHNER  83M, BEN PAMULA  71M, GREG TOWER  47M, FRANK KUZMA  68M

--------------------
EV #2 M/F 100YD FREESTYLE
--------------------

FEMALE RESULTS:
AGE GROUP: 30-34
1   MELANIE VARNER            34  F BDFD 1:00.53
2   CAROL IDE                 34  F SHY  1:03.18
3   AINEE MCKNIGHT            32  F GROV 1:14.68
    ANNE MICHE LYONS          30  F ESPY SCR
AGE GROUP: 35-39
1   JANE GREGG                39  F GROV 1:15.33
AGE GROUP: 40-44
1   GRACE BOJARSKI            40  F GE   1:08.47
2   BIRDIE HULLEY             42  F ERIE 1:57.34
AGE GROUP: 45-49
1   RANA EVANOFF              46  F ERIE 1:31.42
2   KATHY HOLTER              49  F SHY  1:50.75
    SUE TOWER                 46  F ERIE SCR
    SHIRLEY MAKUTA            47  F AVY  SCR
    JAN SWENY                 47  F ERIE SCR
AGE GROUP: 50-54
1   KATHY SCHRECKENGOST       52  F ERIE 1:23.20
2   MAUREEN DWYER             50  F ERIE 1:28.40
3   BARB HALMI                52  F ERIE 1:44.55
AGE GROUP: 55-59
1   MARTHA WILCOX             56  F BDFD 1:52.50
AGE GROUP: 65-69
1   ALICE SLUSS               69  F AVY  1:36.34
AGE GROUP: 75-79
1   BETTY PRYCL               79  F GRBG 1:58.26

MALE RESULTS:
AGE GROUP: 20-24
    MIKE KELTON               24  M SEWY SCR
AGE GROUP: 30-34
1   CHRIS OSKIN               31  M ESPY :53.73
2   BRIAN EDMISTER            31  M BDFD :54.36
3   DAN CONFER                31  M BDFD :55.99
4   TIM RYAN                  32  M ERIE 1:03.05
5   MIKE LUKACH               30  M CORY 1:39.35
    BRAD SLUSS                33  M AVY  SCR
    MIKE HIGGINS              30  M BDFD SCR
AGE GROUP: 40-44
1   CHARLIE DAILEY            43  M ERIE :55.71
2   GREG PHILLIPS             41  M ERIE :59.36
3   JAMES ZAHN                41  M GROV 1:09.55
    BUD BRAZINSKI             41  M BDFD SCR
AGE GROUP: 45-49
1   STEVE MUTHLER             49  M LHY  :59.42
2   GARY BROTHERSON           46  M ERIE 1:02.78
3   GREG TOWER                47  M ERIE 1:05.47
AGE GROUP: 50-54
1   JOHN DAUBER               52  M ERIE 1:13.91
2   TOM ZELEHOSKI             51  M BDFD 1:15.85
3   DAN HARKLESS              51  M CORY 1:16.59
4   DAN ANDRUS                52  M GRBG 1:16.95
AGE GROUP: 55-59
1   DALE SIRINEK              55  M SEWY 1:04.70
AGE GROUP: 60-64
1   RAY BUYCE                 61  M ERIE 1:25.80
    BILL RADACK               63  M JMST SCR
AGE GROUP: 65-69
1   JIM LONGNECKER            68  M GROV 1:10.07
AGE GROUP: 70-74
1   GUS DIEHL                 71  M BDFD 1:16.31
2   STAN PRAZER               72  M GE   1:34.10
3   OLIVER GOODMAN            71  M LHY  1:37.55
AGE GROUP: 75-79
1   BILL HOGENMILLER          77  M GE   1:29.19

--------------------
EV #3 M/F 200YD BUTTERFLY
--------------------

FEMALE RESULTS:
AGE GROUP: 30-34
1   CAROL IDE                 34  F SHY  3:16.02
AGE GROUP: 45-49
1   NANCY GORINSKI            45  F GRBG 2:53.80
AGE GROUP: 50-54
1   KATHLEEN ALTER            50  F NKEN 4:02.80
2   KATHY SCHRECKENGOST       52  F ERIE 4:22.98

MALE RESULTS:
AGE GROUP: 45-49
1   BILL LAWRENCE             48  M MDVL 3:00.25
AGE GROUP: 50-54
1   ALAN SILLIKER             50  M BDFD 3:13.28

--------------------
EV #4 M/F 25YD BACKSTROKE
--------------------

FEMALE RESULTS:
AGE GROUP: 20-24
1   JAMIE BUCHANAN            20  F GROV :22.51
AGE GROUP: 30-34
1   AINEE MCKNIGHT            32  F GROV :20.37
AGE GROUP: 35-39
1   JANE GREGG                39  F GROV :18.61
AGE GROUP: 40-44
1   JUDY BAKER                40  F BDFD :19.42
2   ANGELA SORG               44  F BDFD :21.79
3   BIRDIE HULLEY             42  F ERIE :25.30
AGE GROUP: 45-49
1   KATHY HOLTER              49  F SHY  :29.00
    SHIRLEY MAKUTA            47  F AVY  SCR
    THERESA LETKIEWICZ        46  F ERIE SCR
    KAREN PASCALE             45  F BDFD SCR
    JAN SWENY                 47  F ERIE SCR
AGE GROUP: 50-54
1   BARB HALMI                52  F ERIE :28.04
    DIANA BERNER              53  F GROV SCR
AGE GROUP: 55-59
1   MARTHA WILCOX             56  F BDFD :27.94
AGE GROUP: 60-64
1   ELAINE KUZMA              63  F ERIE :31.16
AGE GROUP: 65-69
1   ALICE SLUSS               69  F AVY  :23.57
AGE GROUP: 75-79
1   BETTY SCHULTE             75  F GRBG :34.08
2   BETTY PRYCL               79  F GRBG :35.90

MALE RESULTS:
AGE GROUP: 20-24
1   MIKE KELTON               24  M SEWY :26.57
AGE GROUP: 30-34
1   BRIAN EDMISTER            31  M BDFD :13.08
AGE GROUP: 40-44
1   JAMES ZAHN                41  M GROV :18.64
AGE GROUP: 50-54
1   TOM MANN                  52  M JMST :15.78
2   GREG BELL                 52  M SHY  :16.75
3   JOHN DAUBER               52  M ERIE :18.53
4   DAN HARKLESS              51  M CORY :19.97
    DAVE PASCALE              51  M BDFD SCR
AGE GROUP: 55-59
1   DALE SIRINEK              55  M SEWY :15.07
AGE GROUP: 60-64
1   RAY BUYCE                 61  M ERIE :19.72
    BILL RADACK               63  M JMST SCR
AGE GROUP: 65-69
1   JIM LONGNECKER            68  M GROV :17.70
2   FRANK KUZMA               68  M ERIE :23.45
AGE GROUP: 70-74
1   GUS DIEHL                 71  M BDFD :19.42
AGE GROUP: 80-84
1   EMIL DAESCHNER            83  M ERIE :29.19

--------------------
EV #5 M/F 100YD BREASTSTROKE
--------------------

FEMALE RESULTS:
AGE GROUP: 30-34
1   MELANIE VARNER            34  F BDFD 1:22.44
    ANNE MICHE LYONS          30  F ESPY SCR
AGE GROUP: 40-44
1   JUDY BAKER                40  F BDFD 1:33.62
2   BIRDIE HULLEY             42  F ERIE 2:04.76
AGE GROUP: 45-49
1   RANA EVANOFF              46  F ERIE 1:38.87
2   KATHY HOLTER              49  F SHY  2:01.31
    SUE TOWER                 46  F ERIE SCR
    THERESA LETKIEWICZ        46  F ERIE SCR
AGE GROUP: 50-54
1   MAUREEN DWYER             50  F ERIE 1:55.03
    DIANA BERNER              53  F GROV SCR
AGE GROUP: 60-64
1   ELAINE KUZMA              63  F ERIE 2:56.90
AGE GROUP: 75-79
1   BETTY SCHULTE             75  F GRBG 2:34.80

MALE RESULTS:
AGE GROUP: 25-29
1   GRANT MCKNIGHT            29  M GROV 1:12.74
AGE GROUP: 30-34
1   CHRIS OSKIN               31  M ESPY 1:09.33
    BRAD SLUSS                33  M AVY  SCR
    MIKE HIGGINS              30  M BDFD SCR
AGE GROUP: 35-39
    BILL POWERS               36  M ESPY SCR
AGE GROUP: 40-44
1   GREG PHILLIPS             41  M ERIE 1:17.25
    BUD BRAZINSKI             41  M BDFD SCR
AGE GROUP: 45-49
1   GARY BROTHERSON           46  M ERIE 1:18.78
2   STEVE MUTHLER             49  M LHY  1:19.25
3   GREG TOWER                47  M ERIE 1:39.93
AGE GROUP: 50-54
1   GREG BELL                 52  M SHY  1:28.42
2   JOHN DAUBER               52  M ERIE 1:33.42
3   DAN ANDRUS                52  M GRBG 1:34.61
4   DAN HARKLESS              51  M CORY 1:38.33
5   KEN FROMNECHT             51  M BDFD 1:55.27
AGE GROUP: 65-69
1   FRANK KUZMA               68  M ERIE 2:21.63
AGE GROUP: 70-74
1   STAN PRAZER               72  M GE   1:46.52
2   OLIVER GOODMAN            71  M LHY  1:58.87
3   BEN PAMULA                71  M ERIE 2:21.56
AGE GROUP: 80-84
1   EMIL DAESCHNER            83  M ERIE 2:15.12

--------------------
EV #6 M/F 50YD FREESTYLE
--------------------

FEMALE RESULTS:
AGE GROUP: 20-24
1   JAMIE BUCHANAN            20  F GROV :44.55
AGE GROUP: 30-34
1   MELANIE VARNER            34  F BDFD :27.03
2   CAROL IDE                 34  F SHY  :29.15
    ANNE MICHE LYONS          30  F ESPY SCR
AGE GROUP: 35-39
1   JANE GREGG                39  F GROV :30.93
AGE GROUP: 40-44
1   LINDA BAKER               43  F BDFD :30.34
2   GRACE BOJARSKI            40  F GE   :30.70
AGE GROUP: 45-49
0   NANCY GORINSKI            45  F GRBG :30.70
2   RANA EVANOFF              46  F ERIE :39.50
3   KATHY HOLTER              49  F SHY  :54.39
    THERESA LETKIEWICZ        46  F ERIE SCR
    SHIRLEY MAKUTA            47  F AVY  SCR
    JAN SWENY                 47  F ERIE SCR
AGE GROUP: 50-54
1   KATHLEEN ALTER            50  F NKEN :34.52
2   MAUREEN DWYER             50  F ERIE :39.62
3   BARB HALMI                52  F ERIE :47.70
    DIANA BERNER              53  F GROV SCR
AGE GROUP: 55-59
1   MARTHA WILCOX             56  F BDFD :49.13
AGE GROUP: 65-69
1   ALICE SLUSS               69  F AVY  :40.15
AGE GROUP: 75-79
1   BETTY PRYCL               79  F GRBG :52.03

MALE RESULTS:
AGE GROUP: 25-29
1   GRANT MCKNIGHT            29  M GROV :29.98
AGE GROUP: 30-34
1   DAN CONFER                31  M BDFD :23.92
2   BRIAN EDMISTER            31  M BDFD :24.09
3   CHRIS OSKIN               31  M ESPY :24.67
4   TIM RYAN                  32  M ERIE :28.60
5   MIKE LUKACH               30  M CORY :39.62
    MIKE HIGGINS              30  M BDFD SCR
AGE GROUP: 40-44
1   CHARLIE DAILEY            43  M ERIE :24.45
2   JAMES ZAHN                41  M GROV :29.95
    BUD BRAZINSKI             41  M BDFD SCR
AGE GROUP: 45-49
1   BILL LAWRENCE             48  M MDVL :26.90
2   FRED EVANOFF              47  M ERIE :28.35
AGE GROUP: 50-54
1   TOM ZELEHOSKI             51  M BDFD :31.30
2   ALAN SILLIKER             50  M BDFD :31.45
3   JOHN DAUBER               52  M ERIE :32.90
4   DAN HARKLESS              51  M CORY :34.00
AGE GROUP: 60-64
1   RAY BUYCE                 61  M ERIE :38.07
    BILL RADACK               63  M JMST SCR
AGE GROUP: 65-69
1   JIM LONGNECKER            68  M GROV :30.75
2   FRANK KUZMA               68  M ERIE :43.84
AGE GROUP: 70-74
1   GUS DIEHL                 71  M BDFD :31.83
2   OLIVER GOODMAN            71  M LHY  :41.25
AGE GROUP: 75-79
1   BILL HOGENMILLER          77  M GE   :37.03

--------------------
EV #7 M/F 200YD BACKSTROKE
--------------------

FEMALE RESULTS:
AGE GROUP: 30-34
1   CAROL IDE                 34  F SHY  3:02.85
2   AINEE MCKNIGHT            32  F GROV 3:20.80
AGE GROUP: 45-49
1   NANCY GORINSKI            45  F GRBG 2:47.83
    SUE TOWER                 46  F ERIE SCR
AGE GROUP: 50-54
1   KATHLEEN ALTER            50  F NKEN 3:40.04
2   KATHY SCHRECKENGOST       52  F ERIE 4:11.22
3   BARB HALMI                52  F ERIE 4:37.75
AGE GROUP: 75-79
1   BETTY SCHULTE             75  F GRBG 5:32.62

MALE RESULTS:
AGE GROUP: 30-34
1   BRIAN EDMISTER            31  M BDFD 2:21.00
2   TIM RYAN                  32  M ERIE 2:34.05
AGE GROUP: 45-49
1   STEVE MUTHLER             49  M LHY  2:31.89
AGE GROUP: 50-54
1   ALAN SILLIKER             50  M BDFD 3:14.40
2   KEN FROMNECHT             51  M BDFD 3:38.45
AGE GROUP: 70-74
1   GUS DIEHL                 71  M BDFD 3:27.85
2   BEN PAMULA                71  M ERIE 4:38.05

--------------------
EV #8 M/F 50YD BREASTSTROKE
--------------------

FEMALE RESULTS:
AGE GROUP: 20-24
1   JAMIE BUCHANAN            20  F GROV :57.32
AGE GROUP: 30-34
1   MELANIE VARNER            34  F BDFD :37.01
    ANNE MICHE LYONS          30  F ESPY SCR
AGE GROUP: 35-39
1   JEAN ZARGER               37  F CORY :41.15
AGE GROUP: 40-44
    LINDA BAKER               43  F BDFD SCR
    JUDY BAKER                40  F BDFD SCR
AGE GROUP: 45-49
1   RANA EVANOFF              46  F ERIE :46.00
    THERESA LETKIEWICZ        46  F ERIE SCR
AGE GROUP: 50-54
1   KATHY SCHRECKENGOST       52  F ERIE :47.77
2   MAUREEN DWYER             50  F ERIE :51.65
    DIANA BERNER              53  F GROV SCR
AGE GROUP: 75-79
1   BETTY PRYCL               79  F GRBG 1:08.62
2   BETTY SCHULTE             75  F GRBG 1:11.49

MALE RESULTS:
AGE GROUP: 25-29
1   GRANT MCKNIGHT            29  M GROV :32.09
AGE GROUP: 30-34
1   CHRIS OSKIN               31  M ESPY :31.13
2   DAN CONFER                31  M BDFD :33.03
    BRAD SLUSS                33  M AVY  SCR
AGE GROUP: 35-39
    BILL POWERS               36  M ESPY SCR
AGE GROUP: 40-44
1   GREG PHILLIPS             41  M ERIE :34.27
2   JAMES ZAHN                41  M GROV :39.35
    BUD BRAZINSKI             41  M BDFD SCR
AGE GROUP: 45-49
1   BILL LAWRENCE             48  M MDVL :33.90
2   GARY BROTHERSON           46  M ERIE :34.82
3   FRED EVANOFF              47  M ERIE :40.11
4   GREG TOWER                47  M ERIE :43.75
AGE GROUP: 50-54
1   TOM MANN                  52  M JMST :35.61
2   GREG BELL                 52  M SHY  :37.90
3   TOM ZELEHOSKI             51  M BDFD :45.44
AGE GROUP: 70-74
1   STAN PRAZER               72  M GE   :45.43
2   OLIVER GOODMAN            71  M LHY  :50.38
AGE GROUP: 75-79
1   BILL HOGENMILLER          77  M GE   :52.72
AGE GROUP: 80-84
1   EMIL DAESCHNER            83  M ERIE :56.47

--------------------
EV #9 M/F 200YD INDIVIDUAL MEDLEY
--------------------

FEMALE RESULTS:
AGE GROUP: 30-34
1   AINEE MCKNIGHT            32  F GROV 3:14.33
AGE GROUP: 40-44
1   GRACE BOJARSKI            40  F GE   2:56.40
    LINDA BAKER               43  F BDFD SCR
    JUDY BAKER                40  F BDFD SCR
AGE GROUP: 45-49
1   NANCY GORINSKI            45  F GRBG 2:45.87
AGE GROUP: 50-54
1   KATHLEEN ALTER            50  F NKEN 3:27.80

MALE RESULTS:
AGE GROUP: 20-24
    MIKE KELTON               24  M SEWY SCR
AGE GROUP: 30-34
1   TIM RYAN                  32  M ERIE 2:31.30
AGE GROUP: 35-39
    BILL POWERS               36  M ESPY SCR
AGE GROUP: 45-49
1   STEVE MUTHLER             49  M LHY  2:27.36
2   GREG TOWER                47  M ERIE 3:09.08
AGE GROUP: 50-54
1   ALAN SILLIKER             50  M BDFD 2:59.66
2   DAN ANDRUS                52  M GRBG 3:33.62
3   KEN FROMNECHT             51  M BDFD 3:56.80
AGE GROUP: 55-59
1   DALE SIRINEK              55  M SEWY 3:01.91
AGE GROUP: 65-69
1   JIM LONGNECKER            68  M GROV 3:14.68
AGE GROUP: 70-74
1   BEN PAMULA                71  M ERIE 5:08.89

--------------------
EV #10 M/F 25YD BUTTERFLY
--------------------

FEMALE RESULTS:
AGE GROUP: 35-39
1   JANE GREGG                39  F GROV :16.26
AGE GROUP: 40-44
1   GRACE BOJARSKI            40  F GE   :15.70
2   ANGELA SORG               44  F BDFD :21.01
    LINDA BAKER               43  F BDFD SCR
AGE GROUP: 45-49
1   KAREN PASCALE             45  F BDFD :24.70
    SUE TOWER                 46  F ERIE SCR
AGE GROUP: 55-59
1   MARTHA WILCOX             56  F BDFD :29.07
AGE GROUP: 60-64
1   ELAINE KUZMA              63  F ERIE :35.09
AGE GROUP: 65-69
1   ALICE SLUSS               69  F AVY  :20.64

MALE RESULTS:
AGE GROUP: 25-29
1   GRANT MCKNIGHT            29  M GROV :12.78
AGE GROUP: 30-34
1   DAN CONFER                31  M BDFD :11.80
    BRAD SLUSS                33  M AVY  SCR
    MIKE HIGGINS              30  M BDFD SCR
AGE GROUP: 40-44
1   GREG PHILLIPS             41  M ERIE :12.90
2   CHARLIE DAILEY            43  M ERIE :13.00
AGE GROUP: 45-49
1   GARY BROTHERSON           46  M ERIE :14.08
2   FRED EVANOFF              47  M ERIE :15.96
AGE GROUP: 50-54
1   TOM MANN                  52  M JMST :13.24
2   GREG BELL                 52  M SHY  :14.82
3   DAN ANDRUS                52  M GRBG :18.06
AGE GROUP: 60-64
1   RAY BUYCE                 61  M ERIE :22.19
    BILL RADACK               63  M JMST SCR
AGE GROUP: 70-74
1   STAN PRAZER               72  M GE   :17.15
2   BEN PAMULA                71  M ERIE :30.53
AGE GROUP: 75-79
1   BILL HOGENMILLER          77  M GE   :26.03
AGE GROUP: 80-84
1   EMIL DAESCHNER            83  M ERIE :29.50

--------------------
EV #11 MIXED 200YD FREESTYLE RELAY
--------------------

AGE GROUP:  140
1   ERIE I                  172   X ERIE 1:56.10
  CHARLIE DAILEY  43M, GREG PHILLIPS  41M, THERESA LETKIEWICZ  46F, BIRDIE HULLEY  42F
    GROVE CITY A            141   X GROV SCR
  JANE GREGG  39F, JIM ZAHN  41M, AIMEE MCKNIGHT  32F, GRANT MCKNIGHT  29M
AGE GROUP:  180
    ERIE H                  186   X ERIE SCR
  GREG TOWER  47M, FRED EVANOFF  47M, RANA EVANOFF  46F, SUE TOWER  46F
    ERIE J                  186   X ERIE SCR
  RAY BUYCE  61M, GARY BROTHERSON  46M, TIM RYAN  32M, JAN SWENY  47F
AGE GROUP:  220
1   ERIE G                  222   X ERIE 2:39.48
  FRANK KUZMA  68M, JOHN DAUBER  52M, KATHY SCHRECKENGOST  52F, MAUREEN DWYER  50F
AGE GROUP:  260
1   ERIE F                  269   X ERIE 3:26.42
  EMIL DAESCHNER  83M, BEN PAMULA  71M, ELAINE KUZMA  63F, BARB HALMI  52F

--------------------
EV #12 M/F 500YD FREESTYLE
--------------------

FEMALE RESULTS:
AGE GROUP: 40-44
1   BIRDIE HULLEY             42  F ERIE 11:31.55
AGE GROUP: 45-49
    JAN SWENY                 47  F ERIE SCR
AGE GROUP: 60-64
1   ELAINE KUZMA              63  F ERIE 12:06.47

MALE RESULTS:
AGE GROUP: 20-24
    MIKE KELTON               24  M SEWY SCR
AGE GROUP: 35-39
    BILL POWERS               36  M ESPY SCR
AGE GROUP: 40-44
    CHARLIE DAILEY            43  M ERIE SCR
AGE GROUP: 45-49
1   BILL LAWRENCE             48  M MDVL 6:34.69
2   FRED EVANOFF              47  M ERIE 8:15.56
AGE GROUP: 50-54
1   TOM MANN                  52  M JMST 7:58.05
2   TOM ZELEHOSKI             51  M BDFD 8:31.62
3   KEN FROMNECHT             51  M BDFD 8:40.37
AGE GROUP: 55-59
1   DALE SIRINEK              55  M SEWY 7:16.35
AGE GROUP: 65-69
1   FRANK KUZMA               68  M ERIE 11:04.50
";
print	hr,
        br,
        a({-href=>$frpanel},h4('Return')),
	$q->end_html;
exit;
