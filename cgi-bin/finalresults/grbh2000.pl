#!/usr/bin/perl

# sewy.pl
# Template for final results 
# 

use CGI qw(:standard);
$q = new CGI;
$script = 'grbh2000.pl';

# HTML VARIABLES
$color = '../../gifiles/green.gif';
$title = 'Greensburg';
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
<A NAME='top'></A><BIG><BIG><B><FONT COLOR='red'>Greensburg (December)</FONT></B></BIG></BIG>
<P ALIGN=center>
<FONT COLOR='red'><B><BIG><BIG>Results of FINALS</BIG></BIG></B></FONT>
<P ALIGN=center>
<FONT COLOR='red'><B>December 10, 2000</B></FONT>
<TEXT='black'>
<HR>
<A href='#1'>Ev #1   </A>M/F   200YD MEDLEY RELAY                <A href='#2'>Ev #2   </A>M/F   100YD FREESTYLE                   
<A href='#3'>Ev #3   </A>M/F   200YD BUTTERFLY                   <A href='#4'>Ev #4   </A>M/F   25YD BACKSTROKE                   
<A href='#5'>Ev #5   </A>M/F   100YD BREASTSTROKE                <A href='#6'>Ev #6   </A>M/F   50YD FREESTYLE                    
<A href='#7'>Ev #7   </A>M/F   200YD BACKSTROKE                  <A href='#8'>Ev #8   </A>M/F   50YD BREASTSTROKE                 
<A href='#9'>Ev #9   </A>M/F   200YD I.M.                        <A href='#10'>Ev #10  </A>M/F   25YD BUTTERFLY                    
<A href='#11'>Ev #11  </A>MIXED   200YD FREESTYLE RELAY           <A href='#12'>Ev #12  </A>M/F   500YD FREESTYLE                   
<HR>
<A NAME='1'></A>
<P>
     {<A href='#top'>Top of Page</A>}
        ------------------------------                                                          
        Ev #1 M/F   200YD MEDLEY RELAY                                                          
        ------------------------------                                                          
<A NAME='0'></A>
<P>
                                                                                                
                     FEMALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP:  100                                                                        
        1   ESPY                 B              119  F  ESPY                  2:16.85           
           Lori Shoemaker 27F, Kelli McIntyre 31F, Laura Brockenbrough 30F                      
           AnnMichele Lyons 31F                                                                 
             :32.11   1:12.05   1:47.44   2:16.85                                               
             :32.11    :39.94    :35.39    :29.41                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP:  140                                                                        
        1   Allegheny Valley     A              173  F  AVY                   3:19.00           
           Melissa Shaw 43F, Carrie Plumbo 69F, Tanya Felts 30F                                 
           Wynne Everett 31F                                                                    
             :43.50   1:58.20   2:38.99   3:19.00                                               
             :43.50   1:14.70    :40.79    :40.01                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP:  220                                                                        
        1   Greensburg           B              238  F  GRBG                  3:34.43           
           Kim Goldstrohm 43F, Betty Prycl 79F, Leslie Waugaman 41F, Betty Schulte 75 F
            1:17.07   2:25.40   2:59.36   3:34.43                                               
<A NAME='0'></A>
<P>
            1:17.07   1:08.33    :33.96    :35.07                                               
                       MALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP:  100                                                                        
        1   Espy                 A              132  M  ESPY                  2:00.99           
           John Brockenbrough 42M, Bill Powers 36M, Shawn Modar 23M                             
           Chris Oskin 31M                                                                      
             :35.58   1:07.67   1:35.09   2:00.99                                               
             :35.58    :32.09    :27.42    :25.90                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP:  140                                                                        
        1   Butler               A              163  M  BUTL                  1:55.00           
           Randy McElwain 36M, Bruce Ziegler 42M, Frank Cicco 40M                               
           Dennis Jack 41M                                                                      
             :29.17   1:00.50   1:29.46   1:55.00                                               
             :29.17    :31.33    :28.96    :25.54                                               
            Grove City           A              158  M  GCY                     SCR             
           Tom Haralam 47M, Carl Walter 41M, James Zahn 41M, Grant McKnight 29M                 
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP:  180                                                                        
        1   Sewickley            A              199  M  SEWY                  2:06.75           
           Paul Castronovo 62M, Dale Sirinek 55M, Bill White 30M                                
           Scott Tufts 52M                                                                      
             :34.11   1:03.69   1:37.60   2:06.75                                               
             :34.11    :29.58    :33.91    :29.15                                               
        2   Greensburg           A              188  M  GRBG                  2:22.40           
           Dan Andrus 52M, Doug Hagy 44M, John Kuzmkowski 46M, Steve Love 46M                   
             :31.67   1:10.13   1:51.82   2:22.40                                               
             :31.67    :38.46    :41.69    :30.58                                               
            Allegheny Valley     B              210  M  AVY                     SCR             
           Brad Sluss 33M, George Plumbo 72M, Jim Poston 52M, Bob Kelly 53M                     
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP:  220                                                                        
        1   Erie                 A              223  M  ERIE                  2:49.48           
           Frank Kuzma 68M, Charlie Dailey 43M, Greg Phillips 41M, Ben Pamula 71M
            1:05.37   1:33.60   1:54.78   2:49.48                                               
            1:05.37    :28.23    :21.18    :54.70                                               
                                                                                                
<A NAME='2'></A>
<P>
     {<A href='#top'>Top of Page</A>}
        ---------------------------                                                             
        Ev #2 M/F   100YD FREESTYLE                                                             
        ---------------------------                                                             
<A NAME='0'></A>
<P>
                                                                                                
                     FEMALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   Aimee Beal                          28   F  SH                    1:19.16           
             :38.49   1:19.16                                                                   
             :38.49    :40.67                                                                   
            Marcy Sarber                        28   F  SH                      SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   Laura Brockenbrough                 30   F  ESPY                  1:00.61           
             :28.83   1:00.61                                                                   
             :28.83    :31.78                                                                   
        2   Kim Murphy                          31   F  GCY                   1:00.62           
             :29.35   1:00.62                                                                   
             :29.35    :31.27                                                                   
        3   Carol Ide                           34   F  SH                    1:01.19           
             :29.66   1:01.19                                                                   
             :29.66    :31.53                                                                   
        4   Shauna Zukowski                     30   F  AVY                   1:02.94           
             :30.11   1:02.94                                                                   
             :30.11    :32.83                                                                   
        5   AnnMichele Lyons                    31   F  ESPY                  1:04.26           
             :29.82   1:04.26                                                                   
             :29.82    :34.44                                                                   
        6   Aimee McKnight                      32   F  GCY                   1:12.29           
             :34.78   1:12.29                                                                   
             :34.78    :37.51                                                                   
        7   Tanya Felts                         30   F  AVY                   1:36.70           
             :43.47   1:36.70                                                                   
             :43.47    :53.23                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   Anne Kelly                          39   F  SH                    1:17.69           
             :37.22   1:17.69                                                                   
             :37.22    :40.47                                                                   
            Deneen Pavlik                       35   F  GRBG                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   Kim Goldstrohm                      43   F  GRBG                  1:09.76           
             :32.44   1:09.76                                                                   
             :32.44    :37.32                                                                   
        2   Elizabeth Chamberlain               40   F  BUTL                  1:10.05           
             :33.90   1:10.05                                                                   
             :33.90    :36.15                                                                   
        3   Carol Metzger                       44   F  SEWY                  1:18.95           
             :36.48   1:18.95                                                                   
             :36.48    :42.47                                                                   
        4   Melissa Shaw                        43   F  AVY                   1:21.00           
             :39.19   1:21.00                                                                   
             :39.19    :41.81                                                                   
            Teresa Hood                         42   F  SH                      SCR             
            Angela Sorg                         44   F  BDFD                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   Kathleen Alter                      50   F  NKEN                  1:27.30           
             :38.18   1:27.30                                                                   
             :38.18    :49.12                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 55-59                                                                       
        1   Martha Wilcox                       55   F  BDFD                  1:52.19           
             :52.17   1:52.19                                                                   
             :52.17   1:00.02                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   Marylee Medve                       65   F  CUMB                  1:34.01           
             :44.20   1:34.01                                                                   
             :44.20    :49.81                                                                   
        2   Carrie Plumbo                       69   F  AVY                   2:26.85           
            1:04.02   2:26.85                                                                   
            1:04.02   1:22.83                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
        1   Peg Menges                          74   F  SH                    1:52.21           
             :51.71   1:52.21                                                                   
             :51.71   1:00.50                                                                   
