#!/usr/bin/perlml 
# Had to add "ml" to the end of the above line to make it work again 1/29/2025
# ittt4.pl
# Created 25 Sept. 1999 : Revised 2 Feb 2001
# [Individual Top Ten Times]
# DISPLAY THE Individual TOP TEN TIMES FOR MEN, WOMEN

use CGI qw(:standard);
$q = new CGI;

$script = 'ittt4.pl';

        # HTML VARIABLES   header:
$title = 'AMYMSA Top-10 Times'; # BE SURE TO CHANGE THIS LINE
$amymsa = '../../AMYMSA-info.html';
$color = '../../water.jpg';

        # FORM VARIABLES
        # define the choices which will be given TO the user
@category = ('Men','Women','Both');
@course = ('Yards','Meters');
@distance=('25','50','100*','200*','400**','500#','1000#','1650#','All');
@strokes = ('Backstroke','Breaststroke','Butterfly','Freestyle','Individual Medley','All Events');
@age = ('18-19','20-24','25-29','30-34','35-39',
        '40-44','45-49','50-54','55-59',
        '60-64','65-69','70-74','75-79','80-84',
        '85-89','90-94','95-99','All Agegroups');

        #  define the arrays TO be used TO CREATE the filenames TO be retrieved
        #  the distance ARRAY has dual subscripts TO provide a dependency ON the
        #  stroke being used
@strokedist=( '25', '50','100','200');
@freedist  =( '25', '50','100','200','500','1000','1650');
@imdist    =('100','200','400');
@distancelist=('25','50','100','200','400','500','1000','1650');
@fil2=('Back.','Brst.','Fly.','Free.','IM.');
@fil3=('M','F');
@fil4=('18','20','25','30','35','40','45','50','55','60','65','70','75','80','85','90','95');

# save the INPUT variables
$gender = $q->param('cat');
$stroke = $q->param('strok');
$dist   = $q->param('distanc');
$agein  = $q->param('age');
$unitl  = $q->param('units');

# determine the file(s) TO be retrieved
   # 0th ==> Course categories (SCY or SCM) ==========================
$ix=0;
$i2x=$#course;
$u0=-1;
$uend=$i2x;
until($ix > $i2x)
  {if ($unitl eq $course[$i]) { $u0=$ix;$uend=$i;}
   $ix+=1;
  }
  if ($u0 == $i2x) { $u0=0;$uend=$i2x-1;}


   # 1st ==> gender categories ==========================
$i=0;
$i2=$#category;
$c0=-1;
$cend=$i2;
until($i > $i2)
  {if ($gender eq $category[$i]) { $c0=$i;$cend=$i;}
   $i+=1;
  }
  if ($c0 == $i2) { $c0=0;$cend=$i2-1;}

   # 2nd ==> stroke categories ===========================
$i=0;
$i2=$#strokes;
$s0=-1;$eend=$i2;
until($i > $i2)
  {if ($stroke eq $strokes[$i]) { $s0=$i;$send=$i;}
   $i+=1;
  }
  if ($s0 == $i2) { $s0=0;$send=$i2-1;}

   # 3rd ==> distance categories ===========================
$i=0;
$i2=$#distance;
$d0=-1;$eend=$i2;
until($i > $i2)
  {if ($dist eq $distance[$i]) { $d0=$i;$dend=$i;}
   $i+=1;
  }
  if ($d0 == $i2) { $d0=-2;}


   # 4th ==> age categories ===========================
$i=0;
$i2=$#age;
$a0=-1;$aend=$i2;
until($i > $i2)
  {if ($agein eq $age[$i]) { $a0=$i;$aend=$i;}
   $i+=1;
  }
  if ($a0 == $i2) { $a0=0;$aend=$i2-1;}


$count=0;
# BEGIN HTML
print   $q->header(),
    "<body background = $color>",
    $q->start_html(-title=>$title),
    $q->center,
        a({-href=>$amymsa},h3('AMYMSA')),
        h3('AMYMSA Individual Top-Ten Times'),
        hr;


