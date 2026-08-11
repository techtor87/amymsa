#!/usr/bin/perl

# sewy.pl
# Template for final results 
# 

use CGI qw(:standard);
$q = new CGI;
$script = 'test2.pl';

# HTML VARIABLES
$color = '../../gifiles/green.gif';
$title = '';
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
<P ALIGN=center>
<FONT COLOR='red'><B><BIG><BIG>Results of FINALS</BIG></BIG></B></FONT>
<A NAME='top'></A><BIG><BIG><B><FONT COLOR='red'>Greensburg</FONT></B></BIG></BIG>
<FONT COLOR='red'><B>November 19, 2000</B></FONT>
<TEXT='black'>
<HR>
<A href='#1'>Ev #1   </A>M/F   200YD FREESTYLE RELAY             <A href='#2'>Ev #2   </A>M/F   100YD I.M.                        
<A href='#3'>Ev #3   </A>M/F   200YD BREASTSTROKE                <A href='#4'>Ev #4   </A>M/F   50YD BUTTERFLY                    
<A href='#5'>Ev #5   </A>M/F   100YD BACKSTROKE                  <A href='#6'>Ev #6   </A>M/F   25YD FREESTYLE                    
<A href='#7'>Ev #7   </A>M/F   100YD BUTTERFLY                   <A href='#8'>Ev #8   </A>M/F   50YD BACKSTROKE                   
<A href='#9'>Ev #9   </A>M/F   200YD FREESTYLE                   <A href='#10'>Ev #10  </A>M/F   25YD BREASTSTROKE                 
<A href='#11'>Ev #11  </A>MIXED   200YD MEDLEY RELAY              <A href='#12'>Ev #12  </A>M/F   400YD I.M.                        
<HR>
<A NAME='1'></A>
<P>
     {<A href='#top'>Top of Page</A>}
        ---------------------------------                                                       
        Ev #1 M/F   200YD FREESTYLE RELAY                                                       
        ---------------------------------                                                       
<A NAME='0'></A>
<P>
                                                                                                
                     FEMALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP:  140                                                                        
        1   Greensburg           B              164  F  GRBG                  2:16.02           
           Leslie Waugaman 41F, Deneen Pavlik 35F, Nancy Gorinski 45F                           
           Kim Goldstrohm 43F                                                                   
             :34.65   1:13.40   1:44.32   2:16.02                                               
             :34.65    :38.75    :30.92    :31.70                                               
            Cumberland           B              160  F  CUMB                    SCR             
           Solveig Gruber 49F, Rosanna Sikora 45F, Missy Dowling 23F                            
           Laurie Robinson 43F                                                                  
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP:  180                                                                        
        1   Allegheny Valley     A              198  F  AVY                   2:50.23           
           Shauna Zukowski 30F, Alice Sluss 69F, Tanya Felts 30F                                
           Carrie Plumbo 69F                                                                    
             :32.23   1:14.86   1:54.55   2:50.23                                               
             :32.23    :42.63    :39.69    :55.68                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP:  220                                                                        
        1   Cumberland           A              247  F  CUMB                  3:12.47           
           Donna Brown 41F, Marylee Medve 65F, Betty Robinson 78F                               
           Charlene St.Amand 63F                                                                
            Greensburg           A              245  F  GRBG                    SCR             
           Betty Prycl 79F, Patricia Hart 63F, Stacey Collins 28F                               
<A NAME='0'></A>
<P>
           Betty Schulte 75F                                                                    
                       MALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP:  140                                                                        
        1   Butler               A              159  M  BUTL                  1:42.33           
           Bruce Ziegler 42M, Dennis Jack 41M, Frank Cicco 40M                                  
           Randy McElwain 36M                                                                   
             :24.51    :50.95   1:16.70   1:42.33                                               
             :24.51    :26.44    :25.75    :25.63                                               
        2   Sewickley            A              161  M  SEWY                  1:43.38           
           Dale Sirinek 55M, Mike Kelton 24 M, Scott Tufts 52M, Bill White 30M                  
             :29.12    :57.26   1:19.84   1:43.38                                               
             :29.12    :28.14    :22.58    :23.54                                               
        3   East Suburban        A              159  M  ESPY                  1:47.86           
           Chris Laughrey 50M, John Brockenbrough 42M, Bill Powers 36M                          
           Chris Oskin 30M                                                                      
             :30.72    :57.81   1:22.59   1:47.86                                               
             :30.72    :27.09    :24.78    :25.27                                               
        4   Greensburg           C              169  M  GRBG                  1:54.36           
           Doug Hagy 43M, Ken Couperus 34M, John Kuzmkowski 46M, Steve Love 46M                 
             :31.00    :58.95   1:28.10   1:54.36                                               
             :31.00    :27.95    :29.15    :26.26                                               
        5   Allegheny Valley     B              168  M  AVY                   2:11.26           
           Brad Sluss 33M, Joe Lukacs 31M, John McCann 52M, Jim Poston 52M                      
             :27.36    :59.72   1:39.16   2:11.26                                               
             :27.36    :32.36    :39.44    :32.10                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP:  260                                                                        
        1   Erie                 A              290  M  ERIE                  3:07.41           
           Emil Daeschner 83M, Ben Pamula 71M, Frank Kuzma 68M, Chet Hearn 68M                  
             :45.00   1:44.21   2:20.82   3:07.41                                               
             :45.00    :59.21    :36.61    :46.59                                               
                                                                                                
<A NAME='2'></A>
<P>
     {<A href='#top'>Top of Page</A>}
        -----------------------------------                                                     
        Ev #2 M/F   100YD INDIVIDUAL MEDLEY                                                     
        -----------------------------------                                                     
<A NAME='0'></A>
<P>
                                                                                                
                     FEMALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 20-24                                                                       
        1   Nikki Clifford                      23   F  SH                    1:05.06           
             :30.42   1:05.06                                                                   
             :30.42    :34.64                                                                   
            Missy Dowling                       23   F  CUMB                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   Aimee Beal                          28   F  SH                    1:35.58           
             :44.66   1:35.58                                                                   
             :44.66    :50.92                                                                   
        2   Shannon Winkleblech                 26   F  MCKP                  1:42.76           
             :47.32   1:42.76                                                                   
             :47.32    :55.44                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   Laura Brockenbrough                 30   F  ESPY                  1:10.99           
             :33.10   1:10.99                                                                   
             :33.10    :37.89                                                                   
        2   Kim Murphy                          31   F  GCY                   1:11.97           
             :33.04   1:11.97                                                                   
             :33.04    :38.93                                                                   
        3   Carol Ide                           34   F  SH                    1:14.36           
             :35.71   1:14.36                                                                   
             :35.71    :38.65                                                                   
        4   AnneMichel Lyons                    30   F  ESPY                  1:14.86           
             :36.59   1:14.86                                                                   
             :36.59    :38.27                                                                   
        5   Shauna Zukowski                     30   F  AVY                   1:16.38           
             :35.84   1:16.38                                                                   
             :35.84    :40.54                                                                   
        6   Wynne Everett                       31   F  AVY                   1:31.82           
             :42.53   1:31.82                                                                   
             :42.53    :49.29                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   Tina Yande                          36   F  HLBG                  1:17.77           
             :38.51   1:17.77                                                                   
             :38.51    :39.26                                                                   
        2   Jane Gregg                          39   F  GCY                   1:27.29           
             :40.71   1:27.29                                                                   
             :40.71    :46.58                                                                   
        3   Anne Kelly                          39   F  SH                    1:33.33           
             :47.48   1:33.33                                                                   
             :47.48    :45.85                                                                   
            Jennifer Long                       35   F  HLBG                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   Kim Goldstrohm                      43   F  GRBG                  1:20.54           
             :35.83   1:20.54                                                                   
             :35.83    :44.71                                                                   
        2   Maureen Gaul                        41   F  LVY                   1:29.28           
             :41.13   1:29.28                                                                   
             :41.13    :48.15                                                                   
        3   Melissa Shaw                        43   F  AVY                   1:31.52           
             :41.87   1:31.52                                                                   
             :41.87    :49.65                                                                   
        4   Pam Nenno                           43   F  ESPY                  1:33.01           
             :42.53   1:33.01                                                                   
             :42.53    :50.48                                                                   
        5   Donna Brown                         41   F  CUMB                  1:37.64           
             :48.14   1:37.64                                                                   
             :48.14    :49.50                                                                   
            Angela Sorg                         44   F  BDFD                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   Solveig Gruber                      49   F  CUMB                  1:30.45           
             :43.57   1:30.45                                                                   
             :43.57    :46.88                                                                   
        2   Sue Tower                           46   F  ERIE                  1:48.48           
             :52.57   1:48.48                                                                   
             :52.57    :55.91                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   Kathleen Alter                      50   F  NKY                   1:36.32           
             :44.65   1:36.32                                                                   
             :44.65    :51.67                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 55-59                                                                       
            Martha Wilcox                       56   F  BDFD                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   Judy Spahr                          60   F  SH                    2:05.63           
             :59.64   2:05.63                                                                   
             :59.64   1:05.99                                                                   
        2   Charlene St.Amand                   63   F  CUMB                  2:08.81           
            1:00.14   2:08.81                                                                   
            1:00.14   1:08.67                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   Marylee Medve                       65   F  CUMB                  1:58.89           
             :58.31   1:58.89                                                                   
             :58.31   1:00.58                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
        1   Peg Menges                          74   F  SH                    2:08.50           
             :58.18   2:08.50                                                                   
             :58.18   1:10.32                                                                   
        2   Phyl Charnes                        72   F  HCY                   2:28.89           
            1:09.20   2:28.89                                                                   
            1:09.20   1:19.69                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 75-79                                                                       
        1   Betty Robinson                      78   F  CUMB                  2:41.22           
            1:14.72   2:41.22                                                                   