<A NAME='0'></A>
<P>
            Phyl Charnes                        72   F  HCY                     SCR             
                       MALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 20-24                                                                       
        1   Shawn Modar                         23   M  ESPY                   :56.74           
             :27.46    :56.74                                                                   
             :27.46    :29.28                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   Grant McKnight                      29   M  GCY                   1:02.24           
             :29.63   1:02.24                                                                   
             :29.63    :32.61                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   Brad Zukowski                       30   M  AVY                    :51.47           
             :24.49    :51.47                                                                   
             :24.49    :26.98                                                                   
        2   Bill White                          30   M  SEWY                   :51.72           
             :24.76    :51.72                                                                   
             :24.76    :26.96                                                                   
        3   Chris Oskin                         31   M  ESPY                   :55.69           
             :26.55    :55.69                                                                   
             :26.55    :29.14                                                                   
        4   Brian Coran                         32   M  SEWY                   :57.62           
             :27.88    :57.62                                                                   
             :27.88    :29.74                                                                   
        5   Brad Sluss                          33   M  AVY                    :59.05           
             :28.60    :59.05                                                                   
             :28.60    :30.45                                                                   
            Tim Ryan                            32   M  ERIE                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   Glenn Battle                        39   M  SH                    1:03.19           
             :32.36   1:03.19                                                                   
             :32.36    :30.83                                                                   
            Ted Steiner                         39   M  LVY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   Charlie Dailey                      43   M  ERIE                   :56.86           
             :27.27    :56.86                                                                   
             :27.27    :29.59                                                                   
        2   Frank Cicco                         40   M  BUTL                   :58.21           
             :28.19    :58.21                                                                   
             :28.19    :30.02                                                                   
        3   Randy Wymer                         44   M  BUTL                   :58.67           
             :28.38    :58.67                                                                   
             :28.38    :30.29                                                                   
        4   Greg Phillips                       41   M  ERIE                   :58.95           
             :28.57    :58.95                                                                   
             :28.57    :30.38                                                                   
        5   Dennis Jack                         41   M  BUTL                   :59.62           
             :29.15    :59.62                                                                   
             :29.15    :30.47                                                                   
        6   John Brockenbrough                  42   M  ESPY                  1:01.40           
             :29.60   1:01.40                                                                   
             :29.60    :31.80                                                                   
        7   Randy Campana                       41   M  NKEN                  1:06.97           
        8   James Zahn                          41   M  GCY                   1:07.26           
             :30.77   1:07.26                                                                   
             :30.77    :36.49                                                                   
        9   Doug Hagy                           44   M  GRBG                  1:08.29           
             :32.80   1:08.29                                                                   
             :32.80    :35.49                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   Rich Alexander                      45   M  SH                     :54.74           
             :26.22    :54.74                                                                   
             :26.22    :28.52                                                                   
        2   Steve Love                          46   M  GRBG                   :57.32           
             :27.74    :57.32                                                                   
             :27.74    :29.58                                                                   
        3   Gary Matyko                         48   M  SH                     :57.91           
             :28.46    :57.91                                                                   
             :28.46    :29.45                                                                   
            Dick Lynn                           47   M  SEWY                    SCR             
            Tom Haralam                         47   M  GCY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   Omer Akin                           54   M  SH                    1:04.20           
             :30.86   1:04.20                                                                   
             :30.86    :33.34                                                                   
        2   John McCann                         52   M  AVY                   1:31.21           
             :44.32   1:31.21                                                                   
             :44.32    :46.89                                                                   
            Jim Poston                          52   M  AVY                     SCR             
            Scott Tufts                         52   M  SEWY                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 55-59                                                                       
        1   Robert Gardner                      59   M  CUMB                  1:10.64           
             :34.03   1:10.64                                                                   
             :34.03    :36.61                                                                   
        2   Stephen Schachner                   57   M  SH                    1:13.99           
             :35.11   1:13.99                                                                   
             :35.11    :38.88                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   Ken Kantrowitz                      60   M  SH                    1:32.61           
             :45.87   1:32.61                                                                   
             :45.87    :46.74                                                                   
            Dave Robinson                       60   M  SH                      SCR             
            Paul Castronovo                     62   M  SEWY                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   Jim Longnecker                      68   M  GCY                   1:11.12           
             :34.28   1:11.12                                                                   
             :34.28    :36.84                                                                   
        2   Al Puhalla                          67   M  CUMB                  1:24.64           
             :40.43   1:24.64                                                                   
             :40.43    :44.21                                                                   
        3   Roger Brockenbrough                 66   M  ESPY                  1:31.91           
             :43.57   1:31.91                                                                   
             :43.57    :48.34                                                                   
        4   Frank Kuzma                         68   M  ERIE                  1:44.66           
             :49.01   1:44.66                                                                   
             :49.01    :55.65                                                                   
            Chet Hearn                          68   M  ERIE                    SCR             
            Jack Cribbs                         67   M  GRBG                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
        1   Jack Conry                          74   M  NKEN                  1:56.01           
             :53.99   1:56.01                                                                   
             :53.99   1:02.02                                                                   
        2   Ben Pamula                          71   M  ERIE                  1:56.48           
             :50.78   1:56.48                                                                   
             :50.78   1:05.70                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 80-84                                                                       
        1   Bede Hines                          82   M  HLBG                  2:41.63           
                                                                                                
<A NAME='3'></A>
<P>
     {<A href='#top'>Top of Page</A>}
        ---------------------------                                                             
        Ev #3 M/F   200YD BUTTERFLY                                                             
        ---------------------------                                                             
<A NAME='0'></A>
<P>
                                                                                                
                     FEMALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   Melissa Varlas                      27   F  SH                    2:23.60           
             :31.30   1:07.22   1:45.71   2:23.60                                               
             :31.30    :35.92    :38.49    :37.89                                               
        2   Becky Ross                          29   F  AVY                   3:04.26           
             :38.93   1:24.26   2:13.92   3:04.26                                               
             :38.93    :45.33    :49.66    :50.34                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
            Nancy Gorinski                      45   F  GRBG                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   Judy Spahr                          60   F  SH                    5:02.09           
             :59.77   2:11.29   3:42.15   5:02.09                                               
             :59.77   1:11.52   1:30.86   1:19.94                                               
        2   Elaine Kuzma                        63   F  ERIE                  8:10.69           
            1:33.61   3:47.64   8:10.69                                                         
            1:33.61   2:14.03   4:23.05                                                         
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
        1   Peg Menges                          74   F  SH                    5:30.77           
            1:08.70   2:33.71   4:01.62   5:30.77                                               
            1:08.70   1:25.01   1:27.91   1:29.15                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 75-79                                                                       
        1   Betty Prycl                         79   F  GRBG                  6:51.02           
            1:26.15   3:12.93   5:04.81   6:51.02                                               
