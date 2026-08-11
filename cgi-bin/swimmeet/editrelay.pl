#!/usr/local/bin/perl 
# [editrelay.pl]  CREATED DEC 15, 1999 : REVISED Mar 8, 2000

use CGI qw(:standard); 
$q = new CGI;

# DEBUG
$debugInput  = 0;  # SET TO '1' TO DEBUG
$skipsave = 0;     # SET TO ONE TO PREVENT SAVING OF INPUT DATA


# PERL VARIABLES
$nextIndex = 0;
$returnToForm = $q->param('formtype').'.pl';
$amymsa = '../amymsa.pl';
@inTodaysTotal = @toSave = ();
@name = split(/\s+/,$q->param('tn'));
$yn = $name[0];     # FULL NAME OF "Y"
$tn = $name[2];  # ABBREVIATED SWIM TEAM'S NAME

# COMBINE FIRST, LAST NAME INTO ONE VARIABLE FOR DISPLAYING
$n1 = $q->param('fn1')." ".$q->param('ln1');
$n2 = $q->param('fn2')." ".$q->param('ln2');
$n3 = $q->param('fn3')." ".$q->param('ln3');
$n4 = $q->param('fn4')." ".$q->param('ln4');


if ($debugInput){ 
    &debugInput; 
    exit;
}

# BEGIN PERL SCRIPT
###########################################################
if ($q->param('formtype') eq 'rform'){
    @events=('200freerelay','200medrelay');
    $thisNumber=&splitting(*events);
#    &registerRelay;
    &acknowledge;

##### FOR TIMESKEEPER USE ONLY ############################
}elsif ($q->param('formtype') eq '../timeskeeper/arform'){
    @events=('200medrelay','200mixfree');
    $thisNumber=&splitting(*events);
#    &registerRelay;
    &acknowledge;  

##### FOR TIMESKEEPER USE ONLY ############################
}elsif ($q->param('formtype') eq '../timeskeeper/brform'){
    @events=('200freerelay','200mixmedley');
    $thisNumber=&splitting(*events);
#    &registerRelay;
    &acknowledge;  

###########################################################
}else{
    ; # determine later what to put in here.
      # maybe an error message then redirect back to original   
}
exit;

#################  1111111111111111  #######################
sub splitting(\@){
    $thisNumber=0; # COUNTS NO. OF EVENTS SUBMITTED FOR ONE OR TWO DAYS
    local (*events) = @_;
    foreach $event (@events){
        if ( $q->param($event) eq ''){ next; } # SKIP TO NEXT EVENT
        $inputime = $q->param($event);   # LOAD IN SPLIT TIME FOR THIS EVENT
        $len = split(/:/, $inputime);    # SPLIT MINUTES FROM SECONDS
        if ( $len eq 1 ){                # TIME IS IN SECONDS NOT MINUTES
            if ( $inputime eq 'nt' || $inputime eq 'NT' ){
                $inputime = 'NT';        # INSURE NT IS ALWAYS IN UPPER CASE
                goto skip;        # SKIP NEXT STATEMENT TO PRESERVE INPUTIME
            }
        $inputime = '0:'.$inputime;   # PRECEED '0:' TO SECONDS' TIME
        } 
####### PREPARE NEW DATA OBJECT FOR INSERTION INTO EVENT FILE #######
      # INDEX IS SET TO "1" FOR THE FIRST ENTRY BUT OVERRIDDEN WITH 
      # A HIGHER NUMBER IF ADDITIONAL DATA IS FOUND IN EXISTING FILE
skip:     $qqq = new CGI({'id' => 'relay',
                          'n1' => $n1,
                          'n2' => $n2,
                          'n3' => $n3,
                          'n4' => $n4,
                         'cat' => substr($q->param('cat'),0,1),
                          'tn' => $tn,
                         'age' => $q->param('age'),
                        'time' => $inputime,
                       'index' => '1'});
          $nextIndex = 1;     # RESET NEXTINDEX COUNTER TO ONE
          $filename = '../currentevents/'.$event;
          if( -e $filename ){ # LOCATES THE EVENT FILE TO
              open ( FILE, "<$filename");
              while ( !eof (FILE)){         
                  $query = new CGI(FILE);  # READ DATA FILE BUT DO NOT SAVE
                  $nextIndex++;            # JUST COUNT HOW MANY THERE ARE
              }                  
              close ( FILE );
# ADD/CORRECT DATA ENTRY 
              $qqq->param(-name => 'index',-value =>$nextIndex);
              open ( FILE, ">>$filename");                
          }else{ # OPEN AND WRITE THE FIRST ENTRY 
              if ($skipsave eq '0' ){ # PREVENTS CREATING A FILE NAME
                  open ( FILE, ">$filename"); 
              }                  
          }
        if ($skipsave eq '0' ){
           $qqq->save (FILE);
         }
        close(FILE);
        push ( @inTodaysTotal, $event);
        push ( @toSave, $qqq );  # USE FOR DEBUGGING
        $thisNumber++;
    } # END FOREACH $EVENT 
    return $thisNumber;
} # END SUB SPLITTED


#################  2222222222222222  #######################
sub debugInput{
print
    $q->header(),
    $q->start_html(-title=>$title),
    $q->center,
    "Event was ",
    $filename,
    $q->dump,br,br,# $qq->dump,br,br,$qqq->dump,
    $q->end_html;
}

#################  3333333333333333  #######################
sub acknowledge{
print
    $q->header(),
    $q->start_html(-title=>'Entry Acknowledgement'),
    $q->center,
    "Submitted form contained the following",
    "<table>",
    "<TR><td>1st Name ---> ", $n1,
    "<TR><td>2nd Name ---> ", $n2,
    "<TR><td>3rd Name ---> ", $n3,
    "<TR><td>4th Name ---> ", $n4,
    "<TR><td>Total Age --> ",$q->param('age'),
    "<TR><td>Team Name --> ",$tn,
    "<TR><td>Gender -----> ",$q->param('cat');
    foreach $event (@inTodaysTotal){
        print 
            "<TR><td>Entered Time For ".$event." is ",$q->param($event);
    }
print
    "</table>",
    a({-href=> $returnToForm},h4('Return')),
    a({-href=> $amymsa},h3('AMYMSA')),
    hr,br,br,
    "NOTE: This part of the web site is still under development",br,
    "      You still need to register with your team rep for all swim meets.",br,
    "  In the future, this is what we hope to do to have accurate swim entries.",br,
    " Thank you for your patience.",
    $q->end_html;
}






















