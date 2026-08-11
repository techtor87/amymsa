#!/usr/local/bin/perl

# fyi.pl
# this is where we maintain news worthy events 
# 

use CGI qw(:standard);
$q = new CGI;

# HTML VARIABLES
$color = '../gifiles/green.gif';
$title = 'Amymsa News Release';
$amymsa = 'amymsa.pl';

# BEGIN HTML
print	$q->header(),
	"<body background = $color>",
	$q->start_html(-title=>$title),
	"<center>",
        a({-href=>$amymsa},h3('AMYMSA')),
	"</center>",
        hr;     
print pre,b,"<left>

	Welcome to the Allegheny Mountain YMCA/YWCA Master's Swimming Association
	(AMYMSA) web site.


            1) Iron Person entries must be postmarked no later than 1 working day
               after the Hollidaysburg meet (postmark by Monday, March 5). Entries
               should be sent to:
               Greg Bell 
               630 Interstate Parkway
               Bradford, PA 16701
            
            2) Marathon Meet entries go to:
               Wynne Everett
               1616 Parkway Ave.
               Natrona Heights, PA 15065

            3) For this season, 1650 Mail-in Meet entries are due in early March
               (3/5/01).  If you complete your swim, send the entry to:
                Steve Love
                25 Buena Vista Dr.
                Delmont, PA 15626
                (724)327-8132
            
            4) Several pages have been updated (Top-10 Records, Hollidaysburg
               Meet Results, etc.)  New pages have been added to simplify your
               search to see what relays and individual swims have broken into
               the Top-10 lists.  The only thing left to update this year is the
               1650 Mail in meet.  Times that have already been submitted and
               received by 3/3/01 are already included in the Top-10 lists, as 
               appropriate.

            5) Championship Meet Schedule:
              SATURDAY, March 31st:      
              9:00 - 9:45 AM      WARM-UPS
              9:00 - 9:45 AM      Check-in 1000 Freestyle           
              10:00 AM	          1000 Freestyle              
              12:00 - 12:50PM	  WARM-UPS                                
              1:00 PM		  Schedule B Events                            
              7:00 PM             Banquet (Clarion Holiday Inn)       
                                  Team Rep meeting after banquet
              
              SUNDAY, April 1:
              9:00 - 9:45 AM      WARM-UPS
              9:00 - 9:45 AM      Check-in 500 Freestyle
              10:00 AM	          500 Freestyle
              11:30 - 11:50AM     WARM-UPS
              12:00 Noon          Schedule A Events
              End of meet         Divisional awards given out to Teams


This site was developed by Geno/Paul Castronovo, a member of the Sewickley
Master Swim Team and Secretary of the AMYMSA organization, and is currently
maintained by Steve Love, a member of the Greensburg Team.  This site is 
powered by Perl scripts.
For suggestion, comments and/or constructive critique, Please email either of us
at genocastronovo\@home.com or loveds\@westinghouse.com, respectively

";
print	"<center>",   
        a({-href=>$amymsa},h3('AMYMSA')),
	"</center>",
	$q->end_html;
exit;
