#!/usr/bin/perl

# sewy2002.pl
# Template for final results
#
#<FONT size='2' COLOR='#000000'>

use CGI qw(:standard);
$q = new CGI;
$script = 'sewy2002.pl';

# HTML VARIABLES
$color = '../../water.jpg';
$title = 'Sewickley Valley YMCA';

# BEGIN HTML
print	$q->header(),
	"<body background = $color>",
	$q->start_html(-title=>$title),
	$q->center,
        hr;
print   pre,
        b,
        "
<BODY TEXT='black'>
<P ALIGN=center>
<A NAME='top'></A><BIG><BIG><B><FONT COLOR='red'>Sewickley Valley YMCA</FONT></B></BIG></BIG>
<P ALIGN=center>
<FONT COLOR='red'><B><BIG><BIG>Meet Results</BIG></BIG></B></FONT>
<FONT COLOR='red'><B>Septmeber 23, 2001</B></FONT>
<TEXT='black'>
<PRE>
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
                                                                                                
      1                        NO ENTRIES                                                       
                                                                                                
<A NAME='2'></A>
<P>
     {<A href='#top'>Top of Page</A>}
      -----------------------------------                                                       
      Ev #2 M/F   100YD INDIVIDUAL MEDLEY                                                       
      -----------------------------------                                                       
<A NAME='0'></A>
<P>
                                                                                                
<A NAME='0'></A>
<P>
                     FEMALE RESULTS:                                                            
       AGE GROUP: 20-24                                                                         
      1   LEIGH MATHER                        24   F  SEW                   1:08.27             
             :32.15    :36.12                                                                   
      2   BECCA SURGENOR                      24   F  GCY                   1:18.76             
<A NAME='0'></A>
<P>
             :37.56    :41.20                                                                   
       AGE GROUP: 30-34                                                                         
      1   BECKY ROSS                          31   F  AVY                   1:15.85             
             :33.40    :42.45                                                                   
      2   AIMEE MCKNIGHT                      34   F  GCY                   1:29.14             
             :41.05    :48.09                                                                   
<A NAME='0'></A>
<P>
          TAWNEY SCHMITT                      30   F  HLBG                    SCR               
       AGE GROUP: 35-39                                                                         
      1   BRENDA FREEMAN                      37   F  AVY                   1:14.27             
             :35.58    :38.69                                                                   
      2   CAROL IDE                           36   F  SHY                   1:15.16             
             :35.66    :39.50                                                                   
      3   NANETTE CUMMINGS                    38   F  HLBG                  1:18.53             
             :34.33    :44.20                                                                   
<A NAME='0'></A>
<P>
          LAURIE WROBLEWSKI                   38   F  SEW                     SCR               
       AGE GROUP: 40-44                                                                         
      1   ANNE KELLY                          41   F  SHY                   1:31.72             
             :46.93    :44.79                                                                   
      2   EVE DATER                           40   F  SHY                   1:31.89             
             :44.07    :47.82                                                                   
      3   NATASHA AQUE                        40   F  GCY                   1:35.04             
<A NAME='0'></A>
<P>
             :46.68    :48.36                                                                   
       AGE GROUP: 45-49                                                                         
      1   NANCY GORINSKI                      47   F  GRBG                  1:13.77             
             :33.72    :40.05                                                                   
      2   KIM GOLDSTROHM                      45   F  GRBG                  1:17.98             
             :35.42    :42.56                                                                   
      3   WENDY MAZZINI                       47   F  MCKP                  1:22.94             
             :38.37    :44.57                                                                   
      4   MELISSA SHAW                        45   F  AVY                   1:28.58             
             :42.29    :46.29                                                                   
      5   GRETCHEN DONALDSON                  46   F  SEW                   1:29.40             
      6   NORA HIGGINS                        47   F  GRBG                  1:48.71             
<A NAME='0'></A>
<P>
             :50.06    :58.65                                                                   
       AGE GROUP: 55-59                                                                         
      1   TINGLE BARNES                       56   F  SHY                   1:28.15             
<A NAME='0'></A>
<P>
             :42.03    :46.12                                                                   
       AGE GROUP: 60-64                                                                         
      1   DOTTY STEENSON                      61   F  GRBG                  1:41.78             
             :46.61    :55.17                                                                   
      2   ELSIE REEBY                         62   F  SHY                   2:02.30             
<A NAME='0'></A>
<P>
            1:02.72    :59.58                                                                   
       AGE GROUP: 65-69                                                                         
      1   PAT HART                            65   F  GRBG                  2:51.94             
<A NAME='0'></A>
<P>
            1:24.03   1:27.91                                                                   
       AGE GROUP: 70-74                                                                         
      1   ALICE SLUSS                         71   F  AVY                   2:02.79             
             :55.46   1:07.33                                                                   
<A NAME='0'></A>
<P>
          SALLY MARTIN                        72   F  SHY                     SCR               
       AGE GROUP: 80-84                                                                         
<A NAME='0'></A>
<P>
      1   BETTY PRYCL                         81   F  GRBG                  2:41.05             
       AGE GROUP: 25-29                                                                         
      1   SHANNAN WINKLEBLECH                 28   F  MCKP                  1:55.74             
<A NAME='0'></A>
<P>
             :54.98   1:00.76                                                                   
<A NAME='0'></A>
<P>
                       MALE RESULTS:                                                            
       AGE GROUP: 18-19                                                                         
      1   BEN MIHALKO                         19   M  UNIO                  1:14.26             
<A NAME='0'></A>
<P>
             :34.64    :39.62                                                                   
       AGE GROUP: 20-24                                                                         
      1   SETH RUNATZ                         23   M  SEW                   1:08.25             
<A NAME='0'></A>
<P>
             :30.48    :37.77                                                                   
       AGE GROUP: 25-29                                                                         
      1   DAN PRUZINSKY                       27   M  GRBG                  1:11.84             
             :35.46    :36.38                                                                   
<A NAME='0'></A>
<P>
          SCOTT CASTEEL                       27   M  UNIO                    SCR               
       AGE GROUP: 30-34                                                                         
      1   JOHN LANDRETH                       32   M  SHY                    :56.23             
             :25.65    :30.58                                                                   
      2   CHRIS OSKIN                         33   M  ESPY                  1:02.41             
             :29.99    :32.42                                                                   
      3   ROB REDA                            31   M  GRBG                  1:08.86             
<A NAME='0'></A>
<P>
             :29.95    :38.91                                                                   
       AGE GROUP: 35-39                                                                         
      1   RON JACOBS                          39   M  SEW                   1:01.55             
             :29.46    :32.09                                                                   
      2   JIM SKIRBOLL                        37   M  SHY                   1:02.23             
             :29.16    :33.07                                                                   
      3   BRAD SLUSS                          35   M  AVY                   1:05.74             
             :29.64    :36.10                                                                   
