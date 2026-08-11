#!/usr/bin/perl

# highpoints.pl
# this is the template where we maintain Trophy's high points standing 
# 

use CGI qw(:standard);
$q = new CGI;
$script = 'highpoints.pl';

# HTML VARIABLES
$color = '../gifiles/green.gif';
$title = 'Amymsa Trophy\'s High Points Standing';
$amymsa = 'amymsa.pl';

# BEGIN HTML
print	$q->header(),
	"<body background = $color>",
	$q->start_html(-title=>$title),
	"<center>",
        a({-href=>$amymsa},h3('AMYMSA')),
        hr;     
print   pre,b,"

HIGH POINT TROPHY STATUS
February 24, 2000  
(Includes 1650 Mail-In Meet)

Female Age Group =  18 
 NAME                  Points
VALERIE HILTON            0  

Female Age Group =  20 
 NAME                  Points
AUTUMN SMITH              209
CHRISTIE CHAPMAN          156
LIZ MAKAROWSKI            73 
MICHELLE MOSHIER          50 
BECKY WYSOCKI             30 
NIKKI CLIFFORD            28 
KARI PALLATO              26 
DANIELLE TEMPLETON        21 
CAT WELCH                 20 
REBECCA WYSECKI           14 
CATHERINE WELCH           12 
RACHEL HARRIS             10 
DIANE HOGAN               0  
APRIL WINCHELL            0  

Female Age Group =  25 
 NAME                  Points
SHAUNA ZUKOWSKI           225
MARCY SENSENICH           143
LAURA BROCKENBROUGH       84 
AMY HUGHEY                79 
LAURIE SHOEMAKER          64 
LESLIE BRODNICK           53 
ROSE BITLER               45 
SHANNON WINKLEBLECH       28 
MARLYN JENSEN             25 
BECKY ROSS                22 
KELLY SCHRECKENGOST       15 
ALEATA BOOKER             13 
DIANE BROSIUS             13 
KELLY DOWLING             4  

Female Age Group =  30 
 NAME                  Points
CAROL IDE                 226
WYNNE EVERETT             175
MELANIE VARNER            133
TRICIA RAINES             97 
KELLI MCINTYRE            46 
JENNIFER LONG             41 
ANNE TILLEY               27 
JUNE CHANDLER-WHITE       25 
KIM GREGOROWICZ           24 
ARDITH RADEMACHER         15 
CHERYL KINNEY             14 
SUE HENZE                 0  

Female Age Group =  35 
 NAME                  Points
JONI VANDERBILT           173
TINA YANDE                125
GRACE BOJARSKI            80 
SUE JEFFRIES              71 
RENEE SIMON               65 
JULIA GANE                45 
ANNE KELLY                40 
JUDY BAKER                36 
JANE GREGG                28 
NADINE DELOZIER           28 
MICHELE CHERESON          28 
JEAN ZARGER               19 
MAR GALISZEWSKI           19 
DONNA TOROK               18 
BETH WALLENCH             16 
ELIZABETH CHAMBERLAIN     14 
LISA D'AMBROSIO           0  

Female Age Group =  40 
 NAME                  Points
NANCY GORINSKI            243
CHERI RAMBISH             195
MELISSA SHAW              113
ROSANNA SIKORA            91 
LAURIE ROBINSON           69 
LINDA BAKER               45 
PATTY BROWN               45 
GRETCHEN DONALDSON        44 
MELANIE FORSBERG          43 
WENDY MAZZINI             41 
DONNA BROWN               40 
BIRDIE HULLEY             25 
JANE SHEFFIELD            22 
ANGELA SORG               22 
KIM PHILLIPS              21 
KATHY ERLICHMAN           21 
REBECCA WOOLLEY           21 
CINDY MAGEE               19 
MICHELLE MCMURTRIE        19 
TERESA HOOD               16 
MAUREEN GAUL              14 
PAM NENNO                 12 
JANET MCDONOUGH           11 
LORI LAWRENCE             8  
JOCELYN MIZNER            0  

Female Age Group =  45 
 NAME                  Points