<A NAME='0'></A>
<P>
            1:26.15   1:46.78   1:51.88   1:46.21                                               
                       MALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   Brad Zukowski                       30   M  AVY                   2:53.10           
             :32.60   1:12.46   2:00.71   2:53.10                                               
             :32.60    :39.86    :48.25    :52.39                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   Bill Powers                         36   M  ESPY                  2:20.50           
             :29.25   1:04.10   1:41.84   2:20.50                                               
             :29.25    :34.85    :37.74    :38.66                                               
        2   Randy McElwain                      36   M  BUTL                  2:26.79           
             :29.83   1:04.60   1:42.22   2:26.79                                               
             :29.83    :34.77    :37.62    :44.57                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   John Brockenbrough                  42   M  ESPY                  3:06.93           
             :39.82   1:27.53   2:16.32   3:06.93                                               
             :39.82    :47.71    :48.79    :50.61                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   Mark Barnhart                       54   M  GRBG                  3:16.06           
             :46.04   1:36.61   2:27.90   3:16.06                                               
             :46.04    :50.57    :51.29    :48.16                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 55-59                                                                       
        1   Dale Sirinek                        55   M  SEWY                  3:19.49           
             :40.35   1:30.08   2:23.93   3:19.49                                               
             :40.35    :49.73    :53.85    :55.56                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   Frank Kuzma                         68   M  ERIE                  7:08.45           
            1:30.41   3:19.75   5:13.97   7:08.45                                               
            1:30.41   1:49.34   1:54.22   1:54.48                                               
                                                                                                
<A NAME='4'></A>
<P>
     {<A href='#top'>Top of Page</A>}
        ---------------------------                                                             
        Ev #4 M/F   25YD BACKSTROKE                                                             
        ---------------------------                                                             
<A NAME='0'></A>
<P>
                                                                                                
                     FEMALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   Lori Shoemaker                      27   F  ESPY                   :20.04           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   Kelli McIntyre                      31   F  ESPY                   :17.35           
        2   Tanya Felts                         30   F  AVY                    :19.02           
        3   Wynne Everett                       31   F  AVY                    :20.89           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   Kim Goldstrohm                      43   F  GRBG                   :17.36           
        2   Sue Jeffries                        40   F  NKEN                   :17.65           
        3   Carol Metzger                       44   F  SEWY                   :20.14           
        4   Leslie Waugaman                     41   F  GRBG                   :20.50           
            Teresa Hood                         42   F  SH                      SCR             
            Angela Sorg                         44   F  BDFD                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   Dianna Berner                       52   F  GCY                    :21.93           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 55-59                                                                       
        1   Martha Wilcox                       55   F  BDFD                   :27.79           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   Alice Sluss                         69   F  AVY                    :22.53           
        2   Carrie Plumbo                       69   F  AVY                    :28.59           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
            Phyl Charnes                        72   F  HCY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 75-79                                                                       
<A NAME='0'></A>
<P>
        1   Betty Schulte                       75   F  GRBG                   :37.92           
                       MALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 20-24                                                                       
        1   Shawn Modar                         23   M  ESPY                   :15.39           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
            Scotty Casteel                      25   M  UNIO                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   Josh Denne                          31   M  ESPY                   :20.34           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   Randy Campana                       41   M  NKEN                   :17.62           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
            Tom Haralam                         47   M  GCY                     SCR             
            Jeff Dowdell                        48   M  HCY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
            Jim Poston                          52   M  AVY                     SCR             
            Bob Kelly                           53   M  AVY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 55-59                                                                       
        1   Robert Gardner                      59   M  CUMB                   :17.63           
        2   J.D. Griffith                       57   M  JNST                   :21.31           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
            Dave Robinson                       60   M  SH                      SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   Al Puhalla                          67   M  CUMB                   :22.73           
        2   Jack Cribbs                         67   M  GRBG                   :31.37           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
        1   Ben Pamula                          71   M  ERIE                   :23.66           
        2   Jack Conry                          74   M  NKEN                   :27.30           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 80-84                                                                       
        1   Bede Hines                          82   M  HLBG                   :40.16           
                                                                                                
<A NAME='5'></A>
<P>
     {<A href='#top'>Top of Page</A>}
        ------------------------------                                                          
        Ev #5 M/F   100YD BREASTSTROKE                                                          
        ------------------------------                                                          
<A NAME='0'></A>
<P>
                                                                                                
                     FEMALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   Becky Ross                          29   F  AVY                   1:25.50           
             :40.89   1:25.50                                                                   
             :40.89    :44.61                                                                   
        2   Lori Shoemaker                      27   F  ESPY                  1:30.86           
             :42.77   1:30.86                                                                   
             :42.77    :48.09                                                                   
            Marcy Sarber                        28   F  SH                      SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   Laura Brockenbrough                 30   F  ESPY                  1:21.29           
             :38.81   1:21.29                                                                   
             :38.81    :42.48                                                                   
        2   AnnMichele Lyons                    31   F  ESPY                  1:22.24           
             :38.94   1:22.24                                                                   
             :38.94    :43.30                                                                   
        3   Shauna Zukowski                     30   F  AVY                   1:23.96           
             :39.36   1:23.96                                                                   
             :39.36    :44.60                                                                   
        4   Wynne Everett                       31   F  AVY                   1:37.13           
             :45.72   1:37.13                                                                   
             :45.72    :51.41                                                                   
        5   Tanya Felts                         30   F  AVY                   2:01.67           
             :56.53   2:01.67                                                                   
             :56.53   1:05.14                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   Tina Yande                          36   F  HLBG                  1:20.42           
             :38.29   1:20.42                                                                   
             :38.29    :42.13                                                                   
            Anne Kelly                          39   F  SH                      SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   Birdie Hulley                       42   F  ERIE                  2:06.72           
             :59.88   2:06.72                                                                   
             :59.88   1:06.84                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
            Rosanna Sikora                      45   F  CUMB                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   Kathleen Alter                      50   F  NKEN                  1:45.00           
             :51.53   1:45.00                                                                   
             :51.53    :53.47                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   Judy Spahr                          60   F  SH                    2:03.46           
             :59.15   2:03.46                                                                   
             :59.15   1:04.31                                                                   
        2   Elaine Kuzma                        63   F  ERIE                  2:52.06           
            1:22.83   2:52.06                                                                   
            1:22.83   1:29.23                                                                   
        3   Patricia Hart                       63   F  GRBG                  3:26.81           
            1:41.41   3:26.81                                                                   
            1:41.41   1:45.40                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   Marylee Medve                       65   F  CUMB                  2:04.01           
             :58.61   2:04.01                                                                   
             :58.61   1:05.40                                                                   
        2   Carrie Plumbo                       69   F  AVY                   2:49.58           
            1:20.89   2:49.58                                                                   
            1:20.89   1:28.69                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
        1   Peg Menges                          74   F  SH                    2:28.68           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 75-79                                                                       
        1   Betty Schulte                       75   F  GRBG                  2:36.38           
            1:15.99   2:36.38                                                                   
            1:15.99   1:20.39                                                                   
        2   Betty Prycl                         79   F  GRBG                  2:40.09           
            1:15.99   2:40.09                                                                   