<A NAME='0'></A>
<P>
            1:14.72   1:26.50                                                                   
                       MALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 18-19                                                                       
            George Klein                        18   M  GRBG                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   Sean Gallagher                      29   M  CUMB                  1:02.09           
             :28.19   1:02.09                                                                   
             :28.19    :33.90                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   Chris Oskin                         30   M  ESPY                  1:08.72           
             :31.70   1:08.72                                                                   
             :31.70    :37.02                                                                   
        2   Tom MacDonald                       34   M  SH                    1:08.78           
             :32.78   1:08.78                                                                   
             :32.78    :36.00                                                                   
        3   Ken Couperus                        34   M  GRBG                  1:14.24           
             :35.31   1:14.24                                                                   
             :35.31    :38.93                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   Randy McElwain                      36   M  BUTL                  1:03.22           
             :28.89   1:03.22                                                                   
             :28.89    :34.33                                                                   
        2   Bill Powers                         36   M  ESPY                  1:05.88           
             :31.49   1:05.88                                                                   
             :31.49    :34.39                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   Frank Cicco                         40   M  BUTL                  1:01.28           
             :27.22   1:01.28                                                                   
             :27.22    :34.06                                                                   
        2   Bruce Ziegler                       42   M  BUTL                  1:05.37           
             :31.87   1:05.37                                                                   
             :31.87    :33.50                                                                   
        3   Randy Wymer                         44   M  BUTL                  1:10.84           
             :32.39   1:10.84                                                                   
             :32.39    :38.45                                                                   
        4   Loren Hershberger                   44   M  HLBG                  1:11.64           
             :34.50   1:11.64                                                                   
             :34.50    :37.14                                                                   
        5   Dennis Jack                         41   M  BUTL                  1:11.93           
             :32.96   1:11.93                                                                   
             :32.96    :38.97                                                                   
        6   John Brockenbrough                  42   M  ESPY                  1:18.23           
             :37.57   1:18.23                                                                   
             :37.57    :40.66                                                                   
        7   James Zahn                          41   M  GCY                   1:23.31           
             :40.27   1:23.31                                                                   
             :40.27    :43.04                                                                   
        8   Tom Nenno                           43   M  ESPY                  1:50.88           
             :58.40   1:50.88                                                                   
             :58.40    :52.48                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   Gary Matyko                         48   M  SH                    1:05.23           
             :31.17   1:05.23                                                                   
             :31.17    :34.06                                                                   
        2   Bill Lawrence                       48   M  MDVL                  1:10.32           
             :33.24   1:10.32                                                                   
             :33.24    :37.08                                                                   
        3   Mike Gavin                          45   M  SH                    1:10.54           
             :33.39   1:10.54                                                                   
             :33.39    :37.15                                                                   
        4   Gary Abbate                         46   M  HCY                   1:12.18           
             :33.78   1:12.18                                                                   
             :33.78    :38.40                                                                   
        5   Greg Tower                          47   M  ERIE                  1:20.44           
             :36.92   1:20.44                                                                   
             :36.92    :43.52                                                                   
        6   John Kuzmkowski                     46   M  GRBG                  1:21.59           
             :39.20   1:21.59                                                                   
             :39.20    :42.39                                                                   
        7   Ron Johnston                        46   M  HLBG                  1:23.65           
             :40.54   1:23.65                                                                   
             :40.54    :43.11                                                                   
        8   Barry Shields                       48   M  SH                    1:24.08           
             :40.11   1:24.08                                                                   
             :40.11    :43.97                                                                   
            Steve Stocksdale                    46   M  SH                      SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   Scott Tufts                         52   M  SEWY                  1:19.55           
             :38.49   1:19.55                                                                   
             :38.49    :41.06                                                                   
        2   Chris Laughrey                      50   M  ESPY                  1:25.93           
             :40.66   1:25.93                                                                   
             :40.66    :45.27                                                                   
        3   Dan Andrus                          52   M  GRBG                  1:34.63           
             :45.35   1:34.63                                                                   
             :45.35    :49.28                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 55-59                                                                       
        1   J.D. Griffith                       57   M  JNST                  1:21.97           
             :39.18   1:21.97                                                                   
             :39.18    :42.79                                                                   
        2   Bob Gardner                         59   M  CUMB                  1:23.15           
             :40.51   1:23.15                                                                   
             :40.51    :42.64                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   Ken Kantrowitz                      60   M  SH                    1:50.30           
             :51.21   1:50.30                                                                   
             :51.21    :59.09                                                                   
            Paul Castronovo                     62   M  SEWY                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   Frank Kuzma                         68   M  ERIE                  2:24.85           
            1:12.56   2:24.85                                                                   
            1:12.56   1:12.29                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
        1   Ben Pamula                          71   M  ERIE                  2:19.74           
            1:02.40   2:19.74                                                                   
            1:02.40   1:17.34                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 80-84                                                                       
        1   Paul Crago                          80   M  WHEL                  2:03.08           
             :55.95   2:03.08                                                                   
             :55.95   1:07.13                                                                   
        2   Emil Daeschner                      83   M  ERIE                  2:05.19           
            1:02.52   2:05.19                                                                   
            1:02.52   1:02.67                                                                   
        3   Bede Hines                          82   M  HLBG                  3:17.06           
            1:28.30   3:17.06                                                                   
            1:28.30   1:48.76                                                                   
                                                                                                
<A NAME='3'></A>
<P>
     {<A href='#top'>Top of Page</A>}
        ------------------------------                                                          
        Ev #3 M/F   200YD BREASTSTROKE                                                          
        ------------------------------                                                          
<A NAME='0'></A>
<P>
                                                                                                
                     FEMALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   Becky Ross                          29   F  AVY                   3:05.65           
             :42.86   1:29.82   2:17.77   3:05.65                                               
             :42.86    :46.96    :47.95    :47.88                                               
        2   Marcy Sarber                        28   F  SH                    3:45.36           
             :52.99   1:50.08   2:47.68   3:45.36                                               
             :52.99    :57.09    :57.60    :57.68                                               
            Stacey Collins                      28   F  GRBG                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   AnneMichel Lyons                    30   F  ESPY                  3:01.69           
             :40.79   1:25.67   2:12.63   3:01.69                                               
             :40.79    :44.88    :46.96    :49.06                                               
        2   Shauna Zukowski                     30   F  AVY                   3:04.58           
             :41.67   1:29.15   2:17.62   3:04.58                                               
             :41.67    :47.48    :48.47    :46.96                                               
        3   Tanya Felts                         30   F  AVY                   4:12.06           
             :55.20   1:57.94   3:04.14   4:12.06                                               
             :55.20   1:02.74   1:06.20   1:07.92                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   Tina Yande                          36   F  HLBG                  2:53.18           
             :39.96   1:23.72   2:08.68   2:53.18                                               
             :39.96    :43.76    :44.96    :44.50                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
            Laurie Robinson                     44   F  CUMB                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   Kathy Holter                        49   F  SH                    4:22.68           
            1:04.39   2:12.46   3:20.31   4:22.68                                               
            1:04.39   1:08.07   1:07.85   1:02.37                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   Elaine Kuzma                        63   F  ERIE                  6:22.14           
            1:21.59   3:00.13   4:43.77   6:22.14                                               
            1:21.59   1:38.54   1:43.64   1:38.37                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
        1   Peg Menges                          74   F  SH                    5:19.01           
            1:14.25   2:34.85   3:57.74   5:19.01                                               
            1:14.25   1:20.60   1:22.89   1:21.27                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 75-79                                                                       
        1   Betty Schulte                       75   F  GRBG                  5:23.85           
            1:17.64   2:41.38   4:03.76   5:23.85                                               