KATHLEEN ALTER            213
KATHY HOLTER              179
RANA EVANOFF              137
SOLVEIG GRUBER            115
MARTHA YOUNG              103
VICKI DILL                87 
MAUREEN DWYER             62 
GAYE DOMSIC               57 
THERESA LETKIEWICZ        41 
JAN SWENY                 30 
KAREN KAIGHIN             25 
SHERRY MASON              23 
PATTY RENNELS             22 
KAREN BENJAMIN            17 
EMMY LOU NOEL             13 
SHIRLEY MAKUTA            0  

Female Age Group =  50 
 NAME                  Points
KATHLEEN NAGY-KEMP        229
KATHY SCHRECKENGOST       183
BARB HALMI                44 
SUZANNE MERRYMAN          26 
ANNE HOTCHKISS            14 

Female Age Group =  55 
 NAME                  Points
MARIANNE DECARO           225
MARTHA WILCOX             174
JUDY SPAHR                105
AMY WORKMAN               33 
ELSIE SENSENICH           26 
BOBBIE BRADEN             7  

Female Age Group =  60 
 NAME                  Points
ELAINE KUZMA              276
PATRICIA HART             159
SUE WEBER                 132
MARYLEE MEDVE             61 
CHAR ST.AMAND             23 
SUSIE GOLDMAN             21 

Female Age Group =  65 
 NAME                  Points
CARRIE PLUMBO             138
SALLY MARTIN              134
ALICE SLUSS               124
JOYCE QUADRI              33 
JOANNE GAYLORD            20 
SHEILA GILDEA             12 

Female Age Group =  70 
 NAME                  Points
BETTY SCHULTE             201
PEG MENGES                145
RITA DIEHL                118
PHYL CHARNES              47 
JUDY YOUNG                33 

Female Age Group =  75 
 NAME                  Points
BETTY PRYCL               194
LOUISE CARROLL            54 
BETTY ROBINSON            54 
WILLA THOMAS              0  

Male Age Group =  18 
 NAME                  Points
DARIO KIS                 104
AARON BELL                70 

Male Age Group =  20 
 NAME                  Points
MIKE KELTON               126
MIKE KERN                 52 
JERRID WATSON             45 
IAN DAVIS                 35 
MATT SWENSSON             22 
DAVID BUCHER              7  
TIM DWYER                 5  

Male Age Group =  25 
 NAME                  Points
BRAD ZUKOWSKI             194
LARRY LABOWSKI            72 
KEVIN MACINA              46 
KURT MERSHIMER            36 
SHAWN WALSH               23 
MIKE BLACK                0  

Male Age Group =  30 
 NAME                  Points
TIM RYAN                  214
BRAD SLUSS                140
DAN CONFER                129
BRIAN EDMISTER            105
DAVID BRUGGER             72 
JOSH DENNE                57 
EVAN SMITH                54 
TOM MCDONALD              34 
BRIAN DOWLING             26 
CHARLES FELLER            11 
SHANE MCINTYRE            4  
BRIAN MOORE               0  
JOHN MIZNER               0  

Male Age Group =  35 
 NAME                  Points
MARK KUCHERER             225
RONALD JACOBS             210
ADAM BARON                106
DAVE CONFER               84 
GLENN BATTLE              80 
FRANK CICCO               76 
BART GARLICK              51 
WAYNE PARMENTER           49 
ROSS MONROE               47 
BRIAN HASSLINGER          47 
RICK STACHEL              46 
FRANCOIS DARY             34 
CARL GOLDMAN              26 
ARDALAN SADEGHI           17 
JEFF CHERESON             14 
DON EARDLEY               8  
BILL GLAS                 7  
MIKE ZARGER               5  
JACK MERINOR              5  
CLIFF WELSH               3  
STEVE MIZNER              0  

Male Age Group =  40 
 NAME                  Points