<A NAME='0'></A>
<P>
            1:15.99   1:24.10                                                                   
                       MALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   Grant McKnight                      29   M  GCY                   1:13.56           
             :34.21   1:13.56                                                                   
             :34.21    :39.35                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   Bill White                          30   M  SEWY                  1:04.54           
             :30.56   1:04.54                                                                   
             :30.56    :33.98                                                                   
        2   Chris Oskin                         31   M  ESPY                  1:11.14           
             :33.15   1:11.14                                                                   
             :33.15    :37.99                                                                   
        3   Brad Sluss                          33   M  AVY                   1:12.82           
             :34.22   1:12.82                                                                   
             :34.22    :38.60                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   Glenn Battle                        39   M  SH                    1:12.62           
             :34.21   1:12.62                                                                   
             :34.21    :38.41                                                                   
            Ted Steiner                         39   M  LVY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   Bruce Ziegler                       42   M  BUTL                  1:08.06           
             :32.78   1:08.06                                                                   
             :32.78    :35.28                                                                   
        2   Frank Cicco                         40   M  BUTL                  1:16.95           
             :36.79   1:16.95                                                                   
             :36.79    :40.16                                                                   
        3   Carl Walter                         41   M  GCY                   1:18.23           
             :36.68   1:18.23                                                                   
             :36.68    :41.55                                                                   
            Bruce Ziegler                       42   M  BUTL                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   Gary Matyko                         48   M  SH                    1:14.36           
             :35.47   1:14.36                                                                   
             :35.47    :38.89                                                                   
        2   Steve Love                          46   M  GRBG                  1:20.73           
             :37.53   1:20.73                                                                   
             :37.53    :43.20                                                                   
            Gary Abbate                         46   M  HCY                     SCR             
            Lee Gustafson                       49   M  HCY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   Omer Akin                           54   M  SH                    1:28.73           
             :42.56   1:28.73                                                                   
             :42.56    :46.17                                                                   
        2   John McCann                         52   M  AVY                   1:47.44           
             :52.08   1:47.44                                                                   
             :52.08    :55.36                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 55-59                                                                       
        1   J.D. Griffith                       57   M  JNST                  1:27.82           
             :42.15   1:27.82                                                                   
             :42.15    :45.67                                                                   
        2   Ira Rubin                           59   M  SH                    1:40.14           
             :46.83   1:40.14                                                                   
             :46.83    :53.31                                                                   
        3   Stephen Schachner                   57   M  SH                    1:44.80           
             :48.91   1:44.80                                                                   
             :48.91    :55.89                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   Ken Kantrowitz                      60   M  SH                    1:54.94           
             :57.01   1:54.94                                                                   
             :57.01    :57.93                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   Roger Brockenbrough                 66   M  ESPY                  1:57.05           
             :55.22   1:57.05                                                                   
             :55.22   1:01.83                                                                   
            Chet Hearn                          68   M  ERIE                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 75-79                                                                       
        1   Morris Shratter                     76   M  SH                    2:06.39           
             :59.28   2:06.39                                                                   
             :59.28   1:07.11                                                                   
                                                                                                
<A NAME='6'></A>
<P>
     {<A href='#top'>Top of Page</A>}
        --------------------------                                                              
        Ev #6 M/F   50YD FREESTYLE                                                              
        --------------------------                                                              
<A NAME='0'></A>
<P>
                                                                                                
                     FEMALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   Becky Ross                          29   F  AVY                    :31.45           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   Kim Murphy                          31   F  GCY                    :27.39           
        2   Carol Ide                           34   F  SH                     :28.13           
        3   AnnMichele Lyons                    31   F  ESPY                   :28.46           
        4   Aimee McKnight                      32   F  GCY                    :31.91           
        5   Kelli McIntyre                      31   F  ESPY                   :32.32           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   Anne Kelly                          39   F  SH                     :34.17           
            Deneen Pavlik                       35   F  GRBG                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   Laurie Robinson                     44   F  CUMB                   :29.93           
        2   Elizabeth Chamberlain               40   F  BUTL                   :31.64           
        3   Sue Jeffries                        40   F  NKEN                   :32.57           
        4   Carol Metzger                       44   F  SEWY                   :33.96           
        5   Leslie Waugaman                     41   F  GRBG                   :35.64           
            Angela Sorg                         44   F  BDFD                    SCR       
            Teresa Hood                         42   F  SH                      SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   Kathy Holter                        49   F  SH                     :56.11           
            Nancy Gorinski                      45   F  GRBG                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   Dianna Berner                       52   F  GCY                    :43.79           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 55-59                                                                       
        1   Martha Wilcox                       55   F  BDFD                   :47.36           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   Patricia Hart                       63   F  GRBG                  1:00.88           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   Alice Sluss                         69   F  AVY                    :39.75           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
        1   Peg Menges                          74   F  SH                     :47.03           
            Phyl Charnes                        72   F  HCY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 75-79                                                                       
<A NAME='0'></A>
<P>
        1   Betty Prycl                         79   F  GRBG                   :53.50           
                       MALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 20-24                                                                       
        1   Shawn Modar                         23   M  ESPY                   :25.47           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   Scotty Casteel                      25   M  UNIO                   :44.02           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   Bill White                          30   M  SEWY                   :23.24           
        2   Brad Zukowski                       30   M  AVY                    :23.42           
        3   Chris Oskin                         31   M  ESPY                   :25.31           
        4   Brian Coran                         32   M  SEWY                   :25.95           
        5   Josh Denne                          31   M  ESPY                   :33.61           
            Tim Ryan                            32   M  ERIE                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   Bill Powers                         36   M  ESPY                   :25.02           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   Bruce Ziegler                       42   M  BUTL                   :24.86           
        2   Charlie Dailey                      43   M  ERIE                   :25.13           
        3   Frank Cicco                         40   M  BUTL                   :25.67           
        4   Greg Phillips                       41   M  ERIE                   :25.99           
        5   Randy Wymer                         44   M  BUTL                   :26.80           
        6   Rick Stachel                        40   M  PGH                    :26.99           
        7   John Brockenbrough                  42   M  ESPY                   :28.36           
        8   Randy Campana                       41   M  NKEN                   :28.81           
        9   James Zahn                          41   M  GCY                    :28.97           
        10  Doug Hagy                           44   M  GRBG                   :29.92           
            Dennis Jack                         41   M  BUTL                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   Rich Alexander                      45   M  SH                     :24.98           
        2   Gary Matyko                         48   M  SH                     :26.53           
        3   Ron Johnston                        46   M  HLBG                   :28.42           
        4   John Kuzmkowski                     46   M  GRBG                   :29.60           
            Tom Haralam                         47   M  GCY                     SCR             
            Dick Lynn                           47   M  SEWY                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   Scott Tufts                         52   M  SEWY                   :28.65           
        2   Dan Andrus                          52   M  GRBG                   :32.14           
        3   Mark Barnhart                       54   M  GRBG                   :36.60           
            Jim Poston                          52   M  AVY                     SCR             
            Bob Kelly                           53   M  AVY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   Dave Robinson                       60   M  SH                     :38.03           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   Al Puhalla                          67   M  CUMB                   :36.40           
        2   Roger Brockenbrough                 66   M  ESPY                   :39.93           
            Jack Cribbs                         67   M  GRBG                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
        1   George Plumbo                       72   M  AVY                    :49.88           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 80-84                                                                       
        1   Bede Hines                          82   M  HLBG                  1:04.62           
                                                                                                
<A NAME='7'></A>
<P>
     {<A href='#top'>Top of Page</A>}
        ----------------------------                                                            
        Ev #7 M/F   200YD BACKSTROKE                                                            
        ----------------------------                                                            
