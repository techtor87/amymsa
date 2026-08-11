#!/usr/bin/perl

# hipt2002.pl
# this is the template where we maintain Trophy's high points standing 
# 

use CGI qw(:standard);
$q = new CGI;
$script = 'hipt2002.pl';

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
*** NOTE *** NOTE *** NOTE *** NOTE *** NOTE *** NOTE *** NOTE ***
Annually at the AMYMSA Banquet, High Point Trophies are awarded
to the top three point scorers in each age group and gender
combination if the person has swam in three meets.  Although the 
1650 Mail-In Meet counts as a meet, it not for points.  
*** NOTE *** NOTE *** NOTE *** NOTE *** NOTE *** NOTE *** NOTE ***


HIGH POINT TROPHY STATUS
---Updated March 7, 2003---


Female Age Group =  18 - 19 
 NAME                  Points            #Meets(Swam)
Koch, Danielle              28             1         

Female Age Group =  20 - 24 
 NAME                  Points            #Meets(Swam)
Mather, Leigh               210            10        
Surgenor, Becca             101            4         
Kern, Catherine             74             4         
Plyler, Laura               21             2         

Female Age Group =  25 - 29 
 NAME                  Points            #Meets(Swam)
Kuhn, Lauren                242            10        
Winkleblech, Shannan        156            7         
Matthews, Wendy             115            6         
Andelora, Danielle          86             5         
Stamford, Karin             71             4         
Cronk, Amy                  53             3         
Calimeri, Liz               52             3         
Booker, Aleata              46             2         
Platz, Jessica              37             3         
Beckstrom, Erika            25             3         
Gallagher, Becky            14             1         
Varlas, Melissa             14             1         
Dietz, Tomi                 0              0         
Almgren, Tina               0              0         
Shoemaker, Laurie           0              0         

Female Age Group =  30 - 34 
 NAME                  Points            #Meets(Swam)
Kellar, Ellen Banick        156            7         
Marsh, Judy                 123            6         
Mcknight, Aimee             64             3         
Brockenbrough, Laura        56             3         
Carlson, Krissy             55             3         
Ross, Becky                 48             3         
Beck, Yvette                43             3         
Sarber, Marcy               37             2         
Beckstrom, Kim              34             3         
Lynn, Brenda                25             1         
Jensen, Marlyn              21             3         
Reilly, Jenifer             19             1         
Soldner, Heidi              18             1         
Schmitt, Tawney             14             1         
Craig, Leslie               13             1         
Daniels, Monica             0              1         
Mcintyre, Kelli             0              0         

Female Age Group =  35 - 39 
 NAME                  Points            #Meets(Swam)
Wroblewski, Lauri           178            9         
Cummings, Nanette           164            7         
Freeman, Brenda             164            6         
Johnston, Tina              95             4         
Ide, Carol                  84             6         
Bell, Nina                  77             5         
Carr, Andrea                51             3         
Varner, Melanie             46             2         
Maciejewski, Beth           43             2         
Battle, Terri               36             2         
Mcgill, Kathy               36             3         
Sanford, Diane              29             2         
Fagen, Wendy                27             3         
Peebles, Karen              21             1         
Hodnett, Maribeth           18             1         
Zarger, Jean                14             3         
Smith, Leann                12             1         
Batts, Georgianne           7              1         
Long, Jennifer              0              0         

Female Age Group =  40 - 44 
 NAME                  Points            #Meets(Swam)
Gregg, Jane                 170            7         
Rochelle, Anne La           86             4         
Aque, Natasha               70             3         
Somerville, Elizabeth       61             3         
Bojarski, Grace             52             2         
Berry, Stacy                49             2         
Baker, Judy                 44             3         
Gaul, Maureen               41             3         
Dater, Eve                  33             3         
Concilus, Kit               14             1         
Chereson, Michele           12             3         
Place, Nanci                11             1         
Ziegler, Mary Jane          9              1         
Provenzano, Rebecca         7              2         
Kelly, Anne                 7              1         
Schmitt, Gretchen           0              0         

Female Age Group =  45 - 49 
 NAME                  Points            #Meets(Swam)
Gorinski, Nancy             220            9         
Higgins, Nora               214            12        
Goldstrohm, Kim             197            9         
Tower, Sue                  96             6         
Metzger, Carol              90             6         
Young, Martha               87             6         
Sikora, Rosanna             85             5         
Brown, Patty                80             4         
Shaw, Melissa               51             4         
Baker, Linda                40             3         
Dituro, Cindy               34             2         
Mazzini, Wendy              33             2         
Donaldson, Gretchen         21             3         
Zajac, Betty                0              0         
Gates, Janet                0              0         