<A NAME='0'></A>
<P>
            1:17.64   1:23.74   1:22.38   1:20.09                                               
                       MALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   Bill White                          30   M  SEWY                  2:23.31           
             :31.09   1:06.25   1:43.57   2:23.31                                               
             :31.09    :35.16    :37.32    :39.74                                               
        2   Brad Sluss                          33   M  AVY                   2:55.84           
             :38.03   1:21.24   2:07.24   2:55.84                                               
             :38.03    :43.21    :46.00    :48.60                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   Glenn Battle                        39   M  SH                    2:41.63           
             :37.22   1:18.93   2:00.59   2:41.63                                               
             :37.22    :41.71    :41.66    :41.04                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   Gary Matyko                         48   M  SH                    2:41.16           
             :39.21   1:20.48   2:00.76   2:41.16                                               
             :39.21    :41.27    :40.28    :40.40                                               
        2   Gary Abbate                         46   M  HCY                   2:50.30           
             :37.91   1:21.01   2:05.64   2:50.30                                               
             :37.91    :43.10    :44.63    :44.66                                               
        3   Steve Love                          46   M  GRBG                  2:54.50           
             :38.72   1:22.38   2:07.90   2:54.50                                               
             :38.72    :43.66    :45.52    :46.60                                               
        4   Greg Tower                          47   M  ERIE                  3:41.24           
             :50.10   1:46.97   2:44.79   3:41.24                                               
             :50.10    :56.87    :57.82    :56.45                                               
            Lee Gustafson                       49   M  HCY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   Mark Barnhart                       54   M  GRBG                  3:08.85           
             :44.54   1:32.48   2:21.09   3:08.85                                               
             :44.54    :47.94    :48.61    :47.76                                               
        2   Omer Akin                           54   M  SH                    3:13.75           
             :43.94   1:32.96   2:24.17   3:13.75                                               
             :43.94    :49.02    :51.21    :49.58                                               
        3   John McCann                         52   M  AVY                   3:53.84           
             :54.39   1:52.51   2:53.57   3:53.84                                               
             :54.39    :58.12   1:01.06   1:00.27                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 55-59                                                                       
        1   J.D. Griffith                       57   M  JNST                  3:06.51           
             :42.97   1:30.47   2:18.31   3:06.51                                               
             :42.97    :47.50    :47.84    :48.20                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   Chet Hearn                          68   M  ERIE                  3:23.18           
             :45.72   1:36.41   2:29.69   3:23.18                                               
             :45.72    :50.69    :53.28    :53.49                                               
        2   Jim Longnecker                      68   M  GCY                   3:44.47           
             :48.54   1:44.63   2:44.79   3:44.47                                               
             :48.54    :56.09   1:00.16    :59.68                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 75-79                                                                       
        1   Morris Shratter                     76   M  SH                    3:59.81           
             :53.53   1:52.35   2:54.92   3:59.81                                               
             :53.53    :58.82   1:02.57   1:04.89                                               
                                                                                                
<A NAME='4'></A>
<P>
     {<A href='#top'>Top of Page</A>}
        --------------------------                                                              
        Ev #4 M/F   50YD BUTTERFLY                                                              
        --------------------------                                                              
<A NAME='0'></A>
<P>
                                                                                                
                     FEMALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 20-24                                                                       
            Missy Dowling                       23   F  CUMB                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   Melissa Varlas                      27   F  SH                     :29.35           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   Kim Murphy                          31   F  GCY                    :30.18           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
            Jennifer Long                       35   F  HLBG                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   Kim Goldstrohm                      43   F  GRBG                   :35.01           
        2   Maureen Gaul                        41   F  LVY                    :40.92           
        3   Pam Nenno                           43   F  ESPY                   :40.93           
        4   Melissa Shaw                        43   F  AVY                    :41.08           
        5   Sue Jeffries                        40   F  NKY                    :41.62           
            Angela Sorg                         44   F  BDFD                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   Sue Tower                           46   F  ERIE                   :52.93           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   Kathleen Alter                      50   F  NKY                    :38.55           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   Elaine Kuzma                        63   F  ERIE                  1:20.16           
        2   Patricia Hart                       63   F  GRBG                  1:46.97           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   Alice Sluss                         69   F  AVY                    :56.97           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
        1   Peg Menges                          74   F  SH                     :59.45           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 75-79                                                                       
<A NAME='0'></A>
<P>
        1   Betty Prycl                         79   F  GRBG                  1:16.77           
                       MALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 18-19                                                                       
            George Klein                        18   M  GRBG                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 20-24                                                                       
        1   Mike Kelton                         24   M  SEWY                   :25.11           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   Sean Gallagher                      29   M  CUMB                   :26.79           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   Tim Ryan                            32   M  ERIE                   :31.55           
            Joe Chichester                      32   M  HLBG                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   Jack Merinar                        38   M  HCY                    :29.15           
            Mark Haugh                          39   M  AVY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   Bruce Ziegler                       42   M  BUTL                   :28.91           
        2   Dennis Jack                         41   M  BUTL                   :29.88           
        3   Frank Cicco                         40   M  BUTL                   :30.02           
        4   Loren Hershberger                   44   M  HLBG                   :31.29           
        5   Randy Wymer                         44   M  BUTL                   :32.45           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   Gary Matyko                         48   M  SH                     :28.75           
        2   Gary Abbate                         46   M  HCY                    :31.04           
        3   Bill Lawrence                       48   M  MDVL                   :31.96           
        4   Greg Tower                          47   M  ERIE                   :36.24           
        5   Barry Shields                       48   M  SH                     :38.22           
        6   Greg Lilly                          45   M  JNST                   :38.63           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   Chris Laughrey                      50   M  ESPY                   :34.56           
        2   Scott Tufts                         52   M  SEWY                   :34.63           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 55-59                                                                       
        1   J.D. Griffith                       57   M  JNST                   :36.50           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   Ken Kantrowitz                      60   M  SH                     :38.83           
            Paul Castronovo                     62   M  SEWY                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   Frank Kuzma                         68   M  ERIE                  1:26.65           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 80-84                                                                       
            Paul Crago                          80   M  WHEL                    SCR             
                                                                                                
<A NAME='5'></A>
<P>
     {<A href='#top'>Top of Page</A>}
        ----------------------------                                                            
        Ev #5 M/F   100YD BACKSTROKE                                                            
        ----------------------------                                                            