<A NAME='0'></A>
<P>
                                                                                                
                     FEMALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   Melissa Varlas                      27   F  SH                    2:23.02           
             :33.48   1:09.62   1:46.61   2:23.02                                               
             :33.48    :36.14    :36.99    :36.41                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   Laura Brockenbrough                 30   F  ESPY                  2:29.65           
             :34.97   1:12.37   1:50.64   2:29.65                                               
             :34.97    :37.40    :38.27    :39.01                                               
        2   Shauna Zukowski                     30   F  AVY                   2:49.49           
             :39.10   1:21.42   2:05.55   2:49.49                                               
             :39.10    :42.32    :44.13    :43.94                                               
        3   Kim Murphy                          31   F  GCY                   2:53.94           
             :41.13   1:25.09   2:09.41   2:53.94                                               
             :41.13    :43.96    :44.32    :44.53                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   Melissa Shaw                        43   F  AVY                   3:58.41           
             :55.51   1:56.15   2:57.44   3:58.41                                               
             :55.51   1:00.64   1:01.29   1:00.97                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   Kathy Holter                        49   F  SH                    4:16.01           
            1:03.95   2:07.74   3:12.43   4:16.01                                               
            1:03.95   1:03.79   1:04.69   1:03.58                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   Judy Spahr                          60   F  SH                    4:58.79           
            1:14.96   2:31.97   3:48.96   4:58.79                                               
            1:14.96   1:17.01   1:16.99   1:09.83                                               
        2   Elaine Kuzma                        63   F  ERIE                  5:21.44           
            1:12.31   2:35.44   4:00.14   5:21.44                                               
            1:12.31   1:23.13   1:24.70   1:21.30                                               
        3   Patricia Hart                       63   F  GRBG                  5:26.56           
            1:20.55   2:44.38   4:06.70   5:26.56                                               
            1:20.55   1:23.83   1:22.32   1:19.86                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   Marylee Medve                       65   F  CUMB                  4:01.81           
             :57.62   1:58.59   3:00.99   4:01.81                                               
             :57.62   1:00.97   1:02.40   1:00.82                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
            Phyl Charnes                        72   F  HCY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 75-79                                                                       
        1   Betty Schulte                       75   F  GRBG                  5:29.09           
            1:21.38   2:45.59   4:07.76   5:29.09                                               
<A NAME='0'></A>
<P>
            1:21.38   1:24.21   1:22.17   1:21.33                                               
                       MALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
            Tim Ryan                            32   M  ERIE                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   Randy McElwain                      36   M  BUTL                  2:19.93           
             :32.92   1:08.63   1:44.10   2:19.93                                               
             :32.92    :35.71    :35.47    :35.83                                               
        2   Bill Powers                         36   M  ESPY                  2:33.12           
             :35.14   1:13.73   1:53.49   2:33.12                                               
             :35.14    :38.59    :39.76    :39.63                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   Greg Lilly                          45   M  JNST                  3:14.62           
             :45.69   1:33.29   2:23.90   3:14.62                                               
             :45.69    :47.60    :50.61    :50.72                                               
            Lee Gustafson                       49   M  HCY                     SCR             
            Jeff Dowdell                        48   M  HCY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   Omer Akin                           54   M  SH                    3:03.77           
             :44.28   1:30.78   2:18.30   3:03.77                                               
             :44.28    :46.50    :47.52    :45.47                                               
        2   Mark Barnhart                       54   M  GRBG                  3:12.19           
             :47.28   1:35.56   2:24.56   3:12.19                                               
             :47.28    :48.28    :49.00    :47.63                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 55-59                                                                       
        1   Dale Sirinek                        55   M  SEWY                  3:01.84           
             :43.78   1:44.76   3:01.84                                                         
             :43.78   1:00.98   1:17.08                                                         
        2   Robert Gardner                      59   M  CUMB                  3:02.53           
             :45.20   1:31.69   2:19.04   3:02.53                                               
             :45.20    :46.49    :47.35    :43.49                                               
        3   Ira Rubin                           59   M  SH                    3:45.48           
             :49.85   1:46.88   2:46.53   3:45.48                                               
             :49.85    :57.03    :59.65    :58.95                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   Paul Castronovo                     62   M  SEWY                  3:51.04           
             :49.66   1:52.22   2:53.57   3:51.04                                               
             :49.66   1:02.56   1:01.35    :57.47                                               
        2   Ken Kantrowitz                      60   M  SH                    4:34.54           
            1:08.27   2:19.49   3:31.06   4:34.54                                               
            1:08.27   1:11.22   1:11.57   1:03.48                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   Jim Longnecker                      68   M  GCY                   3:27.08           
             :47.95   1:39.56   2:35.10   3:27.08                                               
             :47.95    :51.61    :55.54    :51.98                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
        1   Ben Pamula                          71   M  ERIE                  4:37.48           
            1:01.83   2:14.59   3:27.76   4:37.48                                               
            1:01.83   1:12.76   1:13.17   1:09.72                                               
                                                                                                
<A NAME='8'></A>
<P>
     {<A href='#top'>Top of Page</A>}
        -----------------------------                                                           
        Ev #8 M/F   50YD BREASTSTROKE                                                           
        -----------------------------                                                           
<A NAME='0'></A>
<P>
                                                                                                
                     FEMALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   Melissa Varlas                      27   F  SH                     :38.72           
        2   Becky Ross                          29   F  AVY                    :41.21           
        3   Lori Shoemaker                      27   F  ESPY                   :41.86           
            Marcy Sarber                        28   F  SH                      SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   Shauna Zukowski                     30   F  AVY                    :38.54           
        2   AnnMichele Lyons                    31   F  ESPY                   :39.11           
        3   Kelli McIntyre                      31   F  ESPY                   :44.34           
        4   Wynne Everett                       31   F  AVY                    :44.37           
        5   Tanya Felts                         30   F  AVY                    :56.84           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   Tina Yande                          36   F  HLBG                   :38.18           
        2   Anne Kelly                          39   F  SH                     :42.54           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   Laurie Robinson                     44   F  CUMB                   :37.47           
        2   Sue Jeffries                        40   F  NKEN                   :42.85           
        3   Carol Metzger                       44   F  SEWY                   :46.51           
        4   Melissa Shaw                        43   F  AVY                    :47.36           
        5   Birdie Hulley                       42   F  ERIE                   :57.25           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   Kathy Holter                        49   F  SH                     :59.88           
            Nancy Gorinski                      45   F  GRBG                    SCR             
            Rosanna Sikora                      45   F  CUMB                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   Kathleen Alter                      50   F  NKEN                   :46.48           
        2   Dianna Berner                       52   F  GCY                    :53.61           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   Marylee Medve                       65   F  CUMB                   :55.07           
        2   Alice Sluss                         69   F  AVY                   1:08.45           
        3   Carrie Plumbo                       69   F  AVY                   1:16.47           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 75-79                                                                       
        1   Betty Prycl                         79   F  GRBG                  1:12.22           
