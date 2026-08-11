#!/usr/bin/perl

# template
# for final results 
# 

use CGI qw(:standard);
$q = new CGI;
$script = 'erie.pl';

# HTML VARIABLES
$color = '../../gifiles/green.gif';
$title = 'Amymsa News Release';
$frpanel = 'frpanel.pl';

# BEGIN HTML
print	$q->header(),
	"<body background = $color>",
	$q->start_html(-title=>$title),
	$q->center,
        a({-href=>$frpanel},h4('Return')),
        hr;     
print pre,b,"

				Erie YWCA 99
				November 7, 1999

			------------------------------                    
			Ev #1 M/F   200YD MEDLEY RELAY                    
			------------------------------                    

   		                 FEMALE RESULTS:                    

 AGE GROUP: 100+                                  

			1   ERIE                   A 100  F ERIE  2:16.63 
                                 

 AGE GROUP: 180+                                  
			1   SH                     A 180  F SH    2:39.25 

 AGE GROUP: 140+                                  
			1   ERYM                   A 140  F ERYM  2:45.64 
			2   ERIE                   A 140  F ERIE  2:46.43                                  
			3   BRFD                   A 140  F BRFD  2:49.77 

 AGE GROUP: 180+                                  
			1   ERIE                   A 180  F ERIE  3:28.86 
                                 
 AGE GROUP: 220+                                  
			1   ERIE                   A 220  F ERIE  4:06.02 
 
   			         MALE RESULTS:                    

 AGE GROUP: 100+                                  
			1   ERIE                   A 100  M ERIE  2:12.69

 AGE GROUP: 140+
                         1   SEWY                   A 169  M SEWY  2:07.77
			2   ERIE                   A 140  M ERIE  2:45.10 

 AGE GROUP: 220+                                  
			1   ERIE                   A 220  M ERIE  2:40.59
			2   BRFD                   A 220  M BRFD  3:34.35 
 

 AGE GROUP: 260+                                   
			1   ERIE                   A 260  M ERIE  4:19.41 
			    BRFD                   A 260  M BRFD    SCR   

			--------------------
			Ev #2 M/F 100YD FREESTYLE
			--------------------

                             FEMALE RESULTS:                                                            

 AGE GROUP: 20-24                                                                         
			1   LIZ MAKAROWSKI          24    F ERIE 1:06.65    
			2   AUTUMN SMITH            21    F SH   1:07.05    
			3   CATHERINE WELCH         20    F ERYM 1:15.12    
			4   CHRISTIE CHAPMAN        22    F NKEN 1:21.68    
			5   BECKY WYSOCKI           23    F ERYM 1:40.21    
 
AGE GROUP: 25-29                                                                         
			1   SHAUNA ZUKOWSKI         27    F NKEN 1:02.50    
			2   AMY HUGHEY              25    F ERIE 1:11.33    
			3   KELLY SCHRECKENGOST     27    F ERIE 1:14.72    
			4   DIANE BROSIUS           25    F ERYM 1:34.63   
			
AGE GROUP: 30-34                                                                         
			1   TRISH RAINES            30    F SH   1:04.00    
 			    ANNE TILLEY             34    F SH   SCR        

AGE GROUP: 35-39                                                                         
			1   JEAN ZARGER             36    F CORY 1:08.85    
			2   GRACE BOJARSKI          39    F ERYM 1:09.49    
			3   JONI VANDERBILT         38    F SH   1:13.21    

AGE GROUP: 40-44                                                                         
			1   MELANIE FORSBERG        40    F ERIE 1:21.16    
			    MICHELLE MCMURTRIE      41    F BRFD SCR        
			    ANGELA SORG             43    F BRFD SCR        

AGE GROUP: 45-49                                                                         
			1   RANA EVANOFF            45    F ERIE 1:28.66    
			2   MAUREEN DWYER           49    F ERIE 1:30.88    
			3   MARTHA YOUNG            45    F JMST 1:36.46    
			4   GAYE DOMSIC             47    F ERIE 1:50.32    
			5   JAN SWENY               46    F ERIE 1:59.42    
			    KAREN BENJAMIN          46    F BRFD SCR        

AGE GROUP: 50-54                                                                         
			1   BARB HALMI              51    F ERIE 1:40.30    

AGE GROUP: 55-59                                                                         
			1   MARIANNE DECARO         57    F GRBG 1:48.84    
			2   MARTHA WILCOX           55    F BRFD 1:52.45    
 
AGE GROUP: 60-64                                                                         
			1   MARYLEE MEDVE           63    F CUMB 1:33.87    
			2   SUE WEBER               60    F ERIE 1:41.33    
			3   ELAINE KUZMA            62    F ERIE 2:00.60    
			4   PATRICIA HART           62    F GRBG 2:19.02    

AGE GROUP: 65-69                                                                         
			1   ALICE SLUSS             68    F NKEN 1:29.66    
			2   CARRIE PLUMBO           67    F NKEN 2:19.66    

AGE GROUP: 70-74                                                                         
			1   PEG MENGES              73    F CUMB 1:43.90    
			2   RITA DIEHL              70    F BRFD 2:25.72    
 
                             MALE RESULTS:                                                            
 
AGE GROUP: 18-19                                                                         
			1   DARIO KIS               18    M ERIE 1:09.09    
  
AGE GROUP: 20-24                                                                         
			1   MIKE KELTON             23    M SEW  :54.74     
 
