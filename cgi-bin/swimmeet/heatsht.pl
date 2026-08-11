#!/usr/local/bin/perl

# heatsht.pl
#  
# 

use CGI qw(:standard);
$q = new CGI;

# HTML VARIABLES
$title = 'AMYMSA Masters Championship Swim Meet Heat Sheet';
$amymsa = '../../AMYMSA-info.html';
$color = '../../water.jpg';

# BEGIN HTML
print	$q->header(),
	"<body background = $color>",
	$q->start_html(-title=>$title),
	"<center>",
        a({-href=>$amymsa},h3('AMYMSA')),
        hr;     
print   pre,b,"
</center><left>


                                  2002  AMYMSA CHAMPIONSHIP MEET - Clarion University
                                                    April 6 & 7, 2002                    1

  -------------------------------               HEAT  8                                   
  Event #1 M/F   1000YD FREESTYLE                1 Frank Kuzma      69 ERIE 20:30.00 _____
  -------------------------------                2 Gaye Domsic      49 ERIE 20:00.00 _____
                                                 3 Nora Higgins     46 GRBG 19:00.00 _____
  HEAT  1                                        4 Marylee Medve    66 SHY  19:15.00 _____
   1 J.Brockenbrough  31 ESPY 11:58.10 _____     5 R.Brockenbrough  67 ESPY 20:00.00 _____
   2 Jim Thornton     49 SEWY 11:45.00 _____     6 Bill Sachse      66 SHY  22:10.00 _____
   3 Bill Powers      37 ESPY 10:55.00 _____    HEAT  9                                   
   4 Chris Oskin      32 ESPY 11:10.00 _____     1 Maureen Gaul     42 GRBG    NT    _____
   5 Tim Ryan         33 ERIE 11:50.00 _____     2 Ben Pamula       72 ERIE 25:00.00 _____
   6 Steve Love       47 GRBG 11:59.00 _____     3 Birdie Hulley    43 ERIE 24:00.00 _____
  HEAT  2                                        4 Elaine Kuzma     64 ERIE 24:30.00 _____
   1 Carol Ide        35 SHY  12:50.00 _____     5 Chris Ruggieri   18 GRBG    NT    _____
   2 Dennis Jack      42 BUTL 12:35.00 _____     6                                   _____
   3 Shawn Modar      24 ESPY 12:00.00 _____                                              
   4 Mark Wagner      42 SHY  12:00.00 _____    ---------------------------------         
   5 Leigh Mather     23 SEWY 12:40.00 _____    Event #2 M/F   200YD MEDLEY RELAY         
   6 Mark Kucherer    40 CLFD 13:00.00 _____    ---------------------------------         
  HEAT  3                                                                                 
   1 Ron Johnston     47 HLBG 13:30.00 _____    HEAT  1                                   
   2 Andre Weisbrod   52 SEWY 13:30.00 _____     1 South Hills    C    SHY   2:03.00 _____
   3 Tina Johnston    37 HLBG 13:30.00 _____     2 Sewickley      A    SEWY  1:58.00 _____
   4 Rosanna Sikora   46 SHY  13:30.00 _____       Jim Thornton 49M, Andre Weisbrod 52M   
   5 Karin Stamford   25 GRBG 13:30.00 _____       Dale Sirinek 56M, Geno Castronovo 63M  
   6 Dale Sirinek     56 SEWY 13:32.00 _____     3 East Suburban  A    ESPY  1:54.00 _____
  HEAT  4                                          Chris Oskin 32M, Shawn Modar 24M       
   1 Dan Pruzinsky    26 GRBG 14:00.00 _____       Bill Powers 37M                        
   2 Frank Cicco      41 BUTL 14:00.00 _____       John Brockenbrough 31M                 
   3 Tricia Raines    32 SHY  13:36.80 _____     4 South Hills    A    SHY   1:57.00 _____
   4 Grace Bojarski   41 ERIE 13:49.80 _____     5 Greensburg     B    GRBG  2:00.00 _____
   5 Ardalan Sadegi   41 SHY  14:00.00 _____       Steve Love 47M, Rob Reda 30M           
   6 Mike Michaelson  38 MDVL 14:10.00 _____       Jonathan Sloan 19M, Dan Pruzinsky 26M  
  HEAT  5                                        6 Corry          A    CORY  2:04.00 _____
   1 Amy Cronk        27 ERIE 16:00.00 _____       Jack McIntyre 55M, Rich Zarger 42M     
   2 Dan Andrus       53 GRBG 15:13.00 _____       Shane McIntyre 32M                     
   3 Peter Lauer      58 GCY  14:30.00 _____       Larry Labowski 31M                     
   4 Geno Castronovo  63 SEWY 14:32.00 _____    HEAT  2                                   
   5 Greg Tower       48 ERIE 15:30.00 _____     1 Greensburg     D    GRBG  2:15.00 _____
   6 Mark Barnhart    55 GRBG 16:00.00 _____       Mark Barnhart 55M, Dan Andrus 53M      
  HEAT  6                                          Doug Hagy 45M, Chris Ruggieri 18M      
   1 Wendy Fagan      38 GCY  17:02.00 _____     2 Erie           A    ERIE  2:10.00 _____
   2 S.Winkleblech    27 MCKP 16:55.00 _____       Greg Phillips 42M, Jeff Chereson 41M   
   3 Dan Harkless     52 BVRC 16:06.20 _____       Kevin Louis 37M, Tim Ryan 33M          
   4 Aimee McKnight   33 GCY  16:20.00 _____     3 Sewickley      B    SEWY  2:08.00 _____
   5 James Zahn       42 GCY  17:00.00 _____       Leigh Mather 23F, Heather Fazekas 24F  
   6 Schneiderlochner 51 SHY  17:06.18 _____       Carol Metzger 45F                      
  HEAT  7                                          Lauri Wroblewski 37F                   
   1 Marlyn Jensen    31 GCY  18:50.00 _____     4 Greensburg     C    GRBG  2:09.00 _____
   2 Tom Mann         53 JMST 18:00.00 _____       Maureen Gaul 42F, Kim Goldstrohm 44F   
   3 Nina Bell        35 MDVL 17:10.00 _____       Karin Stamford 25F                     
   4 Doug Hagy        45 GRBG 17:15.00 _____       Nancy Gorinski 46F                     
   5 Ken Fromnecht    52 SHY  18:00.00 _____     5 South Hills    F    SHY   2:11.00 _____
   6 Dotty Steenson   60 GRBG 18:51.00 _____     6 South Hills    G    SHY   2:19.00 _____
                                            
                                            
                                            
                                            

                                  2002  AMYMSA CHAMPIONSHIP MEET - Clarion University
                                                    April 6 & 7, 2002             2

  HEAT  3                                       ------------------------------            
   1 Erie           C    ERIE  3:30.00 _____    Event #3 M/F   100YD FREESTYLE            
     Emil Daeschner 84M, Ben Pamula 72M         ------------------------------            
     David Acker 56M, Greg Tower 48M                                                      
   2 South Hills    E    SHY   2:30.00 _____    HEAT  1                                   
   3 South Hills    D    SHY   2:30.00 _____     1 Jeff Cole        24 LOCK   :53.00 _____
   4 Erie           B    ERIE  2:30.00 _____     2 Brian Edmister   32 SHY    :52.50 _____
     Frank Kuzma 69M, Mel Trefonoff 60M          3 Chris Oskin      32 ESPY   :52.50 _____
     Gary Brotherson 47M                         4 Jim Thornton     49 SEWY   :52.50 _____
     Charlie Dailey 44M                          5 Dan Confer       32 SHY    :53.00 _____
   5 Erie           D    ERIE  2:40.00 _____     6 Shawn Modar      24 ESPY   :55.00 _____
     Grace Bojarski 41F                         HEAT  2                                   
     Michele Chereson 40F                        1 Leigh Mather     23 SEWY   :57.10 _____
     Beth Maciejewski 34F, Amy Cronk 27F         2 Steve Love       47 GRBG   :56.00 _____
   6 Erie           E    ERIE  3:30.00 _____     3 Kevin Louis      37 ERIE   :55.00 _____
     Elaine Kuzma 64F, Nancy Fuller 55F          4 Ed Haltenhoff    40 LOCK   :55.00 _____
     Kathy Schreckengost 53F                     5 Gary Matyko      49 SHY    :57.00 _____
     Gaye Domsic 49F                             6 Tom Zehmisch     42 GCY    :57.50 _____
  HEAT  4                                       HEAT  3                                   
   1 Grove City     E    GCY     NT    _____     1 Dan Pruzinsky    26 GRBG   :59.00 _____
     Grant McKnight 30M, Carl Walter 41M         2 Frank Cicco      41 BUTL   :58.30 _____
     James Zahn 42M, Tom Zehmisch 42M            3 Jonathan Sloan   19 GRBG   :58.00 _____
   2 Grove City     A    GCY     NT    _____     4 Rob Reda         30 GRBG   :58.15 _____
     Marlyn Jensen 31F, Lauren Kuhn 27F          5 Charlie Dailey   44 ERIE   :58.80 _____
     Diane Sanford 37F, Becca Surgenor 23F       6 Greg Phillips    42 ERIE   :59.00 _____
   3 South Hills    H    SHY   3:34.00 _____    HEAT  4                                   
   4 Greensburg     A    GRBG    NT    _____     1 Gary Brotherson  47 ERIE  1:01.00 _____
     Betty Prycl 80F, Patricia Hart 64F          2 Karin Stamford   25 GRBG  1:00.00 _____
     Betty Schulte 76F, Dotty Steenson 60F       3 Bill Lawrence    49 MDVL   :59.50 _____
   5 Grove City     D    GCY     NT    _____     4 Heather Fazekas  24 SEWY  1:00.00 _____
     Natasha Aque 39F, Ellen Banick 29F          5 Dave Confer      40 SHY   1:00.00 _____
     Diana Berner 54F, Patty Brown 44F           6 Brad Sluss       34 AVY   1:01.00 _____
   6 Allegheny Vall A    AVY     NT    _____    HEAT  5                                   
     Brad Sluss 34M, Randy Campana 42M           1 Omer Akin        55 SHY   1:02.00 _____
     George Plumbo 73M, Scott Garso 44M          2 Shane McIntyre   32 CORY  1:02.00 _____
  HEAT  5                                        3 Mike Michaelson  38 MDVL  1:01.00 _____
   1                                   _____     4 Rick Stuchel     41 SHY   1:01.00 _____
   2 Lock Haven     B    LOCK    NT    _____     5 Brenda Freeman   36 AVY   1:02.00 _____
     Bart Garlick 40M, Oliver Goodman 73M        6 Carol Ide        35 SHY   1:02.50 _____
     Ed Haltenhoff 40M, Steve Muthler 50M       HEAT  6                                   
   3 Allegheny Vall B    AVY     NT    _____     1 Doug Hagy        45 GRBG  1:04.70 _____
     Becky Ross 30F, Brenda Freeman 36F          2 Carl Walter      41 GCY   1:04.00 _____
     Melissa Shaw 44F, Alice Sluss 70F           3 Jeff Chereson    41 ERIE  1:03.00 _____
   4 Lock Haven     A    LOCK    NT    _____     4 Melanie Varner   35 SHY   1:03.50 _____
     Mike Allegretto 22M, Jeff Cole 24M          5 Tricia Raines    32 SHY   1:04.00 _____
     Ben Shortledge 23M, Matt VanEmon 22M        6 Mark Kucherer    40 CLFD  1:05.00 _____
   5 Grove City     C    GCY     NT    _____    HEAT  7                                   
     Wendy Fagan 38F, Jane Gregg 40F             1 Dan Harkless     52 BVRC  1:07.90 _____
     Kathy McGill 37F, Aimee McKnight 33F        2 Mel Trefonoff    60 ERIE  1:06.10 _____
   6                                   _____     3 Tim Ryan         33 ERIE  1:05.00 _____
                                                 4 Dennis Schauman  40 SEWY  1:05.00 _____
                                                 5 Randy Campana    42 AVY   1:07.00 _____
                                                 6 Dan Andrus       53 GRBG  1:07.90 _____
                                            
                                            
                                            
                                            

                                  2002  AMYMSA CHAMPIONSHIP MEET - Clarion University
                                                    April 6 & 7, 2002                    3

  HEAT  8                                       ------------------------------            
   1 Geno Castronovo  63 SEWY  1:09.00 _____    Event #4 M/F   200YD BUTTERFLY            
   2 Rosanna Sikora   46 SHY   1:08.27 _____    ------------------------------            
   3 Scott Garso      44 AVY   1:08.00 _____                                              
   4 E.Somerville     41 BUTL  1:08.10 _____    HEAT  1                                   
   5 Lauri Wroblewski 37 SEWY  1:09.00 _____     1 Mark Kucherer    40 CLFD  2:55.00 _____
   6 Steve Schachner  58 SHY   1:10.00 _____     2 Tim Ryan         33 ERIE  2:30.00 _____
  HEAT  9                                        3 Grace Bojarski   41 ERIE  2:07.00 _____
   1 Beth Maciejewski 34 ERIE  1:10.80 _____     4 Bill Powers      37 ESPY  2:09.00 _____
   2 Kim Goldstrohm   44 GRBG  1:10.00 _____     5 L.Hershberger    45 HLBG  2:40.00 _____
   3 Jane Gregg       40 GCY   1:10.00 _____     6 Dennis Jack      42 BUTL  2:57.00 _____
   4 Jim Longnecker   69 GCY   1:10.00 _____    HEAT  2                                   
   5 Diane Sanford    37 GCY   1:10.00 _____     1 Alan Silliker    51 SHY   3:20.00 _____
   6 Kathy McGill     37 GCY   1:11.00 _____     2 Omer Akin        55 SHY   3:05.00 _____
  HEAT  10                                       3 Rosanna Sikora   46 SHY   3:00.00 _____
   1 Gus Diehl        72 SHY   1:15.00 _____     4 J.Brockenbrough  31 ESPY  3:00.20 _____
   2 Chris Ruggieri   18 GRBG  1:12.00 _____     5 Marlyn Jensen    31 GCY   3:10.00 _____
   3 David Young      49 JMST  1:11.00 _____     6 Jean Zarger      38 CORY  3:25.00 _____
   4 Peter Lauer      58 GCY   1:12.00 _____    HEAT  3                                   
   5 G.Donaldson      45 SEWY  1:15.00 _____     1                                   _____
   6 Tom Zelchoski    52 SHY   1:15.00 _____     2 Bill Sachse      66 SHY   5:10.00 _____
  HEAT  11                                       3 Mark Barnhart    55 GRBG  3:30.00 _____
   1 Scott Casteel    26 UNTY  1:23.50 _____     4 Greg Tower       48 ERIE  3:45.00 _____
   2 Nina Bell        35 MDVL  1:19.00 _____     5                                   _____
   3 Anne Kelly       40 SHY   1:18.00 _____     6                                   _____
   4 Melissa Shaw     44 AVY   1:19.00 _____                                              
   5 Ken Fromnecht    52 SHY   1:20.00 _____    ------------------------------            
   6 K.Schreckengost  53 ERIE  1:24.00 _____    Event #5 M/F   25YD BACKSTROKE            
  HEAT  12                                      ------------------------------            
   1 R.Brockenbrough  67 ESPY  1:30.00 _____                                              
   2 Ellen Banick     29 GCY   1:25.00 _____    HEAT  1                                   
   3 Nora Higgins     46 GRBG  1:25.00 _____     1 Shane McIntyre   32 CORY   :14.00 _____
   4 Jamie Buchanan   21 GCY   1:25.00 _____     2 Jeff Cole        24 LOCK   :13.60 _____
   5 Sue Tower        47 ERIE  1:30.00 _____     3 Brian Edmister   32 SHY    :12.80 _____
   6 Martha Young     47 JMST  1:31.00 _____     4 Andre Weisbrod   52 SEWY   :13.20 _____
  HEAT  13                                       5 Larry Labowski   31 CORY   :14.00 _____
   1 Oliver Goodman   73 LOCK  1:36.10 _____     6 Jonathan Sloan   19 GRBG   :14.10 _____
   2 Alice Sluss      70 AVY   1:36.00 _____    HEAT  2                                   
   3 Diana Berner     54 GCY   1:34.00 _____     1 Becky Ross       30 AVY    :15.00 _____
   4 Rich Zarger      42 CORY  1:35.00 _____     2 Tom Mann         53 JMST   :15.00 _____
   5 Marylee Medve    66 SHY   1:36.00 _____     3 Ben Shortledge   23 LOCK   :14.30 _____
   6 Nancy Fuller     55 ERIE  1:38.20 _____     4 Rob Reda         30 GRBG   :14.37 _____
  HEAT  14                                       5 Jeff Chereson    41 ERIE   :15.00 _____
   1 Betty Prycl      80 GRBG  1:56.60 _____     6 Bill Radack      64 JMST   :15.00 _____
   2 Angela Sorg      45 SHY   1:46.00 _____    HEAT  3                                   
   3 Ken Kantrowitz   61 SHY   1:45.00 _____     1 Bart Garlick     40 LOCK   :16.00 _____
   4 Gaye Domsic      49 ERIE  1:45.00 _____     2 David Young      49 JMST   :16.00 _____
   5 Judy Spahr       61 SHY   1:49.00 _____     3 Greg Phillips    42 ERIE   :16.00 _____
   6 Martha Wilcox    57 SHY   1:58.00 _____     4 Rick Stuchel     41 SHY    :16.00 _____
  HEAT  15                                       5 Diane Sanford    37 GCY    :16.00 _____
   1                                   _____     6 Nancy Gorinski   46 GRBG   :16.02 _____
   2 Rita Diehl       72 SHY   2:30.00 _____  
   3 David Acker      56 ERIE  2:15.00 _____  
   4 Patricia Hart    64 GRBG  2:15.00 _____  
   5                                   _____  
   6                                   _____  
                                              

                                  2002  AMYMSA CHAMPIONSHIP MEET - Clarion University
                                                    April 6 & 7, 2002                 4

  HEAT  4                                       ---------------------------------         
   1 Randy Campana    42 AVY    :17.00 _____    Event #6 M/F   100YD BREASTSTROKE         
   2 M.McMurtrie      43 SHY    :17.00 _____    ---------------------------------         
   3 Nanette Cummings 37 HLBG   :16.50 _____                                              
   4 Mel Trefonoff    60 ERIE   :16.90 _____    HEAT  1                                   
   5 James Zahn       42 GCY    :17.00 _____     1 Glenn Battle     40 SHY   1:10.00 _____
   6 Karin Stamford   25 GRBG   :17.00 _____     2 Mark Wagner      42 SHY   1:09.00 _____
  HEAT  5                                        3 Brian Edmister   32 SHY   1:08.00 _____
   1 Judy Baker       41 SHY    :19.00 _____     4 Chris Oskin      32 ESPY  1:08.50 _____
   2 Greg Bell        53 SHY    :18.00 _____     5 Bob Jenner       46 SHY   1:10.00 _____
   3 Kelli McIntyre   32 ESPY   :17.00 _____     6 Lauren Kuhn      27 GCY   1:11.00 _____
   4 Kim Goldstrohm   44 GRBG   :18.00 _____    HEAT  2                                   
   5 Aimee McKnight   33 GCY    :19.00 _____     1 Bill Lawrence    49 MDVL  1:14.00 _____
   6 Marlyn Jensen    31 GCY    :19.00 _____     2 Mike Allegretto  22 LOCK  1:12.50 _____
  HEAT  6                                        3 L.Hershberger    45 HLBG  1:11.00 _____
   1 Amy Cronk        27 ERIE   :20.00 _____     4 Gary Matyko      49 SHY   1:12.00 _____
   2 Carol Metzger    45 SEWY   :19.60 _____     5 Grant McKnight   30 GCY   1:13.00 _____
   3 Martha Young     47 JMST   :19.00 _____     6 Carl Walter      41 GCY   1:14.00 _____
   4 Jane Gregg       40 GCY    :19.50 _____    HEAT  3                                   
   5 Tom Zelchoski    52 SHY    :20.00 _____     1 Scott Garso      44 AVY   1:16.40 _____
   6 Lori Shoemaker   28 ESPY   :20.00 _____     2 Brad Sluss       34 AVY   1:16.00 _____
  HEAT  7                                        3 Kevin Louis      37 ERIE  1:14.00 _____
   1 Angela Sorg      45 SHY    :21.00 _____     4 Tim Ryan         33 ERIE  1:15.00 _____
   2 Schneiderlochner 51 SHY    :20.62 _____     5 Frank Cicco      41 BUTL  1:16.00 _____
   3 Wendy Fagan      38 GCY    :20.00 _____     6 Greg Phillips    42 ERIE  1:18.00 _____
   4 Michele Chereson 40 ERIE   :20.00 _____    HEAT  4                                   
   5 R.Rosenzweig     61 SHY    :21.00 _____     1 Dennis Schauman  40 SEWY  1:20.00 _____
   6 Diana Berner     54 GCY    :21.50 _____     2 Jeff Chereson    41 ERIE  1:19.00 _____
  HEAT  8                                        3 Debbie Turner    23 SEWY  1:18.00 _____
   1 Scott Casteel    26 UNTY   :23.94 _____     4 Nancy Gorinski   46 GRBG  1:18.92 _____
   2 K.Schreckengost  53 ERIE   :22.00 _____     5 Gary Brotherson  47 ERIE  1:20.00 _____
   3 Patty Brown      44 GCY    :21.90 _____     6 Laurie Berkow    45 SHY   1:21.00 _____
   4 Jamie Buchanan   21 GCY    :22.00 _____    HEAT  5                                   
   5 Ben Pamula       72 ERIE   :23.50 _____     1 Kathy McGill     37 GCY   1:29.00 _____
   6 Nora Higgins     46 GRBG   :24.80 _____     2 Becca Surgenor   23 GCY   1:25.00 _____
  HEAT  9                                        3 Tina Johnston    37 HLBG  1:24.00 _____
   1 Carrie Plumbo    70 AVY    :29.97 _____     4 Dan Andrus       53 GRBG  1:24.80 _____
   2 Martha Wilcox    57 SHY    :27.00 _____     5 Alan Silliker    51 SHY   1:28.00 _____
   3 Marylee Medve    66 SHY    :26.00 _____     6 Dan Harkless     52 BVRC  1:30.00 _____
   4 Kathy Holter     50 SHY    :26.00 _____    HEAT  6                                   
   5 David Acker      56 ERIE   :29.10 _____     1 Greg Bell        53 SHY   1:32.00 _____
   6 Patricia Hart    64 GRBG   :30.00 _____     2 Mark Kucherer    40 CLFD  1:30.00 _____
  HEAT  10                                       3 Omer Akin        55 SHY   1:30.00 _____
   1                                   _____     4 Anne Kelly       40 SHY   1:30.00 _____
   2 Birdie Hulley    43 ERIE   :30.00 _____     5 Lori Shoemaker   28 ESPY  1:30.00 _____
   3 Emil Daeschner   84 ERIE   :30.00 _____     6 Judy Baker       41 SHY   1:35.00 _____
   4 Gaye Domsic      49 ERIE   :30.00 _____    HEAT  7                                   
   5 Betty Prycl      80 GRBG   :31.95 _____     1 Natasha Aque     39 GCY   1:45.00 _____
   6                                   _____     2 Jim Longnecker   69 GCY   1:38.00 _____
  HEAT  11                                       3 Ellen Banick     29 GCY   1:35.00 _____
   1                                   _____     4 Rich Zarger      42 CORY  1:38.00 _____
   2 Rita Diehl       72 SHY    :39.00 _____     5 Jack McIntyre    55 CORY  1:40.00 _____
   3 Betty Schulte    76 GRBG   :36.00 _____     6 Patty Brown      44 GCY   1:45.00 _____
   4 Nancy Daylida    64 AVY    :36.63 _____  
   5                                   _____  
   6                                   _____  
                                              

                                  2002  AMYMSA CHAMPIONSHIP MEET - Clarion University
                                                    April 6 & 7, 2002                    5

  HEAT  8                                       HEAT  4                                   
   1 Dotty Steenson   60 GRBG  1:48.60 _____     1 Melanie Varner   35 SHY    :27.50 _____
   2 Morris Shratter  77 SHY   1:45.00 _____     2 Jonathan Sloan   19 GRBG   :27.10 _____
   3 R.Rosenzweig     61 SHY   1:45.00 _____     3 Seth Runatz      22 SEWY   :27.00 _____
   4 Ken Fromnecht    52 SHY   1:45.00 _____     4 Leigh Mather     23 SEWY   :27.07 _____
   5 K.Schreckengost  53 ERIE  1:47.00 _____     5 Lauren Kuhn      27 GCY    :27.50 _____
   6 Birdie Hulley    43 ERIE  1:52.00 _____     6 Heather Fazekas  24 SEWY   :27.50 _____
  HEAT  9                                       HEAT  5                                   
   1 Judy Spahr       61 SHY   1:57.00 _____     1 Mike Michaelson  38 MDVL   :28.00 _____
   2 Sue Tower        47 ERIE  1:55.00 _____     2 Gary Brotherson  47 ERIE   :28.00 _____
   3 Oliver Goodman   73 LOCK  1:54.20 _____     3 Brenda Freeman   36 AVY    :27.60 _____
   4 Ken Kantrowitz   61 SHY   1:55.00 _____     4 Mel Trefonoff    60 ERIE   :27.90 _____
   5 Kathy Holter     50 SHY   1:56.00 _____     5 Omer Akin        55 SHY    :28.00 _____
   6 Michael Runatz   54 SEWY  2:00.00 _____     6 Doug Hagy        45 GRBG   :28.06 _____
  HEAT  10                                      HEAT  6                                   
   1 Emil Daeschner   84 ERIE  2:30.00 _____     1 Karin Stamford   25 GRBG   :29.00 _____
   2 Marylee Medve    66 SHY   2:08.00 _____     2 Mark Kucherer    40 CLFD   :29.00 _____
   3 R.Brockenbrough  67 ESPY  2:00.00 _____     3 Carol Ide        35 SHY    :28.50 _____
   4 Gaye Domsic      49 ERIE  2:07.00 _____     4 Tricia Raines    32 SHY    :29.00 _____
   5 Bill Sachse      66 SHY   2:10.00 _____     5 Dennis Schauman  40 SEWY   :29.00 _____
   6 Betty Schulte    76 GRBG  2:30.00 _____     6 Geno Castronovo  63 SEWY   :29.50 _____
  HEAT  11                                      HEAT  7                                   
   1                                   _____     1 E.Somerville     41 BUTL   :30.80 _____
   2 Kim Goldstrohm   44 GRBG    NT    _____     2 Randy Campana    42 AVY    :30.00 _____
   3 Elaine Kuzma     64 ERIE  2:49.00 _____     3 Linda Baker      44 SHY    :29.50 _____
   4 Carrie Plumbo    70 AVY   2:58.00 _____     4 Kim Goldstrohm   44 GRBG   :30.00 _____
   5                                   _____     5 Tim Ryan         33 ERIE   :30.00 _____
   6                                   _____     6 Laurie Berkow    45 SHY    :30.90 _____
                                                HEAT  8                                   
  -----------------------------                  1 Kathy McGill     37 GCY    :31.00 _____
  Event #7 M/F   50YD FREESTYLE                  2 Steve Schachner  58 SHY    :31.00 _____
  -----------------------------                  3 Jane Gregg       40 GCY    :31.00 _____
                                                 4 Nanette Cummings 37 HLBG   :31.00 _____
  HEAT  1                                        5 M.McMurtrie      43 SHY    :31.00 _____
   1 Charlie Dailey   44 ERIE   :24.47 _____     6 Tom Zelchoski    52 SHY    :31.00 _____
   2 Glenn Battle     40 SHY    :24.00 _____    HEAT  9                                   
   3 Dan Confer       32 SHY    :23.30 _____     1 Chris Ruggieri   18 GRBG   :32.90 _____
   4 Jeff Cole        24 LOCK   :24.00 _____     2 Beth Maciejewski 34 ERIE   :31.20 _____
   5 Jim Thornton     49 SEWY   :24.33 _____     3 Gus Diehl        72 SHY    :31.00 _____
   6 Bob Jenner       46 SHY    :25.00 _____     4 Rosanna Sikora   46 SHY    :31.15 _____
  HEAT  2                                        5 R.Rosenzweig     61 SHY    :32.00 _____
   1 Tom Zehmisch     42 GCY    :25.90 _____     6 Ellen Banick     29 GCY    :33.00 _____
   2 Shawn Modar      24 ESPY   :25.00 _____    HEAT  10                                  
   3 Gary Matyko      49 SHY    :25.00 _____     1 G.Donaldson      45 SEWY   :34.00 _____
   4 Matt VanEmon     22 LOCK   :25.00 _____     2 Anne Kelly       40 SHY    :33.50 _____
   5 Ben Shortledge   23 LOCK   :25.30 _____     3 Carol Metzger    45 SEWY   :33.00 _____
   6 Bart Garlick     40 LOCK   :25.90 _____     4 Kelli McIntyre   32 ESPY   :33.00 _____
  HEAT  3                                        5 Marlyn Jensen    31 GCY    :34.00 _____
   1 Dan Pruzinsky    26 GRBG   :27.00 _____     6 Wendy Fagan      38 GCY    :34.00 _____
   2 Greg Phillips    42 ERIE   :26.50 _____    HEAT  11                                  
   3 Kevin Louis      37 ERIE   :26.00 _____     1 K.Schreckengost  53 ERIE   :37.00 _____
   4 Rick Stuchel     41 SHY    :26.40 _____     2 Scott Casteel    26 UNTY   :35.90 _____
   5 L.Brockenbrough  31 ESPY   :27.00 _____     3 David Young      49 JMST   :34.00 _____
   6 Dave Confer      40 SHY    :27.00 _____     4 Melissa Shaw     44 AVY    :34.99 _____
                                                 5 Nora Higgins     46 GRBG   :36.00 _____
                                                 6 Jamie Buchanan   21 GCY    :38.00 _____
                                            

                                  2002  AMYMSA CHAMPIONSHIP MEET - Clarion University
                                                    April 6 & 7, 2002                  6

  HEAT  12                                      HEAT  5                                   
   1 R.Brockenbrough  67 ESPY   :40.00 _____     1 Mark Barnhart    55 GRBG  3:30.00 _____
   2 Martha Young     47 JMST   :39.00 _____     2 Schneiderlochner 51 SHY   3:21.00 _____
   3 Alice Sluss      70 AVY    :38.70 _____     3 Jane Gregg       40 GCY   3:12.00 _____
   4 Angela Sorg      45 SHY    :39.00 _____     4 Greg Tower       48 ERIE  3:20.00 _____
   5 Michele Chereson 40 ERIE   :39.00 _____     5 Dotty Steenson   60 GRBG  3:29.50 _____
   6 Diana Berner     54 GCY    :42.00 _____     6 Gus Diehl        72 SHY   3:30.00 _____
  HEAT  13                                      HEAT  6                                   
   1 Martha Wilcox    57 SHY    :52.00 _____     1 Sue Tower        47 ERIE  3:45.00 _____
   2 Gaye Domsic      49 ERIE   :48.00 _____     2 James Zahn       42 GCY   3:32.00 _____
   3 Nancy Fuller     55 ERIE   :45.00 _____     3 Ken Fromnecht    52 SHY   3:30.00 _____
   4 Marylee Medve    66 SHY    :46.01 _____     4 S.Winkleblech    27 MCKP  3:31.00 _____
   5 Birdie Hulley    43 ERIE   :50.00 _____     5 Marlyn Jensen    31 GCY   3:33.00 _____
   6 George Plumbo    73 AVY    :52.36 _____     6 Patty Brown      44 GCY   3:49.00 _____
  HEAT  14                                      HEAT  7                                   
   1 Nancy Daylida    64 AVY   1:05.99 _____     1 Betty Schulte    76 GRBG  5:30.00 _____
   2 David Acker      56 ERIE   :55.50 _____     2 Frank Kuzma      69 ERIE  4:43.00 _____
   3 Betty Prycl      80 GRBG   :53.50 _____     3 Kathy Holter     50 SHY   4:05.00 _____
   4 Carrie Plumbo    70 AVY    :54.21 _____     4 Birdie Hulley    43 ERIE  4:15.00 _____
   5 Patricia Hart    64 GRBG  1:00.00 _____     5 Patricia Hart    64 GRBG  5:15.00 _____
   6 Rita Diehl       72 SHY   1:07.00 _____     6 Maureen Gaul     42 GRBG    NT    _____
                                                                                          
  -------------------------------               --------------------------------          
  Event #8 M/F   200YD BACKSTROKE               Event #9 M/F   50YD BREASTSTROKE          
  -------------------------------               --------------------------------          
                                                                                          
  HEAT  1                                       HEAT  1                                   
   1 Andre Weisbrod   52 SEWY  2:32.00 _____     1 Brad Sluss       34 AVY    :31.00 _____
   2 L.Brockenbrough  31 ESPY  2:30.00 _____     2 Dan Confer       32 SHY    :30.50 _____
   3 Steve Love       47 GRBG  2:25.00 _____     3 Bob Jenner       46 SHY    :30.00 _____
   4 Steve Muthler    50 LOCK  2:28.00 _____     4 Bill Powers      37 ESPY   :30.00 _____
   5 Rob Reda         30 GRBG  2:31.11 _____     5 Chris Oskin      32 ESPY   :30.50 _____
   6 Bill Lawrence    49 MDVL  2:39.00 _____     6 Grant McKnight   30 GCY    :31.20 _____
  HEAT  2                                       HEAT  2                                   
   1 Becky Ross       30 AVY   2:45.00 _____     1 Bart Garlick     40 LOCK   :32.90 _____
   2 Dennis Jack      42 BUTL  2:43.00 _____     2 Mark Wagner      42 SHY    :32.00 _____
   3 Debbie Turner    23 SEWY  2:40.00 _____     3 Lauren Kuhn      27 GCY    :32.00 _____
   4 Larry Labowski   31 CORY  2:40.00 _____     4 L.Hershberger    45 HLBG   :32.00 _____
   5 Laurie Berkow    45 SHY   2:43.50 _____     5 Glenn Battle     40 SHY    :32.00 _____
   6 Tim Ryan         33 ERIE  2:45.00 _____     6 Mike Allegretto  22 LOCK   :33.00 _____
  HEAT  3                                       HEAT  3                                   
   1 Mark Kucherer    40 CLFD  2:50.00 _____     1 Tom Mann         53 JMST   :35.00 _____
   2 Tricia Raines    32 SHY   2:45.60 _____     2 Gary Matyko      49 SHY    :34.00 _____
   3 Greg Phillips    42 ERIE  2:45.00 _____     3 Ben Shortledge   23 LOCK   :33.50 _____
   4 Becca Surgenor   23 GCY   2:45.00 _____     4 Seth Runatz      22 SEWY   :34.00 _____
   5 Ardalan Sadegi   41 SHY   2:50.00 _____     5 Carl Walter      41 GCY    :34.10 _____
   6 Dale Sirinek     56 SEWY  2:50.00 _____     6 Gary Brotherson  47 ERIE   :36.00 _____
  HEAT  4                                       HEAT  4                                   
   1 Lauri Wroblewski 37 SEWY  3:10.00 _____     1 Patty Brown      44 GCY    :37.00 _____
   2 Ron Johnston     47 HLBG  3:07.00 _____     2 Nancy Gorinski   46 GRBG   :36.15 _____
   3 Diane Sanford    37 GCY   2:54.00 _____     3 Dennis Schauman  40 SEWY   :36.00 _____
   4 Amy Cronk        27 ERIE  3:05.00 _____     4 Scott Garso      44 AVY    :36.00 _____
   5 David Young      49 JMST  3:08.00 _____     5 Dan Andrus       53 GRBG   :36.63 _____
   6 Kim Goldstrohm   44 GRBG  3:10.00 _____     6 Tina Johnston    37 HLBG   :37.00 _____
                                            
                                            
                                            

                                  2002  AMYMSA CHAMPIONSHIP MEET - Clarion University
                                                    April 6 & 7, 2002                   7

  HEAT  5                                       HEAT  13                                  
   1 Ellen Banick     29 GCY    :38.00 _____     1 Patricia Hart    64 GRBG  1:35.00 _____
   2 Linda Baker      44 SHY    :37.50 _____     2 Betty Schulte    76 GRBG  1:30.00 _____
   3 Dan Harkless     52 BVRC   :37.40 _____     3 David Acker      56 ERIE  1:18.00 _____
   4 Melanie Varner   35 SHY    :37.50 _____     4 Nancy Daylida    64 AVY   1:27.34 _____
   5 Bill Radack      64 JMST   :37.80 _____     5 Rita Diehl       72 SHY   1:30.00 _____
   6 Omer Akin        55 SHY    :38.00 _____     6 Kim Goldstrohm   44 GRBG    NT    _____
  HEAT  6                                                                                 
   1 Mel Trefonoff    60 ERIE   :39.00 _____    ---------------------------------------   
   2 Nanette Cummings 37 HLBG   :38.60 _____    Event #10 M/F   200YD INDIVIDUAL MEDLEY   
   3 Judy Baker       41 SHY    :38.50 _____    ---------------------------------------   
   4 Jean Zarger      38 CORY   :38.50 _____                                              
   5 Jeff Chereson    41 ERIE   :39.00 _____    HEAT  1                                   
   6 Rich Zarger      42 CORY   :39.10 _____     1 Grant McKnight   30 GCY   2:27.00 _____
  HEAT  7                                        2 Matt VanEmon     22 LOCK  2:24.00 _____
   1 Greg Bell        53 SHY    :41.00 _____     3 Gary Matyko      49 SHY   2:20.00 _____
   2 Jack McIntyre    55 CORY   :40.00 _____     4 Tim Ryan         33 ERIE  2:20.00 _____
   3 Lori Shoemaker   28 ESPY   :40.00 _____     5 Mark Wagner      42 SHY   2:25.00 _____
   4 Karin Stamford   25 GRBG   :40.00 _____     6 Steve Muthler    50 LOCK  2:28.00 _____
   5 Kathy McGill     37 GCY    :40.80 _____    HEAT  2                                   
   6 Anne Kelly       40 SHY    :41.50 _____     1 Leigh Mather     23 SEWY  2:30.20 _____
  HEAT  8                                        2 Larry Labowski   31 CORY  2:30.00 _____
   1 R.Rosenzweig     61 SHY    :45.00 _____     3 Ed Haltenhoff    40 LOCK  2:28.00 _____
   2 Carol Metzger    45 SEWY   :44.60 _____     4 Kevin Louis      37 ERIE  2:30.00 _____
   3 Tom Zelchoski    52 SHY    :43.00 _____     5 L.Brockenbrough  31 ESPY  2:30.00 _____
   4 M.McMurtrie      43 SHY    :44.00 _____     6 Tom Zehmisch     42 GCY   2:32.00 _____
   5 Mike Michaelson  38 MDVL   :45.00 _____    HEAT  3                                   
   6 Martha Young     47 JMST   :45.00 _____     1 Bill Lawrence    49 MDVL  2:35.00 _____
  HEAT  9                                        2 Mike Allegretto  22 LOCK  2:33.00 _____
   1 Geno Castronovo  63 SEWY   :49.00 _____     3 Frank Cicco      41 BUTL  2:32.00 _____
   2 Oliver Goodman   73 LOCK   :45.20 _____     4 L.Hershberger    45 HLBG  2:33.00 _____
   3 Morris Shratter  77 SHY    :45.00 _____     5 Charlie Dailey   44 ERIE  2:35.00 _____
   4 Mark Barnhart    55 GRBG   :45.00 _____     6 Heather Fazekas  24 SEWY  2:35.00 _____
   5 Michele Chereson 40 ERIE   :48.00 _____    HEAT  4                                   
   6 K.Schreckengost  53 ERIE   :49.00 _____     1 Jeff Chereson    41 ERIE  2:45.00 _____
  HEAT  10                                       2 J.Brockenbrough  31 ESPY  2:40.40 _____
   1 Diana Berner     54 GCY    :52.00 _____     3 Debbie Turner    23 SEWY  2:36.00 _____
   2 Ken Kantrowitz   61 SHY    :51.00 _____     4 Karin Stamford   25 GRBG  2:38.00 _____
   3 Amy Cronk        27 ERIE   :50.00 _____     5 Becca Surgenor   23 GCY   2:45.00 _____
   4 Judy Spahr       61 SHY    :51.00 _____     6 Becky Ross       30 AVY   2:47.00 _____
   5 Scott Casteel    26 UNTY   :51.09 _____    HEAT  5                                   
   6 Birdie Hulley    43 ERIE   :52.00 _____     1 Lauri Wroblewski 37 SEWY  2:55.00 _____
  HEAT  11                                       2 Beth Maciejewski 34 ERIE  2:51.60 _____
   1 Bill Sachse      66 SHY   1:00.00 _____     3 Dale Sirinek     56 SEWY  2:50.00 _____
   2 Kathy Holter     50 SHY    :55.00 _____     4 Mark Kucherer    40 CLFD  2:50.00 _____
   3 Jamie Buchanan   21 GCY    :54.00 _____     5 Omer Akin        55 SHY   2:55.00 _____
   4 Greg Phillips    42 ERIE   :55.00 _____     6 Grace Bojarski   41 ERIE  2:55.00 _____
   5 Marylee Medve    66 SHY    :56.02 _____    HEAT  6                                   
   6 Gaye Domsic      49 ERIE  1:00.00 _____     1 Judy Baker       41 SHY   3:10.00 _____
  HEAT  12                                       2 Ron Johnston     47 HLBG  3:05.00 _____
   1 Betty Prycl      80 GRBG  1:12.00 _____     3 Tina Johnston    37 HLBG  2:56.00 _____
   2 George Plumbo    73 AVY   1:09.00 _____     4 Alan Silliker    51 SHY   3:00.00 _____
   3 Michael Runatz   54 SEWY  1:00.00 _____     5 Aimee McKnight   33 GCY   3:10.00 _____
   4 Emil Daeschner   84 ERIE  1:05.00 _____     6 Jim Longnecker   69 GCY   3:11.00 _____
   5 Alice Sluss      70 AVY   1:10.00 _____  
   6 Carrie Plumbo    70 AVY   1:16.00 _____  
                                            

                                  2002  AMYMSA CHAMPIONSHIP MEET - Clarion University
                                                    April 6 & 7, 2002                   8

  HEAT  7                                       HEAT  5                                   
   1 Ken Fromnecht    52 SHY   3:30.00 _____     1 Marlyn Jensen    31 GCY    :15.50 _____
   2 Dotty Steenson   60 GRBG  3:29.80 _____     2 Kim Goldstrohm   44 GRBG   :15.25 _____
   3 Maureen Gaul     42 GRBG  3:16.00 _____     3 E.Somerville     41 BUTL   :15.10 _____
   4 David Young      49 JMST  3:25.00 _____     4 Nancy Gorinski   46 GRBG   :15.20 _____
   5 James Zahn       42 GCY   3:30.00 _____     5 Beth Maciejewski 34 ERIE   :15.40 _____
   6 Natasha Aque     39 GCY   3:37.00 _____     6 Jean Zarger      38 CORY   :15.60 _____
  HEAT  8                                       HEAT  6                                   
   1                                   _____     1 Kelli McIntyre   32 ESPY   :16.00 _____
   2 S.Winkleblech    27 MCKP  3:50.00 _____     2 Omer Akin        55 SHY    :16.00 _____
   3 Martha Young     47 JMST  3:40.00 _____     3 Mel Trefonoff    60 ERIE   :15.90 _____
   4 K.Schreckengost  53 ERIE  3:50.00 _____     4 Martha Young     47 JMST   :16.00 _____
   5 Sue Tower        47 ERIE  3:50.00 _____     5 Greg Bell        53 SHY    :16.00 _____
   6                                   _____     6 Linda Baker      44 SHY    :16.00 _____
  HEAT  9                                       HEAT  7                                   
   1                                   _____     1 Melissa Shaw     44 AVY    :17.03 _____
   2 Elaine Kuzma     64 ERIE  5:41.00 _____     2 Carol Metzger    45 SEWY   :16.50 _____
   3 Frank Kuzma      69 ERIE  4:38.00 _____     3 David Young      49 JMST   :16.00 _____
   4 Ben Pamula       72 ERIE  5:20.00 _____     4 Carl Walter      41 GCY    :16.00 _____
   5                                   _____     5 Ken Kantrowitz   61 SHY    :17.00 _____
   6                                   _____     6 M.McMurtrie      43 SHY    :17.50 _____
                                                HEAT  8                                   
  ------------------------------                 1 Steve Schachner  58 SHY    :19.00 _____
  Event #11 M/F   25YD BUTTERFLY                 2 Rich Zarger      42 CORY   :18.10 _____
  ------------------------------                 3 Doug Hagy        45 GRBG   :17.66 _____
                                                 4 Lori Shoemaker   28 ESPY   :18.00 _____
  HEAT  1                                        5 Anne Kelly       40 SHY    :19.00 _____
   1 Grant McKnight   30 GCY    :12.40 _____     6 Natasha Aque     39 GCY    :19.00 _____
   2 Ed Haltenhoff    40 LOCK   :12.00 _____    HEAT  9                                   
   3 Dan Confer       32 SHY    :11.80 _____     1 Michele Chereson 40 ERIE   :20.00 _____
   4 Jeff Cole        24 LOCK   :11.90 _____     2 K.Schreckengost  53 ERIE   :20.00 _____
   5 Matt VanEmon     22 LOCK   :12.40 _____     3 Alice Sluss      70 AVY    :19.50 _____
   6 Dave Confer      40 SHY    :12.50 _____     4 Schneiderlochner 51 SHY    :19.79 _____
  HEAT  2                                        5 Jack McIntyre    55 CORY   :20.00 _____
   1 Jonathan Sloan   19 GRBG   :12.80 _____     6 Angela Sorg      45 SHY    :21.20 _____
   2 Steve Muthler    50 LOCK   :12.50 _____    HEAT  10                                  
   3 Bart Garlick     40 LOCK   :12.50 _____     1 Birdie Hulley    43 ERIE   :25.00 _____
   4 Seth Runatz      22 SEWY   :12.50 _____     2 Nancy Fuller     55 ERIE   :24.40 _____
   5 Ben Shortledge   23 LOCK   :12.60 _____     3 Ben Pamula       72 ERIE   :24.00 _____
   6 Mike Allegretto  22 LOCK   :12.80 _____     4 Judy Spahr       61 SHY    :24.00 _____
  HEAT  3                                        5 Marylee Medve    66 SHY    :25.00 _____
   1 Becky Ross       30 AVY    :14.00 _____     6 Bill Sachse      66 SHY    :30.00 _____
   2 Brenda Freeman   36 AVY    :13.80 _____    HEAT  11                                  
   3 Rob Reda         30 GRBG   :13.42 _____     1                                   _____
   4 Melanie Varner   35 SHY    :13.50 _____     2 Patricia Hart    64 GRBG   :45.00 _____
   5 Tom Mann         53 JMST   :14.00 _____     3 Martha Wilcox    57 SHY    :30.00 _____
   6 Karin Stamford   25 GRBG   :14.00 _____     4 Emil Daeschner   84 ERIE   :30.00 _____
  HEAT  4                                        5                                   _____
   1 Gary Brotherson  47 ERIE   :14.80 _____     6                                   _____
   2 Greg Phillips    42 ERIE   :14.00 _____                                              
   3 Bob Jenner       46 SHY    :14.00 _____  
   4 Scott Garso      44 AVY    :14.00 _____  
   5 Bill Radack      64 JMST   :14.20 _____  
   6 Shane McIntyre   32 CORY   :15.00 _____  
                                            
                                            
                                            

                                  2002  AMYMSA CHAMPIONSHIP MEET - Clarion University
                                                    April 6 & 7, 2002                   9

  -------------------------------               HEAT  8                                   
  Event #12 M/F   500YD FREESTYLE                1 Chris Ruggieri   18 GRBG  9:54.00 _____
  -------------------------------                2 Amy Cronk        27 ERIE  8:30.00 _____
                                                 3 Schneiderlochner 51 SHY   8:20.18 _____
  HEAT  1                                        4 Martha Young     47 JMST  8:30.00 _____
   1 Mark Wagner      42 SHY   5:45.00 _____     5 R.Brockenbrough  67 ESPY  9:30.00 _____
   2 Jim Thornton     49 SEWY  5:26.00 _____     6 Oliver Goodman   73 LOCK  9:59.00 _____
   3 Chris Oskin      32 ESPY  5:18.00 _____    HEAT  9                                   
   4 Bill Powers      37 ESPY  5:20.00 _____     1                                   _____
   5 Fred Munson      43 SHY   5:30.00 _____     2 Ben Pamula       72 ERIE 12:12.00 _____
   6 J.Brockenbrough  31 ESPY  5:45.00 _____     3 Frank Kuzma      69 ERIE 10:25.00 _____
  HEAT  2                                        4 Elaine Kuzma     64 ERIE 12:02.00 _____
   1 Dennis Jack      42 BUTL  5:52.00 _____     5                                   _____
   2 Steve Love       47 GRBG  5:45.00 _____     6                                   _____
   3 Shawn Modar      24 ESPY  5:45.00 _____                                              
   4 Brian Edmister   32 SHY   5:45.00 _____    -------------------------------------     
   5 Leigh Mather     23 SEWY  5:47.10 _____    Event #13 M/F   200YD FREESTYLE RELAY     
   6 Dave Gorman      44 HLBG  5:55.00 _____    -------------------------------------     
  HEAT  3                                                                                 
   1 Rosanna Sikora   46 SHY   6:40.00 _____    HEAT  1                                   
   2 Tina Johnston    37 HLBG  6:40.00 _____     1 South Hills    C    SHY   1:51.00 _____
   3 Carol Ide        35 SHY   6:15.00 _____     2 Sewickley      A    SEWY  1:41.00 _____
   4 Ron Johnston     47 HLBG  6:30.00 _____       Jim Thornton 49M, Andre Weisbrod 52M   
   5 Andre Weisbrod   52 SEWY  6:40.00 _____       Dale Sirinek 56M, Geno Castronovo 63M  
   6 Grace Bojarski   41 ERIE  6:40.50 _____     3 South Hills    A    SHY   1:36.00 _____
  HEAT  4                                        4 East Suburban  A    ESPY  1:37.00 _____
   1 Barry Shields    49 SHY   6:50.00 _____       Chris Oskin 32M, Shawn Modar 24M       
   2 Ardalan Sadegi   41 SHY   6:45.00 _____       Bill Powers 37M                        
   3 Becca Surgenor   23 GCY   6:45.00 _____       John Brockenbrough 31M                 
   4 Dan Pruzinsky    26 GRBG  6:45.00 _____     5 Sewickley      C    SEWY  1:48.00 _____
   5 Jenny Long       36 HLBG  6:46.00 _____       Debbie Turner 23F, Leigh Mather 23F    
   6 Dale Sirinek     56 SEWY  6:50.00 _____       Heather Fazekas 24F                    
  HEAT  5                                          Lauri Wroblewski 37F                   
   1 Jimmy Goldman    65 SHY   7:15.00 _____     6 South Hills    B    SHY   1:53.00 _____
   2 Peter Lauer      58 GCY   7:02.00 _____    HEAT  2                                   
   3 Greg Tower       48 ERIE  7:00.00 _____     1 Corry          A    CORY  2:20.00 _____
   4 Mike Michaelson  38 MDVL  7:00.00 _____       Jack McIntyre 55M, Rich Zarger 42M     
   5 Geno Castronovo  63 SEWY  7:10.00 _____       Shane McIntyre 32M                     
   6 Aimee McKnight   33 GCY   7:25.00 _____       Larry Labowski 31M                     
  HEAT  6                                        2 South Hills    G    SHY   2:01.00 _____
   1 David Young      49 JMST  7:45.00 _____     3 South Hills    F    SHY   1:53.00 _____
   2 Maureen Gaul     42 GRBG  7:36.00 _____     4 Greensburg     F    GRBG  1:55.00 _____
   3 Steve Schachner  58 SHY   7:30.00 _____       Steve Love 47M, Rob Reda 30M           
   4 Dan Harkless     52 BVRC  7:32.50 _____       Dan Pruzinsky 26M, Doug Hagy 45M       
   5 Tom Mann         53 JMST  7:44.00 _____     5 South Hills    D    SHY   2:09.00 _____
   6 James Zahn       42 GCY   7:45.00 _____     6 South Hills    E    SHY   2:30.00 _____
  HEAT  7                                     
   1 Doug Hagy        45 GRBG  8:20.00 _____  
   2 S.Winkleblech    27 MCKP  8:15.00 _____  
   3 Mark Barnhart    55 GRBG  8:00.00 _____  
   4 Wendy Fagan      38 GCY   8:10.00 _____  
   5 Ken Fromnecht    52 SHY   8:20.00 _____  
   6 Ellen Banick     29 GCY   8:20.00 _____  
                                            
                                            
                                            
                                            

                                  2002  AMYMSA CHAMPIONSHIP MEET - Clarion University
                                                    April 6 & 7, 2002                  10

  HEAT  3                                       HEAT  3                                   
   1 Greensburg     E    GRBG    NT    _____     1 Mike Allegretto  22 LOCK  1:08.00 _____
     Betty Prycl 80F, Patricia Hart 64F          2 Charlie Dailey   44 ERIE  1:07.30 _____
     Betty Schulte 76F, Dotty Steenson 60F       3 Mark Wagner      42 SHY   1:06.00 _____
   2 Erie           G    ERIE  3:10.00 _____     4 Scott Garso      44 AVY   1:06.00 _____
     Elaine Kuzma 64F, Nancy Fuller 55F          5 L.Brockenbrough  31 ESPY  1:08.00 _____
     Grace Bojarski 41F                          6 Debbie Turner    23 SEWY  1:08.00 _____
     Beth Maciejewski 34F                       HEAT  4                                   
   3 Erie           F    ERIE  2:50.00 _____     1 Dan Pruzinsky    26 GRBG  1:10.00 _____
     Emil Daeschner 84M, Ben Pamula 72M          2 Brad Sluss       34 AVY   1:09.00 _____
     Frank Kuzma 69M, Kevin Louis 37M            3 Shawn Modar      24 ESPY  1:08.00 _____
   4 South Hills    I    SHY   3:09.00 _____     4 Lauren Kuhn      27 GCY   1:09.00 _____
   5 Grove City     G    GCY     NT    _____     5 Seth Runatz      22 SEWY  1:10.00 _____
     Natasha Aque 39F, Diana Berner 54F          6 Shane McIntyre   32 CORY  1:10.00 _____
     Jamie Buchanan 21F, Patty Brown 44F        HEAT  5                                   
   6 Allegheny Vall A    AVY     NT    _____     1 Rob Reda         30 GRBG  1:12.10 _____
     Brad Sluss 34M, Randy Campana 42M           2 Dale Sirinek     56 SEWY  1:12.00 _____
     George Plumbo 73M, Scott Garso 44M          3 Heather Fazekas  24 SEWY  1:11.00 _____
  HEAT  4                                        4 Brenda Freeman   36 AVY   1:11.70 _____
   1 Allegheny Vall C    AVY     NT    _____     5 Melanie Varner   35 SHY   1:12.00 _____
     Becky Ross 30F, Brenda Freeman 36F          6 Dave Confer      40 SHY   1:13.00 _____
     Nancy Daylida 64F, Carrie Plumbo 70F       HEAT  6                                   
   2 Grove City     B    GCY     NT    _____     1 Diane Sanford    37 GCY   1:16.00 _____
     Lauren Kuhn 27F, Aimee McKnight 33F         2 Laurie Berkow    45 SHY   1:14.50 _____
     Diane Sanford 37F, Becca Surgenor 23F       3 Tom Mann         53 JMST  1:14.00 _____
   3 Grove City     E    GCY     NT    _____     4 Carol Ide        35 SHY   1:14.00 _____
     Grant McKnight 30M, Carl Walter 41M         5 Jenny Long       36 HLBG  1:15.00 _____
     James Zahn 42M, Tom Zehmisch 42M            6 Becca Surgenor   23 GCY   1:17.00 _____
   4 Grove City     F    GCY     NT    _____    HEAT  7                                   
     Ellen Banick 29F, Wendy Fagan 38F           1 Beth Maciejewski 34 ERIE  1:18.20 _____
     Jane Gregg 40F, Kathy McGill 37F            2 Alan Silliker    51 SHY   1:18.00 _____
   5 Lock Haven     B    LOCK    NT    _____     3 Dave Gorman      44 HLBG  1:18.00 _____
     Bart Garlick 40M, Oliver Goodman 73M        4 Bill Radack      64 JMST  1:18.00 _____
     Ed Haltenhoff 40M, Steve Muthler 50M        5 Nanette Cummings 37 HLBG  1:18.00 _____
   6 Lock Haven     A    LOCK    NT    _____     6 Ron Johnston     47 HLBG  1:20.00 _____
     Mike Allegretto 22M, Jeff Cole 24M         HEAT  8                                   
     Ben Shortledge 23M, Matt VanEmon 22M        1 Anne Kelly       40 SHY   1:28.00 _____
                                                 2 G.Donaldson      45 SEWY  1:25.00 _____
  ---------------------------------------        3 Linda Baker      44 SHY   1:20.00 _____
  Event #14 M/F   100YD INDIVIDUAL MEDLEY        4 Jim Longnecker   69 GCY   1:23.00 _____
  ---------------------------------------        5 Melissa Shaw     44 AVY   1:26.00 _____
                                                 6 Becky Gannon     49 BUTL  1:29.80 _____
  HEAT  1                                       HEAT  9                                   
   1 Ed Haltenhoff    40 LOCK  1:04.00 _____     1 Gus Diehl        72 SHY   1:34.00 _____
   2 Bill Powers      37 ESPY  1:01.00 _____     2 Judy Baker       41 SHY   1:30.00 _____
   3 Dan Confer       32 SHY   1:00.00 _____     3 Aimee McKnight   33 GCY   1:30.00 _____
   4 Brian Edmister   32 SHY   1:01.00 _____     4 Ken Fromnecht    52 SHY   1:30.00 _____
   5 Jeff Cole        24 LOCK  1:01.60 _____     5 Jean Zarger      38 CORY  1:30.10 _____
   6 Steve Muthler    50 LOCK  1:05.00 _____     6 Dotty Steenson   60 GRBG  1:37.90 _____
  HEAT  2                                       HEAT  10                                  
   1 Tom Zehmisch     42 GCY   1:06.00 _____     1 Nancy Fuller     55 ERIE  1:59.90 _____
   2 Matt VanEmon     22 LOCK  1:05.50 _____     2 Angela Sorg      45 SHY   1:51.00 _____
   3 Gary Matyko      49 SHY   1:05.00 _____     3 Jack McIntyre    55 CORY  1:40.00 _____
   4 Grant McKnight   30 GCY   1:05.00 _____     4 Sue Tower        47 ERIE  1:41.00 _____
   5 Larry Labowski   31 CORY  1:06.00 _____     5 Judy Spahr       61 SHY   1:55.00 _____
   6 Kevin Louis      37 ERIE  1:06.00 _____     6 Jimmy Goldman    65 SHY   2:00.00 _____
                                            

                                  2002  AMYMSA CHAMPIONSHIP MEET - Clarion University
                                                    April 6 & 7, 2002                   11

  HEAT  11                                      ------------------------------            
   1 Maureen Gaul     42 GRBG    NT    _____    Event #16 M/F   50YD BUTTERFLY            
   2 Emil Daeschner   84 ERIE  2:35.00 _____    ------------------------------            
   3 Alice Sluss      70 AVY   2:09.00 _____                                              
   4 Martha Wilcox    57 SHY   2:20.00 _____    HEAT  1                                   
   5 Betty Prycl      80 GRBG  2:51.70 _____     1 Steve Muthler    50 LOCK   :27.20 _____
   6                                   _____     2 Jim Thornton     49 SEWY   :26.80 _____
                                                 3 Dan Confer       32 SHY    :25.50 _____
  ----------------------------------             4 Bill Powers      37 ESPY   :26.50 _____
  Event #15 M/F   200YD BREASTSTROKE             5 Glenn Battle     40 SHY    :27.00 _____
  ----------------------------------             6 Ed Haltenhoff    40 LOCK   :27.40 _____
                                                HEAT  2                                   
  HEAT  1                                        1 Dennis Jack      42 BUTL   :28.30 _____
   1 L.Hershberger    45 HLBG  2:40.00 _____     2 Grant McKnight   30 GCY    :28.00 _____
   2 Brian Edmister   32 SHY   2:35.00 _____     3 Matt VanEmon     22 LOCK   :27.70 _____
   3 Chris Oskin      32 ESPY  2:26.50 _____     4 Shawn Modar      24 ESPY   :28.00 _____
   4 Mark Wagner      42 SHY   2:30.00 _____     5 Bart Garlick     40 LOCK   :28.00 _____
   5 Lauren Kuhn      27 GCY   2:35.00 _____     6 Tom Zehmisch     42 GCY    :28.40 _____
   6 Bill Lawrence    49 MDVL  2:45.00 _____    HEAT  3                                   
  HEAT  2                                        1 Scott Garso      44 AVY    :29.40 _____
   1 Laurie Berkow    45 SHY   2:53.00 _____     2 Gary Matyko      49 SHY    :29.00 _____
   2 Steve Love       47 GRBG  2:50.00 _____     3 Kevin Louis      37 ERIE   :28.50 _____
   3 Mike Allegretto  22 LOCK  2:48.00 _____     4 Dave Confer      40 SHY    :28.50 _____
   4 Carl Walter      41 GCY   2:48.00 _____     5 Seth Runatz      22 SEWY   :29.00 _____
   5 Debbie Turner    23 SEWY  2:50.00 _____     6 Charlie Dailey   44 ERIE   :29.80 _____
   6 Melanie Varner   35 SHY   2:58.00 _____    HEAT  4                                   
  HEAT  3                                        1 Heather Fazekas  24 SEWY   :32.00 _____
   1 Dan Andrus       53 GRBG  3:13.00 _____     2 Jean Zarger      38 CORY   :31.80 _____
   2 Dennis Schauman  40 SEWY  3:06.00 _____     3 Brad Sluss       34 AVY    :30.00 _____
   3 Tina Johnston    37 HLBG  3:00.00 _____     4 Leigh Mather     23 SEWY   :30.70 _____
   4 J.Brockenbrough  31 ESPY  3:00.10 _____     5 Tom Mann         53 JMST   :32.00 _____
   5 Ellen Banick     29 GCY   3:10.00 _____     6 Dave Gorman      44 HLBG   :32.00 _____
   6 Randy Campana    42 AVY   3:15.00 _____    HEAT  5                                   
  HEAT  4                                        1 Alan Silliker    51 SHY    :33.00 _____
   1 Natasha Aque     39 GCY   3:39.00 _____     2 Rosanna Sikora   46 SHY    :33.00 _____
   2 Kathy McGill     37 GCY   3:25.00 _____     3 Dan Pruzinsky    26 GRBG   :32.00 _____
   3 Mark Barnhart    55 GRBG  3:20.00 _____     4 Brenda Freeman   36 AVY    :32.70 _____
   4 Lori Shoemaker   28 ESPY  3:20.00 _____     5 Becky Ross       30 AVY    :33.00 _____
   5 Greg Bell        53 SHY   3:25.00 _____     6 Jenny Long       36 HLBG   :33.00 _____
   6 Dan Harkless     52 BVRC  3:40.00 _____    HEAT  6                                   
  HEAT  5                                        1 Shane McIntyre   32 CORY   :35.00 _____
   1 Michael Runatz   54 SEWY  4:00.00 _____     2 E.Somerville     41 BUTL   :34.00 _____
   2 Ken Kantrowitz   61 SHY   3:55.00 _____     3 Carol Ide        35 SHY    :33.50 _____
   3 Patty Brown      44 GCY   3:44.00 _____     4 Ron Johnston     47 HLBG   :34.00 _____
   4 Morris Shratter  77 SHY   3:45.00 _____     5 Beth Maciejewski 34 ERIE   :34.30 _____
   5 R.Rosenzweig     61 SHY   3:55.00 _____     6 Jeff Chereson    41 ERIE   :35.00 _____
   6 Sue Tower        47 ERIE  4:00.00 _____    HEAT  7                                   
  HEAT  6                                        1 Steve Schachner  58 SHY    :38.00 _____
   1 Betty Schulte    76 GRBG  5:30.00 _____     2 Melissa Shaw     44 AVY    :37.00 _____
   2 Frank Kuzma      69 ERIE  4:56.00 _____     3 Ken Kantrowitz   61 SHY    :36.50 _____
   3 R.Brockenbrough  67 ESPY  4:05.00 _____     4 Lauri Wroblewski 37 SEWY   :37.00 _____
   4 Oliver Goodman   73 LOCK  4:08.50 _____     5 Kelli McIntyre   32 ESPY   :37.00 _____
   5 Bill Sachse      66 SHY   5:20.00 _____     6 Doug Hagy        45 GRBG   :38.15 _____
   6 Elaine Kuzma     64 ERIE  6:04.00 _____  
                                              
                                            
                                            

                                  2002  AMYMSA CHAMPIONSHIP MEET - Clarion University
                                                    April 6 & 7, 2002                    12

  HEAT  8                                       HEAT  5                                   
   1 Aimee McKnight   33 GCY    :40.00 _____     1 S.Winkleblech    27 MCKP  1:37.00 _____
   2 Jack McIntyre    55 CORY   :40.00 _____     2 James Zahn       42 GCY   1:32.00 _____
   3 Carol Metzger    45 SEWY   :39.00 _____     3 Becky Gannon     49 BUTL  1:30.12 _____
   4 Rich Zarger      42 CORY   :39.90 _____     4 Gus Diehl        72 SHY   1:32.00 _____
   5 Greg Tower       48 ERIE   :40.00 _____     5 Wendy Fagan      38 GCY   1:35.00 _____
   6 Schneiderlochner 51 SHY    :41.37 _____     6 Peter Lauer      58 GCY   1:40.00 _____
  HEAT  9                                       HEAT  6                                   
   1 Alice Sluss      70 AVY    :53.40 _____     1 Kathy Holter     50 SHY   1:59.00 _____
   2 Dotty Steenson   60 GRBG   :46.10 _____     2 Amy Cronk        27 ERIE  1:45.00 _____
   3 Barry Shields    49 SHY    :42.00 _____     3 Chris Ruggieri   18 GRBG  1:41.00 _____
   4 Natasha Aque     39 GCY    :44.00 _____     4 Sue Tower        47 ERIE  1:44.00 _____
   5 Angela Sorg      45 SHY    :52.00 _____     5 Jimmy Goldman    65 SHY   1:55.00 _____
   6 Judy Spahr       61 SHY    :54.00 _____     6 Frank Kuzma      69 ERIE  2:10.00 _____
  HEAT  10                                      HEAT  7                                   
   1                                   _____     1                                   _____
   2 Betty Prycl      80 GRBG  1:29.30 _____     2 Betty Schulte    76 GRBG  2:30.00 _____
   3 Bill Sachse      66 SHY    :55.00 _____     3 Patricia Hart    64 GRBG  2:20.00 _____
   4 Ben Pamula       72 ERIE  1:09.00 _____     4 Carrie Plumbo    70 AVY   2:25.00 _____
   5                                   _____     5 Maureen Gaul     42 GRBG    NT    _____
   6                                   _____     6                                   _____
                                                                                          
  --------------------------------              ------------------------------            
  Event #17 M/F   100YD BACKSTROKE              Event #18 M/F   25YD FREESTYLE            
  --------------------------------              ------------------------------            
                                                                                          
  HEAT  1                                       HEAT  1                                   
   1 Fred Munson      43 SHY   1:06.00 _____     1 Seth Runatz      22 SEWY   :12.00 _____
   2 Brian Edmister   32 SHY   1:02.00 _____     2 Matt VanEmon     22 LOCK   :11.80 _____
   3 Glenn Battle     40 SHY   1:00.00 _____     3 Jim Thornton     49 SEWY   :11.09 _____
   4 Jeff Cole        24 LOCK  1:01.20 _____     4 Steve Muthler    50 LOCK   :11.50 _____
   5 Andre Weisbrod   52 SEWY  1:04.80 _____     5 Bart Garlick     40 LOCK   :11.90 _____
   6 Rob Reda         30 GRBG  1:06.50 _____     6 Brenda Freeman   36 AVY    :12.20 _____
  HEAT  2                                       HEAT  2                                   
   1 Larry Labowski   31 CORY  1:12.00 _____     1 Heather Fazekas  24 SEWY   :12.60 _____
   2 Debbie Turner    23 SEWY  1:10.00 _____     2 Ben Shortledge   23 LOCK   :12.40 _____
   3 L.Brockenbrough  31 ESPY  1:08.00 _____     3 Doug Hagy        45 GRBG   :12.28 _____
   4 Dave Gorman      44 HLBG  1:10.00 _____     4 Randy Campana    42 AVY    :12.30 _____
   5 Becky Ross       30 AVY   1:12.00 _____     5 Melanie Varner   35 SHY    :12.50 _____
   6 Bill Lawrence    49 MDVL  1:12.00 _____     6 Mike Michaelson  38 MDVL   :13.00 _____
  HEAT  3                                       HEAT  3                                   
   1 Ardalan Sadegi   41 SHY   1:15.00 _____     1 Nancy Gorinski   46 GRBG   :13.78 _____
   2 Tricia Raines    32 SHY   1:14.00 _____     2 Geno Castronovo  63 SEWY   :13.20 _____
   3 Rick Stuchel     41 SHY   1:12.65 _____     3 Dennis Schauman  40 SEWY   :13.00 _____
   4 Laurie Berkow    45 SHY   1:14.00 _____     4 Bill Radack      64 JMST   :13.00 _____
   5 Becca Surgenor   23 GCY   1:15.00 _____     5 Dan Andrus       53 GRBG   :13.59 _____
   6 G.Donaldson      45 SEWY  1:16.00 _____     6 Jenny Long       36 HLBG   :13.80 _____
  HEAT  4                                       HEAT  4                                   
   1 Jim Longnecker   69 GCY   1:27.00 _____     1 Tom Zelchoski    52 SHY    :14.00 _____
   2 Greg Tower       48 ERIE  1:25.00 _____     2 Kathy McGill     37 GCY    :14.00 _____
   3 Diane Sanford    37 GCY   1:16.00 _____     3 Kelli McIntyre   32 ESPY   :14.00 _____
   4 Bill Radack      64 JMST  1:20.00 _____     4 Linda Baker      44 SHY    :14.00 _____
   5 Jane Gregg       40 GCY   1:26.00 _____     5 Shane McIntyre   32 CORY   :14.00 _____
   6 Ron Johnston     47 HLBG  1:27.00 _____     6 E.Somerville     41 BUTL   :14.10 _____
                                            
                                            
                                            

                                  2002  AMYMSA CHAMPIONSHIP MEET - Clarion University
                                                    April 6 & 7, 2002                  13

  HEAT  5                                       HEAT  2                                   
   1 Jane Gregg       40 GCY    :14.50 _____     1 Dave Gorman      44 HLBG  1:12.00 _____
   2 Nanette Cummings 37 HLBG   :14.30 _____     2 Dave Confer      40 SHY   1:08.00 _____
   3 Lauri Wroblewski 37 SEWY   :14.20 _____     3 Dennis Jack      42 BUTL  1:06.00 _____
   4 Jean Zarger      38 CORY   :14.20 _____     4 Ed Haltenhoff    40 LOCK  1:06.00 _____
   5 Chris Ruggieri   18 GRBG   :14.40 _____     5 Debbie Turner    23 SEWY  1:09.00 _____
   6 Lori Shoemaker   28 ESPY   :14.50 _____     6 Dale Sirinek     56 SEWY  1:15.00 _____
  HEAT  6                                       HEAT  3                                   
   1 Anne Kelly       40 SHY    :15.00 _____     1 Lauri Wroblewski 37 SEWY  1:24.00 _____
   2 Steve Schachner  58 SHY    :15.00 _____     2 Larry Labowski   31 CORY  1:20.00 _____
   3 Carol Metzger    45 SEWY   :14.50 _____     3 Jenny Long       36 HLBG  1:17.00 _____
   4 Beth Maciejewski 34 ERIE   :14.60 _____     4 E.Somerville     41 BUTL  1:17.80 _____
   5 R.Rosenzweig     61 SHY    :15.00 _____     5 Alan Silliker    51 SHY   1:21.00 _____
   6 M.McMurtrie      43 SHY    :15.00 _____     6 Tina Johnston    37 HLBG  1:25.00 _____
  HEAT  7                                       HEAT  4                                   
   1 Nora Higgins     46 GRBG   :16.30 _____     1                                   _____
   2 Rich Zarger      42 CORY   :16.00 _____     2 Steve Schachner  58 SHY   1:30.00 _____
   3 Jamie Buchanan   21 GCY    :15.80 _____     3 Grace Bojarski   41 ERIE  1:25.00 _____
   4 Schneiderlochner 51 SHY    :16.00 _____     4 Jim Longnecker   69 GCY   1:28.00 _____
   5 Scott Casteel    26 UNTY   :16.18 _____     5 Jack McIntyre    55 CORY  1:40.00 _____
   6 Diana Berner     54 GCY    :18.00 _____     6                                   _____
  HEAT  8                                       HEAT  5                                   
   1 Michele Chereson 40 ERIE   :19.00 _____     1                                   _____
   2 Nancy Fuller     55 ERIE   :18.91 _____     2 Elaine Kuzma     64 ERIE  3:24.00 _____
   3 Alice Sluss      70 AVY    :18.00 _____     3 Patty Brown      44 GCY   1:41.00 _____
   4 Frank Kuzma      69 ERIE   :18.90 _____     4 Natasha Aque     39 GCY   1:55.00 _____
   5 Angela Sorg      45 SHY    :19.00 _____     5                                   _____
   6 George Plumbo    73 AVY    :20.74 _____     6                                   _____
  HEAT  9                                                                                 
   1                                   _____    -------------------------------           
   2 Carrie Plumbo    70 AVY    :22.90 _____    Event #20 M/F   50YD BACKSTROKE           
   3 Martha Wilcox    57 SHY    :21.00 _____    -------------------------------           
   4 Elaine Kuzma     64 ERIE   :21.40 _____                                              
   5 Jimmy Goldman    65 SHY    :25.00 _____    HEAT  1                                   
   6                                   _____     1 Rob Reda         30 GRBG   :29.81 _____
  HEAT  10                                       2 Jeff Cole        24 LOCK   :28.50 _____
   1                                   _____     3 Glenn Battle     40 SHY    :28.00 _____
   2 Nancy Daylida    64 AVY    :28.32 _____     4 Andre Weisbrod   52 SEWY   :28.50 _____
   3 Betty Prycl      80 GRBG   :25.60 _____     5 Ben Shortledge   23 LOCK   :29.70 _____
   4 Rita Diehl       72 SHY    :26.00 _____     6 Matt VanEmon     22 LOCK   :29.90 _____
   5                                   _____    HEAT  2                                   
   6                                   _____     1 Rick Stuchel     41 SHY    :32.56 _____
                                                 2 L.Hershberger    45 HLBG   :32.00 _____
  -------------------------------                3 Larry Labowski   31 CORY   :30.00 _____
  Event #19 M/F   100YD BUTTERFLY                4 L.Brockenbrough  31 ESPY   :31.00 _____
  -------------------------------                5 Charlie Dailey   44 ERIE   :32.20 _____
                                                 6 Randy Campana    42 AVY    :33.00 _____
  HEAT  1                                       HEAT  3                                   
   1 Steve Love       47 GRBG  1:06.00 _____     1 Tricia Raines    32 SHY    :34.80 _____
   2 Brad Sluss       34 AVY   1:00.00 _____     2 Jeff Chereson    41 ERIE   :34.00 _____
   3 Bill Powers      37 ESPY   :57.50 _____     3 Nancy Gorinski   46 GRBG   :33.48 _____
   4 Jim Thornton     49 SEWY   :59.60 _____     4 Brenda Freeman   36 AVY    :33.50 _____
   5 Glenn Battle     40 SHY   1:00.00 _____     5 Becky Ross       30 AVY    :34.00 _____
   6 Tom Zehmisch     42 GCY   1:06.00 _____     6 Shane McIntyre   32 CORY   :35.00 _____
                                            
                                            
                                            

                                  2002  AMYMSA CHAMPIONSHIP MEET - Clarion University
                                                    April 6 & 7, 2002                   14

  HEAT  4                                       HEAT  3                                   
   1 Bill Radack      64 JMST   :35.60 _____     1 Mike Michaelson  38 MDVL  2:30.00 _____
   2 Diane Sanford    37 GCY    :35.00 _____     2 Barry Shields    49 SHY   2:30.00 _____
   3 Dave Gorman      44 HLBG   :35.00 _____     3 Jenny Long       36 HLBG  2:25.00 _____
   4 Laurie Berkow    45 SHY    :35.00 _____     4 Scott Garso      44 AVY   2:26.50 _____
   5 Nanette Cummings 37 HLBG   :35.50 _____     5 Carl Walter      41 GCY   2:30.00 _____
   6 Jenny Long       36 HLBG   :36.00 _____     6 Lauri Wroblewski 37 SEWY  2:31.00 _____
  HEAT  5                                       HEAT  4                                   
   1 James Zahn       42 GCY    :39.00 _____     1 Becca Surgenor   23 GCY   2:40.00 _____
   2 Greg Bell        53 SHY    :38.00 _____     2 Peter Lauer      58 GCY   2:37.00 _____
   3 Lauren Kuhn      27 GCY    :36.00 _____     3 Grace Bojarski   41 ERIE  2:31.00 _____
   4 G.Donaldson      45 SEWY   :37.00 _____     4 Dennis Schauman  40 SEWY  2:35.00 _____
   5 Kelli McIntyre   32 ESPY   :38.00 _____     5 Dan Harkless     52 BVRC  2:37.50 _____
   6 M.McMurtrie      43 SHY    :39.00 _____     6 Greg Tower       48 ERIE  2:40.00 _____
  HEAT  6                                       HEAT  5                                   
   1 Dotty Steenson   60 GRBG   :44.00 _____     1 Melissa Shaw     44 AVY   2:49.00 _____
   2 Amy Cronk        27 ERIE   :40.00 _____     2 Geno Castronovo  63 SEWY  2:46.00 _____
   3 Jane Gregg       40 GCY    :40.00 _____     3 Alan Silliker    51 SHY   2:43.00 _____
   4 Wendy Fagan      38 GCY    :40.00 _____     4 Dan Andrus       53 GRBG  2:45.00 _____
   5 Gus Diehl        72 SHY    :42.00 _____     5 Becky Gannon     49 BUTL  2:46.50 _____
   6 R.Rosenzweig     61 SHY    :44.00 _____     6 Jim Longnecker   69 GCY   2:50.00 _____
  HEAT  7                                       HEAT  6                                   
   1 Scott Casteel    26 UNTY   :51.10 _____     1 S.Winkleblech    27 MCKP  3:03.00 _____
   2 Diana Berner     54 GCY    :48.00 _____     2 Wendy Fagan      38 GCY   2:58.00 _____
   3 Peter Lauer      58 GCY    :45.00 _____     3 Aimee McKnight   33 GCY   2:50.00 _____
   4 Michele Chereson 40 ERIE   :48.00 _____     4 Jimmy Goldman    65 SHY   2:55.00 _____
   5 Jamie Buchanan   21 GCY    :49.50 _____     5 Tom Zelchoski    52 SHY   3:00.00 _____
   6 Jimmy Goldman    65 SHY    :55.00 _____     6 Gus Diehl        72 SHY   3:10.00 _____
  HEAT  8                                       HEAT  7                                   
   1 Emil Daeschner   84 ERIE  1:20.00 _____     1 Ken Kantrowitz   61 SHY   3:45.00 _____
   2 Martha Wilcox    57 SHY    :59.00 _____     2 Nora Higgins     46 GRBG  3:16.00 _____
   3 Nora Higgins     46 GRBG   :55.40 _____     3 Chris Ruggieri   18 GRBG  3:12.00 _____
   4 Kathy Holter     50 SHY    :58.00 _____     4 G.Donaldson      45 SEWY  3:15.00 _____
   5 Betty Schulte    76 GRBG  1:10.00 _____     5 R.Brockenbrough  67 ESPY  3:30.00 _____
   6 Nancy Daylida    64 AVY   1:24.23 _____     6 Oliver Goodman   73 LOCK  3:48.30 _____
                                                HEAT  8                                   
  -------------------------------                1                                   _____
  Event #21 M/F   200YD FREESTYLE                2 Maureen Gaul     42 GRBG    NT    _____
  -------------------------------                3 Nancy Fuller     55 ERIE  3:51.80 _____
                                                 4 Rita Diehl       72 SHY   5:30.00 _____
  HEAT  1                                        5                                   _____
   1 J.Brockenbrough  31 ESPY  2:07.50 _____     6                                   _____
   2 Shawn Modar      24 ESPY  2:04.00 _____                                              
   3 Chris Oskin      32 ESPY  1:56.50 _____    ---------------------------------         
   4 Fred Munson      43 SHY   2:03.00 _____    Event #22 M/F   25YD BREASTSTROKE         
   5 Leigh Mather     23 SEWY  2:04.13 _____    ---------------------------------         
   6 Ed Haltenhoff    40 LOCK  2:08.00 _____                                              
  HEAT  2                                       HEAT  1                                   
   1 Dan Pruzinsky    26 GRBG  2:15.00 _____     1 L.Hershberger    45 HLBG   :14.00 _____
   2 Tom Zehmisch     42 GCY   2:11.00 _____     2 Mike Allegretto  22 LOCK   :13.80 _____
   3 Kevin Louis      37 ERIE  2:08.00 _____     3 Dan Confer       32 SHY    :10.50 _____
   4 Dave Gorman      44 HLBG  2:10.00 _____     4 Dave Confer      40 SHY    :11.80 _____
   5 Dennis Jack      42 BUTL  2:12.00 _____     5 Ben Shortledge   23 LOCK   :14.00 _____
   6 Carol Ide        35 SHY   2:17.00 _____     6 Lauren Kuhn      27 GCY    :14.00 _____
                                            
                                            
                                            
                                            

                                  2002  AMYMSA CHAMPIONSHIP MEET - Clarion University
                                                    April 6 & 7, 2002                     15

                                           
  HEAT  2                                       ---------------------------------------     
   1 Seth Runatz      22 SEWY   :15.00 _____    Event #23 M/F   400YD INDIVIDUAL MEDLEY     
   2 Brad Sluss       34 AVY    :15.00 _____    ---------------------------------------     
   3 Grant McKnight   30 GCY    :14.50 _____                                                
   4 Bart Garlick     40 LOCK   :14.90 _____    HEAT  1                                     
   5 Charlie Dailey   44 ERIE   :15.00 _____     1 J.Brockenbrough  31 ESPY  5:55.00 _______
   6 Carl Walter      41 GCY    :15.90 _____     2 L.Brockenbrough  31 ESPY  5:30.00 _______
  HEAT  3                                        3 Steve Love       47 GRBG  5:25.00 _______
   1 Jean Zarger      38 CORY   :17.60 _____     4 Steve Muthler    50 LOCK  5:30.00 _______
   2 Randy Campana    42 AVY    :17.30 _____     5 Bill Lawrence    49 MDVL  5:44.00 _______
   3 Rick Stuchel     41 SHY    :16.02 _____     6 Tricia Raines    32 SHY   5:57.00 _______
   4 Nancy Gorinski   46 GRBG   :16.18 _____    HEAT  2                                     
   5 Nanette Cummings 37 HLBG   :17.30 _____     1 Linda Baker      44 SHY   6:30.00 _______
   6 Ellen Banick     29 GCY    :17.80 _____     2 Dale Sirinek     56 SEWY  6:10.00 _______
  HEAT  4                                        3 Andre Weisbrod   52 SEWY  5:59.00 _______
   1 Kathy McGill     37 GCY    :18.70 _____     4 Rosanna Sikora   46 SHY   6:00.00 _______
   2 Linda Baker      44 SHY    :18.00 _____     5 Grace Bojarski   41 ERIE  6:26.70 _______
   3 Greg Bell        53 SHY    :18.00 _____     6                                   _______
   4 Lori Shoemaker   28 ESPY   :18.00 _____    HEAT  3                                     
   5 Diane Sanford    37 GCY    :18.00 _____     1                                   _______
   6 Kelli McIntyre   32 ESPY   :19.00 _____     2 S.Winkleblech    27 MCKP  7:56.00 _______
  HEAT  5                                        3 Judy Baker       41 SHY   7:10.00 _______
   1 Morris Shratter  77 SHY    :20.00 _____     4 Mark Barnhart    55 GRBG  7:50.00 _______
   2 Carol Metzger    45 SEWY   :19.90 _____     5                                   _______
   3 Judy Baker       41 SHY    :19.00 _____     6                                   _______
   4 Oliver Goodman   73 LOCK   :19.20 _____  
   5 Peter Lauer      58 GCY    :20.00 _____  
   6 Jack McIntyre    55 CORY   :20.00 _____  
  HEAT  6                                     
   1 Patty Brown      44 GCY    :22.00 _____  
   2 Rich Zarger      42 CORY   :20.10 _____  
   3 Tom Zelchoski    52 SHY    :20.00 _____  
   4 M.McMurtrie      43 SHY    :20.00 _____  
   5 Natasha Aque     39 GCY    :21.00 _____  
   6 Scott Casteel    26 UNTY   :22.57 _____  
  HEAT  7                                     
   1 Ben Pamula       72 ERIE   :26.00 _____  
   2 Michele Chereson 40 ERIE   :24.00 _____  
   3 Diana Berner     54 GCY    :23.00 _____  
   4 Jamie Buchanan   21 GCY    :23.00 _____  
   5 Kathy Holter     50 SHY    :24.00 _____  
   6 George Plumbo    73 AVY    :28.46 _____  
  HEAT  8                                     
   1                                   _____  
   2 Nancy Fuller     55 ERIE   :30.00 _____  
   3 Emil Daeschner   84 ERIE   :29.00 _____  
   4 Michael Runatz   54 SEWY   :30.00 _____  
   5 Carrie Plumbo    70 AVY    :35.48 _____  
   6                                   _____  
  HEAT  9                                     
   1                                   _____  
   2 Nancy Daylida    64 AVY    :40.41 _____  
   3 Rita Diehl       72 SHY    :38.00 _____  
   4 Jimmy Goldman    65 SHY    :40.00 _____  
   5                                   _____  
   6                                   _____  
                                              
        ",hr;
print	a({-href=>$amymsa},h3('AMYMSA')),
	"</center>",
	$q->end_html;
exit;