<A NAME='0'></A>
<P>
                                                                                                
                     FEMALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 20-24                                                                       
        1   Nikki Clifford                      23   F  SH                    1:16.94           
             :56.03   1:16.94                                                                   
             :56.03    :20.91                                                                   
            Missy Dowling                       23   F  CUMB                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   Shannon Winkleblech                 26   F  MCKP                  1:48.51           
            1:13.81   1:48.51                                                                   
            1:13.81    :34.70                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   Laura Brockenbrough                 30   F  ESPY                  1:08.53           
             :33.32   1:08.53                                                                   
             :33.32    :35.21                                                                   
        2   Wynne Everett                       31   F  AVY                   1:35.00           
             :45.44   1:35.00                                                                   
             :45.44    :49.56                                                                   
        3   Tanya Felts                         30   F  AVY                   1:40.12           
             :46.57   1:40.12                                                                   
             :46.57    :53.55                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   Donna Brown                         41   F  CUMB                  1:41.66           
             :52.49   1:41.66                                                                   
             :52.49    :49.17                                                                   
        2   Leslie Waugaman                     41   F  GRBG                  1:42.14           
             :46.05   1:42.14                                                                   
             :46.05    :56.09                                                                   
            Laurie Robinson                     44   F  CUMB                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   Rosanna Sikora                      45   F  CUMB                  1:19.94           
             :38.91   1:19.94                                                                   
             :38.91    :41.03                                                                   
        2   Solveig Gruber                      49   F  CUMB                  1:39.62           
             :48.13   1:39.62                                                                   
             :48.13    :51.49                                                                   
        3   Kathy Holter                        49   F  SH                    2:09.23           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   Tingle Barnes                       54   F  SH                    1:35.80           
             :45.33   1:35.80                                                                   
             :45.33    :50.47                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   Charlene St.Amand                   63   F  CUMB                  2:05.82           
             :58.92   2:05.82                                                                   
             :58.92   1:06.90                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   Marylee Medve                       65   F  CUMB                  1:54.28           
             :56.30   1:54.28                                                                   
             :56.30    :57.98                                                                   
        2   Carrie Plumbo                       69   F  AVY                   2:22.80           
            1:07.65   2:22.80                                                                   
            1:07.65   1:15.15                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
        1   Phyl Charnes                        72   F  HCY                   2:03.38           
            1:21.85   2:03.38                                                                   
            1:21.85    :41.53                                                                   
        2   Peg Menges                          74   F  SH                    2:03.46           
             :59.29   2:03.46                                                                   
             :59.29   1:04.17                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 75-79                                                                       
        1   Betty Schulte                       75   F  GRBG                  2:35.91           
            1:18.61   2:35.91                                                                   
            1:18.61   1:17.30                                                                   
        2   Betty Robinson                      78   F  CUMB                  2:42.30           
            1:11.73   2:42.30                                                                   
<A NAME='0'></A>
<P>
            1:11.73   1:30.57                                                                   
                       MALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 20-24                                                                       
        1   Mike Kelton                         24   M  SEWY                  1:03.24           
             :31.16   1:03.24                                                                   
             :31.16    :32.08                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   Tom MacDonald                       34   M  SH                    1:00.69           
             :28.93   1:00.69                                                                   
             :28.93    :31.76                                                                   
        2   Brad Sluss                          33   M  AVY                   1:06.85           
             :31.99   1:06.85                                                                   
             :31.99    :34.86                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   Glenn Battle                        39   M  SH                     :59.72           
             :29.23    :59.72                                                                   
             :29.23    :30.49                                                                   
        2   Randy McElwain                      36   M  BUTL                  1:03.82           
             :29.91   1:03.82                                                                   
             :29.91    :33.91                                                                   
        3   Bill Powers                         36   M  ESPY                  1:09.56           
             :33.71   1:09.56                                                                   
             :33.71    :35.85                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   Bill Lawrence                       48   M  MDVL                  1:15.23           
             :36.60   1:15.23                                                                   
             :36.60    :38.63                                                                   
            Steve Stocksdale                    46   M  SH                      SCR             
            Lee Gustafson                       49   M  HCY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   Mark Barnhart                       54   M  GRBG                  1:34.02           
             :46.57   1:34.02                                                                   
             :46.57    :47.45                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 55-59                                                                       
        1   Bob Gardner                         59   M  CUMB                  1:20.81           
             :40.24   1:20.81                                                                   
             :40.24    :40.57                                                                   
        2   Dale Sirinek                        55   M  SEWY                  1:22.63           
             :39.95   1:22.63                                                                   
             :39.95    :42.68                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   Jim Longnecker                      68   M  GCY                   1:27.10           
             :42.22   1:27.10                                                                   
             :42.22    :44.88                                                                   
        2   Chet Hearn                          68   M  ERIE                  1:30.08           
             :43.27   1:30.08                                                                   
             :43.27    :46.81                                                                   
        3   Al Puhalla                          67   M  CUMB                  1:41.33           
            1:10.98   1:41.33                                                                   
            1:10.98    :30.35                                                                   
        4   Jack Cribbs                         67   M  GRBG                  2:15.11           
            1:02.59   2:15.11                                                                   
            1:02.59   1:12.52                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
        1   Ben Pamula                          71   M  ERIE                  2:01.98           
             :57.25   2:01.98                                                                   
             :57.25   1:04.73                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 80-84                                                                       
        1   Emil Daeschner                      83   M  ERIE                  2:26.85           
            1:12.92   2:26.85                                                                   
            1:12.92   1:13.93                                                                   
                                                                                                
<A NAME='6'></A>
<P>
     {<A href='#top'>Top of Page</A>}
        --------------------------                                                              
        Ev #6 M/F   25YD FREESTYLE                                                              
        --------------------------                                                              
<A NAME='0'></A>
<P>
                                                                                                
                     FEMALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   Aimee Beal                          28   F  SH                     :16.56           
        2   Jen Phillips                        28   F  SH                     :16.70           
        3   Marcy Sarber                        28   F  SH                     :18.70           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   AnneMichel Lyons                    30   F  ESPY                   :12.93           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   Jane Gregg                          39   F  GCY                    :14.36           
        2   Deneen Pavlik                       35   F  GRBG                   :17.67           
            Jennifer Long                       35   F  HLBG                    SCR             
            Anne Kelly                          39   F  SH                      SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   Kim Goldstrohm                      43   F  GRBG                   :13.63           
        2   Sue Jeffries                        40   F  NKY                    :14.26           
        3   Pam Nenno                           43   F  ESPY                   :15.39           
        4   Leslie Waugaman                     41   F  GRBG                   :15.83           
        5   Birdie Hulley                       42   F  ERIE                   :21.19           
            Elizabeth Chamberlain               40   F  BUTL                    DQ              
            Teresa Hood                         42   F  SH                      SCR             
            Carol Metzger                       44   F  SEWY                    SCR             
            Angela Sorg                         44   F  BDFD                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   Nancy Gorinski                      45   F  GRBG                   :14.38           
        2   Sue Tower                           46   F  ERIE                   :19.49           
            EmmyLou Noel                        47   F  GRBG                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   Kathleen Alter                      50   F  NKY                    :16.36           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 55-59                                                                       
            Martha Wilcox                       56   F  BDFD                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   Elaine Kuzma                        63   F  ERIE                   :22.51           
        2   Patricia Hart                       63   F  GRBG                   :29.25           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   Alice Sluss                         69   F  AVY                    :17.18           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
        1   Phyl Charnes                        72   F  HCY                    :21.44           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 75-79                                                                       
<A NAME='0'></A>
<P>
        1   Betty Robinson                      78   F  CUMB                   :24.69           
                       MALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 20-24                                                                       
        1   Mike Kelton                         24   M  SEWY                   :11.12           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   Sean Gallagher                      29   M  CUMB                   :11.46           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   Chris Oskin                         30   M  ESPY                   :11.70           
        2   Joe Lukacs                          31   M  AVY                    :14.09           
            Joe Chichester                      32   M  HLBG                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
            Mark Haugh                          39   M  AVY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   Bruce Ziegler                       42   M  BUTL                   :11.09           
        2   Frank Cicco                         40   M  BUTL                   :12.03           
        3   Randy Wymer                         44   M  BUTL                   :12.32           
        4   Dennis Jack                         41   M  BUTL                   :12.60           
        5   Randy Campana                       41   M  NKY                    :13.21           
        6   James Zahn                          41   M  GCY                    :13.35           
        7   Doug Hagy                           43   M  GRBG                   :13.75           
        8   Tom Nenno                           43   M  ESPY                   :15.94           
            Andy Schlicht                       44   M  BUTL                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   Vincent Kristobeck                  47   M  JNST                   :12.36           
        2   Steve Love                          46   M  GRBG                   :12.61           
        3   John Kuzmkowski                     46   M  GRBG                   :13.53           
        4   Tom Haralam                         47   M  GCY                    :13.63           
            Bill Lawrence                       48   M  MDVL                    SCR             
            Dick Lynn                           47   M  SEWY                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   Omer Akin                           54   M  SH                     :13.10           
        2   Scott Tufts                         52   M  SEWY                   :13.67           
        3   Dan Andrus                          52   M  GRBG                   :14.31           
        4   Jim Poston                          52   M  AVY                    :14.99           
        5   John McCann                         52   M  AVY                    :17.25           
        6   Bob Kelly                           53   M  AVY                    :19.18           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   David Robinson                      60   M  SH                     :15.19           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   Al Puhalla                          67   M  CUMB                   :15.78           
        2   Jack Cribbs                         67   M  GRBG                   :23.70           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
        1   Jack Conry                          74   M  NKY                    :19.94           
        2   George Plumbo                       72   M  AVY                    :20.74           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 80-84                                                                       
        1   John Sabatini                       81   M  AVY                    :20.97           
        2   Bede Hines                          82   M  HLBG                   :27.04           
            Paul Crago                          80   M  WHEL                    SCR             
            Bill Berger                         80   M  GCY                     SCR             
                                                                                                