AGE GROUP: 25-29                                                                         
			1   BRAD ZUKOWSKI           28    M NKEN :52.93     
			2   LARRY LABOWSKI          29    M CORY :58.22     
			3   KURT MERSHIMER          29    M GROV :58.87     

AGE GROUP: 30-34                                                                         
			1   BRIAN EDMISTER          30    M BRFD :53.42     
			2   DAN CONFER              30    M BRFD :54.92     
			3   BRAD SLUSS              32    M NKEN :59.23     
			    SHANE MCINTYRE          30    M CORY SCR        
 
AGE GROUP: 35-39                                                                         
			1   WAYNE PARMENTER         36    M ERYM :55.38     
			2   ADAM BARON              37    M GRBG 1:01.05    
			3   DAVE CONFER             38    M BRFD 1:01.12    

AGE GROUP: 40-44                                                                         
			1   JAMES ZAHN              40    M GROV 1:14.36    
			    RICH ZARGER             40    M CORY SCR        
			    DAVE PASCALE            42    M BRFD SCR        

AGE GROUP: 45-49                                                                         
			1   GARY BROTHERSON         45    M ERIE 1:06.47    
			2   GREG TOWER              46    M ERIE 1:06.62    
			3   FRED EVANOFF            46    M ERIE 1:08.24    
			4   TOM HARALAM             47    M GROV 1:11.08    
			5   DAVID YOUNG             47    M JMST 1:17.11    
			    ALAN SILIKER            49    M BRFD SCR        

AGE GROUP: 50-54                                                                         
			1   GREG BELL               51    M SH   1:04.84    
			2   TOM ZELEHOSKI           50    M BRFD 1:17.30    
			3   MARK BARNHART           53    M GRBG 1:21.09    
			    JACK MCINTYRE           53    M CORY SCR        

AGE GROUP: 55-59                                                                         
			1   PETER LAUER             56    M GROV 1:11.96    
			2   BILL GOODWIN            57    M SEW  1:16.95    
			3   PAT MADDEN              59    M SH   1:35.62    
 
AGE GROUP: 60-64                                                                         
			1   RICHARD HUNKLER         64    M CUMB 1:03.37    
			2   PAUL CASTRONOVO         61    M SEW  1:07.03    
			3   RAY BUYCE               60    M ERIE 1:20.36    
 
AGE GROUP: 65-69                                                                         
			1   CHET HEARN              67    M ERIE 1:12.45    
			2   JACK CRIBBS             66    M GRBG 2:02.27    

AGE GROUP: 70-74                                                                         
			1   GUS DIEHL               70    M BRFD 1:16.31    
			2   CHARLES HAWKINS         70    M GRBG 1:45.48    
			3   JACK CONRY              73    M NKEN 1:52.92    

AGE GROUP: 75-79                                                                         
			1   BILL HOGENMILLER        75    M ERYM 1:32.19    

			--------------------
			Ev #3 M/F 200YD BUTTERFLY
			--------------------

                             FEMALE RESULTS:                                                            

AGE GROUP: 25-29                                                                         
			1   MARCY SENSENICH         27    F GRBG 3:56.81    
 
AGE GROUP: 30-34                                                                         
			1   CAROL IDE               33    F SH   3:09.37    

AGE GROUP: 40-44                                                                         
			1   NANCY GORINSKI          44    F GRBG 2:54.75    
			2   CHERI RAMBISH           43    F ERIE 3:49.15    

AGE GROUP: 45-49                                                                         
			    VICKI DILL              47    F SEW  SCR        

AGE GROUP: 50-54                                                                         
			1   KATHY SCHRECKENGOST     51    F ERIE 4:41.33    
 
AGE GROUP: 70-74                                                                         
			1   PEG MENGES              73    F CUMB 5:25.63    
 
                             MALE RESULTS:                                                            

AGE GROUP: 30-34                                                                         
			1   TIM RYAN                31    M ERIE 2:30.02    
 
AGE GROUP: 35-39                                                                         
			1   MARK KUCHERER           38    M CLFD 2:53.95    
 
AGE GROUP: 50-54                                                                         
			1   DALE SIRINEK            54    M SEW  3:24.56    
 
AGE GROUP: 55-59                                                                         
			1   KEN KANTROWICZ          59    M SH   3:59.52    
 
AGE GROUP: 60-64                                                                         
			1   BILL SACHSE             64    M BRFD 5:30.54    
 
AGE GROUP: 65-69                                                                         
			1   JIM LONGNECKER          67    M GROV 3:26.54    
			2   FRANK KUZMA             67    M ERIE 7:25.94    

			--------------------
			Ev #4 M/F 25YD BACKSTROKE
			--------------------

                             FEMALE RESULTS:                                                            

AGE GROUP: 20-24                                                                         
			1   AUTUMN SMITH            21    F SH   :15.86     
			2   KARI PALLATO            23    F ERIE :16.00     
			3   LIZ MAKAROWSKI          24    F ERIE :16.17     
			4   CATHERINE WELCH         20    F ERYM :18.69     
 
AGE GROUP: 25-29                                                                         
			1   LESLIE BRODNICK         25    F SH   :18.87     
			2   KELLY SCHRECKENGOST     27    F ERIE :18.92     
			3   DIANE BROSIUS           25    F ERYM :19.96     

