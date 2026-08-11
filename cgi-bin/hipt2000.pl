#!/usr/bin/perl

# hipt2000.pl
# this is the template where we maintain Trophy's high points standing 
# 

use CGI qw(:standard);
$q = new CGI;
$script = 'hipt2000.pl';

# HTML VARIABLES
$title = 'Amymsa Trophy\'s High Points Standing';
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

HIGH POINT TROPHY STATUS
---Updated March 05, 2001---

=============================
Female Age Group =  18 
 NAME                  Points            #Meets(Swam)    #Meets(Scratched)
LAURA FISHER              28               1            

Female Age Group =  20 
 NAME                  Points            #Meets(Swam)    #Meets(Scratched)
JAMIE BUCHANAN            96               5            
JESSICA PLATZ             42               2            
NIKKI CLIFFORD            42               2            
MISSY DOWLING             28               1             1 
CELESTE RAVER             26               1            
COURTNEY BAKER            0                0             1 
ROXANNE BENJAMIN          0                0             1 
CATHERINE WELCH           0                0             1 
CHRISTIE CHAPMAN          0                0             2 

Female Age Group =  25 
 NAME                  Points            #Meets(Swam)    #Meets(Scratched)
SHANNON WINKLEBLECH       133              7            
AIMEE BEAL                108              5            
BECKY ROSS                106              5             3 
MELISSA VARLAS            98               4            
LAURIE SHOEMAKER          79               3            
KIM DENNE                 44               2             1 
ROSE BITLER               28               1            
HEIDI SOLDNER             24               1            
MARCY SARBER              19               1             1 
JEN PHILLIPS              9                1            
STACEY COLLINS            0                0             1 
ALEATA BOOKER             0                0             1 
LIZ MAKAROWSKI            0                1             1 

Female Age Group =  30 
 NAME                  Points            #Meets(Swam)    #Meets(Scratched)
SHAUNA ZUKOWSKI           158              8             1 
CAROL IDE                 156              8             2 
ANNE MICHE LYONS          139              6             2 
WYNNE EVERETT             112              6             4 
LAURA BROCKENBROUGH       112              5            
MELANIE VARNER            84               3            
TANYA FELTS               74               5             2 
KIM MURPHY                71               4            
KELLI MCINTYRE            50               3             1 
AINEE MCKNIGHT            45               4             1 
MARLYN JENSEN             36               3            
NINA BELL                 28               2            
DEBORAH ARMSTRONG         26               3            
TRACY FLYNN               12               1            

Female Age Group =  35 
 NAME                  Points            #Meets(Swam)    #Meets(Scratched)
JANE GREGG                153              6            
TINA YANDE                125              5            
JENNIFER LONG             78               3             1 
BRENDA FREEMAN            66               3            
CHERYL KINNEY             36               3            
ANNE KELLY                27               3             1 
NADINE DELOZIER           25               1            
JEAN ZARGER               21               3            
ANNE TILLEY               21               1            
LIZ MCGRAW                14               1            
MICHELE CHERESON          14               3            
KIM CUNNARD               12               1            
DENEEN PAVLIK             10               1             1 
CHRIS CLARK               5                1            

Female Age Group =  40 
 NAME                  Points            #Meets(Swam)    #Meets(Scratched)
BIRDIE HULLEY             154              9            
MELISSA SHAW              136              8             2 
GRACE BOJARSKI            134              6             1 
LAURIE ROBINSON           70               3             1 
CHERI RAMBISH             69               4            
SUE JEFFRIES              62               3             1 
LINDA BAKER               61               4            
CAROL METZGER             57               4             1 
JUDY BAKER                55               4            
DONNA BROWN               42               2            
KIM GOLDSTROHM            40               2             2 
PATTY BROWN               35               3            
ELIZABETH CHAMBERLAIN     34               3            
LESLIE WAUGAMAN           28               2            
ANGELA SORG               23               3             4 
TERESA HOOD               22               3             6 
REBECCA PROVENZANO        19               3            
SUSAN KUTCH               18               1            
MAUREEN GAUL              18               1            
KIT CONCILUS              12               1             1 
TERRY PIHOS               12               1            
PAM NENNO                 11               1            
BETH VUKMER               7                1            
JANET MCDONOUGH           7                1            
DEBORAH MANGIAMELE        4                1            
KATHY ERLICHMAN           0                0             1 
MICHELLE MCMURTRIE        0                0             1 

