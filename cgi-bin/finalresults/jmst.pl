#!/usr/bin/perl

# jmst.pl
# Template for final results 
# 

use CGI qw(:standard);
$q = new CGI;
$script = 'jmst.pl';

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
JAMESTOWN               OCTOBER 10, 1999

----------------------------------------
Event #1 M/F 20OYD FREESTYLE RELAY
----------------------------------------

                FEMALE RESULTS

AGE GROUP: 140
1 ERIE A        A       152 F ERIE      2:17.44

AGE GROUP: 180
1 ERIE D        D       206 F ERIE      3:10.62

             ***MALE RESULTS***

AGE GROUP: 220
1 ERIE C       C       226 M ERIE      2:20.57

AGE GROUP: 260
1 ERIE B       B       271 M ERIE      3:07.99

---------------------------                         
Ev #2 M/F   100YD INDIVIDUAL MEDLEY
---------------------------                         

                FEMALE RESULTS:

AGE GROUP: 20-24
1   AUTUMN SMITH            21    F SHIL 1:13.96    
2   LIZ MAKAROWSKI          24    F ERIE 1:15.81    

AGE GROUP: 25-29
1   SHAUNA ZUKOWSKI         29    F NKEN 1:13.28    
2   MARCY SENSENICH         27    F GRBG 1:40.02    
    AMY HUGHEY              25    F ERIE SCR        

AGE GROUP: 30-34
1   MELANIE VARNER          33    F BRAD 1:13.05    
2   WYNNE EVERETT           30    F NKEN 1:28.48    
    ANNE TILLEY             34    F SHIL SCR        

AGE GROUP: 35-39
1   RENEE SIMON             36    F GERE 1:36.09    

AGE GROUP: 40-44
1   NANCY GORINSKI          44    F GRBG 1:14.81    
2   MICHELLE MCMURTRIE      41    F BRAD 1:28.72    
3   MELANIE FORSBERG        40    F ERIE 1:42.03    
4   ANGELA SORG             43    F BRAD 1:51.70    

AGE GROUP: 45-49
1   KATHLEEN ALTER          49    F NKEN 1:29.31    
2   RANA EVANOFF            45    F ERIE 1:33.25    
3   JAN SWENY               46    F ERIE 2:19.50    
    KAREN BENJAMIN          46    F BRAD SCR        

AGE GROUP: 50-54
1   KATHY SCHRECKENGOST     51    F ERIE 1:41.20    

AGE GROUP: 55-59
1   MARTHA WILCOX           55    F BRAD 2:13.11    
    JUDY SPAHR              59    F SHIL SCR        

AGE GROUP: 60-64
1   PAT HART                62    F GRBG 2:54.05    

AGE GROUP: 65-69
1   SALLY MARTIN            69    F SHIL 2:08.41    

AGE GROUP: 70-74
1   BETTY SCHULTE           74    F GRBG 2:40.65    

               ***MALE RESULTS***

AGE GROUP: 20-24
1   JERRID WATSON           21    M ERIE 1:10.09    

AGE GROUP: 25-29
1   SHANE MCINTYRE          25    M CORY 1:11.56    

AGE GROUP: 30-34
1   BRIAN EDMISTER          30    M BRAD 1:01.81    
2   DAN CONFER              30    M BRAD 1:02.28    
    BRAD SLUSS              32    M NKEN SCR        

AGE GROUP: 35-39
1   RONALD JACOBS           36    M SEWY 1:04.76    
2   DAVE CONFER             38    M BRAD 1:15.49    

AGE GROUP: 40-44
    RICH ALEXANDER          44    M SHIL SCR        
    RICH ZARGER             40    M CORY SCR        

AGE GROUP: 50-54
1   DALE SIRINEK            54    M SEWY 1:11.37    
2   KEN FROMNECHT           50    M BRAD 1:54.75    
    JACK MCINTYRE           50    M CORY SCR        

AGE GROUP: 55-59
    BILL GOODWIN            56    M SEWY SCR        

AGE GROUP: 60-64
    PAUL CASTRONOVO         61    M SEWY SCR        
    RAY BUYCE               60    M ERIE SCR        

AGE GROUP: 70-74
1   GUS DIEHL               70    M BRAD 1:33.78    
2   BEN PAMULA              70    M ERIE 2:10.40    

---------------------------                         
Ev #3 M/F   200YD BREASTSTROKE

---------------------------                         

               FEMALE RESULTS:

AGE GROUP: 20-24
1   BECKY WYSOCKI           23    F GERE 4:35.25    

AGE GROUP: 30-34
1   MELANIE VARNER          33    F BRAD 2:59.25    
    CAROL IDE               33    F SHIL SCR        

AGE GROUP: 35-39
    JONI VANDERBILT         38    F SHIL SCR        

AGE GROUP: 45-49
1   MARTHA YOUNG            45    F JMST 4:20.90    
2   KATHY HOLTER            48    F SHIL 4:21.41    

AGE GROUP: 50-54
1   KATHLEEN NAGY KEMP      50    F GRBG 3:43.81    

AGE GROUP: 55-59
1   MARIANNE DECARO         56    F GRBG 4:31.31    

AGE GROUP: 60-64
1   PAT HART                62    F GRBG 7:12.22    

AGE GROUP: 70-74
1   BETTY SCHULTE           74    F GRBG 5:26.31    

                ***MALE RESULTS***

AGE GROUP: 30-34
1   TIM RYAN                31    M ERIE 2:54.75    

AGE GROUP: 45-49
1   ALAN SILLIKER           49    M BRAD 3:19.60   
2   DAVID YOUNG             47    M JMST 3:50.03    

AGE GROUP: 50-54
1   GREG BELL               51    M SHIL 3:07.57    
2   TOM ZELEHOSKI           50    M BRAD 3:40.31    

AGE GROUP: 55-59
    PAT MADDEN              59    M SHIL SCR        
    BILL GOODWIN            56    M SEWY SCR        

AGE GROUP: 60-64
1   BILL RADACK             62    M JMST 3:19.66    
2   BILL SACHSE             64    M BRAD 4:51.69    

AGE GROUP: 65-69
1   CHET HEARN              67    M ERIE 3:27.95    

AGE GROUP: 70-74
1   BEN PAMULA              70    M ERIE 5:46.38    

AGE GROUP: 75-79
1   BILL HOGENMILLER        75    M GERE 4:26.90    

AGE GROUP: 80-84
1   EMIL DAESCHNER          82    M ERIE 5:02.22    

---------------------------                         
Ev #4 M/F   50YD BUTTERFLY
---------------------------                         

                 FEMALE RESULTS:

AGE GROUP: 20-24
1   AUTUMN SMITH            21    F SHIL :31.35     
2   LIZ MAKAROWSKI          24    F ERIE :33.10     
    APRIL WINCHELL          21    F CORY SCR        
    DIANE HOGAN             21    F CORY SCR        

AGE GROUP: 25-29
1   MARCY SENSENICH         27    F GRBG :51.23     

AGE GROUP: 30-34
1   MELANIE VARNER          33    F BRAD :32.19     
    ANNE TILLEY             34    F SHIL SCR        

AGE GROUP: 35-39
1   RENEE SIMON             36    F GERE :45.87     

AGE GROUP: 40-44
1   NANCY GORINSKI          44    F GRBG :35.81     
2   CHERI RAMBISH           43    F ERIE :36.53     

AGE GROUP: 45-49
1   KATHLEEN ALTER          49    F NKEN :37.65     
2   RANA EVANOFF            45    F ERIE :43.00     
3   MARTHA YOUNG            45    F JMST :52.45     

AGE GROUP: 50-54
1   KATHY SCHRECKENGOST     51    F ERIE :49.91     

AGE GROUP: 55-59
    JUDY SPAHR              59    F SHIL SCR        

AGE GROUP: 60-64
1   ELAINE KUZMA            62    F ERIE 1:13.99    
2   PAT HART                62    F GRBG 1:35.16    

AGE GROUP: 65-69
1   SALLY MARTIN            69    F SHIL 1:06.25    

               ***MALE RESULTS***

AGE GROUP: 25-29
    SHANE MCINTYRE          25    M CORY SCR        

AGE GROUP: 30-34
1   DAN CONFER              30    M BRAD :25.88     
2   BRIAN EDMISTER          30    M BRAD :26.91     
    BRAD SLUSS              32    M NKEN SCR        
    EVAN SMITH              30    M SEWY SCR        

AGE GROUP: 35-39
1   RONALD JACOBS           36    M SEWY :27.82     
2   DAVE CONFER             38    M BRAD :29.31     
3   MARK KUCHERER           38    M CLFD :33.19     

AGE GROUP: 40-44
    RICH ZARGER             40    M CORY SCR        

AGE GROUP: 45-49
1   DAVID YOUNG             47    M JMST :44.70     