AGE GROUP: 30-34                                                                         
			1   CAROL IDE               33    F SH   :18.69     
			2   WYNNE EVERETT           30    F NKEN :20.30     

AGE GROUP: 35-39                                                                         
			1   GRACE BOJARSKI          39    F ERYM :17.56     
			2   JUDY BAKER              39    F BRFD :19.97     
			3   MICHELE CHERESON        38    F ERIE :23.08     

AGE GROUP: 40-44                                                                         
			1   PATTY BROWN             42    F GROV :20.22     
			2   MELANIE FORSBERG        40    F ERIE :20.27     
			    MICHELLE MCMURTRIE      41    F BRFD SCR        
			    ANGELA SORG             43    F BRFD SCR        
 
AGE GROUP: 45-49                                                                         
			1   KATHY HOLTER            48    F SH   :26.53     
			2   JAN SWENY               46    F ERIE :26.83     
			3   GAYE DOMSIC             47    F ERIE :28.60     
			    KAREN BENJAMIN          46    F BRFD SCR        

AGE GROUP: 50-54                                                                         
			1   BARB HALMI              51    F ERIE :27.46     
 
AGE GROUP: 55-59                                                                         
			1   MARTHA WILCOX           55    F BRFD :27.50     
			2   JUDY SPAHR              59    F SH   :28.20     

AGE GROUP: 60-64                                                                         
			1   MARYLEE MEDVE           63    F CUMB :23.47     
 
AGE GROUP: 65-69                                                                         
			1   ALICE SLUSS             68    F NKEN :21.50     
			2   JOYCE QUADRI            65    F ERIE :26.07     
			3   CARRIE PLUMBO           67    F NKEN :28.52     

AGE GROUP: 70-74                                                                         
			1   RITA DIEHL              70    F BRFD :32.91     
			2   BETTY SCHULTE           74    F GRBG :35.11     

AGE GROUP: 75-79                                                                         
			1   LOUISE CARROLL          75    F GRBG :37.63     

                             MALE RESULTS:                                                            

AGE GROUP: 20-24                                                                         
			1   MIKE KELTON             23    M SEW  :12.71     
			2   JERRID WATSON           21    M ERIE :15.12     

AGE GROUP: 25-29                                                                         
			1   SHAWN WALSH             26    M ERIE :13.56     
			2   BRAD ZUKOWSKI           28    M NKEN :13.74     

AGE GROUP: 30-34                                                                         
			    SHANE MCINTYRE          30    M CORY SCR        

AGE GROUP: 35-39                                                                         
			1   ADAM BARON              37    M GRBG :14.58     
			2   JEFF CHERESON           39    M ERIE :17.06     

AGE GROUP: 40-44                                                                         
			1   CHARLIE DAILEY          42    M ERIE :13.67     
			    DAVE PASCALE            42    M BRFD SCR        

AGE GROUP: 50-54                                                                         
			1   TOM MANN                51    M JMST :16.11     
			2   TOM ZELEHOSKI           50    M BRFD :21.17     

AGE GROUP: 55-59                                                                         
			1   RAY SCHRECKENGOST       56    M ERIE :26.39     
 
AGE GROUP: 60-64                                                                         
			1   RAY BUYCE               60    M ERIE :18.11     
			2   WARREN WEBER            61    M ERIE :20.89     
 
AGE GROUP: 65-69                                                                         
			1   FRANK KUZMA             67    M ERIE :24.21     
			2   JACK CRIBBS             66    M GRBG :27.50     

AGE GROUP: 70-74                                                                         
			1   GUS DIEHL               70    M BRFD :18.30     
			2   CHARLES HAWKINS         70    M GRBG :26.96     
			3   BERNIE KISIEL           74    M ERIE :27.65     

AGE GROUP: 75-79                                                                         
			1   EBER GAYLORD            77    M GROV :31.62     
			    DON BROTHERSON          75    M ERIE SCR        

AGE GROUP: 80-84                                                                         
			1   EMIL DAESCHNER          82    M ERIE :28.34     

			--------------------
		        Ev #5 M/F 100YD BREASTSTROKE
		        --------------------

                             FEMALE RESULTS:                                                            

AGE GROUP: 20-24                                                                         
			1   KARI PALLATO            23    F ERIE 1:17.35    
			2   RACHEL HARRIS           21    F ERYM 1:30.24    
			3   BECKY WYSOCKI           23    F ERYM 2:04.88    

AGE GROUP: 25-29                                                                         
			1   MARCY SENSENICH         27    F GRBG 1:39.72    
 
AGE GROUP: 30-34                                                                         
			1   TRISH RAINES            30    F SH   1:27.32    
			2   WYNNE EVERETT           30    F NKEN 1:34.14    
			    ANNE TILLEY             34    F SH   SCR        

AGE GROUP: 35-39                                                                         
			1   JUDY BAKER              39    F BRFD 1:32.88    
			2   JONI VANDERBILT         38    F SH   1:35.67    
			3   RENEE SIMON             36    F ERYM 1:38.18    
 
AGE GROUP: 40-44                                                                         
			1   LINDA BAKER             42    F BRFD 1:27.39    
 
AGE GROUP: 45-49                                                                         
			1   RANA EVANOFF            45    F ERIE 1:34.06    
			2   MAUREEN DWYER           49    F ERIE 1:54.83    
			3   KATHY HOLTER            48    F SH   1:58.82    
 
AGE GROUP: 50-54                                                                         
			1   KATHY SCHRECKENGOST     51    F ERIE 1:45.86    

