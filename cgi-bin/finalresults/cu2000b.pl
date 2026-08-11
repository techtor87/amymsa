#!/usr/bin/perl

# sewy.pl
# Template for final results 
# 

use CGI qw(:standard);
$q = new CGI;
$script = 'cu2000b.pl';

# HTML VARIABLES
$color = '../../gifiles/green.gif';
$title = 'AMYMSA Championships 2001 Clarion University';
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
<A NAME='top'></A><BIG><BIG><B><FONT COLOR='red'>AMYMSA Championships at Clarion University</FONT></B></BIG></BIG>
<FONT COLOR='red'><B>March 31 - April 1, 2000</B></FONT>
<TEXT='black'>
<HR>
<A href='#1'>Ev #1   </A>M/F   1000YD FREESTYLE                  <A href='#2'>Ev #2   </A>M/F   200YD FREESTYLE RELAY             
<A href='#3'>Ev #3   </A>M/F   100YD I.M.                        <A href='#4'>Ev #4   </A>M/F   200YD BREASTSTROKE                
<A href='#5'>Ev #5   </A>M/F   50YD BUTTERFLY                    <A href='#6'>Ev #6   </A>M/F   100YD BACKSTROKE                  
<A href='#7'>Ev #7   </A>M/F   25YD FREESTYLE                    <A href='#8'>Ev #8   </A>M/F   100YD BUTTERFLY                   
<A href='#9'>Ev #9   </A>M/F   50YD BACKSTROKE                   <A href='#10'>Ev #10  </A>M/F   200YD FREESTYLE                   
<A href='#11'>Ev #11  </A>M/F   25YD BREASTSTROKE                 <A href='#12'>Ev #12  </A>M/F   400YD I.M.                        
<A href='#13'>Ev #13  </A>M/F   500YD FREESTYLE                   <A href='#14'>Ev #14  </A>M/F   200YD MEDLEY RELAY                
<A href='#15'>Ev #15  </A>M/F   100YD FREESTYLE                   <A href='#16'>Ev #16  </A>M/F   200YD BUTTERFLY                   
<A href='#17'>Ev #17  </A>M/F   25YD BACKSTROKE                   <A href='#18'>Ev #18  </A>M/F   100YD BREASTSTROKE                
<A href='#19'>Ev #19  </A>M/F   50YD FREESTYLE                    <A href='#20'>Ev #20  </A>M/F   200YD BACKSTROKE                  
<A href='#21'>Ev #21  </A>M/F   50YD BREASTSTROKE                 <A href='#22'>Ev #22  </A>M/F   200YD I.M.                        
<A href='#23'>Ev #23  </A>M/F   25YD BUTTERFLY                    
<HR>
<A NAME='1'></A>
<P>
     {<A href='#top'>Top of Page</A>}
        ----------------------------                                                            
        Ev #1 M/F   1000YD FREESTYLE                                                            
        ----------------------------                                                            
<A NAME='0'></A>
<P>
                                                                                                
                     FEMALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   MELISSA VARLAS                      27   F  SHY                  11:59.55           
             :30.33   1:03.41   1:37.49   2:12.27   2:47.46   3:23.23   3:59.19                 
            4:35.51   5:12.14   5:48.86   6:25.86   7:03.45   7:40.67   8:18.47                 
            8:55.51   9:33.04  10:10.36  10:47.11  11:23.74  11:59.55                           
        2   AIMEE BEAL                          28   F  SHY                  15:42.85           
             :42.46   1:27.53   2:14.04   3:00.97   3:47.96   4:35.30   5:23.25                 
            6:11.13   6:58.43   7:46.29   8:34.12   9:22.87  10:11.21  10:59.03                 
           11:46.84  12:34.13  13:22.19  14:10.31  14:58.10  15:42.85                           
        3   SHANNON WINKLEBLECH                 26   F  MCKP                 16:45.09           
             :45.45   1:35.33   2:25.73   3:16.78   4:08.09   4:59.68   5:51.31                 
            6:42.97   7:35.10   8:27.15   9:18.08  10:07.97  10:58.54  11:49.61                 
           12:39.86  13:29.50  14:19.73  15:09.90  15:59.33  16:45.09                           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   CAROL IDE                           33   F  SHY                  12:43.72           
             :34.28   1:11.70   1:50.64   2:29.52   3:07.72   3:46.79   4:26.16                 
            5:05.39   5:44.30   6:21.64   6:59.93   7:38.34   8:17.27   8:55.94                 
            9:34.54  10:13.22  10:51.51  11:30.20  12:07.88  12:43.72                           
        2   AIMEE McKNIGHT                      31   F  GCY                  15:16.94           
             :37.14   1:20.01   2:05.14   2:51.99   3:39.01   4:26.61   5:14.39                 
            6:01.52   6:48.70   7:35.60   8:22.18   9:09.19   9:55.82  10:42.90                 
           11:29.63  12:16.94  13:03.05  13:49.06  14:34.02  15:16.94                           
        3   DEBORAH ARMSTRONG                   30   F  GCY                  16:09.93           
             :40.25   1:24.49   2:11.03   2:59.30   3:48.01   4:37.27   5:26.78                 
            6:16.30   7:06.08   7:55.75   8:44.42   9:33.98  10:23.72  11:13.43                 
           12:03.74  12:54.05  13:44.35  14:34.50  15:24.02  16:09.93                           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   TINA YANDE                          36   F  HLBG                 13:20.07           
             :35.77   1:14.96   1:55.61   2:36.60   3:17.12   3:58.42   4:39.60                 
            5:19.97   6:01.13   6:41.64   7:21.60   8:01.76   8:42.23   9:22.61                 
           10:02.65  10:42.46  11:22.70  12:02.76  12:42.47  13:20.07                           
        2   CHERYL KINNEY                       35   F  SPY                  20:55.27           
             :49.73   1:49.59   2:51.37   3:55.43   5:00.87   6:07.41   7:14.57                 
            8:18.51   9:20.86  10:28.10  11:32.93  12:35.52  13:42.08  14:44.02                 
           15:46.18  16:50.73  17:55.14  18:56.06  19:58.91  20:55.27                           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   GRACE BOJARSKI                      40   F  ERIE                 13:49.82           
             :35.75   1:15.21   1:56.07   2:37.39   3:19.28   4:01.29   4:43.28                 
            5:25.44   6:07.43   6:49.35   7:31.42   8:13.59   8:55.48   9:38.15                 
           10:19.65  11:01.80  11:43.85  12:26.39  13:08.27  13:49.82                           
        2   BIRDIE HULLEY                       42   F  ERIE                 21:45.01           
             :56.86   2:03.29   3:09.38   4:14.37   5:18.79   6:22.39   7:26.05                 
            8:31.67   9:37.07  10:42.81  11:48.80  12:57.71  14:05.55  15:14.17                 
           16:19.42  17:25.30  18:32.02  19:37.39  20:44.28  21:45.01                           
            BECKY PROVENZANO                    41   F  SEWY                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   MAUREEN DWYER                       50   F  ERIE                 18:08.10           
             :49.24   1:43.38   2:38.99   3:35.00   4:31.02   5:27.15   6:23.85                 
            7:19.94   8:15.47   9:11.22  10:07.36  11:02.81  11:58.05  12:53.01                 
           13:48.21  14:42.48  15:35.52  16:28.30  17:20.45  18:08.10                           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   ELAINE KUZMA                        63   F  ERIE                 23:37.72           
             :59.94   2:10.34   3:22.71   4:36.20   5:48.87   7:01.96   8:15.29                 
            9:28.74  10:40.24  11:48.56  12:59.68  14:10.95  15:23.15  16:34.11                 
           17:46.40  18:57.99  20:09.25  21:22.13  22:32.38  23:37.72                           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   MARYLEE MEDVE                       65   F  CUMB                 18:40.31           
             :49.16   1:43.71   2:40.15   3:36.70   4:34.70   5:31.32   6:28.26                 
            7:26.12   8:22.27   9:19.88  10:16.62  11:13.79  12:09.97  13:06.42                 
<A NAME='0'></A>
<P>
           14:02.16  14:58.15  15:54.22  16:50.53  17:46.87  18:40.31                           
                       MALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 20-24                                                                       
        1   SHAWN MODAR                         23   M  ESPY                 12:02.96           
             :29.61   1:02.85   1:38.08   2:13.84   2:49.64   3:26.37   4:02.98                 
            4:40.04   5:17.16   5:54.13   6:31.44   7:08.53   7:45.88   8:22.87                 
            9:00.64   9:37.95  10:15.10  10:52.07  11:28.42  12:02.96                           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   CHRIS OSKIN                         31   M  ESPY                 11:14.28           
             :27.85    :58.40   1:30.44   2:03.02   2:36.13   3:09.39   3:42.80                 
            4:16.97   4:50.98   5:24.34   5:59.42   6:34.66   7:09.81   7:45.61                 
            8:21.09   8:57.13   9:32.85  10:08.34  10:43.63  11:14.28                           
            TIM RYAN                            32   M  ERIE                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   BILL POWERS                         36   M  ESPY                 11:02.29           
             :28.19    :59.28   1:31.24   2:04.08   2:37.24   3:10.75   3:44.78                 
            4:18.82   4:52.89   5:26.82   6:00.80   6:34.88   7:09.03   7:42.88                 
            8:16.71   8:50.12   9:23.71   9:57.61  10:31.06  11:02.29                           
        2   RANDY McELWAIN                      36   M  BUTL                 11:19.96           
             :27.92    :58.82   1:30.92   2:04.23   2:37.85   3:11.74   3:45.91                 
            4:20.21   4:54.38   5:29.00   6:03.48   6:38.08   7:12.80   7:47.77                 
            8:23.05   8:58.50   9:34.02  10:09.62  10:45.27  11:19.96                           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   MARK WAGNER                         41   M  SHY                  11:39.72           
             :31.33   1:05.22   1:40.41   2:15.91   2:51.99   3:28.02   4:04.38                 
            4:40.39   5:16.40   5:52.04   6:27.19   7:02.82   7:38.27   8:13.56                 
            8:48.93   9:24.11   9:58.93  10:33.62  11:07.60  11:39.72                           
        2   JOHN BROCKENBROUGH                  42   M  ESPY                 11:47.12           
             :30.89   1:04.22   1:38.28   2:12.90   2:47.98   3:22.84   3:58.32                 
            4:33.60   5:09.29   5:44.96   6:20.87   6:57.15   7:33.50   8:10.27                 
            8:46.76   9:23.63  10:00.53  10:37.02  11:12.78  11:47.12                           
        3   DOUG HAGY                           44   M  GNBG                 17:24.07           
             :43.73   1:33.24   2:26.63   3:20.04   4:13.39   5:06.63   6:00.37                 
            6:54.08   7:48.30   8:41.77   9:35.48  10:28.37  11:22.15  12:15.34                 
           13:08.40  14:01.75  14:55.24  15:47.85  16:39.20  17:24.07                           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   RICHARD ALEXANDER                   45   M  SHY                  11:48.68           
             :30.14   1:04.55   1:39.81   2:14.33   2:49.09   3:24.90   4:01.01                 
            4:36.56   5:12.97   5:49.32   6:25.68   7:01.88   7:38.81   8:15.51                 
            8:51.55   9:28.40  10:04.26  10:40.27  11:15.12  11:48.68                           
        2   STEVE LOVE                          46   M  GNBG                 12:30.57           
             :32.23   1:07.88   1:45.03   2:22.61   3:00.71   3:38.84   4:16.93                 
            4:55.17   5:32.96   6:11.32   6:48.94   7:27.02   8:05.64   8:44.23                 
            9:22.11   9:59.87  10:38.32  11:16.57  11:53.86  12:30.57                           
        3   TOM SAGINAK                         46   M  GCY                  13:17.68           
             :34.45   1:11.37   1:50.23   2:29.99   3:10.49   3:50.93   4:31.45                 
            5:11.77   5:52.28   6:32.75   7:13.74   7:54.53   8:35.14   9:15.91                 
            9:56.59  10:37.08  11:17.65  11:58.03  12:38.15  13:17.68                           
        4   RON JOHNSON                         46   M  HLBG                 13:20.98           
             :35.73   1:15.45   1:55.83   2:36.72   3:18.02   3:59.43   4:40.81                 
            5:22.08   6:02.89   6:43.38   7:23.85   8:03.92   8:44.50   9:24.87                 
           10:05.26  10:45.28  11:25.12  12:05.20  12:43.64  13:20.98                           
        5   GREG TOWER                          47   M  ERIE                 14:56.63           
             :38.81   1:18.95   2:01.90   2:45.76   3:29.64   4:14.49   4:59.68                 
            5:45.00   6:30.49   7:16.64   8:02.39   8:48.11   9:33.52  10:19.24                 
           11:05.32  11:51.58  12:38.02  13:24.93  14:11.62  14:56.63                           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   DAN HARKLESS                        51   M  CORY                 16:06.25           
             :44.20   1:33.62   2:24.84   3:16.78   4:09.22   5:01.35   5:53.18                 
            6:44.97   7:36.67   8:28.48   9:15.37  10:03.06  10:51.89  11:40.04                 
           12:27.58  13:14.14  13:58.95  14:46.24  15:29.12  16:06.25                           
        2   MARK BARNHART                       54   M  GNBG                 16:58.58           
             :46.52   1:37.53   2:29.85   3:21.59   4:12.64   5:03.81   5:54.81                 
            6:46.64   7:38.10   8:30.06   9:21.98  10:13.62  11:05.11  11:56.20                 
           12:46.55  13:37.28  14:28.63  15:19.68  16:09.58  16:58.58                           
        3   KEN FROMNECHT                       51   M  BDFD                 17:33.13           
             :47.11   1:37.85   2:29.25   3:20.87   4:12.11   5:03.67   5:55.19                 
            6:48.84   7:42.96   8:37.78   9:31.33  10:25.78  11:19.89  12:13.80                 
           13:08.02  14:01.80  14:56.12  15:49.60  16:43.76  17:33.13                           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 55-59                                                                       
        1   DALE SIRINEK                        55   M  SEWY                 14:25.75           
             :35.74   1:16.00   1:59.38   2:42.59   3:25.75   4:09.46   4:54.85                 
            5:39.84   6:23.23   7:06.97   7:50.75   8:35.77   9:21.44  10:06.49                 
           10:51.59  11:33.30  12:19.23  13:02.79  13:44.61  14:25.75                           
        2   STEVE SCHACHNER                     57   M  SHY                  15:51.35           
             :41.72   1:27.56   2:14.93   3:01.62   3:49.47   4:37.60   5:25.26                 
            6:13.51   7:01.53   7:50.31   8:39.95   9:28.86  10:17.45  11:06.28                 
           11:53.91  12:42.09  13:30.69  14:18.57  15:06.21  15:51.35                           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   ROGER BROCKENBROUGH                 66   M  ESPY                 20:10.51           
             :49.33   1:44.51   2:44.74   3:42.45   4:43.72   5:44.90   6:48.58                 
            7:51.53   8:54.42   9:56.51  11:00.23  12:03.90  13:06.65  14:08.08                 
           15:10.32  16:10.70  17:12.72  18:14.71  19:16.89  20:10.51                           
        2   FRANK KUZMA                         68   M  ERIE                 21:00.25           
             :51.81   1:54.49   3:02.18   4:10.37   5:15.10   6:21.76   7:26.31                 
            8:30.42   9:34.64  10:39.48  11:43.81  12:48.47  13:53.98  14:57.88                 
           16:00.67  17:01.55  18:02.91  19:04.11  20:02.81  21:00.25                           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
        1   BEN PAMULA                          71   M  ERIE                 23:53.19           
             :59.97   2:09.76   3:21.05   4:30.91   5:45.81   6:58.02   8:08.66                 
            9:22.26  10:35.39  11:48.51  13:00.53  14:13.58  15:25.14  17:50.17                 
           19:02.85  20:16.89  21:32.70  22:45.07         :  23:53.19                           
                                                                                                