<A NAME='0'></A>
<P>
          CARL GOLDMAN                        38   M  SHY                     SCR               
       AGE GROUP: 40-44                                                                         
      1   GLENN BATTLE                        41   M  SHY                    :59.65             
             :26.93    :32.72                                                                   
      2   TOM ZEHMISCH                        44   M  GCY                   1:06.82             
             :30.55    :36.27                                                                   
      3   FRANK CICCO                         42   M  BUTL                  1:11.23             
             :34.17    :37.06                                                                   
      4   DENNIS SCHAUMAN                     41   M  SEW                   1:16.70             
             :35.99    :40.71                                                                   
      5   JIM ZAHN                            43   M  GCY                   1:29.74             
             :43.05    :46.69                                                                   
<A NAME='0'></A>
<P>
          JOHN BROCKENBROUGH                  44   M  ESPY                    SCR               
       AGE GROUP: 45-49                                                                         
      1   SCOTT GARSO                         45   M  AVY                   1:09.12             
             :32.43    :36.69                                                                   
      2   RANDY WYMER                         46   M  BUTL                  1:12.88             
<A NAME='0'></A>
<P>
             :34.38    :38.50                                                                   
       AGE GROUP: 50-54                                                                         
      1   GARY MATYKO                         50   M  SHY                   1:08.49             
             :32.73    :35.76                                                                   
      2   BILL LAWRENCE                       50   M  MDVL                  1:10.76             
             :33.53    :37.23                                                                   
      3   DAN ANDRUS                          54   M  GRBG                  1:26.29             
             :43.92    :42.37                                                                   
      4   JEFF DOWDELL                        50   M  HCY                   1:26.48             
             :40.76    :45.72                                                                   
      5   BARRY SHIELDS                       50   M  SHY                   1:30.97             
             :40.36    :50.61                                                                   
<A NAME='0'></A>
<P>
          LEE GUSTAFSON                       51   M  HCY                     SCR               
       AGE GROUP: 55-59                                                                         
      1   DALE SIRINEK                        57   M  SEW                   1:16.24             
             :36.14    :40.10                                                                   
      2   OMER AKIN                           56   M  SHY                   1:16.87             
<A NAME='0'></A>
<P>
             :36.84    :40.03                                                                   
       AGE GROUP: 70-74                                                                         
      1   JIM LONGNECKER                      70   M  GCY                   1:28.87             
             :42.52    :46.35                                                                   
      2   BEN PAMULA                          73   M  ERIE                  2:15.23             
<A NAME='0'></A>
<P>
            1:02.08   1:13.15                                                                   
       AGE GROUP: 75-79                                                                         
      1   THOMAS SMITH                        75   M  SHY                   1:27.15             
<A NAME='0'></A>
<P>
             :39.10    :48.05                                                                   
       AGE GROUP: 80-84                                                                         
      1   PAUL CRAGO                          82   M  WHEL                  2:18.37             
            2:18.50                                                                             
                                                                                                
<A NAME='3'></A>
<P>
     {<A href='#top'>Top of Page</A>}
      ------------------------------                                                            
      Ev #3 M/F   200YD BREASTSTROKE                                                            
      ------------------------------                                                            
<A NAME='0'></A>
<P>
                                                                                                
<A NAME='0'></A>
<P>
                     FEMALE RESULTS:                                                            
       AGE GROUP: 30-34                                                                         
<A NAME='0'></A>
<P>
      1   ELLEN BANICK KELLAR                 30   F  GCY                   3:07.37             
       AGE GROUP: 35-39                                                                         
<A NAME='0'></A>
<P>
      1   TERRI BATTLE                        37   F  SHY                   3:29.38             
       AGE GROUP: 40-44                                                                         
<A NAME='0'></A>
<P>
          ANNE KELLY                          41   F  SHY                     SCR               
       AGE GROUP: 45-49                                                                         
      1   NANCY GORINSKI                      47   F  GRBG                  2:58.65             
<A NAME='0'></A>
<P>
      2   ROSANNA SIKORA                      47   F  SHY                   3:12.71             
       AGE GROUP: 50-54                                                                         
<A NAME='0'></A>
<P>
      1   KATHY HOLTER                        51   F  SHY                   4:08.83             
       AGE GROUP: 55-59                                                                         
<A NAME='0'></A>
<P>
      1   DIANA BERNER                        55   F  GCY                   4:01.76             
       AGE GROUP: 60-64                                                                         
<A NAME='0'></A>
<P>
      1   JUDY SPAHR                          62   F  SHY                   4:20.07             
       AGE GROUP: 65-69                                                                         
      1   MARYLEE MEDVE                       67   F  SHY                   4:48.65             
<A NAME='0'></A>
<P>
      2   ELAINE KUZMA                        65   F  ERIE                  6:17.22             
<A NAME='0'></A>
<P>
                       MALE RESULTS:                                                            
       AGE GROUP: 20-24                                                                         
<A NAME='0'></A>
<P>
          LEE ZAWACKI                         24   M  UNIO                    SCR               
       AGE GROUP: 30-34                                                                         
<A NAME='0'></A>
<P>
      1   BILL WHITE                          32   M  SEW                   2:22.81             
       AGE GROUP: 35-39                                                                         
<A NAME='0'></A>
<P>
      1   BILL POWERS                         38   M  ESPY                  2:32.00             
       AGE GROUP: 40-44                                                                         
      1   GLENN BATTLE                        41   M  SHY                   2:42.82             
      2   CARL WALTER                         43   M  GCY                   2:52.10             
<A NAME='0'></A>
<P>
      3   MARK KUCHERER                       41   M  CLFD                  3:26.89             
       AGE GROUP: 50-54                                                                         
<A NAME='0'></A>
<P>
          DAN HARKLESS                        53   M  BVRC                    SCR               
       AGE GROUP: 55-59                                                                         
      1   MIKE RUNATZ                         55   M  SEW                   3:19.53             
<A NAME='0'></A>
<P>
      2   MARK BARNHART                       56   M  GRBG                  3:24.95             
       AGE GROUP: 60-64                                                                         
<A NAME='0'></A>
<P>
          RICHARD ROSENZWEIG                  62   M  SHY                     SCR               
       AGE GROUP: 70-74                                                                         
<A NAME='0'></A>
<P>
          CHET HEARN                          70   M  ERIE                    SCR               
       AGE GROUP: 75-79                                                                         
          MORRIS SHRATTER                     78   M  SHY                     SCR               
                                                                                                
<A NAME='4'></A>
<P>
     {<A href='#top'>Top of Page</A>}
      --------------------------                                                                
      Ev #4 M/F   50YD BUTTERFLY                                                                
      --------------------------                                                                
<A NAME='0'></A>
<P>
                                                                                                
<A NAME='0'></A>
<P>
                     FEMALE RESULTS:                                                            
       AGE GROUP: 20-24                                                                         
<A NAME='0'></A>
<P>
      1   LEIGH MATHER                        24   F  SEW                    :29.98             
       AGE GROUP: 25-29                                                                         
<A NAME='0'></A>
<P>
      1   KARIN STAMFORD                      26   F  GRBG                   :31.19             
       AGE GROUP: 30-34                                                                         
