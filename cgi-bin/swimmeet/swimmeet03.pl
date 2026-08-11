#!/usr/bin/perl 

# swimmeet03.pl
# THINGS TO DO IN THIS SCRIPT

use CGI qw(:standard);
$q = new CGI;
$script = 'swimmeet03.pl';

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
$meet1at  = 'Sewickley YMCA';                            $meet1on =  'Sep. 14';  $meet1due =  'Sept. 5';
$meet2at  = 'Jamestown (Southwestern Elementary School)';$meet2on =  'Oct. 5';   $meet2due =  'Sept. 26';
$meet3at  = 'Cumberland YMCA';                           $meet3on =  'Oct. 19';  $meet3due =  'Oct. 10';
$meet4at  = 'Erie (Fairview High School)';               $meet4on =  'Nov. 2';   $meet4due =  'Oct. 24';
$meet5at  = 'Greensburg YMCA';                           $meet5on =  'Nov. 23';  $meet5due =  'Nov. 14';
$meet6at  = 'Meadville (Allegheny College)';             $meet6on =  'Dec. 14';  $meet6due =  'Nov. 28';
$meet7at  = 'Grove City YMCA';                           $meet7on =  'Jan. 4';   $meet7due =  'Dec. 26';
$meet8at  = 'Allegheny Valley YMCA';                     $meet8on =  'Jan. 18';  $meet8due =  'Jan 9';
$meet9at  = 'Meadville (Allegheny College)';             $meet9on =  'Feb. 8';   $meet9due =  'Jan. 30';
$meet10at  = 'Uniontown YMCA';                           $meet10on = 'Feb. 22';  $meet10due = 'Feb. 13';
$meet11at = 'Hollidaysburg (Penn State Altoona)';         $meet11on = 'Mar. 6 (SATURDAY!)';$meet11due = 'Feb. 26';
$meetmiat = '1650 Mail-In';                              $meetmion = 'All Season';   $meetmidue = 'Mar. 6';
$meet12at = 'Championships at Clarion University';       $meet12on = 'Apr. 3 - 4';$meet12due ='Mar. 8';
$Sewy2003="<a href='../../Results/S2003-2004/SewySep03.html' target='body'><b>Results";
# $Butl2002="<a href='../finalresults/butl2002.pl' target='body'><b>Results";
$Jmst2003="<a href='../../Results/S2003-2004/JmstOct03.html' target='body'><b>Results";
$Cumb2003="<a href='../../Results/S2003-2004/CumbOct03.html' target='body'><b>Results";
$Erie2003="<a href='../../Results/S2003-2004/ErieNov03.html' target='body'><b>Results";
$Grbg2003="<a href='../../Results/S2003-2004/GrbgNov03.html' target='body'><b>Results";
$GCY2004="<a href='../../Results/S2003-2004/GrovJan04.html' target='body'><b>Results";
$Mead2003="<a href='../../Results/S2003-2004/MeadDec03.html' target='body'><b>Results";
$AVY2004="<a href='../../Results/S2003-2004/AvyJan04.html' target='body'><b>Results";
$Mead2004="<a href='../../Results/S2003-2004/MeadFeb04.html' target='body'><b>Results";
$Unio2004="<a href='../../Results/S2003-2004/UnioFeb04.html' target='body'><b>Results";
$Holl2004="<a href='../../Results/S2003-2004/HlbgMar04.html' target='body'><b>Results";
$Champ2004="<a href='../../Results/S2003-2004/Champ2004.html' target='body'><b>Results";
$Mail2004="<a href='../../Results/S2003-2004/MailMile04.html' target='body'><b>Results";
$meetdone='NA';
$heatsheet="<a href='../../Heatsht.html' target='body'><b>Heat Sheet";


# BEGIN HTML
print
    $q->header(),
    "<body background = $color>",
    $q->start_html(-title=>''),
    $q->center,
    a({-href=>$amymsa},h3('AMYMSA')),
    "<b>2003/2004 Scheduled Swim Meets",
    $q->hr,

    h3('REGIONAL'),
    "<table border align=center width=100%>",
    "<TR><th>Meet at<th>On<th>Entry Due by<th>Schedule - Warmup Time",
    "<TR><th>",$meet1at,"<th>",$meet1on,"<th>N/A<th>",$Sewy2003,
    "<TR><th>",$meet2at,"<th>",$meet2on,"<th>N/A<th>",$Jmst2003, 
    "<TR><th>",$meet3at,"<th>",$meet3on,"<th>N/A<th>",$Cumb2003,
    "<TR><th>",$meet4at,"<th>",$meet4on,"<th>N/A<th>",$Erie2003,
    "<TR><th>",$meet5at,"<th>",$meet5on,"<th>N/A<th>",$Grbg2003,
    "<TR><th>",$meet6at,"<th>",$meet6on,"<th>N/A<th>",$Mead2003,
    "<TR><th>",$meet7at,"<th>",$meet7on,"<th>N/A<th>",$GCY2004,
    "<TR><th>",$meet8at,"<th>",$meet8on,"<th>N/A<th>",$AVY2004,
    "<TR><th>",$meet9at,"<th>",$meet9on,"<th>N/A<th>",$Mead2004,
    "<TR><th>",$meet10at,"<th>",$meet10on,"<th>N/A<th>",$Unio2004,
    "<TR><th>",$meet11at,"<th>",$meet11on,"<th>N/A<th>",$Holl2004,
    "<TR><th>",$meetmiat,"<th>",$meetmion,"<th>N/A<th>",$Mail2004,
    "<TR><th>",$meet12at,"<th>",$meet12on,"<th>N/A<th>",$Champ2004,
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




















