RANDY CAMPANA             85 
BRUCE ZIEGLER             76 
MARK WAGNER               70 
RICH ALEXANDER            66 
JOHN BROCKENBROUGH        61 
BRIAN HELD                53 
DENNIS JACK               51 
JAMES ZAHN                51 
DAVE GORMAN               45 
CHARLIE DAILEY            41 
DOUG HAGY                 41 
DANIEL FAGEN              37 
TIM BRESLIN               36 
BOB JENNER                34 
KENT RAFFERTY             33 
GREG LILLY                31 
JACK PARRILL              21 
DON KIMBLE                17 
LOREN HERSHBERGER         17 
RON MOROSKY               14 
RANDY WYMER               14 
JEFF LANG                 12 
TIM LONG                  10 
DALE WAGNER               10 
MIKE GAVIN                8  
STEVE LEACH               7  
TOM NENNO                 3  
DAN FERGUSON              1  
SCOTT BURLESON            1  
BOB LISS                  0  
TOM KOPLER                0  
MEL BOHNICE               0  
RICH ZARGER               0  

Male Age Group =  45 
 NAME                  Points
GREG TOWER                161
STEVE LOVE                161
STEVE MUTHLER             114
GARY MATYKO               95 
LEE GUSTAFSON             93 
JIM THORNTON              92 
DAVID YOUNG               79 
GARY ABBATE               76 
RON JOHNSTON              58 
FRED EVANOFF              56 
BILL LAWRENCE             49 
NED CAUGHEY               43 
DICK LYNN                 43 
ALAN SILLIKER             41 
GARY BROTHERSON           40 
TOM HARALAM               35 
JEFF DOWDELL              28 
FRANK CLARK               28 
CHRIS LAUGHREY            21 
STEVE STOCKSDALE          21 
FRANK BOYLE               17 
BARRY TUSCANO             14 
TOM SAGINAK               14 
RUDY VAZMINA              14 
BARRY SHIELDS             14 
RICK THAYER               12 
TED FORSBERG              11 
STEVE HALL                6  
BOB BOSWELL               0  

Male Age Group =  50 
 NAME                  Points
DALE SIRINEK              226
GREG BELL                 147
OMER AKIN                 136
MARK BARNHART             126
ANDRE WEISBROD            126
TOM MANN                  89 
TOM ZELEHOSKI             58 
KEN FROMNECHT             51 
BOB PESCATORE             49 
FRANK HARTYE              28 
WILLIAM HERZER            19 
ROBERT MAY                14 
JOHN SULEK                10 
RICK MCCUNE               4  
DAVE PASCALE              4  
MIKE HEALEY               0  
JACK MCINTYRE             0  

Male Age Group =  55 
 NAME                  Points
KEN KANTROWITZ            204
PAT MADDEN                95 
PETER LAUER               63 
BOB CASEY                 56 
BILL GOODWIN              48 
BOB GARDNER               47 
RICHARD ROSENZWEIG        45 
DAVID ROBINSON            37 
RAY SCHRECKENGOST         37 
BILL WORKMAN              16 
COLE BROWN                16 

Male Age Group =  60 
 NAME                  Points
PAUL CASTRONOVO           179
BILL SACHSE               142
WARREN WEBER              117
BILL RADACK               101
GLENN STEHLE              79 
RICHARD HUNKLER           77 
RAY BUYCE                 55 
ROGER BROCKENBROUGH       41 
JIMMY GOLDMAN             22 
ADIE STEVENS              19 

Male Age Group =  65 
 NAME                  Points
FRANK KUZMA               250
CHET HEARN                219
JACK CRIBBS               193
JIM LONGNECKER            158
AL PUHALLA                57 

Male Age Group =  70 
 NAME                  Points
BEN PAMULA                239
CHARLES HAWKINS           218
JACK CONRY                186
GUS DIEHL                 136
GEORGE PLUMBO             45 
BERNIE KISIEL             42 
BILL KENNEDY              26 
OLIVER GOODMAN            21 
THOMAS SMITH              14 

Male Age Group =  75 
 NAME                  Points
MORRIS SHRATTER           98 
BILL HOGENMILLER          78 
EBER GAYLORD              38 
DON BROTHERSON            0  
PAUL CRAGO                0  

Male Age Group =  80 
 NAME                  Points
EMIL DAESCHNER            224
BEDE HINES                73 

        ",hr;
print	a({-href=>$amymsa},h3('AMYMSA')),
	"</center>",
	$q->end_html;
exit;











