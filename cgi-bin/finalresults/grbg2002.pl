#!/usr/bin/perl

# grbg2002.pl
# Template for final results
#
#<FONT size='2' COLOR='#000000'>

use CGI qw(:standard);
$q = new CGI;
$script = 'grbg2002.pl';

# HTML VARIABLES
$color = '../../water.jpg';
$title = 'Erie YMCA';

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
        ";
print	hr,
        br,
	$q->end_html;
exit;