<A NAME='2'></A>
<P>
     {<A href='#top'>Top of Page</A>}
        ---------------------------------                                                       
        Ev #2 M/F   200YD FREESTYLE RELAY                                                       
        ---------------------------------                                                       
<A NAME='0'></A>
<P>
                                                                                                
                     FEMALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP:  100-139                                                                    
        1   GROVE CITY           C              132  F  GCY                   2:04.68           
           JANE GREGG 39F, MARLYN JENSEN 30F, KIM MURPHY 31F, AIMEE McKNIGHT 31F                
             :32.53   1:05.02   1:37.61   2:04.68                                               
        2   SOUTH HILLS          A              127  F  SHY                   2:04.91           
           ANNE KELLY 39F, CAROL IDE 33F, AIMEE BEAL 28F, MELISSA VARLAS 27F                    
             :29.19   1:01.67   1:37.90   2:04.91                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP:  140-179                                                                    
        1   GROVE CITY           D              147  F  GCY                   2:26.87           
           DEBORAH ARMSTRONG 30F, DIANA BERNER 53F, PATTY BROWN 43F                             
           JAMIE BUCHANAN 20F                                                                   
             :35.83   1:17.47   1:54.54   2:26.87                                               
        2   BRADFORD             A              176  F  BDFD                  2:27.13           
           JUDY BAKER 40F, LINDA BAKER 43F, ANGELA SORG 44F, KAREN B PASCULE 48F                
             :39.11   1:10.34   1:50.33   2:27.13                                               
        3   ALLEGHENY VALLEY     A              159  F  AVY                   2:40.97           
           BECKY ROSS 29F, TANYA FELTS 30F, WYNNE EVERETT 31F, CARRIE PLUMBO 69F                
             :36.77   1:07.62   2:01.96   2:40.97                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP:  180-219                                                                    
        1   ERIE                 B              181  F  ERIE                  2:12.01           
           KATHY SCHRECKENGOST 52F, MAUREEN DWYER 50F, GRACE BOJARSKI 40F                       
           MICHELE CHERESON 39F                                                                 
             :38.95   1:15.58   1:56.58   2:12.01                                               
        2   ERIE                 C              199  F  ERIE                  3:17.32           
           ELAINE KUZMA 63F, GAYE DOMSIC 48F, SUE TOWER 46F, BIRDIE HULLEY 42F                  
             :58.83   1:48.41   2:03.89   3:17.32                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP:  260-299                                                                    
        1   GREENSBURG           A              262  F  GNBG                  3:36.21           
           BETTY PRYCL 79F, BETTY SCHULTE 75F, NANCY GORINSKI 45F                               
           PATRICIA HART 63F                                                                    
<A NAME='0'></A>
<P>
             :52.44   1:54.39   3:04.65   3:36.21                                               
                       MALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP:  100-139                                                                    
        1   E. SUBUR PITTS       A              132  M  ESPY                  1:38.10           
           BILL POWERS 36M, CHRIS OSKIN 31M, SHAWN MODAR 23M                                    
           JOHN BROCKENBROUGH 42M                                                               
             :25.13    :51.13   1:14.85   1:38.10                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP:  140-179                                                                    
        1   SEWICKLEY            B              149  M  SEWY                  1:35.75           
           MIKE KELTON 24M, BILL WHITE 30M, JIM THORNTON 48M, DICK LYNN 47M                     
             :22.65    :48.65   1:11.99   1:35.75                                               
        2   BUTLER               A              162  M  BUTL                  1:38.60           
           BRUCE ZIEGLER 42M, RANDY McELWAIN 36M, FRANK CICCO 40M                               
           RANDY WYMER 44M                                                                      
             :24.11    :48.25   1:14.20   1:38.60                                               
        3   GROVE CITY           B              163  M  GCY                   1:52.85           
           TOM HARALAM 47M, TOM SAGINAK 46M, JAMES ZAHN 41M, GRANT McKNIGHT 29M                 
             :30.04    :58.06   1:24.94   1:52.85                                               
        4   CORRY                A              153  M  CORY                  2:01.43           
           TIMOTHY WINCHELL 31M, DAN HARKLESS 51M, RICH ZARGER 41M                              
           LARRY LABOWSKI 30M                                                                   
             :31.82   1:02.63   1:35.33   2:01.43                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP:  180-219                                                                    
        1   SOUTH HILLS          B              188  M  SHY                   1:44.14           
           GARY MATYKO 48M, OMER AKIN 54M, MARK WAGNER 41M                                      
           RICHARD ALEXANDER 45M                                                                
             :26.21    :53.67   1:20.00   1:44.14                                               
        2   SEWICKLEY            A              202  M  SEWY                  1:47.25           
           ANDRE WEISBROD 52M, PAUL CASTRONOVO 62M, BRIAN CORAN 33M                             
           DALE SIRINEK 55M                                                                     
             :26.66    :54.99   1:22.08   1:47.25                                               
        3   BRADFORD             B              204  M  BDFD                  2:03.98           
           GUS DIEHL 71M, BRIAN EDMISTER 31M, KEN FROMNECHT 51 M                                
           TOM ZELEHOSKI 51M                                                                    
             :31.99   1:10.08   1:41.15   2:03.98                                               
        4   GREENSBURG           B              196  M  GNBG                  2:07.04           
           MARK BARNHART 54M, STEVE LOVE 46M, DAN ANDRUS 52M, DOUG HAGY 44M                     
             :27.59    :59.83   1:36.72   2:07.04                                               
        5   ALLEGHENY VALLEY     B              197  M  AVY                   2:21.38           
           BRAD ZUKOWSKI 30M, BRAD SLUSS 33M, JIM POSTON 52 M                                   
           GEORGE PLUMBO 72 M                                                                   
             :26.39    :53.20   1:26.72   2:21.38                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP:  220-259                                                                    
        1   SOUTH HILLS          C              253  M  SHY                   2:28.29           
           KEN KANTROWITZ 60M, MORRIS SHRATTER 76M, STEVE SCHACHNER 57M                         
           RICHARD ROSENZWEIG 60M                                                               
             :31.77   1:08.41   1:55.83   2:28.29                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP:  260-299                                                                    
        1   ERIE                 A              269  M  ERIE                  3:01.45           
           EMIL DAESCHNER 83M, BEN PAMULA 71M, FRANK KUZMA 68M, GREG TOWER 47M                  
             :53.51   1:26.65   2:16.46   3:01.45                                               
            GROVE CITY           A              267  M  GCY                     SCR             
           BILL BERGER 80M, EBER GAYLORD 78M, JIM LONGNECKER 68M                                
           CARL WALTER 41M                                                                      
                                                                                                
<A NAME='3'></A>
<P>
     {<A href='#top'>Top of Page</A>}
        -----------------------------------                                                     
        Ev #3 M/F   100YD INDIVIDUAL MEDLEY                                                     
        -----------------------------------                                                     
<A NAME='0'></A>
<P>
                                                                                                
                     FEMALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   AIMEE BEAL                          28   F  SHY                   1:34.47           
             :44.84   1:34.47                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   LAURA BROCKENBROUGH                 30   F  ESPY                  1:08.38           
             :31.31   1:08.38                                                                   
        2   CAROL IDE                           33   F  SHY                   1:19.33           
             :37.42   1:19.33                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   BRENDA FREEMAN                      35   F  AVY                   1:13.31           
             :34.84   1:13.31                                                                   
        2   JEAN ZARGER                         37   F  CORY                  1:14.78           
             :35.81   1:14.78                                                                   
        3   TINA YANDE                          36   F  HLBG                  1:17.53           
             :38.62   1:17.53                                                                   
        4   ANNE KELLY                          39   F  SHY                   1:27.24           
             :43.15   1:27.24                                                                   
        5   JANE GREGG                          39   F  GCY                   1:27.86           
             :40.08   1:27.86                                                                   
        6   CHERYL KINNEY                       35   F  SPY                   1:53.85           
             :52.74   1:53.85                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   LINDA BAKER                         43   F  BDFD                  1:18.61           
             :37.03   1:18.61                                                                   
        2   SUSAN JEFFRIES                      40   F  NKEN                  1:26.75           
             :40.52   1:26.75                                                                   
        3   CAROL METZGER                       44   F  SEWY                  1:27.29           
             :42.83   1:27.29                                                                   
        4   JUDY BAKER                          40   F  BDFD                  1:32.34           
             :42.67   1:32.34                                                                   
        5   MELISSA SHAW                        43   F  AVY                   1:33.45           
             :44.68   1:33.45                                                                   
        6   PATTY BROWN                         43   F  GCY                   1:33.90           
             :44.94   1:33.90                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   NANCY GORINSKI                      45   F  GNBG                  1:14.37           
             :35.42   1:14.37                                                                   
        2   MARTHA YOUNG                        46   F  JMST                  1:44.76           
             :49.81   1:44.76                                                                   
        3   SUE TOWER                           46   F  ERIE                  1:46.97           
             :51.82   1:46.97                                                                   
        4   KAREN B PASCULE                     48   F  BDFD                  2:05.69           
            1:00.49   2:05.69                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   KATHY SCHRECKENGOST                 52   F  ERIE                  1:38.14           
             :48.50   1:38.14                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 55-59                                                                       
        1   MARTHA WILCOX                       56   F  BDFD                  2:18.52           
            1:04.53   2:18.52                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   JUDY SPAHR                          60   F  SHY                   1:59.05           
             :54.06   1:59.05                                                                   
        2   PATRICIA HART                       63   F  GNBG                  2:56.95           
            1:25.86   2:56.95                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   ALICE SLUSS                         69   F  AVY                   2:01.29           
             :54.60   2:01.29                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
        1   PEGGY MENGES                        74   F  SHY                   2:02.36           
             :56.22   2:02.36                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 75-79                                                                       
        1   BETTY PRYCL                         79   F  GNBG                  2:34.07           
<A NAME='0'></A>
<P>
            1:21.91   2:34.07                                                                   
                       MALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   GRANT McKNIGHT                      29   M  GCY                   1:06.04           
             :30.66   1:06.04                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   DAVE SCHEPNER                       30   M  MDVL                   :58.71           
             :27.48    :58.71                                                                   
        2   BRIAN EDMISTER                      31   M  BDFD                   :58.92           
             :27.26    :58.92                                                                   
        3   BRAD ZUKOWSKI                       30   M  AVY                    :59.35           
             :27.56    :59.35                                                                   
        4   BRAD SLUSS                          33   M  AVY                   1:04.34           
             :28.73   1:04.34                                                                   
        5   LARRY LABOWSKI                      30   M  CORY                  1:05.94           
             :30.42   1:05.94                                                                   
            TIM RYAN                            32   M  ERIE                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   BART GARLICK                        39   M  LH                    1:09.73           
             :33.41   1:09.73                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   BRUCE ZIEGLER                       42   M  BUTL                  1:03.37           
             :30.87   1:03.37                                                                   
        2   FRANK CICCO                         40   M  BUTL                  1:06.51           
             :31.30   1:06.51                                                                   
        3   DENNIS JACK                         41   M  BUTL                  1:08.61           
             :30.22   1:08.61                                                                   
        4   RANDY WYMER                         44   M  BUTL                  1:10.66           
             :32.59   1:10.66                                                                   
        5   RICK STACHEL                        40   M  PGH                   1:11.24           
             :31.78   1:11.24                                                                   
        6   JEFF CHERESON                       40   M  ERIE                  1:13.77           
             :33.62   1:13.77                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   STEVE MUTHLER                       49   M  LH                    1:04.31           
             :30.44   1:04.31                                                                   
        2   GARY MATYKO                         48   M  SHY                   1:05.39           
             :31.24   1:05.39                                                                   
        3   STEVE LOVE                          46   M  GNBG                  1:07.89           
             :31.88   1:07.89                                                                   
        4   BILL LAWRENCE                       48   M  MDVL                  1:10.27           
             :33.16   1:10.27                                                                   
        5   DICK LYNN                           47   M  SEWY                  1:15.45           
             :35.94   1:15.45                                                                   
        6   RON JOHNSON                         46   M  HLBG                  1:19.66           
             :38.08   1:19.66                                                                   
        7   DAVID YOUNG                         48   M  JMST                  1:28.19           
             :40.15   1:28.19                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   TOM MANN                            52   M  JMST                  1:12.92           
             :31.97   1:12.92                                                                   
        2   OMER AKIN                           54   M  SHY                   1:16.36           
             :36.75   1:16.36                                                                   
        3   DAN HARKLESS                        51   M  CORY                  1:23.98           
             :44.51   1:23.98                                                                   
        4   DAN ANDRUS                          52   M  GNBG                  1:24.67           
             :41.62   1:24.67                                                                   
        5   JACK McINTYRE                       54   M  CORY                  1:31.46           
             :46.20   1:31.46                                                                   
        6   KEN FROMNECHT                       51   M  BDFD                  1:44.73           
             :52.50   1:44.73                                                                   
            ALLAN SILLIKER                      50   M  BDFD                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   PAUL CASTRONOVO                     62   M  SEWY                  1:21.41           
             :40.99   1:21.41                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   JIM LONGNECKER                      68   M  GCY                   1:21.99           
             :36.77   1:21.99                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
        1   GUS DIEHL                           71   M  BDFD                  1:33.82           
             :43.77   1:33.82                                                                   
        2   STAN PRAZER                         72   M  GEMS                  1:34.52           
             :44.03   1:34.52                                                                   
                                                                                                
<A NAME='4'></A>
<P>
     {<A href='#top'>Top of Page</A>}
        ------------------------------                                                          
        Ev #4 M/F   200YD BREASTSTROKE                                                          
        ------------------------------                                                          
<A NAME='0'></A>
<P>
                                                                                                
                     FEMALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   LORI SHOEMAKER                      27   F  ESPY                  3:09.70           
             :41.59   1:29.77   2:21.00   3:09.70                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   LAURA BROCKENBROUGH                 30   F  ESPY                  2:50.86           
             :37.58   1:20.51   2:05.64   2:50.86                                               
        2   TANYA FELTS                         30   F  AVY                   4:11.20           
             :55.78   1:58.43   3:05.59   4:11.20                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   TINA YANDE                          36   F  HLBG                  2:53.63           
             :39.68   1:23.61   2:08.31   2:53.63                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   BIRDIE HULLEY                       42   F  ERIE                  4:25.05           
             :58.65   2:06.17   3:12.72   4:25.05                                               
            LAURIE ROBINSON                     43   F  CUMB                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   NANCY GORINSKI                      45   F  GNBG                  2:55.62           
             :39.37   1:23.35   2:09.68   2:55.62                                               
        2   GAYE DOMSIC                         48   F  ERIE                  4:29.83           
            1:01.50   2:10.58   3:22.28   4:29.83                                               
            KATHERINE HOLTER                    49   F  SHY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   KATHY SCHRECKENGOST                 52   F  ERIE                  3:44.17           
             :51.21   1:47.33   2:46.09   3:44.17                                               
        2   MAUREEN DWYER                       50   F  ERIE                  4:05.42           
             :57.95   2:00.29   3:04.25   4:05.42                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   ELAINE KUZMA                        63   F  ERIE                  6:22.29           
            1:29.09   3:07.00   4:45.93   6:22.29                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 75-79                                                                       
        1   BETTY SCHULTE                       75   F  GNBG                  5:26.39           