<A NAME='7'></A>
<P>
     {<A href='#top'>Top of Page</A>}
        ---------------------------                                                             
        Ev #7 M/F   100YD BUTTERFLY                                                             
        ---------------------------                                                             
<A NAME='0'></A>
<P>
                                                                                                
                     FEMALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 20-24                                                                       
        1   Nikki Clifford                      23   F  SH                    1:03.91           
             :30.05   1:03.91                                                                   
             :30.05    :33.86                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   Becky Ross                          29   F  AVY                   1:19.53           
             :36.70   1:19.53                                                                   
             :36.70    :42.83                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   Kim Murphy                          31   F  GCY                   1:10.68           
             :32.51   1:10.68                                                                   
             :32.51    :38.17                                                                   
        2   Shauna Zukowski                     30   F  AVY                   1:33.39           
             :40.64   1:33.39                                                                   
             :40.64    :52.75                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   Judy Spahr                          60   F  SH                    2:08.75           
            1:01.94   2:08.75                                                                   
            1:01.94   1:06.81                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 75-79                                                                       
        1   Betty Prycl                         79   F  GRBG                  3:05.29           
            1:27.47   3:05.29                                                                   
<A NAME='0'></A>
<P>
            1:27.47   1:37.82                                                                   
                       MALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   Bill White                          30   M  SEWY                   :58.57           
             :27.74    :58.57                                                                   
             :27.74    :30.83                                                                   
        2   Tim Ryan                            32   M  ERIE                  1:12.18           
             :33.19   1:12.18                                                                   
             :33.19    :38.99                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   Glenn Battle                        39   M  SH                    1:00.40           
             :28.64   1:00.40                                                                   
             :28.64    :31.76                                                                   
        2   Randy McElwain                      36   M  BUTL                  1:01.97           
             :28.52   1:01.97                                                                   
             :28.52    :33.45                                                                   
        3   Jack Merinar                        38   M  HCY                   1:06.63           
             :31.39   1:06.63                                                                   
             :31.39    :35.24                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   Mark Wagner                         41   M  SH                    1:09.30           
             :32.15   1:09.30                                                                   
             :32.15    :37.15                                                                   
        2   Loren Hershberger                   44   M  HLBG                  1:16.15           
             :34.39   1:16.15                                                                   
             :34.39    :41.76                                                                   
        3   John Brockenbrough                  42   M  ESPY                  1:26.48           
             :38.36   1:26.48                                                                   
             :38.36    :48.12                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   Greg Tower                          47   M  ERIE                  1:31.18           
             :40.67   1:31.18                                                                   
             :40.67    :50.51                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   Chris Laughrey                      50   M  ESPY                  1:26.30           
             :38.66   1:26.30                                                                   
             :38.66    :47.64                                                                   
        2   Mark Barnhart                       54   M  GRBG                  1:32.17           
             :44.04   1:32.17                                                                   
             :44.04    :48.13                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 55-59                                                                       
        1   Dale Sirinek                        55   M  SEWY                  1:23.43           
             :37.43   1:23.43                                                                   
             :37.43    :46.00                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   Ken Kantrowitz                      60   M  SH                    1:49.45           
             :53.41   1:49.45                                                                   
             :53.41    :56.04                                                                   
            Paul Castronovo                     62   M  SEWY                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   Frank Kuzma                         68   M  ERIE                  3:23.52           
            1:35.77   3:23.52                                                                   
            1:35.77   1:47.75                                                                   
                                                                                                
<A NAME='8'></A>
<P>
     {<A href='#top'>Top of Page</A>}
        ---------------------------                                                             
        Ev #8 M/F   50YD BACKSTROKE                                                             
        ---------------------------                                                             
<A NAME='0'></A>
<P>
                                                                                                
                     FEMALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 20-24                                                                       
            Missy Dowling                       23   F  CUMB                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   Melissa Varlas                      27   F  SH                     :31.63           
        2   Aimee Beal                          28   F  SH                     :45.71           
        3   Jen Phillips                        28   F  SH                     :48.28           
        4   Marcy Sarber                        28   F  SH                     :54.08           
            Stacey Collins                      28   F  GRBG                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   Laura Brockenbrough                 30   F  ESPY                   :31.62           
        2   Shauna Zukowski                     30   F  AVY                    :37.09           
        3   Tanya Felts                         30   F  AVY                    :42.59           
        4   Wynne Everett                       31   F  AVY                    :44.03           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   Tina Yande                          36   F  HLBG                   :41.70           
            Anne Kelly                          39   F  SH                      SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   Laurie Robinson                     44   F  CUMB                   :34.24           
        2   Sue Jeffries                        40   F  NKY                    :40.66           
        3   Maureen Gaul                        41   F  LVY                    :43.11           
        4   Melissa Shaw                        43   F  AVY                    :45.09           
        5   Donna Brown                         41   F  CUMB                   :45.46           
        6   Leslie Waugaman                     41   F  GRBG                   :46.34           
        7   Birdie Hulley                       42   F  ERIE                   :56.61           
            Angela Sorg                         44   F  BDFD                    SCR             
            Teresa Hood                         42   F  SH                      SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   Rosanna Sikora                      45   F  CUMB                   :38.57           
        2   Sue Tower                           46   F  ERIE                   :50.58           
        3   Kathy Holter                        49   F  SH                    1:01.30           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   Tingle Barnes                       54   F  SH                     :37.57           
        2   Kathleen Alter                      50   F  NKY                    :42.25           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 55-59                                                                       
            Martha Wilcox                       56   F  BDFD                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   Charlene St.Amand                   63   F  CUMB                   :59.50           
        2   Judy Spahr                          60   F  SH                    1:04.25           
        3   Elaine Kuzma                        63   F  ERIE                  1:06.91           
        4   Patricia Hart                       63   F  GRBG                  1:10.48           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   Alice Sluss                         69   F  AVY                    :52.37           
        2   Marylee Medve                       65   F  CUMB                   :52.93           
        3   Carrie Plumbo                       69   F  AVY                   1:02.95           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
        1   Phyl Charnes                        72   F  HCY                    :54.68           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 75-79                                                                       
        1   Betty Robinson                      78   F  CUMB                  1:09.70           
<A NAME='0'></A>
<P>
        2   Betty Schulte                       75   F  GRBG                  1:16.34           
                       MALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 18-19                                                                       
            George Klein                        18   M  GRBG                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 20-24                                                                       
        1   Mike Kelton                         24   M  SEWY                   :28.41           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   Chris Oskin                         30   M  ESPY                   :32.05           
        2   Ken Couperus                        34   M  GRBG                   :34.53           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   Bill Powers                         36   M  ESPY                   :31.47           
            Mark Haugh                          39   M  AVY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   Mark Wagner                         41   M  SH                     :34.36           
        2   Frank Cicco                         40   M  BUTL                   :36.71           
        3   Randy Campana                       41   M  NKY                    :37.57           
            Tom Nenno                           43   M  ESPY                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   Tom Haralam                         47   M  GCY                    :39.44           
        2   Greg Lilly                          45   M  JNST                   :40.59           
        3   Ron Johnston                        46   M  HLBG                   :41.32           
            Lee Gustafson                       49   M  HCY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   Omer Akin                           54   M  SH                     :40.19           
        2   Jim Poston                          52   M  AVY                    :45.28           
        3   Bob Kelly                           53   M  AVY                    :53.24           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 55-59                                                                       
        1   Bob Gardner                         59   M  CUMB                   :37.41           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   David Robinson                      60   M  SH                     :36.46           
            Paul Castronovo                     62   M  SEWY                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   Chet Hearn                          68   M  ERIE                   :43.18           
        2   Al Puhalla                          67   M  CUMB                   :46.67           
        3   Jack Cribbs                         67   M  GRBG                  1:00.23           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
        1   Ben Pamula                          71   M  ERIE                   :53.39           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 80-84                                                                       
        1   Emil Daeschner                      83   M  ERIE                  1:01.02           
        2   Bede Hines                          82   M  HLBG                  1:34.41           
            Bill Berger                         80   M  GCY                     SCR             
                                                                                                