if ($c0 != -1 and $s0!= -1 and $a0 != -1)
{

  $c1=$c0;
  until ($c1 > $cend)
  { #Begin LOOP FOR each gender selected  (M/W/B)
     $a1=$a0;
    until($a1 > $aend)
    { #Begin LOOP FOR each age group selected
      $e1=$s0;
      until ($e1 > $send)
      { #Begin LOOP FOR each Stroke selected
         #  SET UP an ARRAY FOR the distances applicable TO this stroke
         @fil1=();
         if ( $e1 >= 0 and $e1<=2 ) {@fil1=@strokedist;}
         if ( $e1 == 3 )            {@fil1=@freedist;}
         if ( $e1 == 4 )            {@fil1=@imdist;}
         $lastdist=$#fil1;
         $thisdist=0;
         $foundit=0;
         until($thisdist>$lastdist)
         { # Begin LOOP FOR each applicable distance FOR this stroke
           $select=-1;
           if ($d0 < 0 )
              {$select=$thisdist;}
           else
              {if ($fil1[$thisdist] eq $distancelist[$d0])
                   {$select=$thisdist}
               }
           if ($select >= 0)
             {# The filename components should be good, Now TO see IF the file is there...
               if ($u0 == 0)
                 { $filename='ttti/'.$fil1[$select].$fil2[$e1].$fil3[$c1].$fil4[$a1];}
               else
                  { $filename='ttti/'.$fil1[$select].'M'.$fil2[$e1].$fil3[$c1].$fil4[$a1];}
               print ($filename);
              # print ($course(0));
              # print ($course(1));
               print ($u0);
               print ($ix);print ($i2x);
               @swimmers = ();
####### debug #########
               $count += 1;
####### debug #########
               if ($count > 1000) {exit;}
               if ($age[$a1] >= 20)
                  { $ax2 =  $age[$a1] + 1;}
               else
                  { $ax2 = 19;}
               if ($u0 == 0)
                  {print   h4($category[$c1]."\'s ".$fil1[$select]." Yards ".$strokes[$e1]." Age Group: ".$age[$a1]);}
               else
                  {print   h4($category[$c1]."\'s ".$fil1[$select]." Meters ".$strokes[$e1]." Age Group: ".$age[$a1]);}
               if (-e $filename)
                  { #Generate a table OF the file contents
                    open(FILE, "<$filename");
                    while(!eof (FILE)){push(@swimmers, $qq = new CGI (FILE));}
                    close(FILE);


                    print   "<table width=100%>";
                    print "<TR><td><b>",
                              "<td align=left><b>Name                            ",
                              "<td align=left><b>Swam for ",
                              "<td align=center><b>On ",
                              "<td align=center><b>At ",
                              "<td align=center><b>With a TIME of";
                    $i=0;
                    foreach $swimmer(@swimmers)
                       {print "<TR><td align=center><b>",++$i;
                        $lastime = $swimmer->param('time');
                        print "<td align=left><b>",$swimmer->param('ln1').", ".$swimmer->param('fn1'),
                              "<td align=left><b>",$swimmer->param('tname'),
                              "<td align=center><b>",$swimmer->param('date'),
                              "<td align=center><b>",$swimmer->param('pname'),
                              "<td align=center><b>",$swimmer->param('time');
                        }
                  skipblock:
                  print   "</table>",
                          hr,
                  #The table is finished, check FOR the NEXT file
                  }
               else
                  { # You didn't find a file
                    print (" File not found - or - No data available for this Gender, Age, Event.",hr);
                 }
           # END IF the IF statement where the filename is GOOD
           }
         $thisdist += 1;
         }
       $e1+=1;
        }
      $a1+=1;
       }
   $c1+=1;
    }
}
print h2("SPECIAL NOTE: Top Ten results listed within this utility are as of March 25, 2025.<P>");
#print h2("The top ten is being tracked manually while we work on compiling the results for this page.<P>");
print h2("Select a Stroke,Distance, Gender, and Age bracket before submitting.<P>");
print ("   Applicable Distances for Backstroke, Breaststroke, and Butterfly Events are 25, 50, 100, and 200.<P>");
print ("*  Applicable Distances for Freestyle Events are 25, 50,100, 200, 500, 1000, and 1650.<P>");
print ("** Applicable Distances for Individual Medley Events 100, 200, and 400.<P>");
print   $q->start_form(-action=>$script,-method=>"post"),
    "<table>",
        "<TR><td>",
              $q->popup_menu(-NAME=>"strok",-value=>\@strokes,-DEFAULT=>"Backstroke"),
            "<td>",
              $q->popup_menu(-NAME=>"distanc",-value=>\@distance,-DEFAULT=>"25"),
            "<td>",
              $q->popup_menu(-NAME=>"units",-value=>\@course,-DEFAULT=>"Yards"),
            "<td>",
              radio_group(-NAME=>"cat",-value=>\@category),
            "<td>",
              $q->popup_menu(-NAME=>"age",-value=>\@age,-DEFAULT=>"18-19"),

    "</table>",
        $q->submit(-type=>"Submit",
                  -value=>"Submit"),
        $q->end_form,
        a({-href=>$amymsa},h3("AMYMSA")),
    $q->end_html;
exit;