AGE GROUP: 50-54
1   DALE SIRINEK            54    M SEWY :31.03     
    TOM MANN                51    M JMST SCR        
    JACK MCINTYRE           50    M CORY SCR        

AGE GROUP: 55-59
    PAT MADDEN              59    M SHIL SCR        

AGE GROUP: 60-64
1   WARREN WEBER            61    M ERIE :50.53     
2   BILL SACHSE             64    M BRAD :53.57     
    PAUL CASTRONOVO         61    M SEWY SCR        
    RAY BUYCE               60    M ERIE SCR        

---------------------------                         
Ev #5 M/F   100YD BACKSTROKE
---------------------------                         

                 FEMALE RESULTS:

AGE GROUP: 25-29
1   MARCY SENSENICH         27    F GRBG 1:50.19    
    AMY HUGHEY              25    F ERIE SCR        

AGE GROUP: 30-34
1   WYNNE EVERETT           30    F NKEN 1:32.28    
    CAROL IDE               33    F SHIL SCR        

AGE GROUP: 35-39
    JONI VANDERBILT         38    F SHIL SCR        

AGE GROUP: 40-44
1   CHERI RAMBISH           43    F ERIE 1:30.44    

AGE GROUP: 45-49
1   KATHY HOLTER            48    F SHIL 2:04.06    

AGE GROUP: 50-54
1   KATHLEEN NAGY KEMP      50    F GRBG 1:50.62    

AGE GROUP: 70-74
1   BETTY SCHULTE           74    F GRBG 2:39.09    

                ***MALE RESULTS***

AGE GROUP: 30-34
1   BRIAN EDMISTER          30    M BRAD 1:07.12    

AGE GROUP: 35-39
1   MARK KUCHERER           38    M CLFD 1:19.38    

AGE GROUP: 45-49
1   ALAN SILLIKER           49    M BRAD 1:25.70    
2   GREG TOWER              46    M ERIE 1:27.90    

AGE GROUP: 50-54
1   GREG BELL               51    M SHIL 1:17.41    
2   KEN FROMNECHT           50    M BRAD 1:55.00    

AGE GROUP: 50-54
1   BILL RADACK             62    M JMST 1:29.25    

AGE GROUP: 65-69
1   FRANK KUZMA             67    M ERIE 2:07.15    
2   JACK CRIBBS             66    M GRBG 2:16.54    

AGE GROUP: 70-74
1   GUS DIEHL               70    M BRAD 1:33.37    
2   BEN PAMULA              70    M ERIE 1:54.00    
3   CHARLES HAWKINS         70    M GRBG 2:06.36    
    BERNIE KISIEL           74    M ERIE SCR        

---------------------------                         
Ev #6 M/F   25YD FREESTYLE
---------------------------                         

FEMALE RESULTS:

AGE GROUP: 20-24
1   AUTUMN SMITH            21    F SHIL :12.77     
2   BECKY WYSOCKI           23    F GERE :21.15     
    APRIL WINCHELL          21    F CORY SCR        
    DIANE HOGAN             21    F CORY SCR        

AGE GROUP: 25-29
1   SHAUNA ZUKOWSKI         29    F NKEN :12.69     

AGE GROUP: 30-34
1   MELANIE VARNER          33    F BRAD :13.06     

AGE GROUP: 40-44
1   MELANIE FORSBERG        40    F ERIE :15.90     
    MICHELLE MCMURTRIE      41    F BRAD SCR        
    REBECCA WOOLLEY         40    F SEWY SCR        
    ANGELA SORG             43    F BRAD SCR        

AGE GROUP: 45-49
1   KATHLEEN ALTER          49    F NKEN :15.37     
2   RANA EVANOFF            45    F ERIE :16.59     
3   GAYE DOMSIC             47    F ERIE :20.17     
4   JAN SWENY               46    F ERIE :20.28     
5   KATHY HOLTER            48    F SHIL :23.91     
    KAREN BENJAMIN          46    F BRAD SCR        

AGE GROUP: 50-54
1   KATHY SCHRECKENGOST     51    F ERIE :15.36     

AGE GROUP: 55-59
1   MARTHA WILCOX           55    F BRAD :20.94     
2   MARIANNE DECARO         56    F GRBG :23.56     
    JUDY SPAHR              59    F SHIL SCR        

AGE GROUP: 70-74
1   RITA DIEHL              70    F BRAD :25.79     

               ***MALE RESULTS***