<A NAME='0'></A>
<P>
      1   BECKY ROSS                          31   F  AVY                    :33.98             
       AGE GROUP: 35-39                                                                         
      1   CAROL IDE                           36   F  SHY                    :34.01             
      2   NANETTE CUMMINGS                    38   F  HLBG                   :36.62             
<A NAME='0'></A>
<P>
          LAURIE WROBLEWSKI                   38   F  SEW                     SCR               
       AGE GROUP: 40-44                                                                         
      1   EVE DATER                           40   F  SHY                    :39.52             
<A NAME='0'></A>
<P>
      2   NATASHA AQUE                        40   F  GCY                    :45.76             
       AGE GROUP: 45-49                                                                         
      1   ROSANNA SIKORA                      47   F  SHY                    :34.89             
<A NAME='0'></A>
<P>
      2   WENDY MAZZINI                       47   F  MCKP                   :35.87             
       AGE GROUP: 60-64                                                                         
<A NAME='0'></A>
<P>
      1   DOTTY STEENSON                      61   F  GRBG                   :54.37             
       AGE GROUP: 65-69                                                                         
<A NAME='0'></A>
<P>
      1   ELAINE KUZMA                        65   F  ERIE                  1:25.09             
       AGE GROUP: 70-74                                                                         
      1   ALICE SLUSS                         71   F  AVY                    :53.48             
<A NAME='0'></A>
<P>
          SALLY MARTIN                        72   F  SHY                     SCR               
<A NAME='0'></A>
<P>
                       MALE RESULTS:                                                            
       AGE GROUP: 20-24                                                                         
<A NAME='0'></A>
<P>
      1   SETH RUNATZ                         23   M  SEW                    :27.77             
       AGE GROUP: 25-29                                                                         
<A NAME='0'></A>
<P>
      1   DAN PRUZINSKY                       27   M  GRBG                   :30.80             
       AGE GROUP: 30-34                                                                         
      1   JOHN LANDRETH                       32   M  SHY                    :24.09             
<A NAME='0'></A>
<P>
      2   BILL WHITE                          32   M  SEW                    :26.37             
       AGE GROUP: 35-39                                                                         
      1   JIM SKIRBOLL                        37   M  SHY                    :26.70             
      2   BRAD SLUSS                          35   M  AVY                    :27.24             
      3   BILL POWERS                         38   M  ESPY                   :27.50             
<A NAME='0'></A>
<P>
      4   RON JACOBS                          39   M  SEW                    :28.31             
       AGE GROUP: 40-44                                                                         
      1   GLENN BATTLE                        41   M  SHY                    :25.75             
      2   TOM ZEHMISCH                        44   M  GCY                    :28.46             
<A NAME='0'></A>
<P>
      3   JIM ZAHN                            43   M  GCY                    :43.92             
       AGE GROUP: 45-49                                                                         
<A NAME='0'></A>
<P>
      1   DOUG HAGY                           46   M  GRBG                   :39.30             
       AGE GROUP: 50-54                                                                         
      1   JIM THORNTON                        50   M  SEW                    :27.12             
      2   BILL LAWRENCE                       50   M  MDVL                   :33.07             
      3   BARRY SHIELDS                       50   M  SHY                    :38.69             
      4   MIKE SCHNEIDERLOCHER                52   M  SHY                    :39.70             
      5   DAN ANDRUS                          54   M  GRBG                   :40.25             
      6   KYLE KIMES                          50   M  ESPY                   :48.21             
          LEE GUSTAFSON                       51   M  HCY                     SCR               
<A NAME='0'></A>
<P>
          GARY MATYKO                         50   M  SHY                     SCR               
       AGE GROUP: 55-59                                                                         
      1   OMER AKIN                           56   M  SHY                    :35.25             
<A NAME='0'></A>
<P>
          STEPHEN SCHACHNER                   59   M  SHY                     SCR               
       AGE GROUP: 75-79                                                                         
<A NAME='0'></A>
<P>
          THOMAS SMITH                        75   M  SHY                     SCR               
       AGE GROUP: 80-84                                                                         
<A NAME='0'></A>
<P>
      1   PAUL CRAGO                          82   M  WHEL                   :59.20             
       AGE GROUP: 85-89                                                                         
      1   EMIL DAESCHNER                      85   M  ERIE                  1:12.94             
                                                                                                
<A NAME='5'></A>
<P>
     {<A href='#top'>Top of Page</A>}
      ----------------------------                                                              
      Ev #5 M/F   100YD BACKSTROKE                                                              
      ----------------------------                                                              
<A NAME='0'></A>
<P>
                                                                                                
<A NAME='0'></A>
<P>
                     FEMALE RESULTS:                                                            
       AGE GROUP: 20-24                                                                         
      1   BECCA SURGENOR                      24   F  GCY                   1:23.66             
<A NAME='0'></A>
<P>
             :40.37    :43.29                                                                   
       AGE GROUP: 25-29                                                                         
      1   MELISSA VARLAS                      29   F  SHY                   1:05.68             
<A NAME='0'></A>
<P>
             :31.38    :34.30                                                                   
       AGE GROUP: 30-34                                                                         
      1   BECKY ROSS                          31   F  AVY                   1:16.82             
             :36.96    :39.86                                                                   
          LAURA BROCKENBROUGH                 32   F  ESPY                    SCR               
<A NAME='0'></A>
<P>
             :41.85                                                                             
       AGE GROUP: 35-39                                                                         
<A NAME='0'></A>
<P>
      1   CAROL IDE                           36   F  SHY                   1:26.37             
       AGE GROUP: 40-44                                                                         
      1   JANE GREGG                          41   F  GCY                   1:30.72             
<A NAME='0'></A>
<P>
             :44.80    :45.92                                                                   
       AGE GROUP: 45-49                                                                         
      1   KIM GOLDSTROHM                      45   F  GRBG                  1:20.22             
<A NAME='0'></A>
<P>
             :39.39    :40.83                                                                   
       AGE GROUP: 50-54                                                                         
      1   KATHY HOLTER                        51   F  SHY                   2:07.75             
<A NAME='0'></A>
<P>
            1:04.78   1:02.97                                                                   
       AGE GROUP: 60-64                                                                         
      1   ELSIE REEBY                         62   F  SHY                   1:59.27             
<A NAME='0'></A>
<P>
             :58.13   1:01.14                                                                   
       AGE GROUP: 65-69                                                                         
      1   MARYLEE MEDVE                       67   F  SHY                   1:55.40             
<A NAME='0'></A>
<P>
             :56.56    :58.84                                                                   
       AGE GROUP: 75-79                                                                         
      1   PEG MENGES                          76   F  SHY                   2:04.01             
<A NAME='0'></A>
<P>
             :57.96   1:06.05                                                                   
       AGE GROUP: 80-84                                                                         
      1   BETTY PRYCL                         81   F  GRBG                  2:54.66             