<A NAME='0'></A>
<P>
            1:17.64   2:40.58   4:04.44   5:26.39                                               
                       MALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   BILL WHITE                          30   M  SEWY                  2:16.63           
             :30.69   1:04.81   1:40.42   2:16.63                                               
        2   CHRIS OSKIN                         31   M  ESPY                  2:28.92           
             :32.29   1:09.40   1:49.14   2:28.92                                               
        3   BRIAN EDMISTER                      31   M  BDFD                  2:37.03           
             :36.05   1:16.07   1:57.35   2:37.03                                               
            TIMOTHY WINCHELL                    31   M  CORY                    SCR             
            TIM RYAN                            32   M  ERIE                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   BILL POWERS                         36   M  ESPY                  2:30.01           
             :32.39   1:09.85   1:50.68   2:30.01                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   MARK WAGNER                         41   M  SHY                   2:30.54           
             :33.67   1:11.88   1:51.51   2:30.54                                               
        2   CARL WALTER                         41   M  GCY                   2:48.14           
             :35.58   1:16.49   2:01.61   2:48.14                                               
        3   JOHN BROCKENBROUGH                  42   M  ESPY                  2:57.10           
             :40.19   1:24.98   2:10.84   2:57.10                                               
        4   JAMES ZAHN                          41   M  GCY                   3:15.06           
             :41.79   1:29.56   2:22.82   3:15.06                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   MARK BARNHART                       54   M  GNBG                  3:09.55           
             :45.79   1:35.10   2:23.85   3:09.55                                               
        2   GREG BELL                           52   M  SHY                   3:17.22           
             :41.45   1:30.17   2:23.62   3:17.22                                               
        3   KEN FROMNECHT                       51   M  BDFD                  4:00.85           
             :55.53   1:58.32   2:59.45   4:00.85                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   FRANK KUZMA                         68   M  ERIE                  5:39.32           
            1:19.31   2:46.56   4:14.93   5:39.32                                               
            ROGER BROCKENBROUGH                 66   M  ESPY                    DQ              
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
        1   BEN PAMULA                          71   M  ERIE                  5:19.46           
            1:13.64   2:36.01   3:58.52   5:19.46                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 75-79                                                                       
        1   MORRIS SHRATTER                     76   M  SHY                   3:53.58           
             :54.26   1:52.80   2:53.17   3:53.58                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 80-                                                                         
        1   EMIL DAESCHNER                      83   M  ERIE                  5:08.61           
            1:11.71   2:31.54   3:52.16   5:08.61                                               
                                                                                                
<A NAME='5'></A>
<P>
     {<A href='#top'>Top of Page</A>}
        --------------------------                                                              
        Ev #5 M/F   50YD BUTTERFLY                                                              
        --------------------------                                                              
<A NAME='0'></A>
<P>
                                                                                                
                     FEMALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   BECKY ROSS                          29   F  AVY                    :33.12           
        2   LORI SHOEMAKER                      27   F  ESPY                   :37.12           
        3   AIMEE BEAL                          28   F  SHY                    :44.64           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   KIM MURPHY                          31   F  GCY                    :29.01           
        2   MARLYN JENSEN                       30   F  GCY                    :33.11           
        3   KELLI McINTYRE                      31   F  ESPY                   :35.13           
        4   CAROL IDE                           33   F  SHY                    :36.44           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   JEAN ZARGER                         37   F  CORY                   :30.34           
        2   BRENDA FREEMAN                      35   F  AVY                    :32.58           
        3   MICHELE CHERESON                    39   F  ERIE                   :45.53           
        4   CHERYL KINNEY                       35   F  SPY                    :56.50           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   ELIZABETH CHAMBERLAIN               40   F  BUTL                   :33.43           
        2   GRACE BOJARSKI                      40   F  ERIE                   :35.08           
        3   MELISSA SHAW                        43   F  AVY                    :41.16           
        4   PATTY BROWN                         43   F  GCY                    :41.47           
        5   ANGELA SORG                         44   F  BDFD                   :54.64           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   WENDY MAZZINI                       45   F  MCKP                   :34.51           
        2   MARTHA YOUNG                        46   F  JMST                   :49.49           
        3   SUE TOWER                           46   F  ERIE                   :51.34           
        4   KAREN B PASCULE                     48   F  BDFD                   :53.78           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   KATHY SCHRECKENGOST                 52   F  ERIE                   :45.29           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   JUDY SPAHR                          60   F  SHY                    :54.91           
        2   PATRICIA HART                       63   F  GNBG                  1:43.56           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   ALICE SLUSS                         69   F  AVY                    :50.66           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
        1   PEGGY MENGES                        74   F  SHY                   1:01.08           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 75-79                                                                       
<A NAME='0'></A>
<P>
        1   BETTY PRYCL                         79   F  GNBG                  1:23.79           
                       MALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 20-24                                                                       
        1   MIKE KELTON                         24   M  SEWY                   :24.53           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   GRANT McKNIGHT                      29   M  GCY                    :29.38           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   BRAD ZUKOWSKI                       30   M  AVY                    :25.49           
        2   BRIAN CORAN                         33   M  SEWY                   :27.52           
        3   LARRY LABOWSKI                      30   M  CORY                   :28.98           
            TIM RYAN                            32   M  ERIE                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   BART GARLICK                        39   M  LH                     :28.79           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   DENNIS JACK                         41   M  BUTL                   :28.89           
        2   FRANK CICCO                         40   M  BUTL                   :28.98           
        3   RANDY WYMER                         44   M  BUTL                   :32.41           
        4   JEFF CHERESON                       40   M  ERIE                   :34.40           
        5   RICH ZARGER                         41   M  CORY                   :34.69           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   JIM THORNTON                        48   M  SEWY                   :26.79           
        2   STEVE MUTHLER                       49   M  LH                     :27.45           
        3   GARY MATYKO                         48   M  SHY                    :29.37           
        4   RON JOHNSON                         46   M  HLBG                   :34.69           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   TOM MANN                            52   M  JMST                   :30.58           
        2   OMER AKIN                           54   M  SHY                    :35.35           
        3   JACK McINTYRE                       54   M  CORY                   :37.45           
        4   DAN ANDRUS                          52   M  GNBG                   :40.29           
            ALLAN SILLIKER                      50   M  BDFD                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 55-59                                                                       
        1   DALE SIRINEK                        55   M  SEWY                   :32.70           
        2   STEVE SCHACHNER                     57   M  SHY                    :36.52           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   BILL RADACK                         63   M  JMST                   :33.24           
        2   KEN KANTROWITZ                      60   M  SHY                    :37.36           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   RICHARD HUNKLER                     65   M  CUMB                   :34.49           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
        1   STAN PRAZER                         72   M  GEMS                   :41.94           
                                                                                                
<A NAME='6'></A>
<P>
     {<A href='#top'>Top of Page</A>}
        ----------------------------                                                            
        Ev #6 M/F   100YD BACKSTROKE                                                            
        ----------------------------                                                            
<A NAME='0'></A>
<P>
                                                                                                
                     FEMALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   MELISSA VARLAS                      27   F  SHY                   1:07.43           
             :32.29   1:07.43                                                                   
        2   BECKY ROSS                          29   F  AVY                   1:15.80           
             :35.88   1:15.80                                                                   
        3   SHANNON WINKLEBLECH                 26   F  MCKP                  1:42.28           
             :49.48   1:42.28                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   LAURA BROCKENBROUGH                 30   F  ESPY                  1:07.69           
             :32.43   1:07.69                                                                   
        2   AIMEE McKNIGHT                      31   F  GCY                   1:31.08           
             :43.77   1:31.08                                                                   
        3   WYNNE EVERETT                       31   F  AVY                   1:32.95           
             :44.96   1:32.95                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
            LAURIE ROBINSON                     43   F  CUMB                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   SUE TOWER                           46   F  ERIE                  1:50.45           
             :52.97   1:50.45                                                                   
        2   GAYE DOMSIC                         48   F  ERIE                  2:19.69           
            1:07.56   2:19.69                                                                   
            KATHERINE HOLTER                    49   F  SHY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   PATRICIA HART                       63   F  GNBG                  2:37.42           
            1:16.40   2:37.42                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   MARYLEE MEDVE                       65   F  CUMB                  1:50.36           
             :53.93   1:50.36                                                                   
        2   CARRIE PLUMBO                       69   F  AVY                   2:37.87           
            1:16.01   2:37.87                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
        1   PEGGY MENGES                        74   F  SHY                   2:06.21           
            1:01.12   2:06.21                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 75-79                                                                       
        1   BETTY SCHULTE                       75   F  GNBG                  2:44.41           
<A NAME='0'></A>
<P>
            1:22.29   2:44.41                                                                   
                       MALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 20-24                                                                       
        1   MIKE KELTON                         24   M  SEWY                   :57.55           
             :27.97    :57.55                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   BRIAN EDMISTER                      31   M  BDFD                   :59.99           
             :28.63    :59.99                                                                   
        2   LARRY LABOWSKI                      30   M  CORY                  1:06.69           
             :33.04   1:06.69                                                                   
        3   BRAD SLUSS                          33   M  AVY                   1:07.86           
             :32.43   1:07.86                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   GLENN BATTLE                        39   M  SHY                    :57.16           
             :27.86    :57.16                                                                   
        2   RANDY McELWAIN                      36   M  BUTL                  1:02.06           
             :29.95   1:02.06                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   RANDY CAMPANA                       41   M  NKEN                  1:23.00           
             :40.00   1:23.00                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   STEVE LOVE                          46   M  GNBG                  1:07.77           
             :33.24   1:07.77                                                                   
        2   BILL LAWRENCE                       48   M  MDVL                  1:16.27           
             :36.94   1:16.27                                                                   
        3   DAVID YOUNG                         48   M  JMST                  1:23.59           
             :39.84   1:23.59                                                                   
        4   GREG TOWER                          47   M  ERIE                  1:28.01           
             :42.86   1:28.01                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   ANDRE WEISBROD                      52   M  SEWY                  1:07.72           
             :33.18   1:07.72                                                                   
        2   KEN FROMNECHT                       51   M  BDFD                  1:48.51           
                  :   1:48.51                                                                   
            ALLAN SILLIKER                      50   M  BDFD                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   PAUL CASTRONOVO                     62   M  SEWY                  1:33.46           
             :46.58   1:33.46                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   JIM LONGNECKER                      68   M  GCY                   1:26.19           
             :41.78   1:26.19                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
        1   GUS DIEHL                           71   M  BDFD                  1:32.98           
             :46.03   1:32.98                                                                   
        2   BEN PAMULA                          71   M  ERIE                  2:01.08           
             :58.10   2:01.08                                                                   
                                                                                                
<A NAME='7'></A>
<P>
     {<A href='#top'>Top of Page</A>}
        --------------------------                                                              
        Ev #7 M/F   25YD FREESTYLE                                                              
        --------------------------                                                              
<A NAME='0'></A>
<P>
                                                                                                
                     FEMALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 20-24                                                                       
        1   JAMIE BUCHANAN                      20   F  GCY                    :17.81           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   LORI SHOEMAKER                      27   F  ESPY                   :14.41           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   KELLI McINTYRE                      31   F  ESPY                   :13.93           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   BRENDA FREEMAN                      35   F  AVY                    :12.40           
        2   JEAN ZARGER                         37   F  CORY                   :12.65           
        3   JANE GREGG                          39   F  GCY                    :14.41           
        4   MICHELE CHERESON                    39   F  ERIE                   :16.95           
            ANNE KELLY                          39   F  SHY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   ELIZABETH CHAMBERLAIN               40   F  BUTL                   :13.92           
        2   SUSAN JEFFRIES                      40   F  NKEN                   :14.13           
        3   LINDA BAKER                         43   F  BDFD                   :14.25           
        4   CAROL METZGER                       44   F  SEWY                   :14.90           
        5   PATTY BROWN                         43   F  GCY                    :15.79           
        6   ANGELA SORG                         44   F  BDFD                   :18.08           
            BECKY PROVENZANO                    41   F  SEWY                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   KAREN B PASCULE                     48   F  BDFD                   :16.44           
        2   MARTHA YOUNG                        46   F  JMST                   :18.73           
        3   GAYE DOMSIC                         48   F  ERIE                   :21.37           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   KATHY SCHRECKENGOST                 52   F  ERIE                   :15.20           
        2   MAUREEN DWYER                       50   F  ERIE                   :17.53           
        3   DIANA BERNER                        53   F  GCY                    :18.03           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 55-59                                                                       
        1   MARTHA WILCOX                       56   F  BDFD                   :21.06           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   JUDY SPAHR                          60   F  SHY                    :20.65           
        2   ELAINE KUZMA                        63   F  ERIE                   :22.55           
        3   PATRICIA HART                       63   F  GNBG                   :28.70           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
            JOANNE GAYLORD                      70   F  GCY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 75-79                                                                       
<A NAME='0'></A>
<P>
        1   BETTY PRYCL                         79   F  GNBG                   :23.58           
                       MALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 20-24                                                                       
        1   SHAWN MODAR                         23   M  ESPY                   :11.51           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   SCOTT CASTEEL                       26   M  UNIO                   :16.68           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   BRAD ZUKOWSKI                       30   M  AVY                    :10.82           
        2   BRIAN CORAN                         33   M  SEWY                   :11.30           
            TIMOTHY WINCHELL                    31   M  CORY                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   BART GARLICK                        39   M  LH                     :11.87           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   BRUCE ZIEGLER                       42   M  BUTL                   :11.09           
        2   FRANK CICCO                         40   M  BUTL                   :11.38           
        3   RANDY WYMER                         44   M  BUTL                   :12.13           
        4   JAMES ZAHN                          41   M  GCY                    :12.73           
        5   JEFF CHERESON                       40   M  ERIE                   :12.82           
        6   RANDY CAMPANA                       41   M  NKEN                   :13.59           
        7   DOUG HAGY                           44   M  GNBG                   :13.68           
        8   CARL WALTER                         41   M  GCY                    :13.72           
        9   RICH ZARGER                         41   M  CORY                   :14.00           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   JIM THORNTON                        48   M  SEWY                   :11.34           
        2   STEVE MUTHLER                       49   M  LH                     :11.47           
        3   RICHARD ALEXANDER                   45   M  SHY                    :11.56           
        4   DICK LYNN                           47   M  SEWY                   :12.31           
        5   TOM SAGINAK                         46   M  GCY                    :12.62           
        6   TOM HARALAM                         47   M  GCY                    :13.35           
        7   DAVID YOUNG                         48   M  JMST                   :13.59           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   ANDRE WEISBROD                      52   M  SEWY                   :12.28           
        2   GREG BELL                           52   M  SHY                    :12.58           
        3   OMER AKIN                           54   M  SHY                    :12.84           
        4   DAN ANDRUS                          52   M  GNBG                   :13.81           
        5   TOM ZELEHOSKI                       51   M  BDFD                   :14.43           
        6   JIM POSTON                          52   M  AVY                    :15.11           
            BOB KELLY                           53   M  AVY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 55-59                                                                       
        1   DALE SIRINEK                        55   M  SEWY                   :12.52           
        2   STEVE SCHACHNER                     57   M  SHY                    :14.31           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   BILL RADACK                         63   M  JMST                   :12.63           
        2   RICHARD ROSENZWEIG                  60   M  SHY                    :15.03           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   RICHARD HUNKLER                     65   M  CUMB                   :12.59           
        2   FRANK KUZMA                         68   M  ERIE                   :19.01           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
        1   STAN PRAZER                         72   M  GEMS                   :15.21           
        2   GEORGE PLUMBO                       72   M  AVY                    :21.59           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 75-79                                                                       
            EBER GAYLORD                        78   M  GCY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 80-                                                                         
        1   BILL BERGER                         80   M  GCY                    :26.75           
            JOHN SABATINI                       81   M  AVY                     SCR             
                                                                                                
<A NAME='8'></A>
<P>
     {<A href='#top'>Top of Page</A>}
        ---------------------------                                                             
        Ev #8 M/F   100YD BUTTERFLY                                                             
        ---------------------------                                                             