<A NAME='0'></A>
<P>
        2   Betty Schulte                       75   F  GRBG                  1:12.82           
                       MALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   Grant McKnight                      29   M  GCY                    :32.49           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   Chris Oskin                         31   M  ESPY                   :32.07           
        2   Brad Sluss                          33   M  AVY                    :33.76           
        3   Josh Denne                          31   M  ESPY                   :44.31           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   Glenn Battle                        39   M  SH                     :31.48           
        2   Bill Powers                         36   M  ESPY                   :32.07           
            Ted Steiner                         39   M  LVY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   Bruce Ziegler                       42   M  BUTL                   :29.43           
        2   Carl Walter                         41   M  GCY                    :35.03           
        3   Rick Stachel                        40   M  PGH                    :36.96           
        4   James Zahn                          41   M  GCY                    :37.08           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   Steve Love                          46   M  GRBG                   :38.01           
        2   John Kuzmkowski                     46   M  GRBG                   :38.51           
        3   Greg Lilly                          45   M  JNST                   :44.53           
        4   Ron Johnston                        46   M  HLBG                   :44.81           
            Lee Gustafson                       49   M  HCY                     SCR             
            Gary Abbate                         46   M  HCY                     SCR             
            Jeff Dowdell                        48   M  HCY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   Dan Andrus                          52   M  GRBG                   :40.16           
        2   John McCann                         52   M  AVY                    :48.47           
            Bob Kelly                           53   M  AVY                     SCR             
            Jim Poston                          52   M  AVY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 55-59                                                                       
        1   J.D. Griffith                       57   M  JNST                   :41.04           
        2   Robert Gardner                      59   M  CUMB                   :42.53           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   Frank Kuzma                         68   M  ERIE                  1:12.39           
            Chet Hearn                          68   M  ERIE                    SCR             
            Jack Cribbs                         67   M  GRBG                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
        1   Jack Conry                          74   M  NKEN                   :55.41           
        2   George Plumbo                       72   M  AVY                   1:03.79           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 75-79                                                                       
        1   Morris Shratter                     76   M  SH                    1:00.89           
                                                                                                
<A NAME='9'></A>
<P>
     {<A href='#top'>Top of Page</A>}
        -----------------------------------                                                     
        Ev #9 M/F   200YD INDIVIDUAL MEDLEY                                                     
        -----------------------------------                                                     
<A NAME='0'></A>
<P>
                                                                                                
                     FEMALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   Laura Brockenbrough                 30   F  ESPY                  2:35.11           
             :35.24   1:13.04   1:59.44   2:35.11                                               
             :35.24    :37.80    :46.40    :35.67                                               
        2   Carol Ide                           34   F  SH                    2:51.11           
             :36.11   1:21.93   2:12.16   2:51.11                                               
             :36.11    :45.82    :50.23    :38.95                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   Tina Yande                          36   F  HLBG                  2:46.22           
             :36.97   1:22.32   2:07.69   2:46.22                                               
             :36.97    :45.35    :45.37    :38.53                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   Laurie Robinson                     44   F  CUMB                  2:36.90           
             :34.17   1:14.31   1:59.73   2:36.90                                               
             :34.17    :40.14    :45.42    :37.17                                               
        2   Melissa Shaw                        43   F  AVY                   3:26.14           
             :42.45   1:38.86   2:36.60   3:26.14                                               
             :42.45    :56.41    :57.74    :49.54                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
            Rosanna Sikora                      45   F  CUMB                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   Elaine Kuzma                        63   F  ERIE                  5:57.92           
            1:37.91   3:12.90   4:48.07   5:57.92                                               
<A NAME='0'></A>
<P>
            1:37.91   1:34.99   1:35.17   1:09.85                                               
                       MALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   Bill White                          30   M  SEWY                  2:12.60           
             :28.52   1:06.33   1:41.93   2:12.60                                               
             :28.52    :37.81    :35.60    :30.67                                               
        2   Brad Zukowski                       30   M  AVY                   2:20.22           
             :28.46   1:04.60   1:47.29   2:20.22                                               
             :28.46    :36.14    :42.69    :32.93                                               
        3   Brian Coran                         32   M  SEWY                  2:31.24           
             :30.15   1:11.34   1:57.68   2:31.24                                               
             :30.15    :41.19    :46.34    :33.56                                               
            Tim Ryan                            32   M  ERIE                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   Randy McElwain                      36   M  BUTL                  2:20.00           
             :29.46   1:03.89   1:47.07   2:20.00                                               
             :29.46    :34.43    :43.18    :32.93                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   Frank Cicco                         40   M  BUTL                  2:33.15           
             :30.84   1:11.74   1:57.62   2:33.15                                               
             :30.84    :40.90    :45.88    :35.53                                               
        2   Greg Phillips                       41   M  ERIE                  2:35.42           
             :31.26   1:12.90   1:58.53   2:35.42                                               
             :31.26    :41.64    :45.63    :36.89                                               
        3   Dennis Jack                         41   M  BUTL                  2:36.97           
             :31.05   1:11.33   2:00.21   2:36.97                                               
             :31.05    :40.28    :48.88    :36.76                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   Gary Matyko                         48   M  SH                    2:21.12           
             :31.06   1:09.65   1:48.76   2:21.12                                               
             :31.06    :38.59    :39.11    :32.36                                               
        2   Ron Johnston                        46   M  HLBG                  3:00.15           
             :38.56   1:27.14   2:23.21   3:00.15                                               
             :38.56    :48.58    :56.07    :36.94                                               
        3   Greg Lilly                          45   M  JNST                  3:07.88           
             :41.04   1:28.96   2:26.71   3:07.88                                               
             :41.04    :47.92    :57.75    :41.17                                               
            Gary Abbate                         46   M  HCY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   Scott Tufts                         52   M  SEWY                  2:50.94           
             :37.21   1:21.29   2:12.41   2:50.94                                               
             :37.21    :44.08    :51.12    :38.53                                               
        2   Omer Akin                           54   M  SH                    2:52.64           
             :39.46   1:25.21   2:15.74   2:52.64                                               
             :39.46    :45.75    :50.53    :36.90                                               
        3   Mark Barnhart                       54   M  GRBG                  3:12.00           
             :45.74   1:36.55   2:27.72   3:12.00                                               
             :45.74    :50.81    :51.17    :44.28                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 55-59                                                                       
        1   J.D. Griffith                       57   M  JNST                  3:06.07           
             :39.60   1:32.45   2:22.52   3:06.07                                               
             :39.60    :52.85    :50.07    :43.55                                               
        2   Ira Rubin                           59   M  SH                    3:29.57           
             :46.48   1:40.94   2:38.71   3:29.57                                               
             :46.48    :54.46    :57.77    :50.86                                               
        3   Stephen Schachner                   57   M  SH                    3:38.27           
             :45.38   1:49.67   2:50.72   3:38.27                                               
             :45.38   1:04.29   1:01.05    :47.55                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   Paul Castronovo                     62   M  SEWY                  3:15.71           
             :43.31   1:40.46   2:38.06   3:15.71                                               
             :43.31    :57.15    :57.60    :37.65                                               
        2   Ken Kantrowitz                      60   M  SH                    4:06.10           
             :54.33   2:05.84   3:16.54   4:06.10                                               
             :54.33   1:11.51   1:10.70    :49.56                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   Jim Longnecker                      68   M  GCY                   3:15.79           
             :44.89   1:34.13   2:35.90   3:15.79                                               
             :44.89    :49.24   1:01.77    :39.89                                               
        2   Frank Kuzma                         68   M  ERIE                  5:05.04           
            1:28.85   2:42.48   4:07.00   5:05.04                                               
            1:28.85   1:13.63   1:24.52    :58.04                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
        1   Ben Pamula                          71   M  ERIE                  5:34.25           
            1:19.11   2:40.43   4:13.94   5:34.25                                               
            1:19.11   1:21.32   1:33.51   1:20.31                                               
                                                                                                
<A NAME='10'></A>
<P>
     {<A href='#top'>Top of Page</A>}
        ---------------------------                                                             
        Ev #10 M/F   25YD BUTTERFLY                                                             
        ---------------------------                                                             