AGE GROUP: 55-59                                                                         
			1   JUDY SPAHR              59    F SH   1:59.75    
			2   MARIANNE DECARO         57    F GRBG 2:07.64    
 
AGE GROUP: 60-64                                                                         
			1   SUE WEBER               60    F ERIE 1:55.18    
 
AGE GROUP: 65-69                                                                         
			1   SALLY MARTIN            69    F SH   2:17.16    
			2   CARRIE PLUMBO           67    F NKEN 2:51.65    
 
AGE GROUP: 70-74                                                                         
			1   PEG MENGES              73    F CUMB 2:19.99    
			2   BETTY SCHULTE           74    F GRBG 2:34.23    

                             MALE RESULTS:                                                            

AGE GROUP: 18-19                                                                         
			1   DARIO KIS               18    M ERIE 1:22.02    
 
AGE GROUP: 20-24                                                                         
			1   MIKE KERN               22    M ERYM 1:12.87    
			2   JERRID WATSON           21    M ERIE 1:18.13    
 
AGE GROUP: 25-29                                                                         
			1   LARRY LABOWSKI          29    M CORY 1:20.70    
 
AGE GROUP: 30-34                                                                         
			1   BRIAN EDMISTER          30    M BRFD 1:10.62    
			2   BRAD SLUSS              32    M NKEN 1:14.25    
			3   TIM RYAN                31    M ERIE 1:21.58    
 
AGE GROUP: 35-39                                                                         
			1   RON JACOBS              36    M SEW  1:17.03    
			2   MIKE ZARGER             38    M CORY 1:18.81    
			3   MARK KUCHERER           38    M CLFD 1:30.17    

AGE GROUP: 40-44                                                                         
			    RICH ZARGER             40    M CORY SCR        

AGE GROUP: 45-49                                                                         
			1   GARY BROTHERSON         45    M ERIE 1:21.73    
			    ALAN SILIKER            49    M BRFD SCR        

AGE GROUP: 50-54                                                                         
			1   MARK BARNHART           53    M GRBG 1:27.25    
			2   ANDRE WEISBROD          50    M SEW  1:29.93    
			3   DALE SIRINEK            54    M SEW  1:30.13    
			4   KEN FROMKNECHT          50    M BRFD 2:01.56    
			    JACK MCINTYRE           53    M CORY SCR        
 
AGE GROUP: 55-59                                                                         
			1   BILL GOODWIN            57    M SEW  1:30.07    

AGE GROUP: 60-64                                                                         
			1   BILL SACHSE             64    M BRFD 2:21.94    
 
AGE GROUP: 65-69                                                                         
			1   CHET HEARN              67    M ERIE 1:32.92    
 
AGE GROUP: 70-74                                                                         
			1   JACK CONRY              73    M NKEN 2:22.71    
			2   BEN PAMULA              70    M ERIE 2:32.08    
 
AGE GROUP: 75-79                                                                         
			1   MORRIS SHRATTER         75    M SH   1:43.55    
			2   BILL HOGENMILLER        75    M ERYM 2:02.03    

AGE GROUP: 80-84                                                                         
			1   EMIL DAESCHNER          82    M ERIE 2:03.16    

			--------------------
			Ev #6 M/F 50YD FREESTYLE
			--------------------

                             FEMALE RESULTS:                                                            

AGE GROUP: 20-24                                                                         
			1   AUTUMN SMITH            21    F SH   :28.72     
			2   CATHERINE WELCH         20    F ERYM :32.47     
			3   CHRISTIE CHAPMAN        22    F NKEN :35.81     
 
AGE GROUP: 25-29                                                                         
			1   SHAUNA ZUKOWSKI         27    F NKEN :28.18     
			2   AMY HUGHEY              25    F ERIE :32.15     
			3   KELLY SCHRECKENGOST     27    F ERIE :33.36     
			4   LESLIE BRODNICK         25    F SH   :34.73     

AGE GROUP: 30-34                                                                         
			1   CAROL IDE               33    F SH   :28.79     
 
AGE GROUP: 35-39                                                                         
			1   GRACE BOJARSKI          39    F ERYM :31.53     
			2   MICHELE CHERESON        38    F ERIE :39.20     

AGE GROUP: 40-44                                                                         
			1   LINDA BAKER             42    F BRFD :29.94     
			2   CHERI RAMBISH           43    F ERIE :32.94     
			3   MELANIE FORSBERG        40    F ERIE :35.28     
			    ANGELA SORG             43    F BRFD SCR        

AGE GROUP: 45-49                                                                         
			1   MAUREEN DWYER           49    F ERIE :41.36     
			2   GAYE DOMSIC             47    F ERIE :48.60     
			3   JAN SWENY               46    F ERIE :49.93     
			    VICKI DILL              47    F SEW  SCR        
			    RANA EVANOFF            45    F ERIE SCR        
 
AGE GROUP: 50-54                                                                         
			1   KATHY SCHRECKENGOST     51    F ERIE :36.78     
			2   BARB HALMI              51    F ERIE :45.26     

AGE GROUP: 55-59                                                                         
			1   MARIANNE DECARO         57    F GRBG :47.80     
			2   MARTHA WILCOX           55    F BRFD :49.00     
			3   JUDY SPAHR              59    F SH   :51.51     