<A NAME='0'></A>
<P>
                                                                                                
                     FEMALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   MELISSA VARLAS                      27   F  SHY                   1:05.83           
             :30.46   1:05.83                                                                   
        2   BECKY ROSS                          29   F  AVY                   1:20.06           
             :36.21   1:20.06                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   KIM MURPHY                          31   F  GCY                   1:07.02           
             :30.72   1:07.02                                                                   
        2   MARLYN JENSEN                       30   F  GCY                   1:21.07           
             :38.63   1:21.07                                                                   
        3   DEBORAH ARMSTRONG                   30   F  GCY                   1:40.37           
             :44.62   1:40.37                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   JEAN ZARGER                         37   F  CORY                  1:12.71           
             :32.77   1:12.71                                                                   
        2   CHERYL KINNEY                       35   F  SPY                   2:15.04           
             :59.13   2:15.04                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   GRACE BOJARSKI                      40   F  ERIE                  1:25.11           
             :37.54   1:25.11                                                                   
        2   ANGELA SORG                         44   F  BDFD                  2:05.02           
             :56.87   2:05.02                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   WENDY MAZZINI                       45   F  MCKP                  1:17.71           
             :35.42   1:17.71                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 75-79                                                                       
        1   BETTY PRYCL                         79   F  GNBG                  3:25.20           
<A NAME='0'></A>
<P>
            1:28.53   3:25.20                                                                   
                       MALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 20-24                                                                       
        1   MIKE KELTON                         24   M  SEWY                   :59.75           
             :27.82    :59.75                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   BRAD ZUKOWSKI                       30   M  AVY                    :59.09           
             :27.17    :59.09                                                                   
        2   BRIAN CORAN                         33   M  SEWY                  1:04.94           
             :29.42   1:04.94                                                                   
            TIM RYAN                            32   M  ERIE                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   GLENN BATTLE                        39   M  SHY                    :57.40           
             :27.66    :57.40                                                                   
        2   BILL POWERS                         36   M  ESPY                   :59.01           
             :27.31    :59.01                                                                   
        3   RANDY McELWAIN                      36   M  BUTL                   :59.12           
             :27.63    :59.12                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   DENNIS JACK                         41   M  BUTL                  1:06.56           
             :30.43   1:06.56                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   JIM THORNTON                        48   M  SEWY                  1:00.20           
             :28.59   1:00.20                                                                   
        2   GREG TOWER                          47   M  ERIE                  1:34.87           
             :41.02   1:34.87                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   JACK McINTYRE                       54   M  CORY                  1:26.57           
             :41.82   1:26.57                                                                   
            ALLAN SILLIKER                      50   M  BDFD                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   KEN KANTROWITZ                      60   M  SHY                   1:42.57           
             :50.34   1:42.57                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   JIM LONGNECKER                      68   M  GCY                   1:29.72           
             :42.54   1:29.72                                                                   
        2   FRANK KUZMA                         68   M  ERIE                  3:05.33           
            1:25.99   3:05.33                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
        1   BEN PAMULA                          71   M  ERIE                  3:39.42           
            1:20.85   3:39.42                                                                   
                                                                                                
<A NAME='9'></A>
<P>
     {<A href='#top'>Top of Page</A>}
        ---------------------------                                                             
        Ev #9 M/F   50YD BACKSTROKE                                                             
        ---------------------------                                                             
<A NAME='0'></A>
<P>
                                                                                                
                     FEMALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 20-24                                                                       
        1   JAMIE BUCHANAN                      20   F  GCY                    :48.07           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   MELISSA VARLAS                      27   F  SHY                    :31.29           
        2   BECKY ROSS                          29   F  AVY                    :33.91           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   LAURA BROCKENBROUGH                 30   F  ESPY                   :30.71           
        2   MARLYN JENSEN                       30   F  GCY                    :39.42           
        3   AIMEE McKNIGHT                      31   F  GCY                    :43.03           
        4   WYNNE EVERETT                       31   F  AVY                    :43.88           
        5   TANYA FELTS                         30   F  AVY                    :44.73           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   MICHELE CHERESON                    39   F  ERIE                   :51.65           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   SUSAN JEFFRIES                      40   F  NKEN                   :41.50           
        2   JUDY BAKER                          40   F  BDFD                   :41.84           
        3   CAROL METZGER                       44   F  SEWY                   :43.95           
            LAURIE ROBINSON                     43   F  CUMB                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   SUE TOWER                           46   F  ERIE                   :50.18           
        2   MARTHA YOUNG                        46   F  JMST                   :53.47           
        3   GAYE DOMSIC                         48   F  ERIE                  1:06.01           
            KATHERINE HOLTER                    49   F  SHY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   DIANA BERNER                        53   F  GCY                    :46.91           
        2   KATHY SCHRECKENGOST                 52   F  ERIE                   :47.88           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 55-59                                                                       
        1   MARTHA WILCOX                       56   F  BDFD                  1:01.89           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   PATRICIA HART                       63   F  GNBG                  1:13.70           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   ALICE SLUSS                         69   F  AVY                    :49.83           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
        1   PEGGY MENGES                        74   F  SHY                    :55.71           
<A NAME='0'></A>
<P>
            JOANNE GAYLORD                      70   F  GCY                     SCR             
                       MALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 20-24                                                                       
        1   MIKE KELTON                         24   M  SEWY                   :27.17           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   SCOTT CASTEEL                       26   M  UNIO                  1:03.50           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   LARRY LABOWSKI                      30   M  CORY                   :29.88           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   RICK STACHEL                        40   M  PGH                    :33.10           
        2   RANDY CAMPANA                       41   M  NKEN                   :36.51           
        3   JAMES ZAHN                          41   M  GCY                    :39.07           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   STEVE MUTHLER                       49   M  LH                     :31.55           
        2   DAVID YOUNG                         48   M  JMST                   :38.41           
        3   TOM HARALAM                         47   M  GCY                    :40.55           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   ANDRE WEISBROD                      52   M  SEWY                   :30.48           
        2   GREG BELL                           52   M  SHY                    :35.74           
        3   OMER AKIN                           54   M  SHY                    :39.82           
        4   JIM POSTON                          52   M  AVY                    :46.56           
            BOB KELLY                           53   M  AVY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   BILL RADACK                         63   M  JMST                   :34.31           
        2   RICHARD ROSENZWEIG                  60   M  SHY                    :46.65           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   RICHARD HUNKLER                     65   M  CUMB                   :36.42           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
        1   GUS DIEHL                           71   M  BDFD                   :42.09           
        2   JACK CONRY                          74   M  NKEN                  1:02.74           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 75-79                                                                       
            EBER GAYLORD                        78   M  GCY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 80-                                                                         
        1   EMIL DAESCHNER                      83   M  ERIE                  1:02.18           
        2   BILL BERGER                         80   M  GCY                   1:20.32           
            JOHN SABATINI                       81   M  AVY                     SCR             
                                                                                                
<A NAME='10'></A>
<P>
     {<A href='#top'>Top of Page</A>}
        ----------------------------                                                            
        Ev #10 M/F   200YD FREESTYLE                                                            
        ----------------------------                                                            
<A NAME='0'></A>
<P>
                                                                                                
                     FEMALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   SHANNON WINKLEBLECH                 26   F  MCKP                  3:05.07           
             :44.27   1:31.46   2:19.78   3:05.07                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   KIM MURPHY                          31   F  GCY                   2:11.99           
             :30.76   1:03.88   1:37.89   2:11.99                                               
        2   CAROL IDE                           33   F  SHY                   2:21.29           
             :32.45   1:08.38   1:45.34   2:21.29                                               
        3   TANYA FELTS                         30   F  AVY                   4:23.00           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   BRENDA FREEMAN                      35   F  AVY                   2:25.83           
             :33.25   1:08.94   1:47.25   2:25.83                                               
        2   JANE GREGG                          39   F  GCY                   2:50.14           
             :38.10   1:20.06   2:04.97   2:50.14                                               
        3   CHERYL KINNEY                       35   F  SPY                   4:05.05           
             :53.33   1:58.85   3:05.44   4:05.05                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   ELIZABETH CHAMBERLAIN               40   F  BUTL                  2:28.19           
             :33.83   1:10.89   1:50.24   2:28.19                                               
        2   GRACE BOJARSKI                      40   F  ERIE                  2:31.09           
             :35.51   1:13.92   1:53.09   2:31.09                                               
        3   MELISSA SHAW                        43   F  AVY                   3:02.28           
             :41.51   1:27.39   2:14.81   3:02.28                                               
        4   BIRDIE HULLEY                       42   F  ERIE                  4:07.48           
             :54.48   1:59.48   3:04.39   4:07.48                                               
            BECKY PROVENZANO                    41   F  SEWY                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   WENDY MAZZINI                       45   F  MCKP                  2:31.53           
             :34.68   1:12.71   1:52.66   2:31.53                                               
        2   MARTHA YOUNG                        46   F  JMST                  3:25.24           
             :47.38   1:38.45   2:31.51   3:25.24                                               
        3   GAYE DOMSIC                         48   F  ERIE                  3:58.96           
             :51.85   1:55.19   2:58.34   3:58.96                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   KATHY SCHRECKENGOST                 52   F  ERIE                  3:08.43           
             :40.98   1:26.86   2:17.96   3:08.43                                               
        2   MAUREEN DWYER                       50   F  ERIE                  3:15.02           
             :45.00   1:34.84   2:26.21   3:15.02                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   PATRICIA HART                       63   F  GNBG                  4:54.54           
            1:09.04   2:25.03   3:42.35   4:54.54                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   MARYLEE MEDVE                       65   F  CUMB                  3:29.65           
             :46.59   1:39.37   2:34.86   3:29.65                                               
        2   CARRIE PLUMBO                       69   F  AVY                   4:52.66           
            1:00.57   2:16.37   3:36.12   4:52.66                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
        1   PEGGY MENGES                        74   F  SHY                   3:59.25           
<A NAME='0'></A>
<P>
             :51.00   1:52.35   2:56.66   3:59.25                                               
                       MALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 20-24                                                                       
        1   SHAWN MODAR                         23   M  ESPY                  2:02.70           
             :27.42    :59.01   1:31.40   2:02.70                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   DAVE SCHEPNER                       30   M  MDVL                  1:50.60           
             :25.39    :52.06   1:20.24   1:50.60                                               
        2   BRIAN EDMISTER                      31   M  BDFD                  1:56.57           
             :26.28    :55.37   1:25.68   1:56.57                                               
        3   CHRIS OSKIN                         31   M  ESPY                  1:57.20           
             :26.38    :55.70   1:27.09   1:57.20                                               
        4   BRIAN CORAN                         33   M  SEWY                  2:10.12           
             :30.95   1:04.77   1:38.96   2:10.12                                               
        5   BRAD SLUSS                          33   M  AVY                   2:11.44           
             :29.21   1:02.11   1:36.66   2:11.44                                               
            TIM RYAN                            32   M  ERIE                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   JOHN BROCKENBROUGH                  42   M  ESPY                  2:07.08           
             :29.32   1:01.32   1:34.66   2:07.08                                               
        2   RANDY WYMER                         44   M  BUTL                  2:10.12           
             :29.38   1:02.40   1:36.53   2:10.12                                               
        3   DENNIS JACK                         41   M  BUTL                  2:15.20           
             :31.13   1:04.82   1:39.61   2:15.20                                               
        4   JEFF CHERESON                       40   M  ERIE                  2:29.11           
             :31.90   1:07.34   1:47.08   2:29.11                                               
        5   DOUG HAGY                           44   M  GNBG                  2:56.84           
             :38.76   1:23.15   2:11.59   2:56.84                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   JIM THORNTON                        48   M  SEWY                  1:59.29           
             :28.32    :58.30   1:28.88   1:59.29                                               
        2   RICHARD ALEXANDER                   45   M  SHY                   2:00.62           
             :27.99    :57.91   1:28.84   2:00.62                                               
        3   STEVE LOVE                          46   M  GNBG                  2:06.58           
             :29.95   1:02.42   1:34.77   2:06.58                                               
        4   DICK LYNN                           47   M  SEWY                  2:11.14           
             :29.22   1:01.80   1:36.37   2:11.14                                               
        5   TOM SAGINAK                         46   M  GCY                   2:17.28           
             :32.37   1:07.33   1:42.47   2:17.28                                               
        6   GREG TOWER                          47   M  ERIE                  2:31.79           
             :35.70   1:14.07   1:53.37   2:31.79                                               
        7   TOM HARALAM                         47   M  GCY                   2:36.39           
             :33.12   1:12.18   1:54.13   2:36.39                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   DAN HARKLESS                        51   M  CORY                  2:37.58           
             :37.02   1:19.90   2:00.09   2:37.58                                               
        2   TOM ZELEHOSKI                       51   M  BDFD                  3:00.04           
             :37.30   1:23.47   2:11.93   3:00.04                                               
        3   KEN FROMNECHT                       51   M  BDFD                  3:00.33           
             :42.63   1:28.97   2:15.22   3:00.33                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 55-59                                                                       
        1   DALE SIRINEK                        55   M  SEWY                  2:26.29           
             :33.64   1:10.80   1:49.72   2:26.29                                               
        2   STEVE SCHACHNER                     57   M  SHY                   2:49.18           
             :37.14   1:19.84   2:05.48   2:49.18                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   PAUL CASTRONOVO                     62   M  SEWY                  2:44.55           
             :34.52   1:16.24   2:01.56   2:44.55                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   JIM LONGNECKER                      68   M  GCY                   2:48.97           
             :37.68   1:20.92   2:06.94   2:48.97                                               
        2   ROGER BROCKENBROUGH                 66   M  ESPY                  3:29.64           
             :47.18   1:41.30   2:36.15   3:29.64                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
        1   GUS DIEHL                           71   M  BDFD                  3:10.45           
             :44.28   1:33.97   2:24.15   3:10.45                                               
        2   JACK CONRY                          74   M  NKEN                  4:16.18           
             :55.55   2:01.39   3:09.52   4:16.18                                               
                                                                                                
<A NAME='11'></A>
<P>
     {<A href='#top'>Top of Page</A>}
        ------------------------------                                                          
        Ev #11 M/F   25YD BREASTSTROKE                                                          
        ------------------------------                                                          
<A NAME='0'></A>
<P>
                                                                                                
                     FEMALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 20-24                                                                       
        1   JAMIE BUCHANAN                      20   F  GCY                    :27.67           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   LORI SHOEMAKER                      27   F  ESPY                   :16.84           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   KELLI McINTYRE                      31   F  ESPY                   :19.19           
        2   WYNNE EVERETT                       31   F  AVY                    :19.74           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   JEAN ZARGER                         37   F  CORY                   :16.68           
        2   MICHELE CHERESON                    39   F  ERIE                   :20.95           
            ANNE KELLY                          39   F  SHY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   LINDA BAKER                         43   F  BDFD                   :17.39           
        2   SUSAN JEFFRIES                      40   F  NKEN                   :18.43           
        3   JUDY BAKER                          40   F  BDFD                   :19.93           
        4   CAROL METZGER                       44   F  SEWY                   :20.01           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   NANCY GORINSKI                      45   F  GNBG                   :17.04           
        2   MARTHA YOUNG                        46   F  JMST                   :26.53           
        3   KAREN B PASCULE                     48   F  BDFD                   :27.84           
            KATHERINE HOLTER                    49   F  SHY                     SCR             
            GAYE DOMSIC                         48   F  ERIE                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   KATHY SCHRECKENGOST                 52   F  ERIE                   :21.84           
        2   MAUREEN DWYER                       50   F  ERIE                   :23.53           
        3   DIANA BERNER                        53   F  GCY                    :23.62           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   JUDY SPAHR                          60   F  SHY                    :21.56           
        2   PATRICIA HART                       63   F  GNBG                   :47.59           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   ALICE SLUSS                         69   F  AVY                    :30.50           
        2   CARRIE PLUMBO                       69   F  AVY                    :35.48           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
