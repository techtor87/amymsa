#!/usr/bin/perl 

# swimmeet02.pl
# THINGS TO DO IN THIS SCRIPT

use CGI qw(:standard);
$q = new CGI;
$script = 'swimmeet02.pl';

# BEGIN PERL
@scalar = split(/\s+/,scalar(localtime));
$date = @scalar[0].' '.@scalar[1].' '.@scalar[2].' '.@scalar[4];


# INITIALIZE HTML VARIABLES
header:
$amymsa = '../../AMYMSA-info.html';
$color = '../../water.jpg';
$form_a = 'aform.pl';
$form_b = 'bform.pl';
$form_i = 'iform.pl';
$form_r = 'rform.pl';
$meet1at  = 'Sewickley YMCA';   $meet1on = 'Sep. 15';  $meet1due = 'Sept. 6';
$meet2at  = 'Butler YMCA';       $meet2on = 'Oct. 6';   $meet2due = 'Sept. 27';
$meet3at  = 'Cumberland YMCA';  $meet3on = 'Oct. 20';  $meet3due = 'Oct. 11';
$meet4at  = 'Erie ';            $meet4on = 'Nov. 10';   $meet4due = 'Nov. 1';
$meet5at  = 'Greensburg YMCA';  $meet5on = 'Nov. 24';  $meet5due = 'Nov. 15';
$meet6at  = 'Grove City YMCA';  $meet6on = 'Dec. 8';  $meet6due = 'Nov. 29';
$meet7at  = 'Meadville';  $meet7on = 'Jan. 5';   $meet7due = 'Dec. 27';
$meet8at  = 'Allegheny Valley YMCA';       $meet8on = 'Jan. 19';  $meet8due = 'Jan 10';
$meet9at  = 'Jamestown YMCA';              $meet9on = 'Feb. 2';    $meet9due = 'Jan. 24';
$meet10at  = 'Uniontown';                 $meet10on = 'Feb. 16';  $meet10due = 'Jan. 31';
$meet11at = 'Hollidaysburg YMCA';          $meet11on = 'Mar. 2';  $meet11due = 'Feb. 21';
$meetmiat = '1650 Mail-In';                $meetmion = 'Mar. 3';  $meetmidue = 'Mar. 3';
$meet12at = 'Championships at Clarion University';  $meet12on = 'Apr. 5 - 6';  $meet12due = 'Mar. 2';
$Sewy2002="<a href='../finalresults/sewy2002.pl' target='body'><b>Results";
$Butl2002="<a href='../finalresults/butl2002.pl' target='body'><b>Results";
$Cumb2002="<a href='../finalresults/cumb2002.pl' target='body'><b>Results";
$Erie2002="<a href='../finalresults/erie2002.pl' target='body'><b>Results";
$Grbg2002="<a href='../../grbg02a.html' target='body'><b>Results";
$GCY2002="<a href='../finalresults/Grov2002.pl' target='body'><b>Results";
$Mead2003="<a href='../finalresults/Mead2003.pl' target='body'><b>Results";
$AVY2003="<a href='../finalresults/avy2003.pl' target='body'><b>Results";
$Jmst2003="<a href='../finalresults/jmst2003.pl' target='body'><b>Results";
$Unio2003="<a href='../finalresults/unio2003.pl' target='body'><b>Results";
$Hlbg2003="<a href='../finalresults/hlbg2003.pl' target='body'><b>Results";
$Champ2003="<a href='../finalresults/Champ2003.pl' target='body'><b>Results";
$Mail2003="<a href='../finalresults/mail2003.pl' target='body'><b>Results";
$meetdone='NA';
$heatsheet="<a href='../../Heatsht.html' target='body'><b>Heat Sheet";


# BEGIN HTML
print
    $q->header(),
    "<body background = $color>",
    $q->start_html(-title=>''),
    $q->center,
    a({-href=>$amymsa},h3('AMYMSA')),
    "<b>2002/2003 Scheduled Swim Meets",
    $q->hr,

    h3('REGIONAL'),
    "<table border align=center width=100%>",
    "<TR><th>Meet at<th>On<th>Entry Due by<th>Schedule - Warmup Time",
    "<TR><th>",$meet1at,"<th>",$meet1on,"<th>","NA<th>",$Sewy2002,
    "<TR><th>",$meet2at,"<th>",$meet2on,"<th>","NA<th>",$Butl2002, 
    "<TR><th>",$meet3at,"<th>",$meet3on,"<th>","NA<th>",$Cumb2002,
    "<TR><th>",$meet4at,"<th>",$meet4on,"<th>","NA<th>",$Erie2002,
    "<TR><th>",$meet5at,"<th>",$meet5on,"<th>","NA<th>",$Grbg2002,
    "<TR><th>",$meet6at,"<th>",$meet6on,"<th>","NA<th>",$GCY2002,
    "<TR><th>",$meet7at,"<th>",$meet7on,"<th>","NA<th>",$Mead2003,
    "<TR><th>",$meet8at,"<th>",$meet8on,"<th>","NA<th>",$AVY2003,
    "<TR><th>",$meet9at,"<th>",$meet9on,"<th>","NA<th>",$Jmst2003,
    "<TR><th>",$meet10at,"<th>",$meet10on,"<th>","NA<th>",$Unio2003,
    "<TR><th>",$meet11at,"<th>",$meet11on,"<th>","NA<th>",$Hlbg2003,
    "<TR><th>",$meetmiat,"<th>",$meetmion,"<th>","NA<th>",$Mail2003,
    "<TR><th>",$meet12at,"<th>",$meet12on,"<th>","NA<th>",$Champ2003,
    "</table>",
    br,br,
    "<table border align=center width=100%>",
"<TR><th>SCHEDULE A EVENTS		<th>SCHEDULE B EVENTS",
"<TR><th>200 Medley Relay		<th>200 Free Relay",
"<TR><th>100 Free				<th>100 IM",		
"<TR><th>200 Fly				 <th>200 Breast",	                		
"<TR><th>25 Back				 <th>50 Fly",	                   
"<TR><th>100 Breast			    <th>100 Back",			               	
"<TR><th>50 Free				<th>25 Free",			                
"<TR><th>200 Back				<th>100 Fly",			                 	
"<TR><th>50 Breast			    <th>50 Back",			                		
"<TR><th>200 IM				    <th>200 Free",			                
"<TR><th>25 Fly				    <th>25 Breast",		                			
"<TR><th>Mixed Free Relay		<th>Mixed medley Relay",	                  
"<TR><th>500 Free				<th>400 IM",			                  
    "</table>",
    br,br,
    "Today's date is : ",$date,
    br,br,
    $q->end_html;
exit;




















