Female Age Group =  45 
 NAME                  Points            #Meets(Swam)    #Meets(Scratched)
NANCY GORINSKI            211              9             2 
KATHY HOLTER              174              11            1 
WENDY MAZZINI             123              5             1 
RANA EVANOFF              92               5            
ROSANNA SIKORA            78               3             2 
SUE TOWER                 77               4             1 
MARTHA YOUNG              61               4            
GAYE DOMSIC               53               5             1 
SOLVEIG GRUBER            45               2            
SUSAN OBENOUR             31               3            
KAREN PASCALE             26               3             1 
JAN SWENY                 22               3             1 
SHERRY MASON              21               1            
THERESA LETKIEWICZ        21               3            
KAREN KAIGHIN             18               2            
PATTY WILSON              17               1            
LORI LAWRENCE             4                1            
DEB HOLSINGER             0                0             1 
LINDA MILLER              0                1            
PATTY RENNELS             0                0             1 
EMMY LOU NOEL             0                0             1 
SHIRLEY MAKUTA            0                1             3 
VICKI DILL                0                1            

Female Age Group =  50 
 NAME                  Points            #Meets(Swam)    #Meets(Scratched)
KATHLEEN ALTER            159              8             1 
KATHY SCHRECKENGOST       157              7            
DIANA BERNER              108              6             1 
MAUREEN DWYER             70               3            
BARB HALMI                56               3            
TINGLE BARNES             21               2             1 
MARCIA SCHACHNER          0                1            

Female Age Group =  55 
 NAME                  Points            #Meets(Swam)    #Meets(Scratched)
MARTHA WILCOX             168              7             1 
AMY WORKMAN               28               2            

Female Age Group =  60 
 NAME                  Points            #Meets(Swam)    #Meets(Scratched)
ELAINE KUZMA              257              10           
JUDY SPAHR                159              6             2 
PATRICIA HART             149              8             1 
ELSIE RESBY               52               2            
CHAR ST.AMAND             26               2            
SUSIE GOLDMAN             7                2            

Female Age Group =  65 
 NAME                  Points            #Meets(Swam)    #Meets(Scratched)
ALICE SLUSS               269              10            1 
MARYLEE MEDVE             80               4            
CARRIE PLUMBO             74               4             2 

Female Age Group =  70 
 NAME                  Points            #Meets(Swam)    #Meets(Scratched)
PEG MENGES                110              5            
JOANNE GAYLORD            63               4            
PHYL CHARNES              26               1             1 

Female Age Group =  75 
 NAME                  Points            #Meets(Swam)    #Meets(Scratched)
BETTY PRYCL               265              11           
BETTY SCHULTE             236              9             2 
BETTY ROBINSON            54               3            

=============================

Male Age Group =  18 
 NAME                  Points            #Meets(Swam)    #Meets(Scratched)
GEORGE KLEIN              28               1             2 
MATT SNYDER               14               1            

Male Age Group =  20 
 NAME                  Points            #Meets(Swam)    #Meets(Scratched)
MIKE KELTON               154              7            
SHAWN MODAR               104              5            
MIKE KERN                 0                0             1 

Male Age Group =  25 
 NAME                  Points            #Meets(Swam)    #Meets(Scratched)
GRANT MCKNIGHT            56               3            
DAN PRUZINSKY             42               2            
SCOTTY CASTEEL            36               4            
STEVE KOSCELNIK           33               3            
SEAN GALLAGHER            21               1            