<A NAME='9'></A>
<P>
     {<A href='#top'>Top of Page</A>}
        ---------------------------                                                             
        Ev #9 M/F   200YD FREESTYLE                                                             
        ---------------------------                                                             
<A NAME='0'></A>
<P>
                                                                                                
                     FEMALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 20-24                                                                       
            Nikki Clifford                      23   F  SH                      SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   Becky Ross                          29   F  AVY                   2:30.39           
             :34.86   1:13.24   1:51.57   2:30.39                                               
             :34.86    :38.38    :38.33    :38.82                                               
        2   Aimee Beal                          28   F  SH                    2:52.42           
             :38.49   1:22.84   2:08.57   2:52.42                                               
             :38.49    :44.35    :45.73    :43.85                                               
        3   Shannon Winkleblech                 26   F  MCKP                  3:06.01           
             :44.03   1:32.79   2:21.62   3:06.01                                               
             :44.03    :48.76    :48.83    :44.39                                               
            Stacey Collins                      28   F  GRBG                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   Carol Ide                           34   F  SH                    2:17.71           
             :31.78   1:06.26   1:41.64   2:17.71                                               
             :31.78    :34.48    :35.38    :36.07                                               
        2   Kim Murphy                          31   F  GCY                   2:20.08           
             :32.57   1:08.24   1:44.83   2:20.08                                               
             :32.57    :35.67    :36.59    :35.25                                               
        3   Tanya Felts                         30   F  AVY                   3:48.59           
            1:05.69   1:53.64   2:47.26   3:48.59                                               
            1:05.69    :47.95    :53.62   1:01.33                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   Jane Gregg                          39   F  GCY                   2:57.15           
             :42.08   1:27.79   2:14.03   2:57.15                                               
             :42.08    :45.71    :46.24    :43.12                                               
        2   Deneen Pavlik                       35   F  GRBG                  3:27.30           
             :44.75   1:35.95   2:32.88   3:27.30                                               
             :44.75    :51.20    :56.93    :54.42                                               
            Jennifer Long                       35   F  HLBG                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   Elizabeth Chamberlain               40   F  BUTL                  2:32.42           
             :35.23   1:14.53   1:54.78   2:32.42                                               
             :35.23    :39.30    :40.25    :37.64                                               
        2   Kim Goldstrohm                      43   F  GRBG                  2:45.12           
             :35.08   1:15.09   1:59.62   2:45.12                                               
             :35.08    :40.01    :44.53    :45.50                                               
        3   Maureen Gaul                        41   F  LVY                   2:51.59           
             :39.07   1:21.65   2:07.17   2:51.59                                               
             :39.07    :42.58    :45.52    :44.42                                               
        4   Birdie Hulley                       42   F  ERIE                  4:17.80           
             :58.54   2:05.96   3:12.25   4:17.80                                               
             :58.54   1:07.42   1:06.29   1:05.55                                               
            Melissa Shaw                        43   F  AVY                     SCR             
            Carol Metzger                       44   F  SEWY                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   Rosanna Sikora                      45   F  CUMB                  2:34.20           
             :35.62   1:15.73   1:55.64   2:34.20                                               
             :35.62    :40.11    :39.91    :38.56                                               
        2   Nancy Gorinski                      45   F  GRBG                  2:36.06           
             :35.32   1:14.01   1:55.61   2:36.06                                               
             :35.32    :38.69    :41.60    :40.45                                               
        3   Solveig Gruber                      49   F  CUMB                  2:55.84           
             :38.57   1:21.98   2:08.72   2:55.84                                               
             :38.57    :43.41    :46.74    :47.12                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   Charlene St.Amand                   63   F  CUMB                  4:08.29           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   Marylee Medve                       65   F  CUMB                  3:38.12           
             :50.15   1:46.08   2:42.80   3:38.12                                               
             :50.15    :55.93    :56.72    :55.32                                               
        2   Carrie Plumbo                       69   F  AVY                   4:54.52           
            1:01.69   2:20.16   3:40.86   4:54.52                                               
            1:01.69   1:18.47   1:20.70   1:13.66                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 75-79                                                                       
        1   Betty Prycl                         79   F  GRBG                  4:20.20           
            1:00.46   2:08.75   3:18.06   4:20.20                                               
<A NAME='0'></A>
<P>
            1:00.46   1:08.29   1:09.31   1:02.14                                               
                       MALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   Brad Sluss                          33   M  AVY                   2:18.19           
             :30.52   1:04.71   1:41.11   2:18.19                                               
             :30.52    :34.19    :36.40    :37.08                                               
        2   Tim Ryan                            32   M  ERIE                  2:21.86           
             :33.53   1:09.86   1:46.03   2:21.86                                               
             :33.53    :36.33    :36.17    :35.83                                               
        3   Ken Couperus                        34   M  GRBG                  2:29.20           
             :34.69   1:12.97   1:51.82   2:29.20                                               
             :34.69    :38.28    :38.85    :37.38                                               
            Joe Chichester                      32   M  HLBG                    SCR             
            Joe Lukacs                          31   M  AVY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   Glenn Battle                        39   M  SH                    1:59.76           
             :28.04    :58.54   1:28.95   1:59.76                                               
             :28.04    :30.50    :30.41    :30.81                                               
        2   Bill Powers                         36   M  ESPY                  2:03.95           
             :27.88    :58.53   1:31.31   2:03.95                                               
             :27.88    :30.65    :32.78    :32.64                                               
        3   Randy McElwain                      36   M  BUTL                  2:04.99           
             :28.18    :59.14   1:31.56   2:04.99                                               
             :28.18    :30.96    :32.42    :33.43                                               
        4   Jack Merinar                        38   M  HCY                   2:19.53           
             :32.16   1:39.01   1:53.04   2:19.53                                               
             :32.16   1:06.85    :14.03    :26.49                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   Dennis Jack                         41   M  BUTL                  2:11.29           
             :30.91   1:04.27   1:38.07   2:11.29                                               
             :30.91    :33.36    :33.80    :33.22                                               
        2   John Brockenbrough                  42   M  ESPY                  2:15.99           
             :30.74   1:05.51   1:41.44   2:15.99                                               
             :30.74    :34.77    :35.93    :34.55                                               
        3   Mark Wagner                         41   M  SH                    2:17.96           
             :31.31   1:06.55   1:42.65   2:17.96                                               
             :31.31    :35.24    :36.10    :35.31                                               
        4   Randy Campana                       41   M  NKY                   2:38.49           
             :37.35   1:17.05   1:58.55   2:38.49                                               
             :37.35    :39.70    :41.50    :39.94                                               
        5   Doug Hagy                           43   M  GRBG                  2:46.66           
             :34.03   1:13.21   1:59.59   2:46.66                                               
             :34.03    :39.18    :46.38    :47.07                                               
        6   James Zahn                          41   M  GCY                   2:49.71           
             :34.70   1:03.69   2:03.61   2:49.71                                               
             :34.70    :28.99    :59.92    :46.10                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   Steve Love                          46   M  GRBG                  2:07.80           
             :30.80   1:03.34   1:36.09   2:07.80                                               
             :30.80    :32.54    :32.75    :31.71                                               
        2   Ron Johnston                        46   M  HLBG                  2:24.82           
             :33.29   1:09.65   1:47.49   2:24.82                                               
             :33.29    :36.36    :37.84    :37.33                                               
        3   John Kuzmkowski                     46   M  GRBG                  2:36.28           
             :36.41   1:16.29   2:05.64   2:36.28                                               
             :36.41    :39.88    :49.35    :30.64                                               
        4   Tom Haralam                         47   M  GCY                   2:37.44           
             :31.89   1:09.84   1:52.53   2:37.44                                               
             :31.89    :37.95    :42.69    :44.91                                               
        5   Greg Lilly                          45   M  JNST                  2:56.44           
             :37.62   1:20.98   2:08.43   2:56.44                                               
             :37.62    :43.36    :47.45    :48.01                                               
            Lee Gustafson                       49   M  HCY                     SCR             
            Gary Matyko                         48   M  SH                      SCR             
            Dick Lynn                           47   M  SEWY                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   Scott Tufts                         52   M  SEWY                  2:39.21           
             :36.23   1:15.77   1:58.84   2:39.21                                               
             :36.23    :39.54    :43.07    :40.37                                               
        2   Chris Laughrey                      50   M  ESPY                  2:55.31           
             :35.74   1:18.77   2:08.23   2:55.31                                               
             :35.74    :43.03    :49.46    :47.08                                               
        3   Dan Andrus                          52   M  GRBG                  2:59.37           
             :58.84   1:41.81   2:25.06   2:59.37                                               
             :58.84    :42.97    :43.25    :34.31                                               
        4   John McCann                         52   M  AVY                   3:27.99           
             :48.94   1:41.77   2:37.16   3:27.99                                               
             :48.94    :52.83    :55.39    :50.83                                               
            Jim Poston                          52   M  AVY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 55-59                                                                       
        1   Dale Sirinek                        55   M  SEWY                  2:28.90           
             :34.99   1:13.71   1:52.50   2:28.90                                               
             :34.99    :38.72    :38.79    :36.40                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   Ken Kantrowitz                      60   M  SH                    3:45.10           
             :53.39   1:53.83   2:54.12   3:45.10                                               
             :53.39   1:00.44   1:00.29    :50.98                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   Chet Hearn                          68   M  ERIE                  2:42.28           
             :37.06   1:17.00   1:59.86   2:42.28                                               
             :37.06    :39.94    :42.86    :42.42                                               
        2   Jim Longnecker                      68   M  GCY                   2:49.24           
             :39.18   1:22.25   2:07.86   2:49.24                                               
             :39.18    :43.07    :45.61    :41.38                                               
        3   Al Puhalla                          67   M  CUMB                  3:09.07           
             :41.52   1:31.10   2:24.12   3:09.07                                               
             :41.52    :49.58    :53.02    :44.95                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
        1   Jack Conry                          74   M  NKY                   4:24.59           
             :57.60   2:03.51   3:15.35   4:24.59                                               
             :57.60   1:05.91   1:11.84   1:09.24                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 80-84                                                                       
        1   Bede Hines                          82   M  HLBG                  5:54.90           
            1:09.51   2:37.36   4:17.30   5:54.90                                               
            1:09.51   1:27.85   1:39.94   1:37.60                                               
                                                                                                