<A NAME='0'></A>
<P>
                                                                                                
                     FEMALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   Lori Shoemaker                      27   F  ESPY                   :16.71           
        2   Aimee Beal                          28   F  SH                     :19.72           
            Marcy Sarber                        28   F  SH                      SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   Kim Murphy                          31   F  GCY                    :13.55           
        2   Kelli McIntyre                      31   F  ESPY                   :15.71           
        3   Aimee McKnight                      32   F  GCY                    :17.05           
        4   Wynne Everett                       31   F  AVY                    :18.11           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   Laurie Robinson                     44   F  CUMB                   :14.72           
        2   Sue Jeffries                        40   F  NKEN                   :16.86           
        3   Leslie Waugaman                     41   F  GRBG                   :20.16           
        4   Birdie Hulley                       42   F  ERIE                   :29.23           
            Elizabeth Chamberlain               40   F  BUTL                    SCR             
            Angela Sorg                         44   F  BDFD                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   Kathy Holter                        49   F  SH                     :32.52           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 55-59                                                                       
        1   Martha Wilcox                       55   F  BDFD                   :30.49           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
            Judy Spahr                          60   F  SH                      SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
<A NAME='0'></A>
<P>
        1   Alice Sluss                         69   F  AVY                    :20.71           
                       MALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   Grant McKnight                      29   M  GCY                    :13.31           
            Scotty Casteel                      25   M  UNIO                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   Brian Coran                         32   M  SEWY                   :12.75           
            Josh Denne                          31   M  ESPY                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   Bruce Ziegler                       42   M  BUTL                   :12.64           
        2   Greg Phillips                       41   M  ERIE                   :12.83           
        3   Charlie Dailey                      43   M  ERIE                   :13.12           
        4   James Zahn                          41   M  GCY                    :17.69           
            Randy Wymer                         44   M  BUTL                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   John Kuzmkowski                     46   M  GRBG                   :16.78           
            Gary Abbate                         46   M  HCY                     SCR             
            Lee Gustafson                       49   M  HCY                     SCR             
            Jeff Dowdell                        48   M  HCY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 55-59                                                                       
        1   Dale Sirinek                        55   M  SEWY                   :14.31           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   Jim Longnecker                      68   M  GCY                    :17.55           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
        1   Jack Conry                          74   M  NKEN                   :38.14           
                                                                                                
<A NAME='11'></A>
<P>
     {<A href='#top'>Top of Page</A>}
        ------------------------------------                                                    
        Ev #11 MIXED   200YD FREESTYLE RELAY                                                    
        ------------------------------------                                                    
                                                                                                
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP:  100                                                                        
        1   ESPY                 C              128  X  ESPY                  1:45.76           
           Laura Brockenbrough 30F, AnnMichele Lyons 31F, Bill Powers 36M                       
           Chris Oskin 31M                                                                      
             :28.09    :56.44   1:21.01   1:45.76                                               
             :28.09    :28.35    :24.57    :24.75                                               
        2   Grove City           B              139  X  GCY                   1:56.87           
           Aimee McKnight 32F, Kim Murphy 31F, James Zahn 41M                                  
           Grant McKnight 29M                                                                   
             :32.97   1:01.90   1:29.43   1:56.87                                               
             :32.97    :28.93    :27.53    :27.44                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP:  140                                                                        
        1   ESPY                 D              155  X  ESPY                  2:27.64           
           Lori Shoemaker 27F, Roger Brockenbrough 66M, Kelli McIntyre 31F                      
           Josh Denne 31M                                                                       
             :40.44   1:14.42   1:51.99   2:27.64                                               
             :40.44    :33.98    :37.57    :35.65                                               
            Greensburg           D              166  X  GRBG                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP:  180                                                                        
            Alleghney Valley     C              217  X  AVY                     SCR             
           Melissa Shaw 43F, Alice Sluss 69F, Jim Poston 52M, Bob Kelly 53M                     
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP:  220                                                                        
        1   Greensburg           C              252  X  GRBG                  2:33.76           
           Dan Andrus 52M, Betty Prycl 79F, Betty Schulte 75F, John Kuzmkowski 46M                                                                  
             :33.09   1:27.47   2:03.92   2:33.76                                               
             :33.09    :54.38    :36.45    :29.84                                               
            Erie                 B              244  X  ERIE                    SCR             
           Ben Pamula 71M, Frank Kuzma 68M, Elaine Kuzma 63F, Birdie Hulley 42F                 
            Cumberland           A              235  X  CUMB                    SCR             
           Al Puhalla 67M, Robert Gardner 59M, Marylee Medve 65F                                
           Laurie Robinson 44F                                                                  
                                                                                                
<A NAME='12'></A>
<P>
     {<A href='#top'>Top of Page</A>}
        ----------------------------                                                            
        Ev #12 M/F   500YD FREESTYLE                                                            
        ----------------------------                                                            