AGE GROUP: 60-64                                                                         
			1   MARYLEE MEDVE           63    F CUMB :41.20     
			2   ELAINE KUZMA            62    F ERIE :49.97     
			3   PATRICIA HART           62    F GRBG 1:05.72    

AGE GROUP: 65-69                                                                         
			1   ALICE SLUSS             68    F NKEN :36.93     
			2   SALLY MARTIN            69    F SH   :42.25     
			3   JOYCE QUADRI            65    F ERIE :51.67     
			4   JOANNE GAYLORD          69    F GROV 1:28.49    

AGE GROUP: 70-74                                                                         
			1   PEG MENGES              73    F CUMB :44.92     
			2   RITA DIEHL              70    F BRFD :59.59     

AGE GROUP: 75-79                                                                         
			1   LOUISE CARROLL          75    F GRBG 1:03.44    

                             MALE RESULTS:                                                            
 
AGE GROUP: 18-19                                                                         
			1   DARIO KIS               18    M ERIE :31.74     

AGE GROUP: 20-24                                                                         
			1   MIKE KELTON             23    M SEW  :23.99     

AGE GROUP: 25-29                                                                         
			1   BRAD ZUKOWSKI           28    M NKEN :24.14     
			2   KURT MERSHIMER          29    M GROV :25.75     
			3   SHAWN WALSH             26    M ERIE :27.35     

AGE GROUP: 30-34                                                                         
			1   DAN CONFER              30    M BRFD :23.23     
			    SHANE MCINTYRE          30    M CORY SCR        

AGE GROUP: 35-39                                                                         
			1   WAYNE PARMENTER         36    M ERYM :25.09     
			2   DAVE CONFER             38    M BRFD :25.38     
			3   ADAM BARON              37    M GRBG :25.89     
			4   JEFF CHERESON           39    M ERIE :29.50     
 
AGE GROUP: 40-44                                                                         
			1   CHARLIE DAILEY          42    M ERIE :25.83     
			2   JAMES ZAHN              40    M GROV :30.56     

AGE GROUP: 45-49                                                                         
			1   FRED EVANOFF            46    M ERIE :28.96     
			2   GARY BROTHERSON         45    M ERIE :29.13     
			3   TOM HARALAM             47    M GROV :31.12     
 
AGE GROUP: 50-54                                                                         
			1   ANDRE WEISBROD          50    M SEW  :27.78     
			2   GREG BELL               51    M SH   :28.45     
			3   TOM ZELEHOSKI           50    M BRFD :32.51     
			4   MARK BARNHART           53    M GRBG :35.59     
			    JACK MCINTYRE           53    M CORY SCR        
 
AGE GROUP: 55-59                                                                         
			1   PETER LAUER             56    M GROV :32.37     
			2   KEN KANTROWICZ          59    M SH   :35.38     
			3   PAT MADDEN              59    M SH   :39.19     

AGE GROUP: 60-64                                                                         
			1   RICHARD HUNKLER         64    M CUMB :26.81     
			2   PAUL CASTRONOVO         61    M SEW  :30.50     
			3   WARREN WEBER            61    M ERIE :32.67     
			4   RAY BUYCE               60    M ERIE :34.19     
 
AGE GROUP: 65-69                                                                         
			1   JIM LONGNECKER          67    M GROV :30.74     
			2   FRANK KUZMA             67    M ERIE :42.13     
			3   JACK CRIBBS             66    M GRBG :49.89     

AGE GROUP: 70-74                                                                         
			1   GUS DIEHL               70    M BRFD :30.92     
			2   CHARLES HAWKINS         70    M GRBG :46.34     
			3   JACK CONRY              73    M NKEN :48.94     
			4   BERNIE KISIEL           74    M ERIE :51.44     
			5   GEORGE PLUMBO           70    M NKEN :53.58     
 
AGE GROUP: 75-79                                                                         
			1   BILL HOGENMILLER        75    M ERYM :38.85     
			2   EBER GAYLORD            77    M GROV 1:02.71    
			    DON BROTHERSON          75    M ERIE SCR        
 
AGE GROUP: 80-84                                                                         
			1   EMIL DAESCHNER          82    M ERIE :50.05     

			--------------------
			Ev #7 M/F 200YD BACKSTROKE
		        --------------------

                             FEMALE RESULTS:                                                            

AGE GROUP: 20-24                                                                         
			1   LIZ MAKAROWSKI          24    F ERIE 2:51.53    
 
AGE GROUP: 25-29                                                                         
			1   AMY HUGHEY              25    F ERIE 2:53.80    
			2   MARCY SENSENICH         27    F GRBG 3:51.15    
 
AGE GROUP: 30-34                                                                         
			1   TRISH RAINES            30    F SH   2:40.42    

AGE GROUP: 35-39                                                                         
			1   GRACE BOJARSKI          39    F ERYM 2:56.74    
			2   JONI VANDERBILT         38    F SH   3:32.63    

AGE GROUP: 40-44                                                                         
			1   NANCY GORINSKI          44    F GRBG 2:46.53    

AGE GROUP: 45-49                                                                         
			1   KATHY HOLTER            48    F SH   4:06.47    
			2   MARTHA YOUNG            45    F JMST 4:07.23    

AGE GROUP: 50-54                                                                         
			1   BARB HALMI              51    F ERIE 4:43.31    
 