<A NAME='10'></A>
<P>
     {<A href='#top'>Top of Page</A>}
        ------------------------------                                                          
        Ev #10 M/F   25YD BREASTSTROKE                                                          
        ------------------------------                                                          
<A NAME='0'></A>
<P>
                                                                                                
                     FEMALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   Marcy Sarber                        28   F  SH                     :23.23           
            Stacey Collins                      28   F  GRBG                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   AnneMichel Lyons                    30   F  ESPY                   :17.76           
        2   Carol Ide                           34   F  SH                     :18.21           
        3   Wynne Everett                       31   F  AVY                    :20.81           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   Jane Gregg                          39   F  GCY                    :20.15           
            Anne Kelly                          39   F  SH                      SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   Laurie Robinson                     44   F  CUMB                   :17.37           
        2   Sue Jeffries                        40   F  NKY                    :19.97           
        3   Birdie Hulley                       42   F  ERIE                   :23.78           
        4   Leslie Waugaman                     41   F  GRBG                   :23.81           
            Teresa Hood                         42   F  SH                      SCR             
            Carol Metzger                       44   F  SEWY                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   Nancy Gorinski                      45   F  GRBG                   :17.38           
        2   Solveig Gruber                      49   F  CUMB                   :20.79           
        3   Kathy Holter                        49   F  SH                     :25.93           
            EmmyLou Noel                        47   F  GRBG                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 55-59                                                                       
            Martha Wilcox                       56   F  BDFD                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   Judy Spahr                          60   F  SH                     :22.92           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   Alice Sluss                         69   F  AVY                    :29.45           
        2   Carrie Plumbo                       69   F  AVY                    :33.86           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 75-79                                                                       
        1   Betty Prycl                         79   F  GRBG                   :30.90           
<A NAME='0'></A>
<P>
        2   Betty Schulte                       75   F  GRBG                   :32.56           
                       MALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   Bill White                          30   M  SEWY                   :13.22           
        2   Chris Oskin                         30   M  ESPY                   :14.71           
        3   Ken Couperus                        34   M  GRBG                   :16.46           
        4   Joe Lukacs                          31   M  AVY                    :22.31           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
            Mark Haugh                          39   M  AVY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   Bruce Ziegler                       42   M  BUTL                   :13.48           
        2   Loren Hershberger                   44   M  HLBG                   :15.51           
        3   James Zahn                          41   M  GCY                    :17.24           
        4   Randy Campana                       41   M  NKY                    :19.91           
            Andy Schlicht                       44   M  BUTL                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   Gary Abbate                         46   M  HCY                    :15.37           
        2   Steve Love                          46   M  GRBG                   :17.19           
            Vincent Kristobeck                  47   M  JNST                    SCR             
            Dick Lynn                           47   M  SEWY                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   Jim Poston                          52   M  AVY                    :20.22           
        2   John McCann                         52   M  AVY                    :20.93           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 55-59                                                                       
        1   Bob Gardner                         59   M  CUMB                   :18.83           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   Jim Longnecker                      68   M  GCY                    :19.08           
        2   Jack Cribbs                         67   M  GRBG                   :36.15           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
        1   Jack Conry                          74   M  NKY                    :24.08           
        2   Ben Pamula                          71   M  ERIE                   :25.98           
        3   George Plumbo                       72   M  AVY                    :28.46           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 75-79                                                                       
        1   Morris Shratter                     76   M  SH                     :22.66           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 80-84                                                                       
        1   Emil Daeschner                      83   M  ERIE                   :24.18           
        2   John Sabatini                       81   M  AVY                    :33.14           
            Bill Berger                         80   M  GCY                     SCR             
                                                                                                
<A NAME='11'></A>
<P>
     {<A href='#top'>Top of Page</A>}
        ---------------------------------                                                       
        Ev #11 MIXED   200YD MEDLEY RELAY                                                       
        ---------------------------------                                                       
                                                                                                
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP:  100                                                                        
        1   East Suburban        B              127  X  ESPY                  1:59.30           
           Laura Brockenbrough 30F, Chris Oskin 30M, Bill Powers 36M                            
           AnneMichel Lyons 30F                                                                 
             :31.83   1:03.91   1:31.53   1:59.30                                               
             :31.83    :32.08    :27.62    :27.77                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP:  140                                                                        
        1   Greensburg           E              168  X  GRBG                  2:13.00           
           Ken Couperus 34M, Nancy Gorinski 45F, Kim Goldstrohm 43F                             
           Steve Love 46M                                                                       
             :35.37   1:11.89   1:42.15   2:13.00                                               
             :35.37    :36.52    :30.26    :30.85                                               
        2   Grove City           A              158  X  GCY                   2:21.21           
           Tom Haralam 47M, James Zahn 41M, Kim Murphy 31F, Jane Gregg 39F                      
             :41.04   1:19.81   1:51.15   2:21.21                                               
             :41.04    :38.77    :31.34    :30.06                                               
        3   Greensburg           F              165  X  GRBG                  2:49.85           
           Doug Hagy 43M, Leslie Waugaman 41F, Deneen Pavlik 35F                                
           John Kuzmkowski 46M                                                                  
             :48.94   1:40.67   2:19.65   2:49.85                                               
             :48.94    :51.73    :38.98    :30.20                                               
            Cumberland           C              154  X  CUMB                    SCR             
           Bob Gardner 59M, Sean Gallagher 29M, Missy Dowling 23F                               
           Laurie Robinson 43F                                                                  
            Allegheny Valley     C              152  X  AVY                     SCR             
           Wynne Everett 31F, Bob Kelly 53M, Mark Haugh 39M, Becky Ross 29F                     
            Erie                 B              167  X  ERIE                    SCR             
           Greg Tower 47M, Tim Ryan 32M, Sue Tower 46F, Birdie Hulley 42F                       
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP:  260                                                                        
        1   Greensburg           D              272  X  GRBG                  3:47.84           
           Jack Cribbs 66M, Betty Prycl 79F, Dan Andrus 52M, Betty Schulte 75F                  
             :59.69   2:12.66   2:57.54   3:47.84                                               
             :59.69   1:12.97    :44.88    :50.30                                               
                                                                                                
