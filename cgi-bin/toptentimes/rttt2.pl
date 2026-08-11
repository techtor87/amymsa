#!/usr/bin/perlml 
# Had to add "ml" to the end of the above line to make it work again 1/29/2025
# rttt2.pl
# Create 25 Sept. 1999 : Revised 
# [Relay Top Ten Times]
# DISPLAY THE RELAY TOP TEN TIMES FOR MEN, WOMEN, AND MIXED

use CGI qw(:standard);
$q = new CGI;

$script = 'rttt2.pl';

# HTML VARIABLES
header:
$title = ''; # BE SURE TO CHANGE THIS LINE
$amymsa = '../../AMYMSA-info.html';
$color = '../../water.jpg';
@category = ('Men','Women','Mixed','All');
@events = ('200 free.relay','200 medley.relay','All');
@age = ('72-99','100-139','140-179','180-219','220-259',
        '260-299','300-339','All');
@fil1=('M-','F-','X-');
@fil2=('FR.','MR.');
@fil3=('072','100','140','180','220','260','300');

# save the input variables
$event  = $q->param('event');
$gender = $q->param('cat');
$agein  = $q->param('age');

# determine the file(s) to be retrieved

   # 1st ==> gender categories ==========================
   #         (Default = All)
$i=0;
$i2=$#category;
$c0=-1;
$cend=$i2;
until($i > $i2)
  {if ($gender eq $category[$i]) { $c0=$i;$cend=$i;}
   $i+=1;
  }
  if ($c0 == $i2) { $c0=0;$cend=$i2-1;}


   # 2st ==> event categories ===========================
   #         (Default = All)
$i=0;
$i2=$#events;
$e0=-1;$eend=$i2;
until($i > $i2)
  {if ($event eq $events[$i]) { $e0=$i;$eend=$i;}
   $i+=1;
  }
  if ($e0 == $i2) { $e0=0;$eend=$i2-1;}
       

   # 3rd ==> age categories ===========================
   #         (Default = All)
$i=0;
$i2=$#age;
$a0=-1;$aend=$i2;
until($i > $i2)
  {if ($agein eq $age[$i]) { $a0=$i;$aend=$i;}
   $i+=1;
  }
  if ($a0 == $i2) { $a0=0;$aend=$i2-1;}
       


# BEGIN HTML
print	$q->header(),
	"<body background = $color>",
	$q->start_html(-title=>$title),
	$q->center,
        a({-href=>$amymsa},h3('AMYMSA')),
        h3('Relay Top Ten Times'),
        hr;


if ($c0 != -1 and $e0!= -1 and $a0 != -1)
{

  $c1=$c0;
  until ($c1 > $cend)
  { $e1=$e0;
   until ($e1 > $eend)
   { $a1=$a0;
    until($a1 > $aend)
    {$filename='tttr/'.$fil1[$c1].$fil2[$e1].$fil3[$a1];
    # print ($filename);
     @relays = ();
 #    if ($c1 == -2) 
     if(-e $filename)
        { open(FILE, "<$filename");
          while(!eof (FILE)){push(@relays, $qq = new CGI (FILE));}
          close(FILE);

          print   h4($category[$c1]." ".$events[$e1]." Total Age: ".$age[$a1]);

          print "<table width=100% >";
          print "<TR><td><b>",
                   "<td><b>By ",
                   "<td><b>Of ",
                   "<td><b>And ",
                   "<td><b>And ",
                   "<td><b>And ",
                   "<td align=center><b>Total age ",
                   "<td><b>On ",
                   "<td><b>At ",
                   "<td><b>Time of";
          $i=1;
          foreach $swimmer(@relays)
             {print "<TR><td align=center><b>",$i;
              print "<td><b>",$swimmer->param("tname");
              print "<td><b>",$swimmer->param("fn1")." ".$swimmer->param("ln1"),
                    "<td><b>",$swimmer->param("fn2")." ".$swimmer->param("ln2"),
                    "<td><b>",$swimmer->param("fn3")." ".$swimmer->param("ln3"),
                    "<td><b>",$swimmer->param("fn4")." ".$swimmer->param("ln4"),
                    "<td align=center><b>",$swimmer->param("tage"),
                    "<td><b>",$swimmer->param("date"),
                    "<td><b>",$swimmer->param("pname"),
                    "<td><b>",$swimmer->param("time");
                    $i+=1;
              }
          print   "</table>",hr;
          }
   #skipblock:
   $a1+=1;
   }
   $e1+=1;
}
   $c1+=1;
}
}
print h2("SPECIAL NOTE: Top Ten results listed within this utility are as of April 6, 2019<P>");
print h2("The top ten is being tracked manually while we work on compiling the results for this page.<P>");
print h2("Select an event, a Gender, and Age bracket before submitting");
print   $q->start_form(-action=>$script,-method=>"post"),    
	"<table>",
        "<TR><td>",
              $q->popup_menu(-name=>"event",-value=>\@events,-default=>"Event"),
            "<td>",
              radio_group(-name=>"cat",-value=>\@category),
            "<td>",
              $q->popup_menu(-name=>"age",-value=>\@age,-default=>"Age"),

	"</table>",
        $q->submit(-type=>"Submit",
                  -value=>"Submit"),
        $q->end_form,
        a({-href=>$amymsa},h3("AMYMSA")),
	$q->end_html;
exit;