<A NAME='0'></A>
<P>
            1:21.79   1:32.87                                                                   
       AGE GROUP: 25-29                                                                         
      1   SHANNAN WINKLEBLECH                 28   F  MCKP                  1:47.77             
<A NAME='0'></A>
<P>
             :52.07    :55.70                                                                   
<A NAME='0'></A>
<P>
                       MALE RESULTS:                                                            
       AGE GROUP: 30-34                                                                         
      1   ROB REDA                            31   M  GRBG                  1:06.96             
<A NAME='0'></A>
<P>
             :32.27    :34.69                                                                   
       AGE GROUP: 35-39                                                                         
      1   CARL GOLDMAN                        38   M  SHY                   1:19.05             
<A NAME='0'></A>
<P>
             :40.23    :38.82                                                                   
       AGE GROUP: 40-44                                                                         
      1   GLENN BATTLE                        41   M  SHY                   1:00.60             
             :30.02    :30.58                                                                   
      2   DENNIS SCHAUMAN                     41   M  SEW                   1:21.02             
             :39.75    :41.27                                                                   
      3   JIM ZAHN                            43   M  GCY                   1:47.07             
<A NAME='0'></A>
<P>
             :48.98    :58.09                                                                   
       AGE GROUP: 50-54                                                                         
      1   JEFF DOWDELL                        50   M  HCY                   1:24.82             
             :41.08    :43.74                                                                   
      2   BARRY SHIELDS                       50   M  SHY                   1:28.59             
          LEE GUSTAFSON                       51   M  HCY                     SCR               
          GARY MATYKO                         50   M  SHY                     SCR               
          MIKE SCHNEIDERLOCHER                52   M  SHY                     SCR               
          DAN HARKLESS                        53   M  BVRC                    SCR               
<A NAME='0'></A>
<P>
          JIM VANBUSKIRK                      50   M  SEW                     SCR               
       AGE GROUP: 55-59                                                                         
      1   DALE SIRINEK                        57   M  SEW                   1:20.06             
             :40.52    :39.54                                                                   
      2   MARK BARNHART                       56   M  GRBG                  1:42.91             
<A NAME='0'></A>
<P>
             :51.09    :51.82                                                                   
       AGE GROUP: 65-69                                                                         
      1   JIMMY GOLDMAN                       66   M  SHY                   2:01.74             
<A NAME='0'></A>
<P>
            1:00.87   1:00.87                                                                   
       AGE GROUP: 70-74                                                                         
      1   JIM LONGNECKER                      70   M  GCY                   1:29.26             
             :44.17    :45.09                                                                   
      2   BEN PAMULA                          73   M  ERIE                  2:12.16             
            1:02.65   1:09.51                                                                   
<A NAME='0'></A>
<P>
          CHET HEARN                          70   M  ERIE                    SCR               
       AGE GROUP: 75-79                                                                         
      1   BERNIE KISIEL                       77   M  ERIE                  2:57.87             
            1:15.06   1:42.81                                                                   
                                                                                                
<A NAME='6'></A>
<P>
     {<A href='#top'>Top of Page</A>}
      --------------------------                                                                
      Ev #6 M/F   25YD FREESTYLE                                                                
      --------------------------                                                                
<A NAME='0'></A>
<P>
                                                                                                
<A NAME='0'></A>
<P>
                     FEMALE RESULTS:                                                            
       AGE GROUP: 20-24                                                                         
<A NAME='0'></A>
<P>
      1   LEIGH MATHER                        24   F  SEW                    :12.46             
       AGE GROUP: 25-29                                                                         
      1   KARIN STAMFORD                      26   F  GRBG                   :13.25             
<A NAME='0'></A>
<P>
          ALEATA BOOKER                       28   F  MCKP                    SCR               
       AGE GROUP: 30-34                                                                         
      1   TAWNEY SCHMITT                      30   F  HLBG                   :13.03             
      2   ELLEN BANICK KELLAR                 30   F  GCY                    :14.48             
<A NAME='0'></A>
<P>
      3   AIMEE MCKNIGHT                      34   F  GCY                    :14.72             
       AGE GROUP: 35-39                                                                         
      1   BRENDA FREEMAN                      37   F  AVY                    :12.56             
      2   CAROL IDE                           36   F  SHY                    :13.35             
      3   TERRI BATTLE                        37   F  SHY                    :14.47             
<A NAME='0'></A>
<P>
      4   GEORGIANNE BATTS                    35   F  SEW                    :18.40             
       AGE GROUP: 40-44                                                                         
      1   REBECCA PROVENZANO                  43   F  SEW                    :13.12             
      2   JANE GREGG                          41   F  GCY                    :15.04             
      3   NANCI PLACE                         40   F  SHY                    :16.85             
          ANNE KELLY                          41   F  SHY                     SCR               
          EVE DATER                           40   F  SHY                     SCR               
<A NAME='0'></A>
<P>
          GRETCHEN SCHMITT                    42   F  AVY                     SCR               
       AGE GROUP: 45-49                                                                         
      1   KIM GOLDSTROHM                      45   F  GRBG                   :13.22             
      2   MELISSA SHAW                        45   F  AVY                    :15.60             
      3   CINDY DITURO                        46   F  GCY                    :16.24             
<A NAME='0'></A>
<P>
      4   NORA HIGGINS                        47   F  GRBG                   :16.63             
       AGE GROUP: 55-59                                                                         
<A NAME='0'></A>
<P>
      1   DIANA BERNER                        55   F  GCY                    :17.50             
       AGE GROUP: 60-64                                                                         
      1   DOTTY STEENSON                      61   F  GRBG                   :17.75             
<A NAME='0'></A>
<P>
      2   ELSIE REEBY                         62   F  SHY                    :23.23             
       AGE GROUP: 65-69                                                                         
      1   MARYLEE MEDVE                       67   F  SHY                    :19.17             
<A NAME='0'></A>
<P>
      2   NANCY DAYLIDA                       65   F  AVY                    :32.00             
       AGE GROUP: 70-74                                                                         
      1   ALICE SLUSS                         71   F  AVY                    :17.60             
<A NAME='0'></A>
<P>
          SALLY MARTIN                        72   F  SHY                     SCR               
<A NAME='0'></A>
<P>
                       MALE RESULTS:                                                            
       AGE GROUP: 18-19                                                                         
      1   BEN MIHALKO                         19   M  UNIO                   :12.37             
<A NAME='0'></A>
<P>
          CHRIS RUGGIERI                      19   M  GRBG                    SCR               
       AGE GROUP: 20-24                                                                         
      1   SETH RUNATZ                         23   M  SEW                    :11.78             
<A NAME='0'></A>
<P>
          LEE ZAWACKI                         24   M  UNIO                    SCR               
       AGE GROUP: 25-29                                                                         
      1   DAN PRUZINSKY                       27   M  GRBG                   :11.84             
<A NAME='0'></A>
<P>
      2   SCOTT CASTEEL                       27   M  UNIO                   :17.00             
       AGE GROUP: 30-34                                                                         
      1   BILL WHITE                          32   M  SEW                    :10.75             
      2   CHRIS OSKIN                         33   M  ESPY                   :11.37             