Male Age Group =  30 
 NAME                  Points            #Meets(Swam)    #Meets(Scratched)
CHRIS OSKIN               181              9            
BILL WHITE                181              8            
BRAD ZUKOWSKI             171              8            
BRAD SLUSS                135              8             3 
TIM RYAN                  120              6             2 
BRIAN EDMISTER            88               4            
DAN CONFER                35               2            
BRIAN CORAN               32               3             1 
JOSH DENNE                24               3            
DAVE SCHEPNER             23               2            
JOE CHICHESTER            22               1             1 
JOE LUKACZ                18               2             1 
KEN COUPERUS              17               1            
TOM MCDONALD              17               2            
MATT CLARK                14               1            
LARRY LABOWSKI            13               3            
TOM GETZ                  12               1            
MIKE LUKACH               12               3            
TIM WINCHELL              12               3            
SHANE MCINTYRE            4                3            
MIKE HIGGINS              0                0             1 

Male Age Group =  35 
 NAME                  Points            #Meets(Swam)    #Meets(Scratched)
BILL POWERS               181              8             2 
RANDY MCELWAIN            65               3            
GLENN BATTLE              63               3             1 
RONALD JACOBS             36               3            
WAYNE PARMENTER           35               2            
BART GARLICK              25               3            
JIM SKIRBOLL              20               1            
GEORDIE EDMISTON          19               1            
ADAM BARON                16               1             1 
JACK MERINOR              15               3            
CARL GOLDMAN              15               2            
CHRIS PELLEGRIO           8                1            
TED STEINER               0                0             1 
DAVID DICARLO             0                0             1 
MARK HAUGH                0                0             1 
ROSS MONROE               0                1            
BRIAN HASSLINGER          0                1            
MARK KUCHERER             0                0             1 

Male Age Group =  40 
 NAME                  Points            #Meets(Swam)    #Meets(Scratched)
JAMES ZAHN                182              12           
RANDY CAMPANA             132              9            
MARK WAGNER               123              6            
CHARLIE DAILEY            105              5            
GREG PHILLIPS             104              5            
BRUCE ZIEGLER             80               3            
FRANK CICCO               74               4             1 
JOHN BROCKENBROUGH        62               4            
DENNIS JACK               50               4             1 
CARL WALTER               48               4            
LOREN HERSHBERGER         47               3            
RICK STACHEL              44               3             2 
DOUG HAGY                 42               8            
TIM LONG                  27               2             1 
JACK PARRILL              24               1            
RANDY WYMER               24               4            
FRED MUNSON               19               1            
BUD BRAZINSKI             14               1             2 
JEFF CHERESON             14               3            
JAMES BOWLWARE            12               1            
SCOTT BURLESON            10               1            
RON MOROSKY               7                1            
MIKE ZARGER               7                1            
RICH ZARGER               7                2             1 
TIM BRESLIN               4                1            
JIM NAPOLI                2                1            
TOM NENNO                 0                1            
DAVE GORMAN               0                0             1 

Male Age Group =  45 
 NAME                  Points            #Meets(Swam)    #Meets(Scratched)
BILL LAWRENCE             139              6            
GREG TOWER                121              7            
STEVE MUTHLER             96               5            
RON JOHNSTON              90               5            
JIM THORNTON              84               3            
GARY MATYKO               75               4            
GREG LILLY                57               4            
GARY ABBATE               48               2             2 
DAVID YOUNG               48               4            
JOHN KUZMKOWSKI           45               3            
GARY BROTHERSON           43               3            
FRED EVANOFF              38               3             1 
RICH ALEXANDER            33               3            
DICK LYNN                 30               4             4 
TOM HARALAM               28               3             1 
JEFF LANG                 24               2            
TOM SAGINAK               23               3            
JEFF DOWDELL              23               1             2 
LEE GUSTAFSON             22               1             3 
CHUCK THROOP              20               1            
STEVE LEITZINGER          20               2            
BARRY SHIELDS             18               3            
MIKE GAVIN                11               2            
VINCENT KRISTOBECK        7                1            
RICHARD DURSTEIN          5                1            
BOB JENNER                5                1            
ANDY SCHLICHT             0                0             3 
NED CAUGHEY               0                0             1 
STEVE STOCKSDALE          0                0             2 