<A NAME='0'></A>
<P>
                                                                                                
                     FEMALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   Aimee Beal                          28   F  SH                    7:34.05           
             :40.99   1:25.47   2:11.13   2:57.36   3:43.85   4:31.79   5:18.12                 
            6:04.74   6:50.32   7:34.05                                                         
             :40.99    :44.48    :45.66    :46.23    :46.49    :47.94    :46.33                 
             :46.62    :45.58    :43.73                                                         
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   Carol Ide                           34   F  SH                    6:13.34           
             :33.89   1:10.43   1:47.97   2:26.05   3:03.44   3:42.29   4:21.08                 
            4:59.44   5:37.63   6:13.34                                                         
             :33.89    :36.54    :37.54    :38.08    :37.39    :38.85    :38.79                 
             :38.36    :38.19    :35.71                                                         
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   Tina Yande                          36   F  HLBG                  6:33.53           
             :34.92   1:12.68   1:52.26   2:32.37   3:12.72   3:53.12   4:33.62                 
            5:14.55   5:55.07   6:33.53                                                         
             :34.92    :37.76    :39.58    :40.11    :40.35    :40.40    :40.50                 
             :40.93    :40.52    :38.46                                                         
            Deneen Pavlik                       35   F  GRBG                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   Leslie Waugaman                     41   F  GRBG                  9:01.55           
             :40.96   1:30.96   2:25.25   3:21.43   4:18.54   5:15.63   6:13.24                 
            7:10.14   8:06.75   9:01.55                                                         
             :40.96    :50.00    :54.29    :56.18    :57.11    :57.09    :57.61                 
             :56.90    :56.61    :54.80                                                         
        2   Birdie Hulley                       42   F  ERIE                 11:03.74           
             :58.33   2:07.91   3:14.99   4:23.65   5:29.60   6:38.07   7:45.27                 
            8:53.56  10:01.35  11:03.74                                                         
             :58.33   1:09.58   1:07.08   1:08.66   1:05.95   1:08.47   1:07.20                 
            1:08.29   1:07.79   1:02.39                                                         
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
            Rosanna Sikora                      45   F  CUMB                    SCR             
            Nancy Gorinski                      45   F  GRBG                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   Kathleen Alter                      50   F  NKEN                  9:21.59           
             :42.83   1:31.25   2:30.51   3:30.35   4:31.91   5:31.41   6:32.25                 
            7:29.72   8:27.65   9:21.59                                                         
             :42.83    :48.42    :59.26    :59.84   1:01.56    :59.50   1:00.84                 
             :57.47    :57.93    :53.94                                                         
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   Judy Spahr                          60   F  SH                   10:37.56           
             :58.59   2:01.89   3:07.71   4:11.52   5:16.22   6:22.23   7:27.56                 
            8:31.85   9:35.61  10:37.56                                                         
             :58.59   1:03.30   1:05.82   1:03.81   1:04.70   1:06.01   1:05.33                 
            1:04.29   1:03.76   1:01.95                                                         
        2   Patricia Hart                       63   F  GRBG                 12:09.78           
            1:06.78   2:21.43   3:39.54   4:51.59   6:07.46   7:19.75   8:32.28                 
            9:43.72  10:55.56  12:09.78                                                         
            1:06.78   1:14.65   1:18.11   1:12.05   1:15.87   1:12.29   1:12.53                 
            1:11.44   1:11.84   1:14.22                                                         
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
<A NAME='0'></A>
<P>
            Marylee Medve                       65   F  CUMB                    SCR             
                       MALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 20-24                                                                       
        1   Shawn Modar                         23   M  ESPY                  6:01.18           
             :29.55   1:03.20   1:38.64   2:15.11   2:52.10   3:29.32   4:07.20                 
            4:45.49   5:23.80   6:01.18                                                         
             :29.55    :33.65    :35.44    :36.47    :36.99    :37.22    :37.88                 
             :38.29    :38.31    :37.38                                                         
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   Randy McElwain                      36   M  BUTL                  5:40.45           
             :29.62   1:02.24   1:36.10   2:10.58   2:45.33   3:20.85   3:55.96                 
            4:31.35   5:06.30   5:40.45                                                         
             :29.62    :32.62    :33.86    :34.48    :34.75    :35.52    :35.11                 
             :35.39    :34.95    :34.15                                                         
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   John Brockenbrough                  42   M  ESPY                  5:58.47           
             :31.02   1:05.66   1:41.65   2:19.01   2:55.31   3:32.59   4:09.67                 
            4:46.05   5:23.19   5:58.47                                                         
             :31.02    :34.64    :35.99    :37.36    :36.30    :37.28    :37.08                 
             :36.38    :37.14    :35.28                                                         
        2   Dennis Jack                         41   M  BUTL                  6:14.88           
             :32.10   1:07.43   1:44.02   2:21.48   2:59.46   3:37.92   4:16.62                 
            4:56.18   5:36.52   6:14.88                                                         
             :32.10    :35.33    :36.59    :37.46    :37.98    :38.46    :38.70                 
             :39.56    :40.34    :38.36                                                         
        3   Rick Stachel                        40   M  PGH                   6:28.35           
             :32.06   1:07.74   1:45.05   2:23.57   3:03.16   3:43.74   4:24.66                 
            5:06.05   5:47.89   6:28.35                                                         
             :32.06    :35.68    :37.31    :38.52    :39.59    :40.58    :40.92                 
             :41.39    :41.84    :40.46                                                         
        4   Doug Hagy                           44   M  GRBG                  8:15.61           
             :38.20   1:22.84   2:12.51   3:04.41   3:57.86   4:50.81   5:43.85                 
            6:36.15   7:28.05   8:15.61                                                         
             :38.20    :44.64    :49.67    :51.90    :53.45    :52.95    :53.04                 
             :52.30    :51.90    :47.56                                                         
            Randy Campana                       41   M  NKEN                    SCR             
            Charlie Dailey                      43   M  ERIE                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   Rich Alexander                      45   M  SH                    5:47.52           
             :32.24   1:07.44   1:43.44   2:19.28   2:55.31   3:30.99   4:06.21                 
            4:40.47   5:14.93   5:47.52                                                         
             :32.24    :35.20    :36.00    :35.84    :36.03    :35.68    :35.22                 
             :34.26    :34.46    :32.59                                                         
        2   Steve Love                          46   M  GRBG                  6:09.71           
             :33.25   1:08.65   1:45.48   2:23.40   3:01.77   3:39.42   4:17.39                 
            4:56.17   5:32.84   6:09.71                                                         
             :33.25    :35.40    :36.83    :37.92    :38.37    :37.65    :37.97                 
             :38.78    :36.67    :36.87                                                         
        3   Ron Johnston                        46   M  HLBG                  6:33.53           
             :35.63   1:14.82   1:55.16   2:36.10   3:17.04   3:57.79   4:38.56                 
            5:18.51   5:58.28   6:33.53                                                         
             :35.63    :39.19    :40.34    :40.94    :40.94    :40.75    :40.77                 
             :39.95    :39.77    :35.25                                                         
        4   John Kuzmkowski                     46   M  GRBG                  7:20.74           
             :37.05   1:18.85   2:03.61   2:48.25   3:33.34   4:18.65   5:04.74                 
            7:20.74                                                                             
             :37.05    :41.80    :44.76    :44.64    :45.09    :45.31    :46.09                 
            2:16.00                                                                             
        5   Greg Lilly                          45   M  JNST                  7:35.50           
             :39.57   1:22.42   2:09.30   2:56.78   3:44.04   4:30.50   5:17.67                 
            6:05.66   6:52.80   7:35.50                                                         
             :39.57    :42.85    :46.88    :47.48    :47.26    :46.46    :47.17                 
             :47.99    :47.14    :42.70                                                         
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   Scott Tufts                         52   M  SEWY                  7:00.81           
             :37.95   1:18.94   2:00.95   2:43.84   3:26.44   4:09.04   4:52.03                 
            5:35.76   6:18.97   7:00.81                                                         
             :37.95    :40.99    :42.01    :42.89    :42.60    :42.60    :42.99                 
             :43.73    :43.21    :41.84                                                         
        2   Dan Andrus                          52   M  GRBG                  8:11.91           
             :38.51   1:24.66   2:14.90   3:05.94   3:58.87   4:50.79   5:42.32                 
            6:32.59   7:24.00   8:11.91                                                         
             :38.51    :46.15    :50.24    :51.04    :52.93    :51.92    :51.53                 
             :50.27    :51.41    :47.91                                                         
        3   John McCann                         52   M  AVY                   9:48.73           
             :49.86   1:46.51   2:46.97   3:47.77   4:49.99   5:52.76   6:56.63                 
            7:56.59   8:56.75   9:48.73                                                         
             :49.86    :56.65   1:00.46   1:00.80   1:02.22   1:02.77   1:03.87                 
             :59.96   1:00.16    :51.98                                                         
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 55-59                                                                       
        1   Dale Sirinek                        55   M  SEWY                  6:58.83           
             :36.66   1:17.70   2:00.95   2:44.23   3:28.29   4:11.61   4:55.39                 
            5:39.31   6:21.77   6:58.83                                                         
             :36.66    :41.04    :43.25    :43.28    :44.06    :43.32    :43.78                 
             :43.92    :42.46    :37.06                                                         
            Stephen Schachner                   57   M  SH                      SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   Paul Castronovo                     62   M  SEWY                  7:41.68           
             :40.02   1:27.00   2:13.94   3:02.26   3:50.16   4:37.76   5:26.12                 
            6:13.31   7:00.21   7:41.68                                                         
             :40.02    :46.98    :46.94    :48.32    :47.90    :47.60    :48.36                 
             :47.19    :46.90    :41.47                                                         
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   Al Puhalla                          67   M  CUMB                  8:49.23           
             :45.22   1:38.28   2:33.56   3:28.22   4:23.37   5:18.84   6:12.59                 
            7:06.57   8:01.23   8:49.23                                                         
             :45.22    :53.06    :55.28    :54.66    :55.15    :55.47    :53.75                 
             :53.98    :54.66    :48.00                                                         
        2   Roger Brockenbrough                 66   M  ESPY                 10:00.68           
             :47.96   1:46.44   2:48.77   3:50.82   4:53.29   5:57.24   7:00.19                 
            8:02.04   9:04.08  10:00.68                                                         
             :47.96    :58.48   1:02.33   1:02.05   1:02.47   1:03.95   1:02.95                 
            1:01.85   1:02.04    :56.60                                                         
            Chet Hearn                          68   M  ERIE                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 80-84                                                                       
            Bede Hines                          82   M  HLBG                    SCR             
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
