#!/usr/bin/perl
# envhtml.pl
# Show environment variables
# written by Greg Speed for Speedsoft, 8/13/96

print "Content-type:text/html\n\n";

print "<html><head><title>ENV Variables</title></head>
<body bgcolor=\"#ffffff\" text=\"#000000\">
<h1>ENV Variables</h1><hr>
Environment Variables [ENV]<P>\n";

foreach $ele (keys (%ENV)) {
	print "[$ele]\t$ENV{$ele}<BR>\n";
}

print "</body></html>";
exit;