AGE GROUP: 60-64                                                                         
			1   MARYLEE MEDVE           63    F CUMB 3:52.36    
			2   ELAINE KUZMA            62    F ERIE 5:21.78    
			3   PATRICIA HART           62    F GRBG 5:36.78    

AGE GROUP: 70-74                                                                         
			1   BETTY SCHULTE           74    F GRBG 5:21.86    
 
                            MALE RESULTS:                                                            

AGE GROUP: 20-24                                                                         
			1   JERRID WATSON           21    M ERIE 2:47.58    

AGE GROUP: 25-29                                                                         
			1   LARRY LABOWSKI          29    M CORY 2:40.02    
 
AGE GROUP: 30-34                                                                         
			1   BRIAN EDMISTER          30    M BRFD 2:25.07    
 
AGE GROUP: 35-39                                                                         
			1   RON JACOBS              36    M SEW  2:36.10    
			2   MARK KUCHERER           38    M CLFD 2:48.03    

AGE GROUP: 45-49                                                                         
			1   DAVID YOUNG             47    M JMST 3:07.47    
			    ALAN SILIKER            49    M BRFD SCR        

AGE GROUP: 50-54                                                                         
			1   DALE SIRINEK            54    M SEW  3:04.28    
			2   KEN FROMKNECHT          50    M BRFD 3:47.89    
 
AGE GROUP: 70-74                                                                         
			1   GUS DIEHL               70    M BRFD 3:26.12    
			2   BEN PAMULA              70    M ERIE 4:38.75    
			    BERNIE KISIEL           74    M ERIE SCR        

			--------------------
			Ev #8 M/F 50YD BREASTSTROKE
			--------------------

                           FEMALE RESULTS:                                                            
 
AGE GROUP: 20-24                                                                         
			1   KARI PALLATO            23    F ERIE :34.97     
			2   RACHEL HARRIS           21    F ERYM :40.55     
			3   CHRISTIE CHAPMAN        22    F NKEN :42.18     
			4   LIZ MAKAROWSKI          24    F ERIE :42.89     
			5   BECKY WYSOCKI           23    F ERYM :59.68     

AGE GROUP: 25-29                                                                         
			1   SHAUNA ZUKOWSKI         27    F NKEN :38.28     
			2   AMY HUGHEY              25    F ERIE :43.99     
			3   MARCY SENSENICH         27    F GRBG :44.12     
			4   LESLIE BRODNICK         25    F SH   :45.86     
			5   KELLY SCHRECKENGOST     27    F ERIE :47.33     
			6   DIANE BROSIUS           25    F ERYM :55.84     
 
AGE GROUP: 30-34                                                                         
			1   WYNNE EVERETT           30    F NKEN :43.21     
			    ANNE TILLEY             34    F SH   SCR        
 
AGE GROUP: 35-39                                                                         
			1   MICHELE CHERESON        38    F ERIE :46.69     
			    JUDY BAKER              39    F BRFD SCR        

AGE GROUP: 40-44                                                                         
			1   PATTY BROWN             42    F GROV :46.23     
			2   CHERI RAMBISH           43    F ERIE :46.49     
			3   MELANIE FORSBERG        40    F ERIE :49.13     
			    LINDA BAKER             42    F BRFD SCR        

AGE GROUP: 45-49                                                                         
			1   MAUREEN DWYER           49    F ERIE :52.87     
			2   KATHY HOLTER            48    F SH   :55.80     
			3   GAYE DOMSIC             47    F ERIE 1:02.12    
			4   JAN SWENY               46    F ERIE 1:03.78    
			    RANA EVANOFF            45    F ERIE SCR        

AGE GROUP: 55-59                                                                         
			1   MARIANNE DECARO         57    F GRBG :59.10     
 
AGE GROUP: 60-64                                                                         
			1   SUE WEBER               60    F ERIE :53.42     
			2   PATRICIA HART           62    F GRBG 1:36.67    

AGE GROUP: 65-69                                                                         
			1   SALLY MARTIN            69    F SH   1:00.99    
			2   CARRIE PLUMBO           67    F NKEN 1:14.22    

AGE GROUP: 70-74                                                                         
			1   BETTY SCHULTE           74    F GRBG 1:14.55    
			2   RITA DIEHL              70    F BRFD 1:28.21    

AGE GROUP: 75-79                                                                         
			1   LOUISE CARROLL          75    F GRBG 1:28.39    

                           MALE RESULTS:                                                            

AGE GROUP: 18-19                                                                         
			1   DARIO KIS               18    M ERIE :37.13     

AGE GROUP: 20-24                                                                         
			1   MIKE KERN               22    M ERYM :31.47     

AGE GROUP: 25-29                                                                         
			1   SHAWN WALSH             26    M ERIE :32.51     
			2   LARRY LABOWSKI          29    M CORY :34.76     
			3   KURT MERSHIMER          29    M GROV :35.34     

AGE GROUP: 30-34                                                                         
			1   DAN CONFER              30    M BRFD :31.82     
			2   TIM RYAN                31    M ERIE :38.19     
			    SHANE MCINTYRE          30    M CORY SCR        
 
AGE GROUP: 35-39                                                                         
			1   DAVE CONFER             38    M BRFD :37.25     
			    JEFF CHERESON           39    M ERIE SCR        

AGE GROUP: 40-44                                                                         
			1   CHARLIE DAILEY          42    M ERIE :35.40     
			    RICH ZARGER             40    M CORY SCR        
 