AGE GROUP: 20-24
1   JERRID WATSON           21    M ERIE :11.81     

AGE GROUP: 25-29
    SHANE MCINTYRE          25    M CORY SCR        

AGE GROUP: 30-34
1   DAN CONFER              30    M BRAD :10.09     
    BRAD SLUSS              32    M NKEN SCR        

AGE GROUP: 35-39
1   DAVE CONFER             38    M BRAD :11.68     

AGE GROUP: 40-44
    RICH ZARGER             40    M CORY SCR        
    RICH ALEXANDER          44    M SHIL SCR        

AGE GROUP: 45-49
1   TED FORSBERG            45    M ERIE :14.96     

AGE GROUP: 50-54
1   DALE SIRINEK            54    M SEWY :12.66     
2   TOM ZELEHOSKI           50    M BRAD :13.53     
    TOM MANN                51    M JMST SCR        
    JACK MCINTYRE           50    M CORY SCR        

AGE GROUP: 55-59
    BILL GOODWIN            56    M SEWY SCR        

AGE GROUP: 60-64
1   ADIE STEVENS            63    M SHIL :13.61     
2   WARREN WEBER            61    M ERIE :13.87     
    PAUL CASTRONOVO         61    M SEWY SCR        
    RAY BUYCE               60    M ERIE SCR        

AGE GROUP: 65-69
1   CHET HEARN              67    M ERIE :15.13     
2   JACK CRIBBS             66    M GRBG :22.09     

AGE GROUP: 70-74
1   GUS DIEHL               70    M BRAD :13.38     
2   CHARLES HAWKINS         70    M GRBG :19.44     
3   JACK CONRY              73    M NKEN :20.53     
4   BERNIE KISIEL           74    M ERIE :21.45     

AGE GROUP: 75-79
1   BILL HOGENMILLER        75    M GERE :16.95     

AGE GROUP: 80-84
1   EMIL DAESCHNER          82    M ERIE :23.36     

---------------------------                         
Ev #7 M/F   100YD BUTTERFLY
---------------------------                         

                FEMALE RESULTS:

AGE GROUP: 20-24
1   LIZ MAKAROWSKI          24    F ERIE 1:18.81    

AGE GROUP: 30-34
    ANNE TILLEY             34    F SHIL SCR        

AGE GROUP: 35-39
    JONI VANDERBILT         38    F SHIL SCR        

AGE GROUP: 40-44
1   CHERI RAMBISH           43    F ERIE 1:34.28    

AGE GROUP: 50-54
1   KATHLEEN NAGY KEMP      50    F GRBG 1:51.62    

                ***MALE RESULTS***

AGE GROUP: 30-34
1   BRIAN EDMISTER          30    M BRAD 1:04.75    
2   TIM RYAN                31    M ERIE 1:08.95    
    EVAN SMITH              30    M SEWY SCR        

AGE GROUP: 35-39
1   RONALD JACOBS           36    M SEWY 1:06.97    

AGE GROUP: 45-49
1   GREG TOWER              46    M ERIE 1:29.06    

AGE GROUP: 50-54
1   GREG BELL               51    M SHIL 1:24.16    

AGE GROUP: 60-64
1   BILL SACHSE             64    M BRAD 2:18.63    

AGE GROUP: 65-69
1   FRANK KUZMA             67    M ERIE 3:05.34    

---------------------------                         
Ev #8 M/F   50YD BACKSTROKE
---------------------------                         

                  FEMALE RESULTS:

AGE GROUP: 25-29
1   SHAUNA ZUKOWSKI         29    F NKEN :35.39     
    AMY HUGHEY              25    F ERIE SCR        

AGE GROUP: 30-34
1   WYNNE EVERETT           30    F NKEN :42.06     
    CAROL IDE               33    F SHIL SCR        

AGE GROUP: 40-44
1   NANCY GORINSKI          44    F GRBG :34.66     
2   MELANIE FORSBERG        40    F ERIE :47.11     

AGE GROUP: 45-49
1   KATHLEEN ALTER          49    F NKEN :40.45     
2   KATHY HOLTER            48    F SHIL :56.59     
3   JAN SWENY               46    F ERIE 1:01.53    
4   GAYE DOMSIC             47    F ERIE 1:08.62    

AGE GROUP: 55-59
1   MARTHA WILCOX           55    F BRAD 1:00.94    
    JUDY SPAHR              59    F SHIL SCR        

AGE GROUP: 60-64
1   ELAINE KUZMA            62    F ERIE 1:06.40    
2   PAT HART                62    F GRBG 1:13.09    

