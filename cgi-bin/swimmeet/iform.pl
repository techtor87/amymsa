#!/usr/local/bin/perl

# [iform.pl]  CREATED SEP. 2, 1999 : REVISED 5 Mar 2000
# [THINGS TO DO]

use CGI qw(:standard);
$q = new CGI;

# DEBUG
$debug = 0; # SET TO '1' TO DEBUG
if ($debug){
    $script = '../formtest.pl';
}else{
    $script = 'editswim.pl'; # SEND TO CHOP/SAVE THESE PARAMS
}
# HTML VARIABLES
$color = '../../gifiles/green.gif';
$title = ''; # THIS PRINTS ON THE MENU BAR
$amymsa = '../amymsa.pl';
$swimmeet = 'swimmeet.pl'; # RETURN TO SWIM MEET COVER PAGE
$schedule = "Individual Championship";

# BEGIN HTML
print	
    $q->header(),
    "<body background = $color>",
    $q->start_html(-title=>$title),
    $q->center,
    a({-href=>$amymsa},h3("AMYMSA")),
    a({-href=>$swimmeet},h4($schedule)),
    hr,     
    "<b>You MUST be registered with AMYMSA & have completed 3 local events.",br,
    "<b>Fee is \$1.50 for each events. NO LATE ENTRIES shall be accepted.",br,
    "<b>Select 7 or less individual events with a max of 4 on one day excluding relays.",br,
    hr,
    start_form(-action=>$script, -method=>'post'),
    hidden(-name=>'formtype',-value=>'iform'),
    "<table>",
    "<TR><td align=right><b>Enter Swimmer's Registraton Number : <td>",
            $q->textfield(-name=>'srn',-size=>20,-maxlength=>30),
    "</table>",br,

    "<b>Enter times as MM:SS.SS / SS.SS (COLON & PERIOD are needed) [ NO NT's ]",br,br,
    "<table>",
    "<TR><th align=center colspan='2'>DAY ONE<td align=center><th align=center colspan='2'>DAY TWO",
    "<TR><td align=right><b>1000 yd Freestyle :<td align=left>",
            $q->textfield(-name=>'1000free',-size=>8,-maxlength=>8),
        "<td align=center><td align=right><b>500 yd Freestyle :</b><td align=left>",
            $q->textfield(-name=>'500free',-size=>8,-maxlength=>8),
    "<TR><td align=right><b>100 yd Individual Medley :<td align=left>",
            $q->textfield(-name=>'100im',-size=>8,-maxlength=>8),
        "<td align=center><td align=right><b>100 yd Freestyle :</b><td align=left>",
            $q->textfield(-name=>'100free',-size=>8,-maxlength=>8),
    "<TR><td align=right><b>200 yd Breaststroke :<td align=left>",
            $q->textfield(-name=>'200breast',-size=>8,-maxlength=>8),
        "<td align=center><td align=right><b>200 yd Butterfly :</b><td align=left>",
            $q->textfield(-name=>'200fly',-size=>8,-maxlength=>8),
    "<TR><td align=right><b>50 yd Butterfly :<td align=left>",
            $q->textfield(-name=>'50fly',-size=>8,-maxlength=>8),
        "<td align=center><td align=right><b>25 yd Backstroke :</b><td align=left>",
            $q->textfield(-name=>'25back',-size=>8,-maxlength=>8),
    "<TR><td align=right><b>100 yd Backstroke :<td align=left>",
            $q->textfield(-name=>'100back',-size=>8,-maxlength=>8),
        "<td align=center><td align=right><b>100 yd Breaststroke :</b><td align=left>",
            $q->textfield(-name=>'100breast',-size=>8,-maxlength=>8),
    "<TR><td align=right><b>25 yd Freestyle :<td align=left>",
            $q->textfield(-name=>'25free',-size=>8,-maxlength=>8),
        "<td align=center><td align=right><b>50 yd Freestyle :</b><td align=left>",
            $q->textfield(-name=>'50free',-size=>8,-maxlength=>8),
    "<TR><td align=right><b>100 yd Butterfly :<td align=left>",
            $q->textfield(-name=>'100fly',-size=>8,-maxlength=>8),
        "<td align=center><td align=right><b>200 yd Backstroke :</b><td align=left>",
            $q->textfield(-name=>'200back',-size=>8,-maxlength=>8),
    "<TR><td align=right><b>50 yd Backstroke :<td align=left>",
            $q->textfield(-name=>'50back',-size=>8,-maxlength=>8),
        "<td align=center><td align=right><b>50 yd Breaststroke :</b><td align=left>",
            $q->textfield(-name=>'50breast',-size=>8,-maxlength=>8),
    "<TR><td align=right><b>200 yd Freestyle :<td align=left>",
            $q->textfield(-name=>'200free',-size=>8,-maxlength=>8),
        "<td align=center><td align=right><b>200 yd Individual Medley :</b><td align=left>",
            $q->textfield(-name=>'200im',-size=>8,-maxlength=>8),
    "<TR><td align=right><b>25 yd Breaststroke :<td align=left>",
            $q->textfield(-name=>'25breast',-size=>8,-maxlength=>8),
        "<td align=center><td align=right><b>25 yd Butterfly :</b><td align=left>",
            $q->textfield(-name=>'25fly',-size=>8,-maxlength=>8),
    "<TR><td align=right><b>400 yd Individual Medley :<td align=left>",
            $q->textfield(-name=>'400im',-size=>8,-maxlength=>8),
    "<TR><td><td><br>",
    "</table>",
    $q->reset('Reset')." ".$q->submit(-type=>'submit',
                                     -value=>'Submit Form'),
    $q->end_form,
    hr,
    a({-href=>$swimmeet},h4($schedule)),
    a({-href=>$amymsa},h3("AMYMSA")),
   $q->end_html;
exit;

























