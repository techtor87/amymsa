#!/usr/local/bin/perl

# [rform.pl]  CREATED SEP. 6, 1999 : REVISED 
# [THINGS TO DO]

use CGI qw(:standard);
$q = new CGI;

# DEBUG
$debug = 0; # SET TO '1' TO DEBUG
if ($debug){
    $script = '../formtest.pl';
}else{
    $script = 'editrelay.pl'; # SEND TO CHOP/SAVE THESE PARAMS
}
# HTML VARIABLES
$color = '../../gifiles/green.gif';
$title = ''; # THIS PRINTS ON THE MENU BAR
$amymsa = '../amymsa.pl';
$swimmeet = 'swimmeet.pl'; # RETURN TO SWIM MEET COVER PAGE
$schedule = "Relay Championship";
@gender = ('Male','Female');
@teamPopUp = ('Anne.Arundal ..................... Anne',
              'Bradford ............................... Bdfd',
              'Butler ..................................... Butl',
              'Clearfield ............................. Clfd',
              'Corry ...................................... Cory',
              'Cumberland ........................ Cumb',
              'East.Suburb.Pittsburgh .... Espy',
              'Erie ......................................... Erie',
              'Greater.Erie ......................... Gems',
              'Greensburg ......................... Grbg',
              'Grove.City ............................ Gcy',
              'Harrison.City ........................ Hcy',
              'Select.Team.Name',
              'Holidaysburg ...................... Hlbg',
              'Jamestown .......................... Jmst',
              'Johnstown ............................ Jnst',
              'Ligonier.Valley ................... Lv',
              'Lock.Haven ......................... Lh',
              'McKeesport ......................... Mckp',
              'Meadville ............................. Mdvl',
              'New.Kensington ................. Nken',
              'Downtown.Pittsburgh ........ Pgh',
              'Sewickley ............................ Sewy',
              'South.Hills ........................... Shy',
#              'Washington ....................... Wyst',
#              'West.Side.Cleveland ..... Wsy',
              'Wheeling .............................. Whlg',
              'Youngstown ......................... Ygst');
@teamnumPopUp = ('A','B','C');
# BEGIN HTML
print	
    $q->header(),
    "<body background = $color>",
    $q->start_html(-title=>$title),
    $q->center,
    a({-href=>$amymsa},h3("AMYMSA")),
    a({-href=>$swimmeet},h4($schedule)),
    hr,     
    "<b>All Entrants MUST be registered with AMYMSA & completed 3 local events.",br,
    "<b>Fee is \$6.00 for each relay event.",br,
    "<b>NO LATE entries shall be accepted.",br,
    "<b>Choose 2 relay events per team. (MAX 3 teams PER AGE/GENDER BRACKET. Select B/C if over one/two)",br,
    hr,
    start_form(-action=>$script, -method=>'post'),
    hidden(-name=>'formtype',-value=>'rform'),
    "<b>",radio_group(-name=>'cat',-value=>\@gender),br,br,
    $q->popup_menu(-name=>'tn',-value=>\@teamPopUp,-default=>'Select.Team.Name'),
    $q->popup_menu(-name=>'tunit',-value=>\@teamnumPopUp,-default=>'A'),
    " Total Age ",$q->textfield(-name=>'age',-size=>3),
    br,br,
    "<table>",
    "<TR><td><td><td><td>",
    "<TR><td align=right><b>1st Name : First <td>",
            $q->textfield(-name=>'fn1',-maxlength=>20),
        "<td align=right><b>Last <td>",
            $q->textfield(-name=>'ln1',-maxlength=>20),
    "<TR><td align=right><b>2nd Name : First <td>",
            $q->textfield(-name=>'fn2',-maxlength=>20),
        "<td align=right><b>Last <td>",
            $q->textfield(-name=>'ln2',-maxlength=>20),
    "<TR><td align=right><b>3rd Name : First <td>",
            $q->textfield(-name=>'fn3',-maxlength=>20),
        "<td align=right><b>Last <td>",
            $q->textfield(-name=>'ln3',-maxlength=>20),
    "<TR><td align=right><b>4th Name : First <td>",
            $q->textfield(-name=>'fn4',-maxlength=>20),
        "<td align=right><b>Last <td>",
            $q->textfield(-name=>'ln4',-maxlength=>20),
    "</table>",br,

    "<b>Enter times as MM:SS.SS (COLON & PERIOD are needed) [ NO NT's ]",br,br,
    "<table>",
    "<TR><th colspan='2'>DAY ONE<th><th colspan='2'>DAY TWO",
    "<TR><td align=right><b>200 yd Freestyle Relay : <td align=left>",    
            $q->textfield(-name=>'200freerelay',-size=>8,-maxlength=>8),
    "<td><td align=right><b>200 yd Medley Relay : <td align=left>",    
            $q->textfield(-name=>'200medrelay',-size=>8,-maxlength=>8),
    "<TR><td><td><td><td><td><br>",
    "<TR><td><td align=center>",$q->reset('Reset Form'),
        "<td><td align=center>",$q->submit(-type=>'submit',
                                          -value=>'Submit Form'),
    "</table>",
    $q->end_form,
    hr,
    a({-href=>$swimmeet},h4($schedule)),
    a({-href=>$amymsa},h3("AMYMSA")),
   $q->end_html;
exit;
