#!/usr/bin/perl

# hipt2001.pl
# this is the template where we maintain Trophy's high points standing 
# 

use CGI qw(:standard);
$q = new CGI;
$script = 'hipt2001.pl';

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
combination if the person has swam in three meets (including
the 1650 Mail-In Meet).  This year some people have requested
to not receive a trophy.  AMYMSA will cooperate with these
requests but will still recognize these swimmers at the banquet.
If there are others that wish to make a similar request and you
can contact the league secretary, Mark Barnhart, at 724-834-1422
or by email at mbarnhar\@icubed.com by March 11, 2002, the league
will forgo ordering the trophy and nameplate for the trophy which
will save the association these costs.
*** NOTE *** NOTE *** NOTE *** NOTE *** NOTE *** NOTE *** NOTE ***


The number-of-meets-swam below includes some preliminary results of
the 1650 Mail-In meet.  It may not include all the entries sent in
(e.g., if they were sent in in the last two weeks).  The 1650 does
not count for points in the High Point Trophy Status, so the results
below should be final for the season.....unless someone finds an
error in them.  If you have any problem with the results below, contact
Steve Love at loveds\@westinghouse.com.


HIGH POINT TROPHY STATUS
---Updated March 6, 2002---

=============================

Female Age Group =  18 - 19 
 NAME                  Points            #Meets(Swam)
Hulbert, Jacqueline         63             3          See Note above
Mccall, Hope                5              1         

Female Age Group =  20 - 24 
 NAME                  Points            #Meets(Swam)
Mather, Leigh               262            12         See Note above
Buchanan, Jamie             176            9          See Note above
Fazekas, Heather            76             4          See Note above
Turner, Debbie              53             3         
Surgenor, Becca             33             3         
Stoops, Claire              14             1         
Morris, Jennie              7              1         

Female Age Group =  25 - 29 
 NAME                  Points            #Meets(Swam)
Kuhn, Lauren                188            8          See Note above
Meyers, Beth                150            7          See Note above
Winkleblech, Shannan        149            8          See Note above
Cronk, Amy                  100            5         
Stamford, Karin             86             4         
Shoemaker, Laurie           60             3         
Banick, Ellen               44             3         
Soldner, Heidi              36             2         
Einolf, Amy                 11             1         

Female Age Group =  30 - 34 
 NAME                  Points            #Meets(Swam)
Raines, Tricia              164            7          See Note above
Maciejewski, Beth           123            5          See Note above
Ross, Becky                 107            4          See Note above
Brockenbrough, Laura        37             3         
Mcknight, Aimee             31             3         
Mcintyre, Kelli             22             3         
Jensen, Marlyn              18             3         
Everett, Wynne              0              0         

Female Age Group =  35 - 39 
 NAME                  Points            #Meets(Swam)
Wroblewski, Lauri           181            10         See Note above
Ide, Carol                  132            7          See Note above
Freeman, Brenda             126            5          See Note above
Varner, Melanie             108            4         
Cummings, Nanette           97             5         
Bell, Nina                  90             5         
Johnston, Tina              74             4         
Mcgill, Kathy               65             5         
Long, Jennifer              55             3         
Sanford, Diane              54             4         
Fagen, Wendy                30             3         
Aque, Natasha               27             3         
Solomon, Deb                15             1         
Owens, Julie                14             1         
Zarger, Jean                12             3         
Pavlik, Deneen              6              1         
Delozier, Nadine            0              0         

Female Age Group =  40 - 44 
 NAME                  Points            #Meets(Swam)
Bojarski, Grace             210            9          See Note above
Gregg, Jane                 149            7          See Note above
Hulley, Birdie              146            8          See Note above
Brown, Patty                139            8         
Baker, Judy                 87             6         
Goldstrohm, Kim             77             3         
Baker, Linda                74             4         
Shaw, Melissa               58             4         
Somerville, Elizabeth       55             3         
Gaul, Maureen               54             4         
Kelly, Anne                 30             3         
Concilus, Kit               28             1         
Mcmurtrie, Michelle         19             3         
Mcgraw, Liz                 18             1         
Felice, Sandy               16             1         
Schmitt, Gretchen           16             1         
Chereson, Michele           16             3         
Vukmer, Beth                12             1         
Mizner, Jocelyn             5              1         
Trigilio, Leslie            0              0         

Female Age Group =  45 - 49 
 NAME                  Points            #Meets(Swam)
Metzger, Carol              216            11         See Note above
Gorinski, Nancy             216            9          See Note above
Tower, Sue                  150            9          See Note above
Sikora, Rosanna             148            7          See Note above
Higgins, Nora               143            11        
Berkow, Laurie              134            5         
Young, Martha               80             5         
Donaldson, Gretchen         69             5         
Gannon, Becky               57             4         
Mazzini, Wendy              55             3         
Letkiewicz, Theresa         43             3         
Sorg, Angela                40             3         
Domsic, Gaye                35             4         
Lawrence, Lori              10             2         
Pascale, Karen              7              1         
Kaighin, Karen              3              1         
Sweny, Jan                  0              0         
Rambish, Cheri              0              0         