Female Age Group =  50 - 54 
 NAME                  Points            #Meets(Swam)
Holter, Kathy               167            8         
Schreckengost, Kathy        104            5         
Gannon, Becky               103            5         
Alter, Kathleen             100            5         
Nagy-Kemp, Kathleen         75             3         
Domsic, Gaye                54             4         
Mason, Sherry               48             2         
Zacherl, Carol              22             1         
Bankovich, Shirley          22             3         
Halmi, Barb                 12             1         
Sphar, Jody                 0              0         

Female Age Group =  55 - 59 
 NAME                  Points            #Meets(Swam)
Berner, Diana               224            9         
Fuller, Nancy               66             3         
Barnes, Tingle              14             2         
Whitbeck, Eva               7              1         

Female Age Group =  60 - 64 
 NAME                  Points            #Meets(Swam)
Steenson, Dotty             173            8         
Resby, Elsie                103            6         
Spahr, Judy                 66             4         
Blair, Kathy                50             3         
Braden, Bobbie              28             1         

Female Age Group =  65 - 69 
 NAME                  Points            #Meets(Swam)
Kuzma, Elaine               290            12        
Hart, Patricia              267            12        
Medve, Marylee              112            4         
Daylida, Nancy              61             4         
Quadri, Joyce               50             3         

Female Age Group =  70 - 74 
 NAME                  Points            #Meets(Swam)
Sluss, Alice                250            9         
Plumbo, Carrie              60             3         
Diehl, Rita                 58             3         
Martin, Sally               45             2         

Female Age Group =  75 - 79 
 NAME                  Points            #Meets(Swam)
Schulte, Betty              120            5         
Menges, Peg                 110            5         
Young, Judy                 84             4         

Female Age Group =  80 - 84 
 NAME                  Points            #Meets(Swam)
Prycl, Betty                308            12        

Male Age Group =  18 - 19 
 NAME                  Points            #Meets(Swam)
Burke, Brandon              28             1         
Mihalko, Ben                28             1         
Ruggieri, Chris             28             1         

Male Age Group =  20 - 24 
 NAME                  Points            #Meets(Swam)
Ramsey, Charles             101            4         
Caligiuri, John             56             2         
Figueroa, Adrian            47             3         
Runatz, Seth                35             2         
Chronister, Jeremy          28             1         
Hare, Jonathan              26             1         
Johnson, Chris              0              0         
Zawacki, Lee                0              0         

Male Age Group =  25 - 29 
 NAME                  Points            #Meets(Swam)
Pruzinsky, Dan              230            10        
Casteel, Scotty             157            8         
Kern, Mike                  72             3         
Modar, Shawn                70             3         
Walburg, Bob                28             1         
Mccombie, Bill              26             1         
Decarlo, Darren             23             1         
Wells, Josh                 0              0         
Paris, J C                  0              0         

Male Age Group =  30 - 34 
 NAME                  Points            #Meets(Swam)
White, Bill                 265            11        
Reda, Rob                   208            9         
Oskin, Chris                91             4         
Mekus, Scott                65             5         
Edmister, Brian             54             3         
Simons, Mitch               48             4         
Weis, Nick                  34             4         
Landreth, John              28             1         
Confer, Dan                 23             3         
Mcknight, Grant             22             1         
Gallagher, Sean             21             1         
Druhan, Matt                7              1         
Wiehe, Oliver               6              1         
Mcintyre, Shane             3              3         
Labowski, Larry             2              3         
Cindric, Jay                0              0         
Rumberger, David            0              0         
Ryan, Tim                   0              0         

Male Age Group =  35 - 39 
 NAME                  Points            #Meets(Swam)
Powers, Bill                219            9         
Sluss, Brad                 210            10        
Johnson, Chris              99             6         
Louis, Kevin                89             4         
Sherrick, Randy             73             4         
Mcelwain, Randy             49             2         
Giunta, Michael             42             4         
Lind, Rob                   39             3         
Skirboll, Jim               36             3         
Paulson, Jim                32             3         
Beck, Jim                   31             2         
Jacobs, Ronald              30             3         
Graham, Jim                 21             3         
Andre, Dan                  18             1         
Michaelson, Mike            17             1         
Monroe, Ross                17             1         
Williams, Donnie            11             1         
Goldman, Carl               7              1         
Trinch, Tom                 5              1         
Pellegrio, Chris            0              0         

Male Age Group =  40 - 44 
 NAME                  Points            #Meets(Swam)