<A NAME='0'></A>
<P>
      3   OLIVER WIEHE                        33   M  SEW                    :13.81             
       AGE GROUP: 40-44                                                                         
      1   TOM ZEHMISCH                        44   M  GCY                    :11.78             
<A NAME='0'></A>
<P>
      2   JIM ZAHN                            43   M  GCY                    :13.63             
       AGE GROUP: 45-49                                                                         
      1   DALE WAGNER                         46   M  SHY                    :11.56             
      2   RANDY WYMER                         46   M  BUTL                   :12.13             
      3   SCOTT GARSO                         45   M  AVY                    :12.38             
      4   DANNY HUSTON                        47   M  AVY                    :12.74             
      5   DICK LYNN                           49   M  SEW                    :12.88             
<A NAME='0'></A>
<P>
      6   DOUG HAGY                           46   M  GRBG                   :13.50             
       AGE GROUP: 50-54                                                                         
      1   JIM THORNTON                        50   M  SEW                    :11.35             
      2   RICH FERRO                          53   M  HCY                    :12.44             
      3   KYLE KIMES                          50   M  ESPY                   :13.37             
      4   DAN ANDRUS                          54   M  GRBG                   :13.62             
      5   JIM VANBUSKIRK                      50   M  SEW                    :14.84             
<A NAME='0'></A>
<P>
          MIKE SCHNEIDERLOCHER                52   M  SHY                     SCR               
       AGE GROUP: 55-59                                                                         
      1   OMER AKIN                           56   M  SHY                    :12.99             
<A NAME='0'></A>
<P>
      2   MIKE RUNATZ                         55   M  SEW                    :13.31             
       AGE GROUP: 60-64                                                                         
<A NAME='0'></A>
<P>
          RICHARD ROSENZWEIG                  62   M  SHY                     SCR               
       AGE GROUP: 65-69                                                                         
<A NAME='0'></A>
<P>
          JIMMY GOLDMAN                       66   M  SHY                     SCR               
       AGE GROUP: 75-79                                                                         
<A NAME='0'></A>
<P>
      1   BERNIE KISIEL                       77   M  ERIE                   :23.06             
       AGE GROUP: 80-84                                                                         
<A NAME='0'></A>
<P>
          PAUL CRAGO                          82   M  WHEL                    SCR               
       AGE GROUP: 85-89                                                                         
      1   EMIL DAESCHNER                      85   M  ERIE                   :23.04             
                                                                                                
<A NAME='7'></A>
<P>
     {<A href='#top'>Top of Page</A>}
      ---------------------------                                                               
      Ev #7 M/F   100YD BUTTERFLY                                                               
      ---------------------------                                                               
<A NAME='0'></A>
<P>
                                                                                                
<A NAME='0'></A>
<P>
                     FEMALE RESULTS:                                                            
       AGE GROUP: 25-29                                                                         
      1   MELISSA VARLAS                      29   F  SHY                   1:04.34             
             :30.34    :34.00                                                                   
      2   KARIN STAMFORD                      26   F  GRBG                  1:11.37             
<A NAME='0'></A>
<P>
             :32.77    :38.60                                                                   
       AGE GROUP: 65-69                                                                         
      1   ELAINE KUZMA                        65   F  ERIE                  3:37.23             
            1:27.09   2:10.14                                                                   
<A NAME='0'></A>
<P>
      2   PAT HART                            65   F  GRBG                  3:40.31             
       AGE GROUP: 80-84                                                                         
      1   BETTY PRYCL                         81   F  GRBG                  3:13.90             
<A NAME='0'></A>
<P>
            1:31.09   1:42.81                                                                   
<A NAME='0'></A>
<P>
                       MALE RESULTS:                                                            
       AGE GROUP: 30-34                                                                         
      1   JOHN LANDRETH                       32   M  SHY                    :54.08             
<A NAME='0'></A>
<P>
             :25.18    :28.90                                                                   
       AGE GROUP: 35-39                                                                         
      1   BILL POWERS                         38   M  ESPY                  1:00.22             
             :28.25    :31.97                                                                   
<A NAME='0'></A>
<P>
          JIM SKIRBOLL                        37   M  SHY                     SCR               
       AGE GROUP: 40-44                                                                         
      1   MARK KUCHERER                       41   M  CLFD                  1:20.79             
             :35.84    :44.95                                                                   
<A NAME='0'></A>
<P>
          JOHN BROCKENBROUGH                  44   M  ESPY                    SCR               
       AGE GROUP: 50-54                                                                         
      1   JIM THORNTON                        50   M  SEW                   1:00.38             
<A NAME='0'></A>
<P>
             :28.38    :32.00                                                                   
       AGE GROUP: 55-59                                                                         
      1   MARK BARNHART                       56   M  GRBG                  1:35.70             
             :45.49    :50.21                                                                   
                                                                                                
<A NAME='8'></A>
<P>
     {<A href='#top'>Top of Page</A>}
      ---------------------------                                                               
      Ev #8 M/F   50YD BACKSTROKE                                                               
      ---------------------------                                                               
<A NAME='0'></A>
<P>
                                                                                                
<A NAME='0'></A>
<P>
                     FEMALE RESULTS:                                                            
       AGE GROUP: 20-24                                                                         
<A NAME='0'></A>
<P>
      1   BECCA SURGENOR                      24   F  GCY                    :39.91             
       AGE GROUP: 25-29                                                                         
      1   SHANNAN WINKLEBLECH                 28   F  MCKP                   :46.51             
<A NAME='0'></A>
<P>
          ALEATA BOOKER                       28   F  MCKP                    SCR               
       AGE GROUP: 30-34                                                                         
      1   BECKY ROSS                          31   F  AVY                    :34.20             
      2   AIMEE MCKNIGHT                      34   F  GCY                    :45.58             
<A NAME='0'></A>
<P>
          LAURA BROCKENBROUGH                 32   F  ESPY                    SCR               
       AGE GROUP: 35-39                                                                         
      1   BRENDA FREEMAN                      37   F  AVY                    :34.17             
      2   NANETTE CUMMINGS                    38   F  HLBG                   :34.59             
<A NAME='0'></A>
<P>
          LAURIE WROBLEWSKI                   38   F  SEW                     SCR               
       AGE GROUP: 40-44                                                                         
      1   JANE GREGG                          41   F  GCY                    :41.39             
      2   NATASHA AQUE                        40   F  GCY                    :43.98             
<A NAME='0'></A>
<P>
          GRETCHEN SCHMITT                    42   F  AVY                     SCR               
       AGE GROUP: 45-49                                                                         
      1   NANCY GORINSKI                      47   F  GRBG                   :34.32             
      2   KIM GOLDSTROHM                      45   F  GRBG                   :37.12             
      3   ROSANNA SIKORA                      47   F  SHY                    :39.31             
      4   MELISSA SHAW                        45   F  AVY                    :43.34             