Male Age Group =  50 
 NAME                  Points            #Meets(Swam)    #Meets(Scratched)
MARK BARNHART             158              8             1 
OMER AKIN                 147              6             1 
DAN ANDRUS                128              9            
JOHN MCCANN               114              8            
ALAN SILLIKER             101              5            
TOM MANN                  84               5            
ANDRE WEISBROD            77               4            
GREG BELL                 74               3            
KEN FROMNECHT             54               3            
SCOTT TUFTS               45               3            
DAN HARKLESS              38               3            
TOM ZELEHOSKI             35               3            
JIM POSTON                30               3             4 
CHRIS LAUGHREY            24               1             1 
STEVE HALL                23               2            
JOHN DAUBER               20               1            
BILL SLEPTZOFF            20               1            
BOB KELLY                 17               3             2 
BOB CONCILUS              16               1             1 
ROBERT MAY                14               1            
TOM TOALE                 12               1            
BOB BOSWELL               12               2            
DAVE PASCALE              5                1             2 
FRANK BOYLE               5                1            
JACK MCINTYRE             4                3            
RICK MCCUNE               0                1            

Male Age Group =  55 
 NAME                  Points            #Meets(Swam)    #Meets(Scratched)
DALE SIRINEK              250              10           
BOB GARDNER               76               3            
J.D. GRIFFITH             47               2            
IRA RUBIN                 28               3            
BILL WORKMAN              22               2            
STEPHEN SCHACHNER         20               3            
PETER LAUER               0                0             1 

Male Age Group =  60 
 NAME                  Points            #Meets(Swam)    #Meets(Scratched)
PAUL CASTRONOVO           157              7             3 
KEN KANTROWITZ            99               5             2 
BILL RADACK               84               3             1 
RAY BUYCE                 76               3            
RICHARD ROSENZWEIG        42               3             1 
DAVID ROBINSON            21               2            
GARY RHODES               19               1            
AL ROSE                   14               1            
DICK ZINN                 14               1            
JIMMY GOLDMAN             14               2            

Male Age Group =  65 
 NAME                  Points            #Meets(Swam)    #Meets(Scratched)
JIM LONGNECKER            268              11           
FRANK KUZMA               240              10            1 
JACK CRIBBS               98               6             2 
CHET HEARN                80               4             3 
AL PUHALLA                74               3             1 
ROGER BROCKENBROUGH       64               4            
RICHARD HUNKLER           56               3            
BILL SACHSE               0                0             2 

Male Age Group =  70 
 NAME                  Points            #Meets(Swam)    #Meets(Scratched)
BEN PAMULA                218              9            
GUS DIEHL                 112              4            
JACK CONRY                101              4             1 
STAN PRAZER               57               3             1 
GEORGE PLUMBO             35               4             2 
BILL KENNEDY              30               2            
OLIVER GOODMAN            19               1             1 
MITCH UFNER               0                0             1 

Male Age Group =  75 
 NAME                  Points            #Meets(Swam)    #Meets(Scratched)
BILL HOGENMILLER          105              4            
EBER GAYLORD              83               4            
MORRIS SHRATTER           42               3             1 

Male Age Group =  80 
 NAME                  Points            #Meets(Swam)    #Meets(Scratched)
EMIL DAESCHNER            192              7            
JOHN SABATINI             110              7             2 
BEDE HINES                77               4            
BILL BERGER               52               4             2 
PAUL CRAGO                7                1            
        ",hr;
print	a({-href=>$amymsa},h3('AMYMSA')),
	"</center>",
	$q->end_html;
exit;

