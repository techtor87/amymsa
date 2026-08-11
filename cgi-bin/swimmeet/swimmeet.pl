#!/usr/bin/perl 

# swimmeet.pl
# THINGS TO DO IN THIS SCRIPT

use CGI qw(:standard);
$q = new CGI;
$script = 'swimmeet.pl';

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
$meet1at  = 'Sewickley YMCA';  $meet1on = 'Completed Sep. 23';  $meet1due = 'NA';
$meet2at  = 'Corry YMCA';  $meet2on = 'Completed Oct. 7';  $meet2due = 'NA';
$meet3at  = 'Cumberland YMCA';  $meet3on = 'Completed Oct. 21';  $meet3due = 'NA';
$meet4at  = 'Erie (Mercyhurst College NorthEast Pool)';  $meet4on = 'Completed Nov. 4';  $meet4due = 'NA';
$meet5at  = 'Greensburg YMCA';  $meet5on = 'Completed Nov. 18';  $meet5due = 'NA';
$meet6at  = 'Grove City YMCA';  $meet6on = 'Completed Dec. 16';  $meet6due = 'NA';
$meet7at  = 'Meadville Community Center';  $meet7on = 'Completed Jan. 6';  $meet7due = 'NA';
$meet8at  = 'Allegheny Valley YMCA';  $meet8on = 'Completed Jan. 20';  $meet8due = 'NA';
$meet9at  = 'Jamestown YMCA';  $meet9on = '12 noon, Feb. 3';  $meet9due = 'Jan. 25';
$meet10at  = 'Pittsburgh (Alderdice High School)';  $meet10on = '12 noon, Feb. 17';  $meet10due = 'Feb. 8';
$meet11at = 'Hollidaysburg YMCA';  $meet11on = '12 noon, Mar. 3';  $meet11due = 'Feb. 22';
$meetmiat = '1650 Mail-In';  $meetmion = 'Mar. 3';  $meetmidue = 'Mar. 3';
$meet12at = 'Championships at Clarion University';  $meet12on = 'Apr. 6 - 7';  $meet12due = 'Mar. 3';
$meetdone='NA';
$heatsheet="<a href='heatsht.pl' target='body'><b>Heat Sheet (All Events)";

# BEGIN HTML
print
    $q->header(),
    "<body background = $color>",
    $q->start_html(-title=>''),
    $q->center,
    a({-href=>$amymsa},h3('AMYMSA')),
    "<b>2001/2002 Scheduled Swim Meets",
    $q->hr,

    h3('REGIONAL'),
    "<table border align=center width=100%>",
    "<TR><th>Meet at<th>On<th>Entry Due by<th>Link to Meet Results",
    "<TR><th>",$meet1at,"<th>",$meet1on,"<th>",$meetdone,"<th><a href='../finalresults/SEWY2001.pl' target='body'><b>Meet Results",
    "<TR><th>",$meet2at,"<th>",$meet2on,"<th>",$meet2due,"<th><a href='../finalresults/cory2001.pl' target='body'><b>Meet Results", 
    "<TR><th>",$meet3at,"<th>",$meet3on,"<th>",$meet3due,"<th><a href='../finalresults/cumb2001.pl' target='body'><b>Meet Results",
    "<TR><th>",$meet4at,"<th>",$meet4on,"<th>",$meet4due,"<th><a href='../finalresults/erie2001.pl' target='body'><b>Meet Results",
    "<TR><th>",$meet5at,"<th>",$meet5on,"<th>",$meet5due,"<th><a href='../finalresults/grbg2001.pl' target='body'><b>Meet Results",
    "<TR><th>",$meet6at,"<th>",$meet6on,"<th>",$meet6due,"<th><a href='../finalresults/grov2001.pl' target='body'><b>Meet Results",
    "<TR><th>",$meet7at,"<th>",$meet7on,"<th>",$meet7due,"<th><a href='../finalresults/mead2002.pl' target='body'><b>Meet Results",
    "<TR><th>",$meet8at,"<th>",$meet8on,"<th>",$meet8due,"<th><a href='../finalresults/avy2002.pl'  target='body'><b>Meet Results",
    "<TR><th>",$meet9at,"<th>",$meet9on,"<th>",$meetdone,"<th><a href='../finalresults/jmst2002.pl'  target='body'><b>Meet Results",
    "<TR><th>",$meet10at,"<th>",$meet10on,"<th>",$meetdone,"<th><a href='../finalresults/shy2002.pl'  target='body'><b>Meet Results",
    "<TR><th>",$meet11at,"<th>",$meet11on,"<th>",$meetdone,"<th><a href='../finalresults/hlbg2002.pl'  target='body'><b>Meet Results",
    "<TR><th>",$meetmiat,"<th>",$meetmion,"<th>",$meetdone,"<th><a href='../finalresults/mile2002.pl'  target='body'><b>Meet Results",
    "<TR><th>",$meet12at,"<th>",$meet12on,"<th>",$meetdone,"<th><a href='../finalresults/Champ2002.pl'  target='body'><b>Meet Results",
    "</table>",
    "YMCA Masters Nationals will be held in Fort Lauderdale, FL Apr 18-21, 2002 ",
    br,br,
    "Today's date is : ",$date,
    br,br,
    $q->hr,
    a({-href=>$amymsa},h3('AMYMSA')),
    $q->end_html;
exit;




















































