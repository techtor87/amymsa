#!/usr/local/bin/perl

# frpanel.pl
# Final Result Panel : display static results : Temporary mode only 
# 

use CGI qw(:standard);
$q = new CGI;


# HTML VARIABLES
$color = '../../gifiles/green.gif';
$title = 'Final Results Selection Panel'; # BE SURE TO CHANGE THIS LINE
$amymsa = '../amymsa.pl';
$amymsa = '../../AMYMSA-info.html';
$color = '../../water.jpg';

# BEGIN HTML
print	$q->header(),
	"<body background = $color>",
	$q->start_html(-title=>$title),
	$q->center,
        a({-href=>$amymsa},h3('AMYMSA')),
        hr,     
	"<table>",
        "<TR><th>Final 2000-2001 Swim Meet Results",
        "<TR><th>", 
	"<TR><th><a href='sewy2000.pl'><b>Sewickley",
	"<TR><th><a href='jmst2000.pl'><b>Jamestown",
	"<TR><th><a href='cumb2000.pl'><b>Cumberland",
	"<TR><th><a href='erie2000.pl'><b>Erie",
	"<TR><th><!a href='grbg2000.pl'><b>Greensburg",
	"<TR><th><!a href='sru2000.pl'><b>Greensburg (Relocated from Franklin)",
	"<TR><th><!a href='mdvl2000.pl'><b>Meadville",
	"<TR><th><!a href='lv2000.pl'><b>Ligonier Valley",
	"<TR><th><!a href='bdfd2000.pl'><b>Bradford",
	"<TR><th><!a href='mail2000.pl'><b>Mail In - 1650 Freestyle",
	"<TR><th><!a href='shy2000.pl'><b>South Hills (at Carnegie Mellon U)",
	"<TR><th><!a href='hlbg2000.pl'><b>Holidaysburg",
	"<TR><th><!a href='cu2000.pl'><b>Regional Championship",
	"</table>",
        hr,
	"<table>",
        "<TR><th>Final 1999-2000 Swim Meet Results",
        "<TR><th>", 
	"<TR><th><a href='sewy.pl'><b>Sewickley",
	"<TR><th><a href='jmst.pl'><b>Jamestown",
	"<TR><th><a href='cumb.pl'><b>Cumberland",
	"<TR><th><a href='erie.pl'><b>Erie",
	"<TR><th><a href='grbg.pl'><b>Greensburg",
	"<TR><th><a href='sru.pl'><b>Franklin",
	"<TR><th><a href='mdvl.pl'><b>Meadville",
	"<TR><th><a href='lv.pl'><b>Ligonier Valley",
	"<TR><th><a href='bdfd.pl'><b>Bradford",
	"<TR><th><a href='mail_in.pl'><b>Mail In - 1650 Freestyle",
	"<TR><th><a href='shy.pl'><b>Tree (U of Pittsburgh)",
	"<TR><th><a href='hlbg.pl'><b>Holidaysburg",
	"<TR><th><a href='cu.pl'><b>Regional Championship",
	"</table>",
        hr,
        a({-href=>$amymsa},h3('AMYMSA')),br,br,
	"This page is under construction",
	$q->end_html;
exit;