<A NAME='0'></A>
<P>
            JOANNE GAYLORD                      70   F  GCY                     SCR             
                       MALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   GRANT McKNIGHT                      29   M  GCY                    :14.81           
        2   SCOTT CASTEEL                       26   M  UNIO                   :29.52           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   BILL WHITE                          30   M  SEWY                   :12.20           
        2   CHRIS OSKIN                         31   M  ESPY                   :14.06           
            TIMOTHY WINCHELL                    31   M  CORY                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   BART GARLICK                        39   M  LH                     :14.43           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   BRUCE ZIEGLER                       42   M  BUTL                   :12.21           
        2   RICK STACHEL                        40   M  PGH                    :15.57           
        3   RICH ZARGER                         41   M  CORY                   :15.93           
        4   CARL WALTER                         41   M  GCY                    :16.06           
        5   JAMES ZAHN                          41   M  GCY                    :17.60           
        6   JEFF CHERESON                       40   M  ERIE                   :17.76           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   DICK LYNN                           47   M  SEWY                   :16.94           
        2   DAVID YOUNG                         48   M  JMST                   :20.43           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   TOM MANN                            52   M  JMST                   :15.32           
        2   JACK McINTYRE                       54   M  CORY                   :15.45           
        3   OMER AKIN                           54   M  SHY                    :17.05           
        4   TOM ZELEHOSKI                       51   M  BDFD                   :19.68           
            JIM POSTON                          52   M  AVY                     SCR             
            BOB KELLY                           53   M  AVY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   BILL RADACK                         63   M  JMST                   :17.73           
        2   KEN KANTROWITZ                      60   M  SHY                    :19.41           
        3   RICHARD ROSENZWEIG                  60   M  SHY                    :20.28           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
        1   STAN PRAZER                         72   M  GEMS                   :18.81           
        2   JACK CONRY                          74   M  NKEN                   :23.84           
        3   GEORGE PLUMBO                       72   M  AVY                    :29.48           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 75-79                                                                       
        1   MORRIS SHRATTER                     76   M  SHY                    :21.62           
            EBER GAYLORD                        78   M  GCY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 80-                                                                         
        1   EMIL DAESCHNER                      83   M  ERIE                   :23.96           
        2   BILL BERGER                         80   M  GCY                    :34.06           
            JOHN SABATINI                       81   M  AVY                     SCR             
                                                                                                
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
        1   SHANNON WINKLEBLECH                 26   F  MCKP                  8:00.13           
             :55.72   2:04.92   3:05.30   4:04.46   5:12.14   6:20.49   7:11.16                 
            8:00.13                                                                             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   LAURA BROCKENBROUGH                 30   F  ESPY                  5:21.47           
             :36.96   1:21.16   1:59.29   2:36.93   3:23.92   4:11.01   4:46.82                 
            5:21.47                                                                             
        2   MARLYN JENSEN                       30   F  GCY                   6:34.04           
             :40.06   1:26.81   2:16.31   3:05.89   4:04.97   5:04.29   5:50.36                 
            6:34.04                                                                             
        3   DEBORAH ARMSTRONG                   30   F  GCY                   7:03.80           
             :45.06   1:42.67   2:36.19   3:30.97   4:25.21   5:22.88   6:13.90                 
            7:03.80                                                                             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   LINDA BAKER                         43   F  BDFD                  6:42.84           
             :45.60   1:40.33   2:29.24   3:21.70   4:17.45   5:11.39   5:57.28                 
            6:42.84                                                                             
        2   JUDY BAKER                          40   F  BDFD                  7:26.68           
             :47.18   1:46.96   2:48.40   3:50.63   4:47.49   5:45.65   6:35.80                 
<A NAME='0'></A>
<P>
            7:26.68                                                                             
                       MALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   BILL WHITE                          30   M  SEWY                  4:38.00           
             :29.14   1:01.40   1:39.89   2:17.90   2:56.09   3:35.16   4:07.37                 
            4:38.00                                                                             
            TIM RYAN                            32   M  ERIE                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   GLENN BATTLE                        39   M  SHY                   4:37.62           
             :29.12   1:01.52   1:37.54   2:12.03   2:54.41   3:36.22   4:08.76                 
            4:37.62                                                                             
        2   RANDY McELWAIN                      36   M  BUTL                  4:54.46           
             :29.34   1:03.34   1:41.17   2:18.78   3:02.41   3:46.98   4:21.21                 
            4:54.46                                                                             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   MARK WAGNER                         41   M  SHY                   4:59.45           
             :31.80   1:07.93   1:49.56   2:29.68   3:11.46   3:52.48   4:27.35                 
            4:59.45                                                                             
        2   JOHN BROCKENBROUGH                  42   M  ESPY                  5:33.54           
             :37.64   1:23.39   2:06.56   2:48.82   3:36.70   4:24.37   4:59.41                 
            5:33.54                                                                             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   GARY MATYKO                         48   M  SHY                   5:05.54           
             :34.51   1:12.95   1:53.44   2:32.43   3:14.88   3:56.37   4:31.75                 
            5:05.54                                                                             
        2   BILL LAWRENCE                       48   M  MDVL                  5:44.29           
             :37.41   1:21.36   2:05.85   2:49.59   3:36.07   4:24.35   5:05.53                 
            5:44.29                                                                             
        3   DAVID YOUNG                         48   M  JMST                  6:56.48           
             :48.64   1:45.60   2:35.82   3:25.97   4:25.02   5:25.06   6:10.64                 
            6:56.48                                                                             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   MARK BARNHART                       54   M  GNBG                  6:44.74           
             :46.48   1:38.46   2:33.57   3:27.32   4:19.43   5:11.52   5:58.21                 
            6:44.74                                                                             
        2   KEN FROMNECHT                       51   M  BDFD                  8:58.16           
            1:12.72   2:45.19   3:53.57   4:57.97   6:06.66   7:15.45   8:07.77                 
            8:58.16                                                                             
                                                                                                
<A NAME='13'></A>
<P>
     {<A href='#top'>Top of Page</A>}
        ----------------------------                                                            
        Ev #13 M/F   500YD FREESTYLE                                                            
        ----------------------------                                                            
<A NAME='0'></A>
<P>
                                                                                                
                     FEMALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   MELISSA VARLAS                      27   F  SHY                   5:45.79           
             :30.72   1:04.21   1:38.52   2:12.84   2:47.02   3:22.60   3:58.32                 
            4:34.06   5:10.05   5:45.79                                                         
        2   SHANNON WINKLEBLECH                 26   F  MCKP                  8:06.26           
             :45.02   1:34.16   2:23.84   3:14.00   4:03.70   4:53.08   5:42.43                 
            6:31.89   7:19.83   8:06.26                                                         
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   KIM MURPHY                          31   F  GCY                   6:03.62           
             :31.47   1:05.37   1:40.29   2:16.16   2:52.87   3:30.12   4:08.33                 
            4:46.72   5:25.81   6:03.62                                                         
        2   CAROL IDE                           33   F  SHY                   6:13.72           
             :33.80   1:10.38   1:48.48   2:26.38   3:04.53   3:43.16   4:21.68                 
            4:59.89   5:37.60   6:13.72                                                         
        3   AIMEE McKNIGHT                      31   F  GCY                   7:18.06           
             :38.01   1:20.33   2:05.09   2:50.85   3:36.53   4:22.41   5:08.26                 
            5:53.24   6:37.17   7:18.06                                                         
        4   DEBORAH ARMSTRONG                   30   F  GCY                   7:46.70           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   TINA YANDE                          36   F  HLBG                  6:30.83           
             :34.37   1:11.72   1:50.36   2:30.00   3:10.25   3:50.43   4:31.06                 
            5:11.70   5:51.87   6:30.83                                                         
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   GRACE BOJARSKI                      40   F  ERIE                  6:40.60           
             :34.87   1:13.57   1:53.78   2:34.81   3:16.01   3:57.04   4:38.07                 
            5:19.39   6:00.73   6:40.60                                                         
        2   BIRDIE HULLEY                       42   F  ERIE                 10:29.57           
             :55.86   2:00.16   3:02.17   4:04.54   5:07.62   6:13.05   7:17.95                 
            8:24.53   9:28.76  10:29.57                                                         
            BECKY PROVENZANO                    41   F  SEWY                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   WENDY MAZZINI                       45   F  MCKP                  6:51.34           
             :36.14   1:16.45   1:58.09   2:39.52   3:21.23   4:03.18   4:46.11                 
            5:28.88   6:11.42   6:51.34                                                         
        2   MARTHA YOUNG                        46   F  JMST                  8:53.73           
             :48.57   1:40.25   2:32.85   3:26.59   4:20.30   5:15.03   6:09.80                 
            7:04.57   7:59.25   8:53.73                                                         
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   ELAINE KUZMA                        63   F  ERIE                 11:47.65           
             :58.04   2:07.70   3:19.91   4:34.41   5:47.77   7:01.69   8:14.92                 
            9:29.15  10:42.30  11:47.65                                                         
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   MARYLEE MEDVE                       65   F  CUMB                  9:09.87           
             :48.21   1:41.57   2:37.09   3:32.94   4:29.28   5:25.78   6:22.03                 
            7:18.58   8:14.83   9:09.87                                                         
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
        1   PEGGY MENGES                        74   F  SHY                  10:30.46           
             :51.42   1:52.10   2:56.32   4:01.43   5:05.83   6:11.59   7:17.96                 
<A NAME='0'></A>
<P>
            8:23.24   9:29.73  10:30.46                                                         
                       MALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 20-24                                                                       
        1   SHAWN MODAR                         23   M  ESPY                  5:38.27           
             :28.64   1:01.10   1:34.71   2:09.21   2:44.81   3:20.41   3:55.96                 
            4:31.06   5:06.00   5:38.27                                                         
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   BILL WHITE                          30   M  SEWY                  5:23.56           
             :29.40   1:00.70   1:32.71   2:05.43   2:38.59   3:12.36   3:45.97                 
            4:19.64   4:53.18   5:23.56                                                         
        2   CHRIS OSKIN                         31   M  ESPY                  5:23.94           
             :28.20    :59.32   1:31.73   2:04.69   2:38.28   3:12.08   3:46.02                 
            4:20.14   4:53.90   5:23.94                                                         
        3   BRIAN EDMISTER                      31   M  BDFD                  5:29.64           
             :28.01    :58.93   1:31.24   2:04.69   2:42.03   3:17.62   3:52.36                 
            4:25.86   4:57.92   5:29.64                                                         
        4   MICHAEL LUKACH                      31   M  CORY                 10:50.42           
             :54.22   1:55.34   2:57.93   4:04.04   5:11.37   6:21.07   7:29.14                 
            8:38.75   9:47.49  10:50.42                                                         
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   BILL POWERS                         36   M  ESPY                  5:17.34           
             :27.89    :59.33   1:31.31   2:03.99   2:36.13   3:07.76   3:40.19                 
            4:13.14   4:45.78   5:17.34                                                         
        2   RANDY McELWAIN                      36   M  BUTL                  5:27.08           
             :27.78    :59.06   1:31.28   2:04.36   2:37.71   3:11.28   3:45.17                 
            4:19.76   4:53.87   5:27.08                                                         
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   MARK WAGNER                         41   M  SHY                   5:39.88           
             :30.36   1:03.52   1:38.47   2:13.90   2:49.20   3:24.05   3:59.15                 
            4:33.89   5:07.74   5:39.88                                                         
        2   DENNIS JACK                         41   M  BUTL                  5:59.99           
             :30.73   1:04.04   1:38.62   2:14.08   2:50.48   3:28.09   4:05.53                 
            4:44.09   5:22.99   5:59.99                                                         
        3   RICK STACHEL                        40   M  PGH                   6:22.74           
             :32.71   1:08.86   1:46.73   2:24.67   3:03.97   3:43.10   4:22.77                 
            5:03.36   5:43.33   6:22.74                                                         
        4   DOUG HAGY                           44   M  GNBG                  8:19.22           
             :41.74   1:28.67   2:19.66   3:12.05   4:05.15   4:58.59   5:52.22                 
            6:44.83   7:35.61   8:19.22                                                         
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   RICHARD ALEXANDER                   45   M  SHY                   5:36.17           
             :30.68   1:04.64   1:39.15   2:13.94   2:48.40   3:22.49   3:56.56                 
            4:30.18   5:03.79   5:36.17                                                         
        2   STEVE LOVE                          46   M  GNBG                  5:55.10           
             :31.60   1:06.78   1:43.57   2:20.64   2:57.49   3:33.23   4:09.51                 
            4:45.51   5:21.17   5:55.10                                                         
        3   TOM SAGINAK                         46   M  GCY                   6:18.03           
             :33.99   1:10.50   1:48.61   2:27.25   3:05.91   3:43.99   4:22.48                 
            5:00.91   5:39.44   6:18.03                                                         
        4   BARRY SHIELDS                       48   M  SHY                   6:19.51           
             :34.71   1:11.33   1:49.49   2:28.19   3:06.54   3:45.01   4:23.87                 
            5:03.26   5:42.20   6:19.51                                                         
        5   RON JOHNSON                         46   M  HLBG                  6:27.81           
             :33.25   1:10.37   1:48.69   2:27.64   3:07.23   3:47.36   4:27.89                 
            5:08.62   5:49.22   6:27.81                                                         
        6   GREG TOWER                          47   M  ERIE                  6:52.07           
             :37.65   1:17.11   1:59.55   2:40.91   3:21.94   4:03.89   4:46.49                 
            5:27.80   6:10.40   6:52.07                                                         
        7   DAVID YOUNG                         48   M  JMST                  7:27.28           
             :40.70   1:25.51   2:11.50   2:57.66   3:42.62   4:27.99   5:12.88                 
            5:58.78   6:44.34   7:27.28                                                         
            TOM HARALAM                         47   M  GCY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   DAN HARKLESS                        51   M  CORY                  7:32.50           
             :42.52   1:30.81   2:17.80   3:05.16   3:53.50   4:38.61   5:24.00                 
            6:08.79   6:51.43   7:32.50                                                         
        2   MARK BARNHART                       54   M  GNBG                  8:09.46           
             :45.64   1:35.40   2:25.64   3:15.86   4:05.46   4:55.59   5:45.48                 
            6:35.37   7:22.85   8:09.46                                                         
        3   KEN FROMNECHT                       51   M  BDFD                  8:22.12           
             :45.89   1:35.80   2:26.18   3:17.00   4:07.55   4:57.31   5:49.35                 
            6:41.37   7:32.58   8:22.12                                                         
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 55-59                                                                       
        1   STEVE SCHACHNER                     57   M  SHY                   7:51.99           
             :37.57   1:20.75   2:08.27   2:57.48   3:47.27   4:37.86   5:28.44                 
            6:18.02   7:07.62   7:51.99                                                         
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   ROGER BROCKENBROUGH                 66   M  ESPY                  9:43.12           
             :47.22   1:44.03   2:43.36   3:44.08   4:44.89   5:47.02   6:47.88                 
            7:47.77   8:49.03   9:43.12                                                         
        2   FRANK KUZMA                         68   M  ERIE                 10:51.44           
             :53.17   1:58.28   3:05.52   4:12.70   5:20.70   6:28.65   7:36.70                 
            8:42.16   9:49.48  10:51.44                                                         
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
        1   BEN PAMULA                          71   M  ERIE                 13:10.31           
             :54.80   2:06.00   3:23.69   4:50.45   6:18.76   7:43.13   9:05.49                 
           10:26.92  11:52.00  13:10.31                                                         
                                                                                                