<A NAME='12'></A>
<P>
     {<A href='#top'>Top of Page</A>}
        ------------------------------------                                                    
        Ev #12 M/F   400YD INDIVIDUAL MEDLEY                                                    
        ------------------------------------                                                    
<A NAME='0'></A>
<P>
                                                                                                
                     FEMALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   Melissa Varlas                      27   F  SH                    5:06.30           
             :30.77   1:05.43   1:44.38   2:22.12   3:09.97   3:57.08   4:32.21                 
            5:06.30                                                                             
             :30.77    :34.66    :38.95    :37.74    :47.85    :47.11    :35.13                 
             :34.09                                                                             
        2   Becky Ross                          29   F  AVY                   5:54.43           
             :37.28   1:23.31   2:08.15   2:52.70   3:42.57   4:32.59   5:14.25                 
            5:54.43                                                                             
             :37.28    :46.03    :44.84    :44.55    :49.87    :50.02    :41.66                 
             :40.18                                                                             
        3   Shannon Winkleblech                 26   F  MCKP                  8:15.48           
             :56.16   2:10.79   4:13.52   5:24.19   6:36.42   7:20.72   7:42.29                 
            8:15.48                                                                             
             :56.16   1:14.63   2:02.73   1:10.67   1:12.23    :44.30    :21.57                 
             :33.19                                                                             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   Laura Brockenbrough                 30   F  ESPY                  5:38.33           
             :38.64   1:23.89   2:06.16   2:46.41   3:34.76   4:21.93   5:00.83                 
            5:38.33                                                                             
             :38.64    :45.25    :42.27    :40.25    :48.35    :47.17    :38.90                 
             :37.50                                                                             
        2   Carol Ide                           34   F  SH                    6:06.78           
             :40.31   1:32.05   2:19.72   3:06.42   3:57.14   4:49.36   5:28.59                 
            6:06.78                                                                             
             :40.31    :51.74    :47.67    :46.70    :50.72    :52.22    :39.23                 
             :38.19                                                                             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   Tina Yande                          36   F  HLBG                  5:50.01           
             :37.97   1:21.89   2:09.53   2:57.19   3:43.86   4:31.30   5:11.12                 
            5:50.01                                                                             
             :37.97    :43.92    :47.64    :47.66    :46.67    :47.44    :39.82                 
             :38.89                                                                             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   Donna Brown                         41   F  CUMB                  7:36.42           
             :55.12   1:55.54   2:52.40   3:48.39   4:48.79   5:49.04   6:43.13                 
            7:36.42                                                                             
             :55.12   1:00.42    :56.86    :55.99   1:00.40   1:00.25    :54.09                 
             :53.29                                                                             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   Nancy Gorinski                      45   F  GRBG                  6:01.37           
             :40.97   1:25.14   2:10.83   2:56.91   3:45.21   4:32.78   5:17.94                 
            6:01.37                                                                             
             :40.97    :44.17    :45.69    :46.08    :48.30    :47.57    :45.16                 
             :43.43                                                                             
        2   Rosanna Sikora                      45   F  CUMB                  6:09.94           
             :40.61   1:27.04   2:18.70   3:07.19   3:59.02   4:49.34   5:30.75                 
            6:09.94                                                                             
             :40.61    :46.43    :51.66    :48.49    :51.83    :50.32    :41.41                 
             :39.19                                                                             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   Patricia Hart                       63   F  GRBG                 12:34.81           
            1:48.60   3:44.14   5:06.15   6:29.04   8:21.79  10:13.73  11:23.94                 
           12:34.81                                                                             
            1:48.60   1:55.54   1:22.01   1:22.89   1:52.75   1:51.94   1:10.21                 
<A NAME='0'></A>
<P>
            1:10.87                                                                             
                       MALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 18-19                                                                       
            George Klein                        18   M  GRBG                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   Tim Ryan                            32   M  ERIE                  5:33.24           
             :34.20   1:14.18   1:58.02   2:40.99   3:28.91   4:17.13   4:56.35                 
            5:33.24                                                                             
             :34.20    :39.98    :43.84    :42.97    :47.92    :48.22    :39.22                 
             :36.89                                                                             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
           Jack Merinar                        38   M  HCY                   SCR           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   Mark Wagner                         41   M  SH                    5:15.26           
             :33.55   1:13.12   1:56.38   2:38.41   3:22.61   4:05.15   4:41.74                 
            5:15.26                                                                             
             :33.55    :39.57    :43.26    :42.03    :44.20    :42.54    :36.59                 
             :33.52                                                                             
        2   John Brockenbrough                  42   M  ESPY                  5:56.64           
             :43.63   1:35.58   2:22.08   3:05.94   3:56.18   4:45.51   5:21.53                 
            5:56.64                                                                             
             :43.63    :51.95    :46.50    :43.86    :50.24    :49.33    :36.02                 
             :35.11                                                                             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   Ron Johnston                        46   M  HLBG                  6:31.80           
             :43.96   1:36.44   2:28.07   3:20.26   4:18.13   5:16.60   5:55.43                 
            6:31.80                                                                             
             :43.96    :52.48    :51.63    :52.19    :57.87    :58.47    :38.83                 
             :36.37                                                                             
        2   Greg Lilly                          45   M  JNST                  7:06.67           
             :43.51   1:40.38   2:36.02   3:31.68   4:33.33   5:35.44   6:20.39                 
            7:06.67                                                                             
             :43.51    :56.87    :55.64    :55.66   1:01.65   1:02.11    :44.95                 
             :46.28                                                                             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   Omer Akin                           54   M  SH                    6:20.14           
             :42.38   1:32.39   2:22.92   3:13.66   4:06.95   4:59.21   5:40.82                 
            6:20.14                                                                             
             :42.38    :50.01    :50.53    :50.74    :53.29    :52.26    :41.61                 
             :39.32                                                                             
        2   Mark Barnhart                       54   M  GRBG                  6:30.61           
             :44.92   1:34.74   2:28.09   3:20.16   4:11.92   5:03.20   5:49.37                 
            6:30.61                                                                             
             :44.92    :49.82    :53.35    :52.07    :51.76    :51.28    :46.17                 
             :41.24                                                                             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 55-59                                                                       
        1   Dale Sirinek                        55   M  SEWY                  6:30.10           
             :41.60   1:32.19   3:12.94   4:09.75   5:06.88   5:33.63   6:00.06                 
            6:30.10                                                                             
             :41.60    :50.59   1:40.75    :56.81    :57.13    :26.75    :26.43                 
             :30.04                                                                             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   Frank Kuzma                         68   M  ERIE                 11:20.82           
            1:31.58   3:23.61   4:40.42   6:02.66   7:36.36   9:12.81  10:21.31                 
           11:20.82                                                                             
            1:31.58   1:52.03   1:16.81   1:22.24   1:33.70   1:36.45   1:08.50                 
             :59.51                                                                             
<P>

     {<A href='#top'>Top of Page</A>}
<P>

<P ALIGN=center>
<I><FONT COLOR='red'>By EASY MEET MANAGER from EASYWARE</FONT></I>
<P ALIGN=center>
<FONT COLOR='blue'><A href='http://www.goeasyware.com'>EASYWARE WEB SITE</A></FONT>
</PRE></BODY></HTML>
        ";
print	hr,
        br,
        a({-href=>$frpanel},h4('Return')),
	$q->end_html;
exit;
