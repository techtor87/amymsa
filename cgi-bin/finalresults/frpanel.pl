#!/usr/bin/perl

# frpanel.pl
# Final Result Panel : display static results : Temporary mode only 
# 

use CGI qw(:standard);
$q = new CGI;
$script = 'frpanel.pl';
# HTML VARIABLES
$color = '../../water.jpg';
$title = 'Final Results Selection Panel'; # BE SURE TO CHANGE THIS LINE
$amymsa = '../amymsa.pl';

# BEGIN HTML
print	$q->header(),
	"<body background=$color>",
	$q->start_html(-title=>$title),
	$q->center,
        a({-href=>$amymsa},h3('AMYMSA')),
        hr,     
	"<table>",
        "<tr><th>Final 2000-2001 Swim Meet Results",
        "<tr><th>", 
	"<tr><th><a href=sewy2000.pl><b>Sewickley",
	"<tr><th><a href=jmst2000.pl><b>Jamestown",
	"<tr><th><a href=cumb2000.pl><b>Cumberland",
	"<tr><th><a href=erie2000.pl><b>Erie",
	"<tr><th><a href=grbg2000.pl><b>Greensburg",
	"<tr><th><a href=test2.pl><b>            (Splits for Greensburg Above)",
	"<tr><th><a href=grbh2000.pl><b>Greensburg (Relocated from Franklin)",
	"<tr><th><a href=mdvl2001.pl><b>Meadville",
	"<TR><th><a href='lv2000.pl'><b>Ligonier Valley",
	"<TR><th><a href='brad2000.pl'><b>Bradford",
	"<TR><th><a href='shy2000.pl'><b>South Hills (at Carnegie Mellon U)",
	"<TR><th><a href='hlbg2000.pl'><b>Holidaysburg",
	"<TR><th><a href='mi2000.pl'><b>Mail In - 1650 Freestyle",
	"<TR><th><a href='cu2000.pl'><b>Regional Championship",
	"<TR><th><a href='cu2000b.pl'><b>        (Regional Championship with splits)",
	"<TR><th><a href='natl2001.pl'><b>YMCA National Masters Swimming Championships (785KB file)",
	"</table>",
        hr,
	"<table>",
        "<tr><th>Final 1999-2000 Swim Meet Results",
        "<tr><th>", 
	"<tr><th><a href=sewy.pl><b>Sewickley",
	"<tr><th><a href=jmst.pl><b>Jamestown",
	"<tr><th><a href=cumb.pl><b>Cumberland",
	"<tr><th><a href=erie.pl><b>Erie",
	"<tr><th><a href=grbg.pl><b>Greensburg",
	"<tr><th><a href=sru.pl><b>Franklin",
	"<tr><th><a href=mdvl.pl><b>Meadville",
	"<tr><th><a href=lv.pl><b>Ligonier Valley",
	"<tr><th><a href=bdfd.pl><b>Bradford",
	"<tr><th><a href=mail_in.pl><b>Mail In - 1650 Freestyle",
	"<tr><th><a href=shy.pl><b>Tree (U of Pittsburgh)",
	"<tr><th><a href=hlbg.pl><b>Holidaysburg",
	"<tr><th><a href=cu.pl><b>Regional Championship",
	"</table>",
        hr,
	$q->end_html;
#        a({-href=>$amymsa},h3('AMYMSA')),br,br,
#	"This page is under construction",
exit;