AGE GROUP: 70-74
1   RITA DIEHL              70    F BRAD 1:18.56    

                ***MALE RESULTS***

AGE GROUP: 19-24
1   JERRID WATSON           21    M ERIE :33.87     

AGE GROUP: 30-34
1   DAN CONFER              30    M BRAD :29.87     
    BRAD SLUSS              32    M NKEN SCR        

AGE GROUP: 35-39
1   MARK KUCHERER           38    M CLFD :36.00     

AGE GROUP: 45-49
1   ALAN SILLIKER           49    M BRAD :38.47     
2   GREG TOWER              46    M ERIE :40.85     
3   TED FORSBERG            45    M ERIE :51.15     

AGE GROUP: 50-54
1   KEN FROMNECHT           50    M BRAD :53.39     
    TOM MANN                51    M JMST SCR        

AGE GROUP: 60-64
1   WARREN WEBER            61    M ERIE :51.75     
    RAY BUYCE               60    M ERIE SCR        

AGE GROUP: 65-69
1   FRANK KUZMA             67    M ERIE :59.12     
2   JACK CRIBBS             66    M GRBG :59.88     

AGE GROUP: 70-74
1   CHARLES HAWKINS         70    M GRBG :58.18     
2   BERNIE KISIEL           74    M ERIE :58.63     
3   JACK CONRY              73    M NKEN 1:15.87    

AGE GROUP: 80-84
1   EMIL DAESCHNER          82    M ERIE 1:05.06    

---------------------------                         
Ev #9 M/F   200YD FREESTYLE
---------------------------                         

                 FEMALE RESULTS:

AGE GROUP: 20-24
1   LIZ MAKAROWSKI          24    F ERIE 2:32.09    
    BECKY WYSOCKI           23    F GERE SCR        

AGE GROUP: 25-29
1   MARCY SENSENICH         27    F GRBG 3:31.70    
    AMY HUGHEY              25    F ERIE SCR        

AGE GROUP: 30-34
    CAROL IDE               33    F SHIL SCR        
    ANNE TILLEY             34    F SHIL SCR        

AGE GROUP: 35-39
1   RENEE SIMON             36    F GERE 3:01.99    
    JONI VANDERBILT         38    F SHIL SCR        

AGE GROUP: 40-44
1   NANCY GORINSKI          44    F GRBG 2:35.53    
2   CHERI RAMBISH           43    F ERIE 2:57.74    
    REBECCA WOOLLEY         40    F SEWY SCR        

AGE GROUP: 45-49
1   MARTHA YOUNG            45    F JMST 3:28.60    
2   GAYE DOMSIC             47    F ERIE 4:05.53    

AGE GROUP: 50-54
1   KATHY SCHRECKENGOST     51    F ERIE 3:24.40    

AGE GROUP: 55-59
1   MARIANNE DECARO         56    F GRBG 3:56.06    

AGE GROUP: 60-64
1   ELAINE KUZMA            62    F ERIE 4:33.91    

AGE GROUP: 65-69
1   SALLY MARTIN            69    F SHIL 3:47.12    

AGE GROUP: 70-74
1   RITA DIEHL              70    F BRAD 5:06.41    

                 ***MALE RESULTS***

AGE GROUP: 30-34
1   TIM RYAN                31    M ERIE 2:11.25    
    EVAN SMITH              30    M SEWY SCR        

AGE GROUP: 35-39
1   RONALD JACOBS           36    M SEWY 2:11.12    
2   DAVE CONFER             38    M BRAD 2:31.72    

AGE GROUP: 40-44
    RICH ALEXANDER          44    M SHIL SCR        

AGE GROUP: 45-49
1   GREG TOWER              46    M ERIE 2:33.91    
2   ALAN SILLIKER           49    M BRAD 2:36.41    
3   DAVID YOUNG             47    M JMST 3:02.95    

AGE GROUP: 50-54
1   DALE SIRINEK            54    M SEWY 2:25.99    
2   KEN FROMNECHT           50    M BRAD 3:20.77    

AGE GROUP: 55-59
    BILL GOODWIN            56    M SEWY SCR        
    PAT MADDEN              59    M SH   SCR        

AGE GROUP: 60-64
1   BILL RADACK             62    M JMST 2:49.59    
    PAUL CASTRONOVO         61    M SEWY SCR        
    ADIE STEVENS            63    M SH   SCR        