AGE GROUP: 45-49                                                                         
			1   GARY BROTHERSON         45    M ERIE :36.12     
			2   FRED EVANOFF            46    M ERIE :40.75     
			3   GREG TOWER              46    M ERIE :43.84     

AGE GROUP: 50-54                                                                         
			1   GREG BELL               51    M SH   :35.94     
			2   TOM MANN                51    M JMST :36.12     
			3   ANDRE WEISBROD          50    M SEW  :38.93     
			4   TOM ZELEHOSKI           50    M BRFD :45.08     
			    JACK MCINTYRE           53    M CORY SCR        

AGE GROUP: 55-59                                                                         
			1   BILL GOODWIN            57    M SEW  :38.35     
			2   PAT MADDEN              59    M SH   :44.90     
			3   KEN KANTROWICZ          59    M SH   :46.28     
			4   RAY SCHRECKENGOST       56    M ERIE 1:13.28    

AGE GROUP: 60-64                                                                         
			1   RICHARD HUNKLER         64    M CUMB :41.84     
			2   BILL SACHSE             64    M BRFD 1:00.59    

AGE GROUP: 65-69                                                                         
			1   CHET HEARN              67    M ERIE :42.41     
			2   FRANK KUZMA             67    M ERIE :58.80     
			3   JACK CRIBBS             66    M GRBG 1:12.18    
 
AGE GROUP: 70-74                                                                         
			1   JACK CONRY              73    M NKEN :59.17     
			2   GEORGE PLUMBO           70    M NKEN 1:08.91    
 
AGE GROUP: 75-79                                                                         
			1   MORRIS SHRATTER         75    M SH   :46.73     
			2   BILL HOGENMILLER        75    M ERYM :52.45     

AGE GROUP: 80-84                                                                         
			1   EMIL DAESCHNER          82    M ERIE :55.84     

			--------------------
			Ev #9 M/F 200YD INDIVIDUAL MEDLEY
			--------------------
 
                           FEMALE RESULTS:                                                            
 
AGE GROUP: 30-34                                                                         
			1   CAROL IDE               33    F SH   2:45.25    
			    ANNE TILLEY             34    F SH   SCR        
 
AGE GROUP: 35-39                                                                         
			1   JONI VANDERBILT         38    F SH   3:10.68    
			2   RENEE SIMON             36    F ERYM 3:24.68    
			    JUDY BAKER              39    F BRFD SCR        

AGE GROUP: 40-44                                                                         
			1   NANCY GORINSKI          44    F GRBG 2:58.29    
			    LINDA BAKER             42    F BRFD SCR        
 
AGE GROUP: 45-49                                                                         
			1   MARTHA YOUNG            45    F JMST 3:59.49    
			    VICKI DILL              47    F SEW  SCR        
 
AGE GROUP: 60-64                                                                         
			1   ELAINE KUZMA            62    F ERIE 5:46.80    
 
AGE GROUP: 65-69                                                                         
			1   SALLY MARTIN            69    F SH   4:23.91    
 
                          MALE RESULTS:                                                            
 
AGE GROUP: 20-24                                                                         
			1   MIKE KERN               22    M ERYM 3:08.30    

AGE GROUP: 30-34                                                                         
			1   BRIAN EDMISTER          30    M BRFD 2:23.96    
 
AGE GROUP: 35-39                                                                         
			1   MARK KUCHERER           38    M CLFD 2:44.53    

AGE GROUP: 45-49                                                                         
			1   GREG TOWER              46    M ERIE 3:08.06    
			2   DAVID YOUNG             47    M JMST 3:19.20    
 
AGE GROUP: 50-54                                                                         
			1   GREG BELL               51    M SH   2:45.42    
			2   ANDRE WEISBROD          50    M SEW  2:54.56    
			3   MARK BARNHART           53    M GRBG 3:05.02    
			4   KEN FROMKNECHT          50    M BRFD 3:52.89    
 
AGE GROUP: 55-59                                                                         
			1   KEN KANTROWICZ          59    M SH   3:50.23    

AGE GROUP: 65-69                                                                         
			1   JIM LONGNECKER          67    M GROV 3:15.57    
 
AGE GROUP: 70-74                                                                         
			1   BEN PAMULA              70    M ERIE 5:19.39    

			--------------------
			Ev #10 M/F 25YD BUTTERFLY
			--------------------
 
                          FEMALE RESULTS:                                                            

AGE GROUP: 20-24                                                                         
			1   KARI PALLATO            23    F ERIE :13.34     
			2   AUTUMN SMITH            21    F SH   :14.02     

AGE GROUP: 25-29                                                                         
			1   SHAUNA ZUKOWSKI         27    F NKEN :15.01     
			2   DIANE BROSIUS           25    F ERYM :18.77     
			3   LESLIE BRODNICK         25    F SH   :20.39     

AGE GROUP: 30-34                                                                         
			1   WYNNE EVERETT           30    F NKEN :17.83     
 
AGE GROUP: 35-39                                                                         
			1   RENEE SIMON             36    F ERYM :18.33     
			2   MICHELE CHERESON        38    F ERIE :19.00     
 
AGE GROUP: 40-44                                                                         
			1   NANCY GORINSKI          44    F GRBG :16.21     
			2   PATTY BROWN             42    F GROV :18.31     

AGE GROUP: 50-54                                                                         
			1   KATHY SCHRECKENGOST     51    F ERIE :19.99     