<A NAME='14'></A>
<P>
     {<A href='#top'>Top of Page</A>}
        -------------------------------                                                         
        Ev #14 M/F   200YD MEDLEY RELAY                                                         
        -------------------------------                                                         
<A NAME='0'></A>
<P>
                                                                                                
                     FEMALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP:  100-139                                                                    
        1   ALLEGHENY VALLEY     C              138  F  AVY                   2:26.22           
           BECKY ROSS 29F, WYNNE EVERETT 31F, BRENDA FREEMAN 35F                                
           MELISSA SHAW 43F                                                                     
             :33.24   1:16.62   1:49.19   2:26.22                                               
        2   GROVE CITY           G              133  F  GCY                   2:27.18           
           DEBORAH ARMSTRONG 30F, JANE GREGG 39F, KIM MURPHY 31F                                
           AIMEE McKNIGHT 31F                                                                   
             :42.33   1:26.65   1:56.21   2:27.18                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP:  140-179                                                                    
        1   BRADFORD             C              176  F  BDFD                  2:45.33           
           JUDY BAKER 40F, LINDA BAKER 43F, ANGELA SORG 44F, KAREN B PASCULE 48F                
             :47.28   1:30.40   2:07.41   2:45.33                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP:  180-219                                                                    
        1   ERIE                 F              191  F  ERIE                  2:51.03           
           ELAINE KUZMA 63F, SUE TOWER 46F, BIRDIE HULLEY 42F                                   
           GRACE BOJARSKI 40F                                                                   
             :48.21   1:14.84   1:31.18   2:51.03                                               
        2   SOUTH HILLS          D              211  F  SHY                   2:56.78           
           JUDY SPAHR 60F, PEGGY MENGES 74F, KATHERINE HOLTER 49F                               
           AIMEE BEAL 28F                                                                       
             :55.14   1:46.33   2:21.16   2:56.78                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP:  260-299                                                                    
        1   GREENSBURG           C              262  F  GNBG                  3:49.18           
           BETTY PRYCL 79F, BETTY SCHULTE 75F, NANCY GORINSKI 45F                               
           PATRICIA HART 63F                                                                    
<A NAME='0'></A>
<P>
            1:11.49   2:23.70   2:57.29   3:49.18                                               
                       MALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP:  100-139                                                                    
        1   E. SUBUR PITTS       B              132  M  ESPY                  1:55.11           
           BILL POWERS 36M, CHRIS OSKIN 31M, SHAWN MODAR 23M                                    
           JOHN BROCKENBROUGH 42M                                                               
             :34.87   1:04.70   1:30.70   1:55.11                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP:  140-179                                                                    
        1   SEWICKLEY            D              149  M  SEWY                  1:45.72           
           MIKE KELTON 24M, BILL WHITE 30M, JIM THORNTON 48M, DICK LYNN 47M                     
             :26.31    :54.22   1:20.33   1:45.72                                               
        2   BUTLER               B              159  M  BUTL                  1:49.94           
           BRUCE ZIEGLER 42M, DENNIS JACK 41M, RANDY McELWAIN 36M                               
           FRANK CICCO 40M                                                                      
             :28.79    :57.17   1:25.29   1:49.94                                               
        3   SOUTH HILLS          E              173  M  SHY                   1:50.29           
           GARY MATYKO 48M, MARK WAGNER 41M, GLENN BATTLE 39M                                   
           RICHARD ALEXANDER 45M                                                                
             :27.35    :58.51   1:26.33   1:50.29                                               
        4   GROVE CITY           F              163  M  GCY                   2:08.02           
           TOM HARALAM 47M, TOM SAGINAK 46M, CARL WALTER 41M, GRANT McKNIGHT 29M                
             :38.24   1:11.37   1:39.82   2:08.02                                               
            CORRY                B              176  M  CORY                    SCR             
           DAN HARKLESS 51M, JACK McINTYRE 54M, RICH ZARGER 41M                                 
           LARRY LABOWSKI 30M                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP:  180-219                                                                    
        1   SEWICKLEY            C              202  M  SEWY                  2:04.16           
           ANDRE WEISBROD 52M, PAUL CASTRONOVO 62M, BRIAN CORAN 33M                             
           DALE SIRINEK 55M                                                                     
             :30.24   1:09.30   1:35.63   2:04.16                                               
        2   ERIE                 D              183  M  ERIE                  2:17.43           
           GREG TOWER 47M, CHARLIE DAILEY 43M, GARY BROTHERSON 46M                              
           FRED EVANOFF 47M                                                                     
             :35.03   1:10.74         :   2:17.43                                               
        3   GREENSBURG           D              188  M  GNBG                  2:25.17           
           STEVE LOVE 46M, DAN ANDRUS 52M, DOUG HAGY 44M, JOHN KUZMKOWSKI 46M                   
             :32.14   1:13.44   1:55.30   2:25.17                                               
        4   BRADFORD             D              204  M  BDFD                  2:25.43           
           GUS DIEHL 71M, BRIAN EDMISTER 31 M, TOM ZELEHOSKI 51M                                
           KEN FROMNECHT 51M                                                                    
             :47.58   1:28.86   1:55.31   2:25.43                                               
        5   ALLEGHENY VALLEY     D              187  M  AVY                   2:32.71           
           BRAD ZUKOWSKI 30M, BRAD SLUSS 33M, JIM POSTON 52M, GEORGE PLUMBO 72M                 
             :30.27   1:12.58   1:39.02   2:32.71                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP:  220-259                                                                    
        1   SOUTH HILLS          F              253  M  SHY                   2:45.26           
           KEN KANTROWITZ 60M, MORRIS SHRATTER 76M, STEVE SCHACHNER 57M                         
           RICHARD ROSENZWEIG 60M                                                               
             :46.47   1:34.38   2:14.41   2:45.26                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP:  260-299                                                                    
        1   ERIE                 E              263  M  ERIE                  3:28.13           
           EMIL DAESCHNER 83M, BEN PAMULA 71M, FRANK KUZMA 68M                                  
           GREG PHILLIPS 41M                                                                    
             :57.40   1:53.23   2:59.89   3:28.13                                               
            GROVE CITY           E              267  M  GCY                     SCR             
           BILL BERGER 80M, EBER GAYLORD 78M, JIM LONGNECKER 68M, JAMES ZAHN 41M                
                                                                                                
<A NAME='15'></A>
<P>
     {<A href='#top'>Top of Page</A>}
        ----------------------------                                                            
        Ev #15 M/F   100YD FREESTYLE                                                            
        ----------------------------                                                            
<A NAME='0'></A>
<P>
                                                                                                
                     FEMALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 20-24                                                                       
        1   JAMIE BUCHANAN                      20   F  GCY                   1:28.47           
             :39.88   1:28.47                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   AIMEE BEAL                          28   F  SHY                   1:24.88           
             :38.68   1:24.88                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   KIM MURPHY                          31   F  GCY                    :59.38           
             :28.59    :59.38                                                                   
        2   CAROL IDE                           33   F  SHY                   1:04.45           
             :31.00   1:04.45                                                                   
        3   DEBORAH ARMSTRONG                   30   F  GCY                   1:17.27           
             :37.08   1:17.27                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   BRENDA FREEMAN                      35   F  AVY                   1:02.06           
             :30.53   1:02.06                                                                   
        2   JANE GREGG                          39   F  GCY                   1:13.18           
             :36.09   1:13.18                                                                   
            ANNE KELLY                          39   F  SHY                     SCR             
            CHERYL KINNEY                       35   F  SPY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   ELIZABETH CHAMBERLAIN               40   F  BUTL                  1:07.86           
             :32.45   1:07.86                                                                   
        2   MELISSA SHAW                        43   F  AVY                   1:22.29           
             :39.92   1:22.29                                                                   
        3   BIRDIE HULLEY                       42   F  ERIE                  1:49.38           
             :50.21   1:49.38                                                                   
            BECKY PROVENZANO                    41   F  SEWY                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   NANCY GORINSKI                      45   F  GNBG                  1:06.67           
             :31.62   1:06.67                                                                   
        2   WENDY MAZZINI                       45   F  MCKP                  1:09.65           
             :33.04   1:09.65                                                                   
        3   RANA EVANOFF                        46   F  ERIE                  1:31.56           
             :42.31   1:31.56                                                                   
        4   SUE TOWER                           46   F  ERIE                  1:37.00           
             :43.66   1:37.00                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 55-59                                                                       
        1   MARTHA WILCOX                       56   F  BDFD                  1:54.70           
             :54.34   1:54.70                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   JUDY SPAHR                          60   F  SHY                   1:52.66           
             :54.10   1:52.66                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   MARYLEE MEDVE                       65   F  CUMB                  1:32.83           
             :42.88   1:32.83                                                                   
        2   ALICE SLUSS                         69   F  AVY                   1:33.55           
             :44.30   1:33.55                                                                   
        3   CARRIE PLUMBO                       69   F  AVY                   2:14.99           
             :58.36   2:14.99                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
        1   PEGGY MENGES                        74   F  SHY                   1:47.45           
             :47.83   1:47.45                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 75-79                                                                       
        1   BETTY PRYCL                         79   F  GNBG                  1:58.59           
<A NAME='0'></A>
<P>
             :56.29   1:58.59                                                                   
                       MALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 20-24                                                                       
        1   SHAWN MODAR                         23   M  ESPY                   :54.98           
             :26.29    :54.98                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   GRANT McKNIGHT                      29   M  GCY                   1:00.89           
             :28.64   1:00.89                                                                   
        2   SCOTT CASTEEL                       26   M  UNIO                  1:26.03           
             :41.27   1:26.03                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   DAVE SCHEPNER                       30   M  MDVL                   :49.74           
             :24.34    :49.74                                                                   
        2   BRAD ZUKOWSKI                       30   M  AVY                    :51.17           
             :25.24    :51.17                                                                   
        3   BRIAN EDMISTER                      31   M  BDFD                   :52.47           
             :25.26    :52.47                                                                   
        4   BRIAN CORAN                         33   M  SEWY                   :56.14           
             :26.93    :56.14                                                                   
        5   BRAD SLUSS                          33   M  AVY                    :58.33           
             :28.65    :58.33                                                                   
        6   SHANE McINTYRE                      31   M  CORY                   :58.41           
             :27.33    :58.41                                                                   
            TIMOTHY WINCHELL                    31   M  CORY                    SCR             
            MICHAEL LUKACH                      31   M  CORY                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   GLENN BATTLE                        39   M  SHY                    :51.62           
             :25.36    :51.62                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   CHARLIE DAILEY                      43   M  ERIE                   :54.32           
             :26.53    :54.32                                                                   
        2   FRANK CICCO                         40   M  BUTL                   :57.32           
             :27.12    :57.32                                                                   
        3   GREG PHILLIPS                       41   M  ERIE                   :57.85           
             :27.81    :57.85                                                                   
        4   JOHN BROCKENBROUGH                  42   M  ESPY                   :58.87           
             :28.03    :58.87                                                                   
        5   DENNIS JACK                         41   M  BUTL                   :59.16           
             :28.32    :59.16                                                                   
        6   RANDY CAMPANA                       41   M  NKEN                  1:05.33           
             :32.33   1:05.33                                                                   
        7   JAMES ZAHN                          41   M  GCY                   1:06.70           
             :30.47   1:06.70                                                                   
        8   DOUG HAGY                           44   M  GNBG                  1:08.08           
             :32.80   1:08.08                                                                   
        9   RICH ZARGER                         41   M  CORY                  1:23.70           
             :37.24   1:23.70                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   JIM THORNTON                        48   M  SEWY                   :52.95           
             :25.55    :52.95                                                                   
        2   RICHARD ALEXANDER                   45   M  SHY                    :54.41           
             :26.31    :54.41                                                                   
        3   GARY MATYKO                         48   M  SHY                    :57.09           
             :27.68    :57.09                                                                   
        4   STEVE LOVE                          46   M  GNBG                   :57.31           
             :28.25    :57.31                                                                   
        5   DICK LYNN                           47   M  SEWY                   :57.89           
             :27.81    :57.89                                                                   
        6   BILL LAWRENCE                       48   M  MDVL                  1:00.01           
             :27.96   1:00.01                                                                   
        7   GARY BROTHERSON                     46   M  ERIE                  1:00.50           
             :29.07   1:00.50                                                                   
        8   TOM SAGINAK                         46   M  GCY                   1:02.19           
             :30.05   1:02.19                                                                   
        9   RON JOHNSON                         46   M  HLBG                  1:03.22           
             :30.63   1:03.22                                                                   
        10  BARRY SHIELDS                       48   M  SHY                   1:04.16           
             :30.51   1:04.16                                                                   
        11  TOM HARALAM                         47   M  GCY                   1:06.18           
             :30.76   1:06.18                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   ANDRE WEISBROD                      52   M  SEWY                  1:00.89           
             :29.95   1:00.89                                                                   
        2   DAN HARKLESS                        51   M  CORY                  1:07.95           
             :32.88   1:07.95                                                                   
        3   DAN ANDRUS                          52   M  GNBG                  1:12.45           
             :34.91   1:12.45                                                                   
        4   TOM ZELEHOSKI                       51   M  BDFD                  1:14.41           
             :33.50   1:14.41                                                                   
        5   JIM POSTON                          52   M  AVY                   1:16.36           
             :38.10   1:16.36                                                                   
            ALLAN SILLIKER                      50   M  BDFD                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 55-59                                                                       
        1   DALE SIRINEK                        55   M  SEWY                  1:03.45           
             :30.22   1:03.45                                                                   
        2   STEVE SCHACHNER                     57   M  SHY                   1:10.87           
             :32.80   1:10.87                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   PAUL CASTRONOVO                     62   M  SEWY                  1:09.06           
             :33.73   1:09.06                                                                   
        2   RICHARD ROSENZWEIG                  60   M  SHY                   1:22.46           
             :38.18   1:22.46                                                                   
        3   KEN KANTROWITZ                      60   M  SHY                   1:35.45           
             :46.98   1:35.45                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   RICHARD HUNKLER                     65   M  CUMB                  1:02.44           
             :29.90   1:02.44                                                                   
        2   JIM LONGNECKER                      68   M  GCY                   1:08.01           
             :32.55   1:08.01                                                                   
        3   ROGER BROCKENBROUGH                 66   M  ESPY                  1:27.96           
             :41.95   1:27.96                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
        1   GUS DIEHL                           71   M  BDFD                  1:15.40           
             :35.67   1:15.40                                                                   
        2   JACK CONRY                          74   M  NKEN                  1:52.00           
             :51.81   1:52.00                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 75-79                                                                       
            EBER GAYLORD                        78   M  GCY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 80-                                                                         
        1   BILL BERGER                         80   M  GCY                   2:49.66           
            1:17.96   2:49.66                                                                   
                                                                                                
<A NAME='16'></A>
<P>
     {<A href='#top'>Top of Page</A>}
        ----------------------------                                                            
        Ev #16 M/F   200YD BUTTERFLY                                                            
        ----------------------------                                                            
<A NAME='0'></A>
<P>
                                                                                                
                     FEMALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   GRACE BOJARSKI                      40   F  ERIE                  3:16.85           
             :39.63   1:28.89   2:23.22   3:16.85                                               
        2   ANGELA SORG                         44   F  BDFD                  4:40.22           