<A NAME='0'></A>
<P>
      5   CINDY DITURO                        46   F  GCY                    :47.09             
       AGE GROUP: 50-54                                                                         
<A NAME='0'></A>
<P>
      1   KATHY HOLTER                        51   F  SHY                   1:01.72             
       AGE GROUP: 55-59                                                                         
<A NAME='0'></A>
<P>
      1   DIANA BERNER                        55   F  GCY                    :47.91             
       AGE GROUP: 65-69                                                                         
      1   PAT HART                            65   F  GRBG                  1:10.23             
      2   ELAINE KUZMA                        65   F  ERIE                  1:15.39             
<A NAME='0'></A>
<P>
      3   NANCY DAYLIDA                       65   F  AVY                   1:22.19             
       AGE GROUP: 70-74                                                                         
<A NAME='0'></A>
<P>
      1   ALICE SLUSS                         71   F  AVY                    :50.89             
       AGE GROUP: 75-79                                                                         
<A NAME='0'></A>
<P>
      1   PEG MENGES                          76   F  SHY                    :56.43             
<A NAME='0'></A>
<P>
                       MALE RESULTS:                                                            
       AGE GROUP: 18-19                                                                         
      1   BEN MIHALKO                         19   M  UNIO                   :36.56             
<A NAME='0'></A>
<P>
          CHRIS RUGGIERI                      19   M  GRBG                    SCR               
       AGE GROUP: 20-24                                                                         
<A NAME='0'></A>
<P>
      1   SETH RUNATZ                         23   M  SEW                    :32.98             
       AGE GROUP: 25-29                                                                         
<A NAME='0'></A>
<P>
      1   SCOTT CASTEEL                       27   M  UNIO                   :52.86             
       AGE GROUP: 30-34                                                                         
<A NAME='0'></A>
<P>
      1   ROB REDA                            31   M  GRBG                   :30.31             
       AGE GROUP: 35-39                                                                         
      1   BRAD SLUSS                          35   M  AVY                    :30.07             
<A NAME='0'></A>
<P>
      2   RON JACOBS                          39   M  SEW                    :32.78             
       AGE GROUP: 40-44                                                                         
<A NAME='0'></A>
<P>
      1   DENNIS SCHAUMAN                     41   M  SEW                    :36.49             
       AGE GROUP: 45-49                                                                         
<A NAME='0'></A>
<P>
      1   DALE WAGNER                         46   M  SHY                    :31.01             
       AGE GROUP: 50-54                                                                         
      1   BILL LAWRENCE                       50   M  MDVL                   :36.50             
      2   JEFF DOWDELL                        50   M  HCY                    :38.30             
<A NAME='0'></A>
<P>
          GARY MATYKO                         50   M  SHY                     SCR               
       AGE GROUP: 55-59                                                                         
      1   DALE SIRINEK                        57   M  SEW                    :35.56             
<A NAME='0'></A>
<P>
      2   OMER AKIN                           56   M  SHY                    :39.62             
       AGE GROUP: 60-64                                                                         
<A NAME='0'></A>
<P>
          RICHARD ROSENZWEIG                  62   M  SHY                     SCR               
       AGE GROUP: 65-69                                                                         
<A NAME='0'></A>
<P>
          JIMMY GOLDMAN                       66   M  SHY                     SCR               
       AGE GROUP: 70-74                                                                         
      1   JIM LONGNECKER                      70   M  GCY                    :39.38             
<A NAME='0'></A>
<P>
      2   BEN PAMULA                          73   M  ERIE                   :55.32             
       AGE GROUP: 75-79                                                                         
      1   BERNIE KISIEL                       77   M  ERIE                  1:16.80             
<A NAME='0'></A>
<P>
          THOMAS SMITH                        75   M  SHY                     SCR               
       AGE GROUP: 80-84                                                                         
<A NAME='0'></A>
<P>
          PAUL CRAGO                          82   M  WHEL                    SCR               
       AGE GROUP: 85-89                                                                         
      1   EMIL DAESCHNER                      85   M  ERIE                  1:03.53             
                                                                                                
<A NAME='9'></A>
<P>
     {<A href='#top'>Top of Page</A>}
      ---------------------------                                                               
      Ev #9 M/F   200YD FREESTYLE                                                               
      ---------------------------                                                               
<A NAME='0'></A>
<P>
                                                                                                
<A NAME='0'></A>
<P>
                     FEMALE RESULTS:                                                            
       AGE GROUP: 20-24                                                                         
      1   LEIGH MATHER                        24   F  SEW                   2:10.79             
<A NAME='0'></A>
<P>
             :29.73    :33.23    :33.28    :34.55                                               
       AGE GROUP: 25-29                                                                         
      1   SHANNAN WINKLEBLECH                 28   F  MCKP                  3:33.84             
<A NAME='0'></A>
<P>
             :50.19    :54.66    :56.30    :52.69                                               
       AGE GROUP: 30-34                                                                         
      1   AIMEE MCKNIGHT                      34   F  GCY                   2:48.52             
             :36.02    :41.84    :44.90    :45.76                                               
      2   ELLEN BANICK KELLAR                 30   F  GCY                   2:56.00             
             :39.37    :43.78    :46.30    :46.55                                               
<A NAME='0'></A>
<P>
          LAURA BROCKENBROUGH                 32   F  ESPY                    SCR               
       AGE GROUP: 35-39                                                                         
      1   TERRI BATTLE                        37   F  SHY                   2:45.02             
<A NAME='0'></A>
<P>
             :37.98    :41.69    :43.51    :41.84                                               
       AGE GROUP: 40-44                                                                         
<A NAME='0'></A>
<P>
          GRETCHEN SCHMITT                    42   F  AVY                     SCR               
       AGE GROUP: 45-49                                                                         
      1   WENDY MAZZINI                       47   F  MCKP                  2:40.85             
             :35.55    :40.18    :41.92    :43.20                                               
      2   GRETCHEN DONALDSON                  46   F  SEW                   3:09.50             
             :44.17    :48.29    :49.22    :47.82                                               
      3   CINDY DITURO                        46   F  GCY                   3:14.89             
      4   NORA HIGGINS                        47   F  GRBG                  3:28.47             
<A NAME='0'></A>
<P>
             :44.18    :51.55    :56.91    :55.83                                               
       AGE GROUP: 60-64                                                                         
      1   DOTTY STEENSON                      61   F  GRBG                  3:29.94             
             :44.32    :53.08    :56.99    :55.55                                               
<A NAME='0'></A>
<P>
          ELSIE REEBY                         62   F  SHY                     SCR               
       AGE GROUP: 65-69                                                                         
      1   MARYLEE MEDVE                       67   F  SHY                   3:42.43             
             :49.44    :56.77    :58.87    :57.35                                               
      2   PAT HART                            65   F  GRBG                  4:47.38             
<A NAME='0'></A>
<P>
            1:04.65   1:15.01   2:27.72                                                         
       AGE GROUP: 70-74                                                                         