AGE GROUP: 65-69
1   CHET HEARN              67    M ERIE 2:48.50    

AGE GROUP: 70-74
1   GUS DIEHL               70    M BRAD 3:06.40    
2   JACK CONRY              73    M NKEN 4:25.70    
3   BEN PAMULA              70    M ERIE 4:37.22    

AGE GROUP: 75-79
1   BILL HOGENMILLER        75    M GERE 3:39.34    

---------------------------                         
Ev #10 M/F   25YD BREASTSTROKE
---------------------------                         

                FEMALE RESULTS:

AGE GROUP: 20-24
1   AUTUMN SMITH            21    F SHIL :18.09     
2   BECKY WYSOCKI           23    F GERE :26.09     

AGE GROUP: 25-29
1   SHAUNA ZUKOWSKI         29    F NKEN :17.41     

AGE GROUP: 30-34
1   WYNNE EVERETT           30    F NKEN :19.28     

AGE GROUP: 35-39
1   RENEE SIMON             36    F GERE :20.00     

AGE GROUP: 40-44
1   MELANIE FORSBERG        40    F ERIE :23.07     

AGE GROUP: 45-49
1   RANA EVANOFF            45    F ERIE :19.35     
2   GAYE DOMSIC             47    F ERIE :26.14     
3   JAN SWENY               46    F ERIE :29.69     

AGE GROUP: 50-54
1   KATHLEEN NAGY KEMP      50    F GRBG :18.88     

AGE GROUP: 55-59
1   MARIANNE DECARO         56    F GRBG :26.31     
2   MARTHA WILCOX           55    F BRAD :29.00     

AGE GROUP: 70-74
1   BETTY SCHULTE           74    F GRBG :34.65     
2   RITA DIEHL              70    F BRAD :39.83     

                 ***MALE RESULTS***

AGE GROUP: 20-24
1   JERRID WATSON           21    M ERIE :15.39     

AGE GROUP: 40-44
    RICH ZARGER             40    M CORY SCR        

AGE GROUP: 50-54
1   TOM ZELEHOSKI           50    M BRAD :18.94     
    TOM MANN                51    M JMST SCR        
    JACK MCINTYRE           50    M CORY SCR        

AGE GROUP: 60-64
1   BILL SACHSE             64    M BRAD :24.59     
2   WARREN WEBER            61    M ERIE :29.06     

AGE GROUP: 65-69
1   CHET HEARN              67    M ERIE :20.02     
2   JACK CRIBBS             66    M GRBG :34.62     

AGE GROUP: 70-74
1   JACK CONRY              73    M NKEN :25.94     
2   CHARLES HAWKINS         70    M GRBG :32.78     

AGE GROUP: 75-79
1   BILL HOGENMILLER        75    M GERE :22.03     

AGE GROUP: 80-84
1   EMIL DAESCHNER          82    M ERIE :24.61     

----------------------------------------
Event #11 MIXED 20OYD MEDLEY RELAY
----------------------------------------

AGE GROUP:	140
1 ERIE G                149 M ERIE      2:27.47

AGE GROUP:	220
1 ERIE E                227 M ERIE      3:41.41

AGE GROUP:	260
1 ERIE   F              265 M ERIE      3:38.24

---------------------------                         
Ev #12 M/F   400YD INDIVIDUAL MEDLEY
---------------------------                         

                FEMALE RESULTS:

AGE GROUP: 45-49
1   MARTHA YOUNG            45    F JMST 8:38.59    

AGE GROUP: 60-64
1   ELAINE KUZMA            62    F ERIE 12:11.50   

AGE GROUP: 65-69
1   SALLY MARTIN            69    F SHIL 9:55.46    

                 ***MALE RESULTS***

AGE GROUP: 25-29
    SHANE MCINTYRE          25    M CORY SCR        

AGE GROUP: 30-34
1   TIM RYAN                31    M ERIE 5:24.19    

AGE GROUP: 35-39
1   MARK KUCHERER           38    M CLFD 5:59.37    

AGE GROUP: 45-49
1   DAVID YOUNG             47    M JMST 7:08.68    

AGE GROUP: 50-54
1   GREG BELL               51    M SHIL 6:33.24    

AGE GROUP: 55-59
    PAT MADDEN              59    M SHIL SCR        

AGE GROUP: 65-69
1   FRANK KUZMA             67    M ERIE 11:40.69   

        ";
print	hr,
        br,
        a({-href=>$frpanel},h4('Return')),
	$q->end_html;
exit;