Zehmisch, Tom               250            12        
Kucherer, Mark              225            12        
Test, Preston               211            8         
Zahn, James                 142            12        
Schauman, Dennis            90             6         
Gorman, Dave                64             3         
Battle, Glenn               56             3         
Ziegler, Bruce              53             3         
Walter, Carl                42             3         
Cicco, Frank                41             4         
Wagner, Mark                41             3         
Confer, Dave                34             3         
Jack, Dennis                30             2         
Ulmer, Bill                 22             2         
Chereson, Jeff              22             3         
Erway, Mark                 20             1         
Moyer, Kurt                 20             2         
Phillips, Greg              20             1         
Brockenbrough, John         19             3         
Roberts, Stuart             15             1         
Munson, Fred                14             1         
Stachel, Rick               11             2         
Ulmer, Dave                 10             1         
Trent, Craig                5              1         
Zarger, Mike                4              1         
Haltenhoff, Ed              2              1         
Zarger, Rich                0              3         

Male Age Group =  45 - 49 
 NAME                  Points            #Meets(Swam)
Hershberger, Loren          196            9         
Garso, Scott                180            10        
Tower, Greg                 142            9         
Dailey, Charlie             103            5         
Wallace, Neil               93             4         
Johnston, Ron               85             4         
Bauman, John                71             3         
Love, Steve                 53             3         
Hagy, Doug                  42             5         
Wymer, Randy                29             2         
Abbate, Gary                23             2         
Wagner, Dale                21             1         
Martin, Mac                 20             3         
Evanoff, Fred               20             2         
William, George             19             1         
Alexander, Rich             12             1         
Kacsmar, Dan                11             1         
Huston, Danny               10             1         
Ferguson, Dan               2              1         
Lynn, Dick                  2              1         
Tama, Norbert               0              0         
Thomas, Phil                0              0         
Kuzmkowski, John            0              0         
Stocksdale, Steve           0              0         

Male Age Group =  50 - 54 
 NAME                  Points            #Meets(Swam)
Lawrence, Bill              228            11        
Thornton, Jim               222            9         
Andrus, Dan                 203            12        
Weisbrod, Andre             121            7         
Vanbuskirk, Jim             91             8         
Mann, Tom                   82             5         
Young, David                75             6         
Hartye, Frank               67             3         
Bell, Greg                  58             4         
Livezey, Mark               48             3         
Rotthoff, David             46             3         
Muthler, Steve              46             3         
Ferro, Rich                 40             3         
Dowdell, Jeff               37             3         
Kimes, Kyle                 29             5         
Starrett, Jim               21             3         
Matyko, Gary                21             3         
Dupree, Jim                 20             2         
Schneiderlochner, Mike      14             3         
Fromknecht, Ken             12             1         
Shields, Barry              11             1         
Molenaar, Don               9              2         
Harkless, Dan               4              1         
Mazon, Rich                 2              3         
Gustafson, Lee              0              1         

Male Age Group =  55 - 59 
 NAME                  Points            #Meets(Swam)
Barnhart, Mark              206            9         
Sirinek, Dale               203            9         
Acker, David                139            7         
Akin, Omer                  52             3         
Lauer, Peter                38             3         
Runatz, Mike                17             2         
Concilus, Bob               14             1         
Mcintyre, Jack              7              3         
Green, Mike                 0              0         
Schachner, Stephen          0              0         

Male Age Group =  60 - 64 
 NAME                  Points            #Meets(Swam)
Trefonoff, Mel              77             3         
Gardner, Bob                56             2         
Kantrowitz, Ken             56             3         
Smith, Tom                  27             3         
Rosenzweig, Richard         26             3         

Male Age Group =  65 - 69 
 NAME                  Points            #Meets(Swam)
Sachse, Bill                102            4         
Brockenbrough, Roger        56             3         
Radack, Bill                42             2         
Rose, Al                    14             1         
Goldman, Jimmy              14             3         

Male Age Group =  70 - 74 
 NAME                  Points            #Meets(Swam)
Kuzma, Frank                249            11        
Pamula, Ben                 216            9         
Longnecker, Jim             138            6         
Diehl, Gus                  73             3         
Goodman, Oliver             63             3         
Dehaven, Gene               31             2         
Plumbo, George              14             3         
Hearn, Chet                 0              0         

Male Age Group =  75 - 79 
 NAME                  Points            #Meets(Swam)
Hogenmiller, Bill           108            4         
Kisiel, Bernie              74             3         
Kennedy, Bill               60             3         
Shratter, Morris            42             3         
Smith, Thomas               7              1         

Male Age Group =  80 - 84 
 NAME                  Points            #Meets(Swam)
Hines, Bede                 35             2         
Crago, Paul                 14             1         

Male Age Group =  85 - 89 
 NAME                  Points            #Meets(Swam)
Daeschner, Emil             196            7         
        ",hr;
print	a({-href=>$amymsa},h3('AMYMSA')),
	"</center>",
	$q->end_html;
exit;