<A NAME='0'></A>
<P>
          SALLY MARTIN                        72   F  SHY                     SCR               
       AGE GROUP: 75-79                                                                         
      1   PEG MENGES                          76   F  SHY                   4:15.25             
<A NAME='0'></A>
<P>
             :55.62   1:04.50   1:07.46   1:07.67                                               
<A NAME='0'></A>
<P>
                       MALE RESULTS:                                                            
       AGE GROUP: 18-19                                                                         
<A NAME='0'></A>
<P>
          CHRIS RUGGIERI                      19   M  GRBG                    SCR               
       AGE GROUP: 30-34                                                                         
      1   JOHN LANDRETH                       32   M  SHY                   1:54.16             
             :26.89    :29.16    :28.61    :29.50                                               
      2   BILL WHITE                          32   M  SEW                   1:56.42             
             :27.08    :28.94    :29.54    :30.86                                               
      3   CHRIS OSKIN                         33   M  ESPY                  2:01.93             
             :27.10    :30.25    :31.73    :32.85                                               
      4   ROB REDA                            31   M  GRBG                  2:19.15             
             :30.79    :34.03    :35.88    :38.45                                               
      5   OLIVER WIEHE                        33   M  SEW                   2:30.96             
<A NAME='0'></A>
<P>
             :31.94    :35.25    :39.70    :44.07                                               
       AGE GROUP: 35-39                                                                         
      1   BILL POWERS                         38   M  ESPY                  2:04.34             
             :28.03    :30.98    :32.49    :32.84                                               
          CARL GOLDMAN                        38   M  SHY                     SCR               
<A NAME='0'></A>
<P>
          JIM SKIRBOLL                        37   M  SHY                     SCR               
       AGE GROUP: 40-44                                                                         
      1   TOM ZEHMISCH                        44   M  GCY                   2:09.44             
             :29.27    :32.78    :34.21    :33.18                                               
      2   MARK KUCHERER                       41   M  CLFD                  2:33.26             
             :33.87    :39.25    :40.93    :39.21                                               
<A NAME='0'></A>
<P>
          JOHN BROCKENBROUGH                  44   M  ESPY                    SCR               
       AGE GROUP: 45-49                                                                         
      1   DALE WAGNER                         46   M  SHY                   2:11.50             
             :30.57    :33.24    :33.86    :33.83                                               
      2   SCOTT GARSO                         45   M  AVY                   2:27.58             
             :32.21    :37.28    :39.12    :38.97                                               
          RANDY WYMER                         46   M  BUTL                    SCR               
<A NAME='0'></A>
<P>
          DICK LYNN                           49   M  SEW                     SCR               
       AGE GROUP: 50-54                                                                         
      1   DAN ANDRUS                          54   M  GRBG                  2:43.55             
             :36.23   1:26.90    :40.42                                                         
      2   RICH FERRO                          53   M  HCY                   2:53.24             
             :35.62    :41.83    :48.41    :47.38                                               
      3   JIM VANBUSKIRK                      50   M  SEW                   3:00.20             
            3:14.89                                                                             
          BARRY SHIELDS                       50   M  SHY                     SCR               
          MIKE SCHNEIDERLOCHER                52   M  SHY                     SCR               
          KYLE KIMES                          50   M  ESPY                    SCR               
          DAN HARKLESS                        53   M  BVRC                    SCR               
<A NAME='0'></A>
<P>
          LEE GUSTAFSON                       51   M  HCY                     SCR               
       AGE GROUP: 55-59                                                                         
<A NAME='0'></A>
<P>
          MIKE RUNATZ                         55   M  SEW                     SCR               
       AGE GROUP: 65-69                                                                         
<A NAME='0'></A>
<P>
          JIMMY GOLDMAN                       66   M  SHY                     SCR               
       AGE GROUP: 70-74                                                                         
      1   JIM LONGNECKER                      70   M  GCY                   2:54.53             
             :40.41    :45.28    :46.86    :41.98                                               
          CHET HEARN                          70   M  ERIE                    SCR               
                                                                                                
<A NAME='10'></A>
<P>
     {<A href='#top'>Top of Page</A>}
      ------------------------------                                                            
      Ev #10 M/F   25YD BREASTSTROKE                                                            
      ------------------------------                                                            
<A NAME='0'></A>
<P>
                                                                                                
<A NAME='0'></A>
<P>
                     FEMALE RESULTS:                                                            
       AGE GROUP: 20-24                                                                         
<A NAME='0'></A>
<P>
      1   BECCA SURGENOR                      24   F  GCY                    :19.06             
       AGE GROUP: 25-29                                                                         
          KARIN STAMFORD                      26   F  GRBG                    SCR               
<A NAME='0'></A>
<P>
          ALEATA BOOKER                       28   F  MCKP                    SCR               
       AGE GROUP: 30-34                                                                         
      1   TAWNEY SCHMITT                      30   F  HLBG                   :16.37             
<A NAME='0'></A>
<P>
      2   ELLEN BANICK KELLAR                 30   F  GCY                    :18.79             
       AGE GROUP: 35-39                                                                         
      1   NANETTE CUMMINGS                    38   F  HLBG                   :17.11             
      2   TERRI BATTLE                        37   F  SHY                    :18.19             
<A NAME='0'></A>
<P>
      3   GEORGIANNE BATTS                    35   F  SEW                    :26.00             
       AGE GROUP: 40-44                                                                         
      1   NANCI PLACE                         40   F  SHY                    :20.15             
      2   NATASHA AQUE                        40   F  GCY                    :21.13             
      3   JANE GREGG                          41   F  GCY                    :21.30             
          ANNE KELLY                          41   F  SHY                     SCR               
<A NAME='0'></A>
<P>
          GRETCHEN SCHMITT                    42   F  AVY                     SCR               
       AGE GROUP: 45-49                                                                         
      1   NANCY GORINSKI                      47   F  GRBG                   :17.43             
      2   CINDY DITURO                        46   F  GCY                    :23.34             
<A NAME='0'></A>
<P>
      3   NORA HIGGINS                        47   F  GRBG                   :26.47             
       AGE GROUP: 50-54                                                                         
<A NAME='0'></A>
<P>
      1   KATHY HOLTER                        51   F  SHY                    :26.54             
       AGE GROUP: 55-59                                                                         
<A NAME='0'></A>
<P>
      1   DIANA BERNER                        55   F  GCY                    :22.25             
       AGE GROUP: 65-69                                                                         
<A NAME='0'></A>
<P>
      1   NANCY DAYLIDA                       65   F  AVY                    :42.29             
<A NAME='0'></A>
<P>
                       MALE RESULTS:                                                            
       AGE GROUP: 18-19                                                                         
<A NAME='0'></A>
<P>
      1   BEN MIHALKO                         19   M  UNIO                   :16.94             
       AGE GROUP: 20-24                                                                         
<A NAME='0'></A>
<P>
          LEE ZAWACKI                         24   M  UNIO                    SCR               
       AGE GROUP: 25-29                                                                         
      1   DAN PRUZINSKY                       27   M  GRBG                   :15.59             