AGE GROUP: 55-59                                                                         
			1   JUDY SPAHR              59    F SH   :23.01     
			2   MARTHA WILCOX           55    F BRFD :30.23     
 
AGE GROUP: 60-64                                                                         
			1   SUE WEBER               60    F ERIE :24.75     
 
AGE GROUP: 65-69                                                                         
			1   ALICE SLUSS             68    F NKEN :19.18     
 
                       MALE RESULTS:                                                            

AGE GROUP: 20-24                                                                         
			1   MIKE KELTON             23    M SEW  :11.70     
			2   MIKE KERN               22    M ERYM :13.65     
			    JERRID WATSON           21    M ERIE SCR        

AGE GROUP: 25-29                                                                         
			1   BRAD ZUKOWSKI           28    M NKEN :11.72     
			2   SHAWN WALSH             26    M ERIE :11.73     
 
AGE GROUP: 30-34                                                                         
			1   DAN CONFER              30    M BRFD :11.17     
			2   BRAD SLUSS              32    M NKEN :12.31     

AGE GROUP: 35-39                                                                         
			1   RON JACOBS              36    M SEW  :12.45     
			2   ADAM BARON              37    M GRBG :12.97     
			3   DAVE CONFER             38    M BRFD :13.36     
			    JEFF CHERESON           39    M ERIE SCR        
 
AGE GROUP: 40-44                                                                         
			    CHARLIE DAILEY          42    M ERIE SCR        
			    RICH ZARGER             40    M CORY SCR        
 
AGE GROUP: 45-49                                                                         
			1   FRED EVANOFF            46    M ERIE :16.77     

AGE GROUP: 50-54                                                                         
			1   TOM MANN                51    M JMST :13.50     
 
AGE GROUP: 60-64                                                                         
			1   RICHARD HUNKLER         64    M CUMB :13.84     
			2   PAUL CASTRONOVO         61    M SEW  :15.22     
			3   RAY BUYCE               60    M ERIE :19.72     
			4   WARREN WEBER            61    M ERIE :20.49     
			5   BILL SACHSE             64    M BRFD :21.41     
 
AGE GROUP: 65-69                                                                         
			1   JIM LONGNECKER          67    M GROV :16.83     

AGE GROUP: 70-74                                                                         
			1   CHARLES HAWKINS         70    M GRBG :28.09     

			------------------------------------    
			Ev #11 MIXED 200YD FREESTYLE RELAY    
			------------------------------------    

AGE GROUP: 100+     
			1 ERIE  A                  100   X ERIE  1:55.49
			2 ERYM  A                  100   X ERYM  2:01.46

AGE GROUP: 180+     
			1 ERIE  A                  180   X ERIE  2:11.48

AGE GROUP: 220+     
			1 ERIE  A                  220   X ERIE  2:47.30
			2 ERIE  A                  260   X ERIE  3:30.27

					--------------------
					Ev #12 M/F 500YD FREESTYLE
					--------------------

                     FEMALE RESULTS:                                                            

AGE GROUP: 20-24                                                                         
			1   CHRISTIE CHAPMAN        22    F NKEN 9:08.34    
			2   BECKY WYSOCKI           23    F ERYM 9:47.46    

AGE GROUP: 30-34                                                                         
			1   TRISH RAINES            30    F SH   6:33.54    
 
AGE GROUP: 35-39                                                                         
			1   RENEE SIMON             36    F ERYM 8:03.43    

AGE GROUP: 40-44                                                                         
			1   CHERI RAMBISH           43    F ERIE 8:18.48    

AGE GROUP: 45-49                                                                         
			1   MARTHA YOUNG            45    F JMST 8:59.42    
   			    VICKI DILL              47    F SEW  SCR        

                       MALE RESULTS:                                                            
 
AGE GROUP: 25-29                                                                         
			    KURT MERSHIMER          29    M GROV SCR        

AGE GROUP: 30-34                                                                         
			1   TIM RYAN                31    M ERIE 5:54.30    

AGE GROUP: 35-39                                                                         
			1   RON JACOBS              36    M SEW  6:15.32    
 
AGE GROUP: 45-49                                                                         
			1   GREG TOWER              46    M ERIE 7:03.70    
			2   DAVID YOUNG             47    M JMST 8:02.22    
			    ALAN SILIKER            49    M BRFD SCR        
			    TOM HARALAM             47    M GROV SCR        
 
AGE GROUP: 50-54                                                                         
			1   DALE SIRINEK            54    M SEW  6:50.33    
			2   TOM MANN                51    M JMST 7:43.62    
			3   KEN FROMKNECHT          50    M BRFD 9:07.69    

AGE GROUP: 55-59                                                                         
			1   PETER LAUER             56    M GROV 7:08.44    
			2   BILL GOODWIN            57    M SEW  8:18.73    
			3   PAT MADDEN              59    M SH   9:17.69    

AGE GROUP: 60-64                                                                         
			1   PAUL CASTRONOVO         61    M SEW  7:25.25    
			2   WARREN WEBER            61    M ERIE 10:09.06   
 
AGE GROUP: 65-69                                                                         
			1   CHET HEARN              67    M ERIE 7:46.87    
 
AGE GROUP: 70-74                                                                         
			1   BEN PAMULA              70    M ERIE 12:33.50   

";
print	"<center>",   
        a({-href=>$frpanel},h4('Return')),
	"</center>",
	$q->end_html;
exit;