<A NAME='0'></A>
<P>
            1:02.93   2:16.32   3:27.59   4:40.22                                               
                       MALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 20-24                                                                       
        1   MIKE KELTON                         24   M  SEWY                  DQ                
             :27.76   1:00.71   1:35.88   2:14.70                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   BILL POWERS                         36   M  ESPY                  2:10.00           
             :28.00   1:00.92   1:35.81   2:10.00                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   MARK WAGNER                         41   M  SHY                   2:31.39           
             :33.19   1:11.85   1:51.43   2:31.39                                               
        2   JOHN BROCKENBROUGH                  42   M  ESPY                  3:08.23           
             :39.62   1:28.80   2:18.89   3:08.23                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   GREG TOWER                          47   M  ERIE                  3:58.88           
             :44.93   1:41.69   2:48.32   3:58.88                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   MARK BARNHART                       54   M  GNBG                  3:19.15           
             :46.68   1:38.30   2:29.62   3:19.15                                               
        2   TOM MANN                            52   M  JMST                  3:27.56           
             :44.42   1:38.17   2:33.00   3:27.56                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 55-59                                                                       
            GEORGE FISETTE                      59   M  SEWY                    SCR             
            PAT MADDEN                          59   M  SHY                     SCR             
                                                                                                
<A NAME='17'></A>
<P>
     {<A href='#top'>Top of Page</A>}
        ----------------------------                                                            
        Ev #17 M/F   25YD BACKSTROKE                                                            
        ----------------------------                                                            
<A NAME='0'></A>
<P>
                                                                                                
                     FEMALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 20-24                                                                       
        1   JAMIE BUCHANAN                      20   F  GCY                    :21.51           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   BECKY ROSS                          29   F  AVY                    :14.94           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   KELLI McINTYRE                      31   F  ESPY                   :16.04           
        2   WYNNE EVERETT                       31   F  AVY                    :20.25           
        3   AIMEE McKNIGHT                      31   F  GCY                    :20.41           
            TANYA FELTS                         30   F  AVY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   JANE GREGG                          39   F  GCY                    :19.09           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   CAROL METZGER                       44   F  SEWY                   :19.16           
        2   PATTY BROWN                         43   F  GCY                    :21.95           
        3   ANGELA SORG                         44   F  BDFD                   :22.22           
            LAURIE ROBINSON                     43   F  CUMB                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   KAREN B PASCULE                     48   F  BDFD                   :24.67           
            KATHERINE HOLTER                    49   F  SHY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   DIANA BERNER                        53   F  GCY                    :21.03           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 55-59                                                                       
        1   MARTHA WILCOX                       56   F  BDFD                   :29.50           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   ELAINE KUZMA                        63   F  ERIE                   :31.13           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   CARRIE PLUMBO                       69   F  AVY                    :32.43           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
            JOANNE GAYLORD                      70   F  GCY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 75-79                                                                       
        1   BETTY SCHULTE                       75   F  GNBG                   :35.21           
<A NAME='0'></A>
<P>
        2   BETTY PRYCL                         79   F  GNBG                   :37.68           
                       MALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 20-24                                                                       
        1   SHAWN MODAR                         23   M  ESPY                   :15.84           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   SCOTT CASTEEL                       26   M  UNIO                   :29.91           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   LARRY LABOWSKI                      30   M  CORY                   :13.75           
        2   SHANE McINTYRE                      31   M  CORY                   :14.20           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   CHARLIE DAILEY                      43   M  ERIE                   :13.91           
        2   RANDY CAMPANA                       41   M  NKEN                   :16.55           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   STEVE MUTHLER                       49   M  LH                     :14.60           
        2   TOM HARALAM                         47   M  GCY                    :17.59           
        3   JOHN KUZMKOWSKI                     46   M  GNBG                   :19.29           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   ANDRE WEISBROD                      52   M  SEWY                   :14.29           
        2   GREG BELL                           52   M  SHY                    :15.61           
        3   TOM MANN                            52   M  JMST                   :15.62           
        4   JIM POSTON                          52   M  AVY                    :20.35           
        5   TOM ZELEHOSKI                       51   M  BDFD                   :20.44           
        6   BOB KELLY                           53   M  AVY                    :21.56           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   BILL RADACK                         63   M  JMST                   :16.04           
        2   RICHARD ROSENZWEIG                  60   M  SHY                    :21.60           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   RICHARD HUNKLER                     65   M  CUMB                   :16.32           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 75-79                                                                       
            EBER GAYLORD                        78   M  GCY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 80-                                                                         
        1   EMIL DAESCHNER                      83   M  ERIE                   :29.40           
        2   BILL BERGER                         80   M  GCY                    :33.88           
            JOHN SABATINI                       81   M  AVY                     SCR             
                                                                                                
<A NAME='18'></A>
<P>
     {<A href='#top'>Top of Page</A>}
        -------------------------------                                                         
        Ev #18 M/F   100YD BREASTSTROKE                                                         
        -------------------------------                                                         
<A NAME='0'></A>
<P>
                                                                                                
                     FEMALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   BECKY ROSS                          29   F  AVY                   1:25.41           
             :40.47   1:25.41                                                                   
        2   LORI SHOEMAKER                      27   F  ESPY                  1:26.43           
             :40.44   1:26.43                                                                   
        3   AIMEE BEAL                          28   F  SHY                   1:52.93           
             :53.90   1:52.93                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   DEBORAH ARMSTRONG                   30   F  GCY                   1:34.10           
             :44.60   1:34.10                                                                   
        2   WYNNE EVERETT                       31   F  AVY                   1:35.46           
             :45.46   1:35.46                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   TINA YANDE                          36   F  HLBG                  1:21.49           
             :38.60   1:21.49                                                                   
            ANNE KELLY                          39   F  SHY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   JUDY BAKER                          40   F  BDFD                  1:33.25           
             :43.82   1:33.25                                                                   
        2   PATTY BROWN                         43   F  GCY                   1:39.02           
             :47.05   1:39.02                                                                   
        3   BIRDIE HULLEY                       42   F  ERIE                  2:03.78           
             :57.94   2:03.78                                                                   
            LAURIE ROBINSON                     43   F  CUMB                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   NANCY GORINSKI                      45   F  GNBG                  1:18.96           
             :37.91   1:18.96                                                                   
        2   RANA EVANOFF                        46   F  ERIE                  1:39.55           
             :46.41   1:39.55                                                                   
        3   SUE TOWER                           46   F  ERIE                  1:58.03           
             :55.37   1:58.03                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   DIANA BERNER                        53   F  GCY                   1:54.76           
             :54.64   1:54.76                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   MARYLEE MEDVE                       65   F  CUMB                  2:06.08           
             :59.75   2:06.08                                                                   
        2   CARRIE PLUMBO                       69   F  AVY                   2:52.00           
            1:19.73   2:52.00                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 75-79                                                                       
<A NAME='0'></A>
<P>
        1   BETTY SCHULTE                       75   F  GNBG                  2:36.18           
                       MALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   GRANT McKNIGHT                      29   M  GCY                   1:15.22           
             :34.28   1:15.22                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   BILL WHITE                          30   M  SEWY                  1:00.29           
             :28.60   1:00.29                                                                   
        2   CHRIS OSKIN                         31   M  ESPY                  1:08.15           
             :31.73   1:08.15                                                                   
        3   MICHAEL LUKACH                      31   M  CORY                  1:42.12           
             :48.30   1:42.12                                                                   
            BRAD SLUSS                          33   M  AVY                     DQ              
            TIMOTHY WINCHELL                    31   M  CORY                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   BILL POWERS                         36   M  ESPY                  1:07.67           
             :32.18   1:07.67                                                                   
        2   GLENN BATTLE                        39   M  SHY                   1:09.27           
             :33.10   1:09.27                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   BRUCE ZIEGLER                       42   M  BUTL                  1:05.01           
             :30.94   1:05.01                                                                   
        2   MARK WAGNER                         41   M  SHY                   1:08.56           
             :32.83   1:08.56                                                                   
        3   GREG PHILLIPS                       41   M  ERIE                  1:15.21           
             :35.62   1:15.21                                                                   
        4   CARL WALTER                         41   M  GCY                   1:15.37           
             :35.38   1:15.37                                                                   
        5   JAMES ZAHN                          41   M  GCY                   1:26.30           
             :40.37   1:26.30                                                                   
        6   RICH ZARGER                         41   M  CORY                  1:31.19           
             :43.90   1:31.19                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   GARY MATYKO                         48   M  SHY                   1:12.69           
             :34.96   1:12.69                                                                   
        2   BILL LAWRENCE                       48   M  MDVL                  1:16.39           
             :34.77   1:16.39                                                                   
        3   GARY BROTHERSON                     46   M  ERIE                  1:18.51           
             :36.95   1:18.51                                                                   
        4   FRED EVANOFF                        47   M  ERIE                  1:28.12           
             :41.07   1:28.12                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   JACK McINTYRE                       54   M  CORY                  1:26.44           
             :41.92   1:26.44                                                                   
        2   GREG BELL                           52   M  SHY                   1:27.43           
        3   DAN ANDRUS                          52   M  GNBG                  1:30.00           
             :41.28   1:30.00                                                                   
            ALLAN SILLIKER                      50   M  BDFD                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   PAUL CASTRONOVO                     62   M  SEWY                  1:38.66           
             :46.58   1:38.66                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   JIM LONGNECKER                      68   M  GCY                   1:34.88           
             :45.33   1:34.88                                                                   
        2   ROGER BROCKENBROUGH                 66   M  ESPY                  1:55.45           
             :54.90   1:55.45                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
        1   STAN PRAZER                         72   M  GEMS                  1:46.90           
             :46.63   1:46.90                                                                   
        2   JACK CONRY                          74   M  NKEN                  2:28.74           
            1:06.08   2:28.74                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 75-79                                                                       
        1   MORRIS SHRATTER                     76   M  SHY                   1:44.05           
             :50.85   1:44.05                                                                   
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 80-                                                                         
        1   EMIL DAESCHNER                      83   M  ERIE                  2:13.59           
            1:03.37   2:13.59                                                                   
                                                                                                
<A NAME='19'></A>
<P>
     {<A href='#top'>Top of Page</A>}
        ---------------------------                                                             
        Ev #19 M/F   50YD FREESTYLE                                                             
        ---------------------------                                                             
<A NAME='0'></A>
<P>
                                                                                                
                     FEMALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 20-24                                                                       
        1   JAMIE BUCHANAN                      20   F  GCY                    :38.79           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   AIMEE BEAL                          28   F  SHY                    :36.79           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   KIM MURPHY                          31   F  GCY                    :26.63           
        2   CAROL IDE                           33   F  SHY                    :28.83           
        3   KELLI McINTYRE                      31   F  ESPY                   :31.17           
            TANYA FELTS                         30   F  AVY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   BRENDA FREEMAN                      35   F  AVY                    :27.67           
        2   JANE GREGG                          39   F  GCY                    :31.95           
            ANNE KELLY                          39   F  SHY                     SCR             
            CHERYL KINNEY                       35   F  SPY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   LINDA BAKER                         43   F  BDFD                   :29.74           
        2   ELIZABETH CHAMBERLAIN               40   F  BUTL                   :30.81           
        3   CAROL METZGER                       44   F  SEWY                   :33.25           
        4   MELISSA SHAW                        43   F  AVY                    :36.54           
        5   ANGELA SORG                         44   F  BDFD                   :44.25           
            BECKY PROVENZANO                    41   F  SEWY                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   NANCY GORINSKI                      45   F  GNBG                   :30.17           
        2   WENDY MAZZINI                       45   F  MCKP                   :30.86           
        3   KAREN B PASCULE                     48   F  BDFD                   :38.58           
        4   RANA EVANOFF                        46   F  ERIE                   :39.09           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   DIANA BERNER                        53   F  GCY                    :42.24           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 55-59                                                                       
        1   MARTHA WILCOX                       56   F  BDFD                   :49.68           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   JUDY SPAHR                          60   F  SHY                    :48.29           
        2   ELAINE KUZMA                        63   F  ERIE                   :53.98           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   ALICE SLUSS                         69   F  AVY                    :38.82           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
        1   JOANNE GAYLORD                      70   F  GCY                   1:20.72           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 75-79                                                                       
<A NAME='0'></A>
<P>
        1   BETTY PRYCL                         79   F  GNBG                   :54.03           
                       MALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 20-24                                                                       
        1   SHAWN MODAR                         23   M  ESPY                   :25.10           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   SCOTT CASTEEL                       26   M  UNIO                   :37.93           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   DAVE SCHEPNER                       30   M  MDVL                   :23.42           
        2   BRAD ZUKOWSKI                       30   M  AVY                    :23.44           
        3   BRIAN CORAN                         33   M  SEWY                   :25.06           
        4   LARRY LABOWSKI                      30   M  CORY                   :25.77           
        5   SHANE McINTYRE                      31   M  CORY                   :26.01           
        6   MICHAEL LUKACH                      31   M  CORY                   :39.22           
            TIMOTHY WINCHELL                    31   M  CORY                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   BART GARLICK                        39   M  LH                     :26.19           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   BRUCE ZIEGLER                       42   M  BUTL                   :24.30           
        2   CHARLIE DAILEY                      43   M  ERIE                   :24.47           
        3   FRANK CICCO                         40   M  BUTL                   :25.73           
        4   GREG PHILLIPS                       41   M  ERIE                   :25.93           
        5   RICK STACHEL                        40   M  PGH                    :26.69           
        6   DENNIS JACK                         41   M  BUTL                   :26.79           
        7   RANDY CAMPANA                       41   M  NKEN                   :29.11           
        8   CARL WALTER                         41   M  GCY                    :30.16           
        9   DOUG HAGY                           44   M  GNBG                   :30.30           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   JIM THORNTON                        48   M  SEWY                   :24.33           
        2   RICHARD ALEXANDER                   45   M  SHY                    :24.79           
        3   GARY MATYKO                         48   M  SHY                    :26.13           
        4   DICK LYNN                           47   M  SEWY                   :26.33           
        5   BILL LAWRENCE                       48   M  MDVL                   :26.81           
        6   GARY BROTHERSON                     46   M  ERIE                   :27.40           
        7   TOM SAGINAK                         46   M  GCY                    :28.32           
        8   RON JOHNSON                         46   M  HLBG                   :28.85           
        9   FRED EVANOFF                        47   M  ERIE                   :29.11           
        10  TOM HARALAM                         47   M  GCY                    :29.92           
        11  BARRY SHIELDS                       48   M  SHY                    :29.97           
        12  JOHN KUZMKOWSKI                     46   M  GNBG                   :30.16           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   DAN HARKLESS                        51   M  CORY                   :31.11           
        2   ALLAN SILLIKER                      50   M  BDFD                   :31.75           
        3   TOM ZELEHOSKI                       51   M  BDFD                   :31.80           
        4   JIM POSTON                          52   M  AVY                    :32.52           
        5   BOB KELLY                           53   M  AVY                    :39.30           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 55-59                                                                       
        1   DALE SIRINEK                        55   M  SEWY                   :28.75           
        2   STEVE SCHACHNER                     57   M  SHY                    :30.97           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   BILL RADACK                         63   M  JMST                   :28.77           
        2   RICHARD ROSENZWEIG                  60   M  SHY                    :33.40           
        3   KEN KANTROWITZ                      60   M  SHY                    :36.56           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   RICHARD HUNKLER                     65   M  CUMB                   :27.65           
        2   ROGER BROCKENBROUGH                 66   M  ESPY                   :39.26           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
        1   GUS DIEHL                           71   M  BDFD                   :30.97           
        2   JACK CONRY                          74   M  NKEN                   :47.42           
        3   GEORGE PLUMBO                       72   M  AVY                    :51.63           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 75-79                                                                       
            EBER GAYLORD                        78   M  GCY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 80-                                                                         
        1   BILL BERGER                         80   M  GCY                   1:03.74           
            JOHN SABATINI                       81   M  AVY                     SCR             
                                                                                                
<A NAME='20'></A>
<P>
     {<A href='#top'>Top of Page</A>}
        -----------------------------                                                           
        Ev #20 M/F   200YD BACKSTROKE                                                           
        -----------------------------                                                           