<A NAME='0'></A>
<P>
      2   SCOTT CASTEEL                       27   M  UNIO                   :25.19             
       AGE GROUP: 30-34                                                                         
<A NAME='0'></A>
<P>
      1   CHRIS OSKIN                         33   M  ESPY                   :15.03             
       AGE GROUP: 35-39                                                                         
<A NAME='0'></A>
<P>
      1   BRAD SLUSS                          35   M  AVY                    :15.93             
       AGE GROUP: 40-44                                                                         
      1   CARL WALTER                         43   M  GCY                    :15.29             
<A NAME='0'></A>
<P>
      2   DENNIS SCHAUMAN                     41   M  SEW                    :15.71             
       AGE GROUP: 45-49                                                                         
      1   DANNY HUSTON                        47   M  AVY                    :16.72             
<A NAME='0'></A>
<P>
          DICK LYNN                           49   M  SEW                     SCR               
       AGE GROUP: 50-54                                                                         
      1   BILL LAWRENCE                       50   M  MDVL                   :15.97             
      2   RICH FERRO                          53   M  HCY                    :17.31             
<A NAME='0'></A>
<P>
      3   JEFF DOWDELL                        50   M  HCY                    :19.53             
       AGE GROUP: 55-59                                                                         
<A NAME='0'></A>
<P>
          MIKE RUNATZ                         55   M  SEW                     SCR               
       AGE GROUP: 60-64                                                                         
<A NAME='0'></A>
<P>
          RICHARD ROSENZWEIG                  62   M  SHY                     SCR               
       AGE GROUP: 70-74                                                                         
      1   BEN PAMULA                          73   M  ERIE                   :27.50             
<A NAME='0'></A>
<P>
          CHET HEARN                          70   M  ERIE                    SCR               
       AGE GROUP: 75-79                                                                         
      1   BERNIE KISIEL                       77   M  ERIE                   :38.29             
<A NAME='0'></A>
<P>
          MORRIS SHRATTER                     78   M  SHY                     SCR               
       AGE GROUP: 85-89                                                                         
      1   EMIL DAESCHNER                      85   M  ERIE                   :26.00             
                                                                                                
<A NAME='11'></A>
<P>
     {<A href='#top'>Top of Page</A>}
      ---------------------------------                                                         
      Ev #11 MIXED   200YD MEDLEY RELAY                                                         
      ---------------------------------                                                         
<A NAME='0'></A>
<P>
                                                                                                
       AGE GROUP:  100                                                                          
      1   SEWICKLEY            A              139  X  SEW                   2:24.82             
           Leigh Mather 24 F, Ron Jacobs 39 M, Dennis Schauman 41 M                             
           Georgianne Batts 35 F                                                                
<A NAME='0'></A>
<P>
             :34.05    :32.82   1:17.95                                                         
       AGE GROUP:  140                                                                          
      1   GREENSBURG           A              152  X  GRBG                  2:20.13             
           Rob Reda 31 M, Dan Pruzinsky 27 M, Nora Higgins 47 F                                 
           Nancy Gorinski 47 F                                                                  
            1:06.39    :29.72    :44.02                                                         
                                                                                                
<A NAME='12'></A>
<P>
     {<A href='#top'>Top of Page</A>}
      ------------------------------------                                                      
      Ev #12 M/F   400YD INDIVIDUAL MEDLEY                                                      
      ------------------------------------                                                      
<A NAME='0'></A>
<P>
                                                                                                
<A NAME='0'></A>
<P>
                     FEMALE RESULTS:                                                            
       AGE GROUP: 25-29                                                                         
<A NAME='0'></A>
<P>
          MELISSA VARLAS                      29   F  SHY                     SCR               
       AGE GROUP: 30-34                                                                         
<A NAME='0'></A>
<P>
          LAURA BROCKENBROUGH                 32   F  ESPY                    SCR               
       AGE GROUP: 35-39                                                                         
      1   BRENDA FREEMAN                      37   F  AVY                   6:23.07             
             :41.27    :49.71    :48.77    :50.61    :53.00    :54.99    :42.27                 
             :42.45                                                                             
<A NAME='0'></A>
<P>
          LAURIE WROBLEWSKI                   38   F  SEW                     SCR               
       AGE GROUP: 45-49                                                                         
      1   ROSANNA SIKORA                      47   F  SHY                   6:05.80             
             :37.16    :45.68    :52.19    :49.32    :51.46    :51.05    :41.01                 
             :37.93                                                                             
      2   MELISSA SHAW                        45   F  AVY                   7:21.03             
             :43.15    :51.44    :58.66    :58.35   1:00.64   1:01.74    :52.38                 
<A NAME='0'></A>
<P>
             :54.67                                                                             
       AGE GROUP: 75-79                                                                         
      1   PEG MENGES                          76   F  SHY                  10:11.72             
<A NAME='0'></A>
<P>
            1:09.34   1:26.23   2:32.88   1:21.55   1:23.67   1:08.78   1:10.11                 
       AGE GROUP: 80-84                                                                         
      1   BETTY PRYCL                         81   F  GRBG                 12:57.98             
<A NAME='0'></A>
<P>
            1:35.05   2:03.50   1:38.67   3:28.07   1:45.25   1:16.54   1:10.90                 
<A NAME='0'></A>
<P>
                       MALE RESULTS:                                                            
       AGE GROUP: 35-39                                                                         
      1   RON JACOBS                          39   M  SEW                   6:01.25             
             :35.19    :41.18    :52.96    :50.76    :55.09    :52.61    :36.80                 
             :36.66                                                                             
<A NAME='0'></A>
<P>
          CARL GOLDMAN                        38   M  SHY                     SCR               
       AGE GROUP: 40-44                                                                         
      1   MARK KUCHERER                       41   M  CLFD                  6:03.96             
             :37.47    :46.37    :47.73    :47.73    :52.52    :53.33    :40.25                 
             :38.56                                                                             
<A NAME='0'></A>
<P>
          JOHN BROCKENBROUGH                  44   M  ESPY                    SCR               
       AGE GROUP: 50-54                                                                         
      1   JIM THORNTON                        50   M  SEW                   4:59.52             
             :31.30    :35.20    :41.78    :39.77    :46.40    :44.80    :31.34                 
             :28.93                                                                             
<A NAME='0'></A>
<P>
          DAN HARKLESS                        53   M  BVRC                    SCR               
       AGE GROUP: 55-59                                                                         
      1   DALE SIRINEK                        57   M  SEW                   6:53.81             
             :42.05    :51.08    :54.38    :53.58   1:01.42   1:00.50    :44.90                 
             :45.90                                                                             
      2   MARK BARNHART                       56   M  GRBG                  7:10.85             
             :49.78    :53.73    :59.22    :57.75    :56.44    :56.58    :49.20                 
<A NAME='0'></A>
<P>
             :48.15                                                                             
       AGE GROUP: 75-79                                                                         
          THOMAS SMITH                        75   M  SHY                     SCR               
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
	$q->end_html;
exit;