Female Age Group =  50 - 54 
 NAME                  Points            #Meets(Swam)
Berner, Diana               246            11         See Note above
Schreckengost, Kathy        161            7          See Note above
Holter, Kathy               120            6          See Note above
Alter, Kathleen             105            4         
Dwyer, Maureen              45             2         
Ray, Pat                    14             1         
Hotchkiss, Anne             0              0         
Halmi, Barb                 0              0         

Female Age Group =  55 - 59 
 NAME                  Points            #Meets(Swam)
Fuller, Nancy               194            7          See Note above
Wilcox, Martha              84             5          See Note above
Barnes, Tingle              56             4          See Note above

Female Age Group =  60 - 64 
 NAME                  Points            #Meets(Swam)
Kuzma, Elaine               261            12         See Note above
Hart, Patricia              219            12         See Note above
Spahr, Judy                 166            7          See Note above
Steenson, Dotty             133            6         
Daylida, Nancy              82             7         
Resby, Elsie                77             4         
Benes, Georgia              65             3         
Workman, Amy                56             2         
St.Amand, Char              39             2         

Female Age Group =  65 - 69 
 NAME                  Points            #Meets(Swam)
Medve, Marylee              91             5          See Note above

Female Age Group =  70 - 74 
 NAME                  Points            #Meets(Swam)
Sluss, Alice                273            10         See Note above
Plumbo, Carrie              121            5          See Note above
Diehl, Rita                 77             4          See Note above
Charnes, Phyl               20             1         
Martin, Sally               5              1         

Female Age Group =  75 - 79 
 NAME                  Points            #Meets(Swam)
Schulte, Betty              256            10         See Note above
Menges, Peg                 138            6          See Note above
Young, Judy                 56             3          See Note above
Robinson, Betty             4              1         

Female Age Group =  80 - 84 
 NAME                  Points            #Meets(Swam)
Prycl, Betty                280            11         See Note above

=====================================================
=====================================================


Male Age Group =  18 - 19 
 NAME                  Points            #Meets(Swam)
Ruggieri, Chris             154            6          See Note above
Sloan, Jonathan             80             3          See Note above
Snyder, Matt                49             2         

Male Age Group =  20 - 24 
 NAME                  Points            #Meets(Swam)
Modar, Shawn                123            5          See Note above
Runatz, Seth                115            5          See Note above
Cole, Jeff                  56             3          See Note above
Shortledge, Ben             40             3         
Allegretto, Mike            32             3         
Vanemon, Matt               28             3         
Chronister, Jeremy          28             1         
Zawacki, Lee                12             1         
Miller, Matt                0              0         

Male Age Group =  25 - 29 
 NAME                  Points            #Meets(Swam)
Pruzinsky, Dan              308            12         See Note above
Casteel, Scotty             164            10         See Note above
Myers, Jason                56             4          See Note above
Einolf, Tim                 9              1         
Kelton, Mike                5              1         

Male Age Group =  30 - 34 
 NAME                  Points            #Meets(Swam)
White, Bill                 299            11         See Note above
Sluss, Brad                 212            10         See Note above
Oskin, Chris                173            8          See Note above
Reda, Rob                   76             5         
Ryan, Tim                   75             5         
Confer, Dan                 70             4         
Mcknight, Grant             45             4         
Edmister, Brian             38             3         
Coran, Brian                18             1         
Skoski, Joe                 9              1         
Labowski, Larry             5              3         
Lukach, Mike                2              1         
Peterson, Norm              1              1         
Sheets, Dave                0              0         
Mcintyre, Shane             0              3         

Male Age Group =  35 - 39 
 NAME                  Points            #Meets(Swam)
Powers, Bill                246            10         See Note above
Jacobs, Ronald              62             3          See Note above
Louis, Kevin                61             3          See Note above
Michaelson, Mike            43             3         
Monroe, Ross                28             1         
Balough, Ken                26             1         
Mcdonald, Tom               21             2         
Skirboll, Jim               19             1         
Welsh, Cliff                12             1         
Fazio, Rocco                9              1         
Couperus, Ken               0              0         
Merinor, Jack               0              0         
Baron, Adam                 0              0         
Goldman, Carl               0              1         

Male Age Group =  40 - 44 
 NAME                  Points            #Meets(Swam)