<A NAME='0'></A>
<P>
                                                                                                
                     FEMALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   MELISSA VARLAS                      27   F  SHY                   2:22.68           
             :33.20   1:09.17   1:46.16   2:22.68                                               
        2   BECKY ROSS                          29   F  AVY                   2:48.37           
             :38.59   1:20.84   2:04.65   2:48.37                                               
        3   SHANNON WINKLEBLECH                 26   F  MCKP                  3:45.75           
             :55.50   1:52.78   2:51.02   3:45.75                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   LAURA BROCKENBROUGH                 30   F  ESPY                  2:25.97           
             :33.40   1:10.10   1:48.24   2:25.97                                               
        2   AIMEE McKNIGHT                      31   F  GCY                   3:19.83           
             :46.24   1:36.99   3:19.83   3:19.83                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
            LAURIE ROBINSON                     43   F  CUMB                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   SUE TOWER                           46   F  ERIE                  4:01.39           
             :54.87         :         :   4:01.39                                               
            KATHERINE HOLTER                    49   F  SHY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   MARYLEE MEDVE                       65   F  CUMB                  3:52.40           
             :56.93   1:55.34   2:54.63   3:52.40                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 75-79                                                                       
        1   BETTY SCHULTE                       75   F  GNBG                  5:29.07           
<A NAME='0'></A>
<P>
            1:21.46   2:43.18   4:07.21   5:29.07                                               
                       MALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 20-24                                                                       
            MIKE KELTON                         24   M  SEWY                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   BRIAN EDMISTER                      31   M  BDFD                  2:20.55           
             :32.34   1:06.92   1:44.33   2:20.55                                               
        2   LARRY LABOWSKI                      30   M  CORY                  2:32.57           
             :36.76   1:15.48   1:54.03   2:32.57                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   GLENN BATTLE                        39   M  SHY                   2:04.93           
             :29.63   1:01.43   1:33.63   2:04.93                                               
        2   RANDY McELWAIN                      36   M  BUTL                  2:16.11           
             :31.03   1:05.77   1:41.58   2:16.11                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   STEVE MUTHLER                       49   M  LH                    2:24.80           
             :34.28   1:11.42   1:47.97   2:24.80                                               
        2   STEVE LOVE                          46   M  GNBG                  2:25.30           
             :34.96   1:11.39   1:48.66   2:25.30                                               
        3   GREG TOWER                          47   M  ERIE                  3:21.23           
             :47.16   1:38.25   2:31.16   3:21.23                                               
            FRED EVANOFF                        47   M  ERIE                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   ANDRE WEISBROD                      52   M  SEWY                  2:40.26           
             :36.73   1:16.24   1:57.19   2:40.26                                               
        2   MARK BARNHART                       54   M  GNBG                  3:26.04           
             :50.37   1:42.90   2:35.07   3:26.04                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   FRANK KUZMA                         68   M  ERIE                  5:10.39           
            1:08.84   2:31.40   3:54.99   5:10.39                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
        1   GUS DIEHL                           71   M  BDFD                  3:25.75           
             :47.99   1:40.56   2:33.36   3:25.75                                               
        2   BEN PAMULA                          71   M  ERIE                  4:38.81           
            1:02.34   2:14.73   3:29.77   4:38.81                                               
                                                                                                
<A NAME='21'></A>
<P>
     {<A href='#top'>Top of Page</A>}
        ------------------------------                                                          
        Ev #21 M/F   50YD BREASTSTROKE                                                          
        ------------------------------                                                          
<A NAME='0'></A>
<P>
                                                                                                
                     FEMALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 20-24                                                                       
        1   JAMIE BUCHANAN                      20   F  GCY                    :58.05           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   LORI SHOEMAKER                      27   F  ESPY                   :38.91           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   KELLI McINTYRE                      31   F  ESPY                   :43.90           
        2   WYNNE EVERETT                       31   F  AVY                    :44.61           
            TANYA FELTS                         30   F  AVY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   JEAN ZARGER                         37   F  CORY                   :36.68           
        2   TINA YANDE                          36   F  HLBG                   :38.54           
            ANNE KELLY                          39   F  SHY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   LINDA BAKER                         43   F  BDFD                   :37.69           
        2   JUDY BAKER                          40   F  BDFD                   :42.44           
        3   CAROL METZGER                       44   F  SEWY                   :44.82           
        4   PATTY BROWN                         43   F  GCY                    :46.35           
            LAURIE ROBINSON                     43   F  CUMB                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   NANCY GORINSKI                      45   F  GNBG                   :36.26           
        2   RANA EVANOFF                        46   F  ERIE                   :45.23           
            KATHERINE HOLTER                    49   F  SHY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   DIANA BERNER                        53   F  GCY                    :51.70           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   JUDY SPAHR                          60   F  SHY                    :50.22           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 75-79                                                                       
<A NAME='0'></A>
<P>
        1   BETTY SCHULTE                       75   F  GNBG                  1:16.91           
                       MALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   GRANT McKNIGHT                      29   M  GCY                    :33.15           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   BILL WHITE                          30   M  SEWY                   :27.86           
        2   CHRIS OSKIN                         31   M  ESPY                   :31.23           
        3   BRAD SLUSS                          33   M  AVY                    :34.77           
        4   MICHAEL LUKACH                      31   M  CORY                   :47.17           
            TIMOTHY WINCHELL                    31   M  CORY                    SCR             
            SHANE McINTYRE                      31   M  CORY                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   BILL POWERS                         36   M  ESPY                   :30.92           
        2   BART GARLICK                        39   M  LH                     :32.64           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   BRUCE ZIEGLER                       42   M  BUTL                   :29.01           
        2   CHARLIE DAILEY                      43   M  ERIE                   :33.16           
        3   GREG PHILLIPS                       41   M  ERIE                   :33.93           
        4   CARL WALTER                         41   M  GCY                    :34.35           
        5   RICH ZARGER                         41   M  CORY                   :36.80           
        6   RICK STACHEL                        40   M  PGH                    :37.05           
        7   JAMES ZAHN                          41   M  GCY                    :39.75           
        8   RANDY CAMPANA                       41   M  NKEN                   :42.40           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   GARY BROTHERSON                     46   M  ERIE                   :35.35           
        2   FRED EVANOFF                        47   M  ERIE                   :37.97           
        3   JOHN KUZMKOWSKI                     46   M  GNBG                   :39.27           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   TOM MANN                            52   M  JMST                   :35.68           
        2   JACK McINTYRE                       54   M  CORY                   :36.03           
        3   GREG BELL                           52   M  SHY                    :37.34           
        4   DAN HARKLESS                        51   M  CORY                   :37.83           
        5   DAN ANDRUS                          52   M  GNBG                   :38.59           
        6   MARK BARNHART                       54   M  GNBG                   :40.41           
        7   TOM ZELEHOSKI                       51   M  BDFD                   :42.78           
            JIM POSTON                          52   M  AVY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   PAUL CASTRONOVO                     62   M  SEWY                   :39.61           
        2   KEN KANTROWITZ                      60   M  SHY                    :46.26           
        3   RICHARD ROSENZWEIG                  60   M  SHY                    :46.79           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
        1   STAN PRAZER                         72   M  GEMS                   :45.03           
            GEORGE PLUMBO                       72   M  AVY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 75-79                                                                       
        1   MORRIS SHRATTER                     76   M  SHY                    :47.17           
            EBER GAYLORD                        78   M  GCY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 80-                                                                         
        1   EMIL DAESCHNER                      83   M  ERIE                   :55.21           
        2   BILL BERGER                         80   M  GCY                   1:26.32           
            JOHN SABATINI                       81   M  AVY                     SCR             
                                                                                                
<A NAME='22'></A>
<P>
     {<A href='#top'>Top of Page</A>}
        ------------------------------------                                                    
        Ev #22 M/F   200YD INDIVIDUAL MEDLEY                                                    
        ------------------------------------                                                    
<A NAME='0'></A>
<P>
                                                                                                
                     FEMALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   MELISSA VARLAS                      27   F  SHY                   2:26.40           
             :30.50   1:07.13   1:52.39   2:26.40                                               
        2   AIMEE BEAL                          28   F  SHY                   3:23.09           
             :46.10   1:39.63   2:39.26   3:23.09                                               
        3   SHANNON WINKLEBLECH                 26   F  MCKP                  3:44.28           
             :52.88   1:50.95   2:56.62   3:44.28                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   LAURA BROCKENBROUGH                 30   F  ESPY                  2:28.17           
             :33.92   1:09.51   1:53.68   2:28.17                                               
        2   AIMEE McKNIGHT                      31   F  GCY                   3:05.55           
             :39.17   1:28.61   2:23.12   3:05.55                                               
        3   DEBORAH ARMSTRONG                   30   F  GCY                   3:11.80           
             :41.42   1:31.49   2:26.39   3:11.80                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   TINA YANDE                          36   F  HLBG                  2:44.58           
             :36.57   1:22.13   2:06.45   2:44.58                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   GRACE BOJARSKI                      40   F  ERIE                  2:56.07           
             :37.39   1:23.73   2:18.54   2:56.07                                               
        2   MELISSA SHAW                        43   F  AVY                   3:26.93           
             :44.24   1:39.59   2:37.58   3:26.93                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   WENDY MAZZINI                       45   F  MCKP                  2:55.84           
             :34.91   1:21.30   2:15.17   2:55.84                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   ELAINE KUZMA                        63   F  ERIE                  5:47.57           
<A NAME='0'></A>
<P>
            1:30.25   2:59.98   4:39.69   5:47.57                                               
                       MALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   BILL WHITE                          30   M  SEWY                  2:07.15           
             :28.68   1:05.68   1:39.32   2:07.15                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   GLENN BATTLE                        39   M  SHY                   2:07.37           
             :27.91   1:00.10   1:38.84   2:07.37                                               
        2   RANDY McELWAIN                      36   M  BUTL                  2:15.21           
             :28.28   1:02.37   1:43.77   2:15.21                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   MARK WAGNER                         41   M  SHY                   2:21.95           
             :31.05   1:09.36   1:48.92   2:21.95                                               
        2   JOHN BROCKENBROUGH                  42   M  ESPY                  2:39.55           
             :35.67   1:17.29   2:04.98   2:39.55                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   GARY MATYKO                         48   M  SHY                   2:18.70           
             :31.10   1:07.69   1:46.57   2:18.70                                               
        2   BILL LAWRENCE                       48   M  MDVL                  2:34.81           
             :33.42   1:13.12   1:56.54   2:34.81                                               
        3   RON JOHNSON                         46   M  HLBG                  2:55.10           
             :37.50   1:25.31   2:19.30   2:55.10                                               
        4   BARRY SHIELDS                       48   M  SHY                   3:03.25           
             :40.33   1:25.73   2:24.89   3:03.25                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   GREG BELL                           52   M  SHY                   3:02.14           
             :36.25   1:27.04   2:20.12   3:02.14                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 55-59                                                                       
        1   DALE SIRINEK                        55   M  SEWY                  2:55.57           
             :36.26   1:23.10   2:19.22   2:55.57                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   PAUL CASTRONOVO                     62   M  SEWY                  3:14.91           
             :43.88   1:37.37   2:36.11   3:14.91                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   JIM LONGNECKER                      68   M  GCY                   3:08.51           
             :43.28   1:29.61   2:27.79   3:08.51                                               
        2   FRANK KUZMA                         68   M  ERIE                  5:18.89           
            1:22.88   2:44.50   4:12.38   5:18.89                                               
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
        1   BEN PAMULA                          71   M  ERIE                  5:51.68           
            1:17.49   2:40.89   4:42.92   5:51.68                                               
                                                                                                
<A NAME='23'></A>
<P>
     {<A href='#top'>Top of Page</A>}
        ---------------------------                                                             
        Ev #23 M/F   25YD BUTTERFLY                                                             
        ---------------------------                                                             
<A NAME='0'></A>
<P>
                                                                                                
                     FEMALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   LORI SHOEMAKER                      27   F  ESPY                   :15.63           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   KIM MURPHY                          31   F  GCY                    :13.29           
        2   KELLI McINTYRE                      31   F  ESPY                   :15.31           
        3   WYNNE EVERETT                       31   F  AVY                    :18.22           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   JEAN ZARGER                         37   F  CORY                   :13.50           
        2   BRENDA FREEMAN                      35   F  AVY                    :13.85           
        3   JANE GREGG                          39   F  GCY                    :16.07           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   ELIZABETH CHAMBERLAIN               40   F  BUTL                   :15.18           
        2   PATTY BROWN                         43   F  GCY                    :17.71           
        3   ANGELA SORG                         44   F  BDFD                   :24.35           
            BECKY PROVENZANO                    41   F  SEWY                    SCR             
            BIRDIE HULLEY                       42   F  ERIE                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   RANA EVANOFF                        46   F  ERIE                   :19.11           
        2   KAREN B PASCULE                     48   F  BDFD                   :20.11           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 55-59                                                                       
        1   MARTHA WILCOX                       56   F  BDFD                   :29.46           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   ALICE SLUSS                         69   F  AVY                    :20.06           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 75-79                                                                       
<A NAME='0'></A>
<P>
        1   BETTY SCHULTE                       75   F  GNBG                   :38.76           
                       MALE RESULTS:                                                            
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 20-24                                                                       
            MIKE KELTON                         24   M  SEWY                    DQ              
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 25-29                                                                       
        1   GRANT McKNIGHT                      29   M  GCY                    :12.95           
            SCOTT CASTEEL                       26   M  UNIO                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 30-34                                                                       
        1   BRAD ZUKOWSKI                       30   M  AVY                    :11.46           
        2   BRIAN CORAN                         33   M  SEWY                   :12.08           
        3   MICHAEL LUKACH                      31   M  CORY                   :18.30           
            BRAD SLUSS                          33   M  AVY                     SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 35-39                                                                       
        1   BART GARLICK                        39   M  LH                     :12.42           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 40-44                                                                       
        1   BRUCE ZIEGLER                       42   M  BUTL                   :12.14           
        2   CHARLIE DAILEY                      43   M  ERIE                   :12.56           
        3   GREG PHILLIPS                       41   M  ERIE                   :12.65           
        4   FRANK CICCO                         40   M  BUTL                   :13.17           
        5   RICH ZARGER                         41   M  CORY                   :14.81           
        6   CARL WALTER                         41   M  GCY                    :16.34           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 45-49                                                                       
        1   JIM THORNTON                        48   M  SEWY                   :12.11           
        2   STEVE MUTHLER                       49   M  LH                     :12.18           
        3   GARY BROTHERSON                     46   M  ERIE                   :14.02           
        4   TOM SAGINAK                         46   M  GCY                    :14.38           
        5   DICK LYNN                           47   M  SEWY                   :15.37           
        6   JOHN KUZMKOWSKI                     46   M  GNBG                   :17.08           
            FRED EVANOFF                        47   M  ERIE                    SCR             
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 50-54                                                                       
        1   TOM MANN                            52   M  JMST                   :13.00           
        2   ANDRE WEISBROD                      52   M  SEWY                   :13.19           
        3   JACK McINTYRE                       54   M  CORY                   :15.03           
        4   DAN ANDRUS                          52   M  GNBG                   :17.10           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 60-64                                                                       
        1   BILL RADACK                         63   M  JMST                   :15.07           
        2   KEN KANTROWITZ                      60   M  SHY                    :16.28           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 65-69                                                                       
        1   RICHARD HUNKLER                     65   M  CUMB                   :13.80           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 70-74                                                                       
        1   STAN PRAZER                         72   M  GEMS                   :17.03           
        2   JACK CONRY                          74   M  NKEN                   :41.62           
<A NAME='0'></A>
<P>
                                                                                                
         AGE GROUP: 80-                                                                         
        1   EMIL DAESCHNER                      83   M  ERIE                   :28.81           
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
