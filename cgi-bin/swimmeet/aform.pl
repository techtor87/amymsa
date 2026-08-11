#!/usr/local/bin/perl

# [aform.pl]  CREATED SEP. 5, 1999 : REVISED 22 Nov 1999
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
$title = 'Schedule A'; # THIS PRINTS ON THE MENU BAR
$amymsa = '../amymsa.pl';
$swimmeet = 'swimmeet.pl'; # RETURN TO SWIM MEET COVER PAGE
$schedule = "Swim Meet 'A'";

# BEGIN HTML
print	
    $q->header(),
    "<body background = $color>",
    $q->start_html(-title=>$title),
    $q->center,
    a({-href=>$amymsa},h3("AMYMSA")),
    a({-href=>$swimmeet},h4($schedule)),
    hr,     
    "<b>You MUST be registered with AMYMSA or entry is rejected.",br,
    "<b>Fee is \$6.00.",br,
    "<b>LATE ENTRIES will be \$5.00 per event + \$1.00 Entrance fee (OUCH).",br,
    "<b>Select up to 4 individual events. Relays will be set up at the meet.",br,
    hr,
    start_form(-action=>$script, -method=>'post'),
    hidden(-name=>'formtype',-value=>'aform'),
    "<TR><td align=right><b>Enter Swimmer's Registraton Number : <td>",
            $q->textfield(-name=>'srn',-size=>20,-maxlength=>30),
    "</table>",br,br,

    "<b>Enter times as MM:SS.SS / SS.SS (COLON & PERIOD are needed) or NT",br,br,
    "<table>",
    "<TR><td align=right><b>200 yd Medley Relay :<td align=left><b> Deck Entry",
    "<TR><td align=right><b>100 yd Freestyle :<td align=left>",
            $q->textfield(-name=>'100free',-size=>8,-maxlength=>8),
    "<TR><td align=right><b>200 yd Butterfly :<td align=left>",
            $q->textfield(-name=>'200fly',-size=>8,-maxlength=>8),
    "<TR><td align=right><b>25 yd Backstroke :<td align=left>",
            $q->textfield(-name=>'25back',-size=>8,-maxlength=>8),
    "<TR><td align=right><b>100 yd Breaststroke :<td align=left>",
            $q->textfield(-name=>'100breast',-size=>8,-maxlength=>8),
    "<TR><td align=right><b>50 yd freestyle :<td align=left>",
            $q->textfield(-name=>'50free',-size=>8,-maxlength=>8),
    "<TR><td align=right><b>200 yd Backstroke :<td align=left>",
            $q->textfield(-name=>'200back',-size=>8,-maxlength=>8),
    "<TR><td align=right><b>50 yd Breaststroke :<td align=left>",
            $q->textfield(-name=>'50breast',-size=>8,-maxlength=>8),
    "<TR><td align=right><b>200 yd Individual Medley :<td align=left>",
            $q->textfield(-name=>'200im',-size=>8,-maxlength=>8),
    "<TR><td align=right><b>25 yd Butterfly :<td align=left>",
            $q->textfield(-name=>'25fly',-size=>8,-maxlength=>8),
   "<TR><td align=right><b>200 yd Mixed Free Relay :<td align=left><b> Deck Entry",
    "<TR><td align=right><b>500 yd Freestyle :<td align=left>",
            $q->textfield(-name=>'500free',-size=>8,-maxlength=>8),
    "</table>",br,
    $q->reset('Reset')." ".$q->submit(-type=>'submit',
                                     -value=>'Submit Form'),
    hr,
    $q->end_form,
    a({-href=>$swimmeet},h4($schedule)),
    a({-href=>$amymsa},h3("AMYMSA")),
   $q->end_html;
exit;


