Kucherer, Mark              213            12         See Note above
Test, Preston               154            6          See Note above
Jacobs, Jay                 148            7          See Note above
Zahn, James                 130            12        
Zehmisch, Tom               116            6         
Phillips, Greg              65             3         
Stachel, Rick               64             4         
Kennerdell, Toby            57             4         
Jack, Dennis                56             4         
Confer, Dave                56             3         
Haltenhoff, Ed              55             3         
Cicco, Frank                53             4         
Campana, Randy              53             6         
Dailey, Charlie             52             3         
Wagner, Mark                47             3         
Schauman, Dennis            43             6         
Garlick, Bart               37             3         
Gorman, Dave                36             3         
Bauman, John                35             2         
Ulmer, Bill                 35             3         
Walter, Carl                33             3         
Battle, Glenn               33             3         
Brockenbrough, John         26             3         
Garso, Scott                20             2         
Munson, Fred                18             3         
Gildea, Roger               15             1         
Sadeghi, Ardalan            11             2         
Chereson, Jeff              11             3         
Mizner, Steve               9              1         
Zarger, Mike                9              2         
Napoli, Jim                 0              0         
Zarger, Rich                0              3         

Male Age Group =  45 - 49 
 NAME                  Points            #Meets(Swam)
Thornton, Jim               245            10         See Note above
Lawrence, Bill              187            9          See Note above
Tower, Greg                 175            11         See Note above
Hershberger, Loren          167            8         
Hagy, Doug                  146            12        
Love, Steve                 87             5         
Young, David                62             4         
Matyko, Gary                51             3         
Brotherson, Gary            39             3         
Johnston, Ron               39             4         
Farren, Mike                35             2         
Huston, Danny               29             3         
Abbate, Gary                25             2         
Wallace, Neil               24             1         
Kimes, Kyle                 22             2         
Stocksdale, Steve           21             2         
Parrill, Jack               19             1         
Evanoff, Fred               17             1         
Dowdell, Jeff               15             2         
Wymer, Randy                13             2         
Shields, Barry              11             3         
Jenner, Bob                 8              3         
Alexander, Rich             7              2         
Lynn, Dick                  2              1         

Male Age Group =  50 - 54 
 NAME                  Points            #Meets(Swam)
Mccune, Rick                238            9          See Note above
Andrus, Dan                 226            12         See Note above
Weisbrod, Andre             218            11         See Note above
Muthler, Steve              154            8         
Mann, Tom                   85             5         
Hartye, Frank               54             2         
Bell, Greg                  51             3         
Silliker, Alan              50             3         
Fromknecht, Ken             44             3         
Runatz, Mike                34             3         
Zelehoski, Tom              34             3         
Schneiderlochner, Mike      28             4         
Concilus, Bob               18             1         
Harkless, Dan               16             3         
Gustafson, Lee              16             2         
Sherrill, Mike              14             1         
Molenaar, Don               13             1         
Bell, Steve                 11             1         
Hall, Steve                 10             1         
Boswell, Bob                9              2         
Herzer, William             5              1         
Mazan, Rich                 4              1         

Male Age Group =  55 - 59 
 NAME                  Points            #Meets(Swam)
Sirinek, Dale               266            12         See Note above
Akin, Omer                  206            9          See Note above
Barnhart, Mark              197            9          See Note above
Acker, David                60             3         
Lauer, Peter                58             4         
Davies, Greg                14             1         
Schachner, Stephen          8              2         
Mcintyre, Jack              7              3         
Goodwin, Bill               0              0         

Male Age Group =  60 - 64 
 NAME                  Points            #Meets(Swam)
Kantrowitz, Ken             111            5          See Note above
Radack, Bill                108            4          See Note above
Gardner, Bob                56             2         
Castronovo, Paul            49             3         
Workman, Bill               44             2         
Trefonoff, Mel              41             3         
Smith, Tom                  35             3         
Rosenzweig, Richard         31             3         
Rubin, Ira                  22             2         
Rose, Al                    7              1         
Buyce, Ray                  0              0         

Male Age Group =  65 - 69 
 NAME                  Points            #Meets(Swam)
Longnecker, Jim             248            10         See Note above
Kuzma, Frank                243            11         See Note above
Sachse, Bill                115            5          See Note above
Brockenbrough, Roger        69             4         
Hunkler, Richard            42             3         
Goldman, Jimmy              12             3         
Puhalla, Al                 0              0         
Hearn, Chet                 0              0         

Male Age Group =  70 - 74 
 NAME                  Points            #Meets(Swam)
Pamula, Ben                 229            9          See Note above
Diehl, Gus                  110            4          See Note above
Goodman, Oliver             75             4          See Note above
Kennedy, Bill               64             3         
Plumbo, George              49             4         
Smith, Thomas               7              1         

Male Age Group =  75 - 79 
 NAME                  Points            #Meets(Swam)
Kisiel, Bernie              84             4          See Note above
Shratter, Morris            56             4          See Note above

Male Age Group =  80 - 84 
 NAME                  Points            #Meets(Swam)
Daeschner, Emil             196            7          See Note above
Sabatini, John              17             1         
Hines, Bede                 14             1         

        ",hr;
print	a({-href=>$amymsa},h3('AMYMSA')),
	"</center>",
	$q->end_html;
exit;


