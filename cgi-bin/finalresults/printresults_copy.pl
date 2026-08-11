#!/usr/local/bin/perl

# printresults.pl Created Dec 1 1999 : Revised Dec 23 1999
# 

use CGI qw(:standard :html3);
$q = new CGI;
$script = 'printresults_copy.pl';
# DEBUG
$debug = 0; # SET TO '1' TO DEBUG


# PERL VARIABLES
@ageIndex = ('18-19','20-24','25-29','30-34','35-39',
             '40-44','45-49','50-54','55-59','60-64',
             '65-69','70-74','75-79','80-84','85-89',
             '90-94','95-99');
@teamIndex = ('72-99','100-139','140-179','180-219',
                      '220-259','260-299','300-339');


# BEGIN PERL SCRIPT
# OPEN AND READ THE TEMPFILE
if( -e "tempFile"){
    open(FILE, "<tempFile");
      $q = new CGI(FILE); # GET THE DATA THAT TIMESKEEPER JUST STORED FOR THIS SCRIPT
    close(FILE);
    $pname = substr($q->param('pnames'),0,4); 
    $events = $q->param('events');
    @event = split( /\s+/, $q->param('events')); 
    $filename = '../currentevents/'.$event[0].$event[2];
}

# OPEN AND READ IN THE ORIGINAL REGISTERED SWIM MEET FILE
if(-e $filename){
    open(FILE, "<$filename");
    while( !eof (FILE) ){
        $qq = new CGI(FILE);        # RETRIEVE ORIGINAL TXT FILE
        $i = $qq->param('index');  # UPDATE MEET TIME
        $qq->param( -name => 'time',
                   -value => $q->param('index'.$i));
        push( @queries, $qq ); # SAVE DATA FOR PERMENENT FILE
        if( $qq->param('cat') eq 'F' ){
            push( @temp_female, $qq );  # SEPARATE FEMALE SWIMMERS
        }elsif( $qq->param('cat') eq 'M' ){
            push( @temp_male,   $qq );  # FROM MALE SWIMMERS
        }elsif( $qq->param('cat') eq 'X' ){
            push( @temp_mix,   $qq );  # FROM MIX SWIMMERS 
        }else{
            ;           
        }
    }
    close (FILE);
}

if ($debug){
      &debug;
      exit;
}

$finalResultFile = $pname.$event[0].$event[2];
if( -e $finalResultFile ){
    ;   # Direct to an error message browser that informs the caller that this
        # file exist. Have them use the backup arrow so not to lose the meet
        # data entries. Provide NO RETURN KEY/ANCHORS
}else{
    open( FILE, ">$finalResultFile" ); # GENERATE PERMANENT MEET FILE
    foreach $name( @queries ){
        $name->save(FILE);
    }
    close(FILE);
}

# SORT BY TIME FOR ALL TEMP ARRAYS
@maletime = sort{ $a->param('time') cmp $b->param('time')} @temp_male;
@femaletime = sort{ $a->param('time') cmp $b->param('time')} @temp_female;
@mixtime = sort{ $a->param('time') cmp $b->param('time')} @temp_mix;

# USE AGEINDEX (INDIVIDUALS) OR TEAMINDEX (RELAYS) TO SEPERATE BY
# AGE GROUP THEN PUSH INTO FEMALE, MALE OR MIXED ARRAY FOR PRINTOUT
$j=0;
if( $qq->param('id') eq 'relay' && $qq->param('cat') eq 'X'){ # SET UP RELAYS ARRAY
    $sized = $len = @teamIndex;
#    push( @mix,th(['','','MIX','','','']));
#    push( @mix,th(['','','******','','','']));
    push( @mix,th(['Age Division','Place','Name','Age','Team','Time']));
    for( $i=0; $i < $sized; $i++ ){
        @num = split( /-/, @teamIndex[$i] );
        $min = $num[0];
        $max = $num[1];
        foreach $name( @mixtime ){
            if( $name->param('age') ge $min && $name->param('age') le $max ){
                push( @temp, $name );
            }
        }
        if( $len > 0 ){
            foreach $name( @temp ){
                if( $j eq 0 ){
                    push( @mix,th([@teamIndex[$i],'','','','','']));
                }
                push( @mix,th(['',++$j,$name->param('n1').', '.$name->param('n2'),'','','']));
                push( @mix,th(['',''  ,$name->param('n3').', '.$name->param('n4'),
                                          $name->param('age'),
                                          $name->param('tn'),
                                          $name->param('time')]));
            }
        }
        @temp = ();
        $j = 0;
    }








}else{ # SET UP INDIVIDUALS ARRAY
#############################################################################
    $sized = $len = @ageIndex;
    push( @female,th(['','','FEMALE','','','']));
    push( @female,th(['','','********','','','']));
    push( @female,th(['Age Division','Place','Name','Age','Team','Time']));
    for( $i=0; $i < $sized; $i++ ){
        @num = split( /-/, @ageIndex[$i] );
        $min = $num[0];
        $max = $num[1];
        foreach $name( @femaletime ){
            if( $name->param('age') ge $min && $name->param('age') le $max ){
                push( @temp, $name );
            }
        }
        if( $len > 0 ){
            foreach $name( @temp ){
                if( $j eq 0 ){
                    push( @female,th([@ageIndex[$i],'','','','','']));
                }
                push( @female,th(['',++$j,$name->param('name1'),
                                          $name->param('age'),
                                          $name->param('tname'),
                                          $name->param('time')]));
            }
        }
        @temp = ();
        $j = 0;
    }
#############################################################################
    push( @male,th(['','','MALE','','','']));
    push( @male,th(['','','******','','','']));
    push( @male,th(['Age Division','Place','Name','Age','Team','Time']));
    for( $i=0; $i < $sized; $i++ ){
        @num = split( /-/, @ageIndex[$i] );
        $min = $num[0];
        $max = $num[1];
        foreach $name( @maletime ){
            if( $name->param('age') ge $min && $name->param('age') le $max ){
                push( @temp, $name );
            }
        }
        if( $len > 0 ){
            foreach $name( @temp ){
                if( $j eq 0 ){
                    push( @male,th([@ageIndex[$i],'','','','','']));
                }
                push( @male,th(['',++$j,$name->param('name1'),
                                          $name->param('age'),
                                          $name->param('tname'),
                                          $name->param('time')]));
            }
        }
        @temp = ();
        $j = 0;
    }
#############################################################################
}



header:
# HTML VARIABLES
$color = '../../gifiles/green.gif';
$title = 'Printing Final Results';
$timeskeeper = 'tmskpr41.pl';
@scalar = split(/\s+/,scalar(localtime));
$date = @scalar[0].' '.@scalar[1].' '.@scalar[2].' '.@scalar[4];
$time = @scalar[3];
if($events eq '200 yards mixfree'){
    $q->param(-name=>'events',-value=> '200 Yards Mixed Freestyle Relay');
}
# BEGIN HTML
print	$q->header(),
	"<body background = $color>",
	$q->start_html(-title=>$title),
	$q->center,
#        a({-href=>$timeskeeper},h3('TIMESKEEPER')),
        hr, 

        h3('Final Results'),
        $q->start_form(-action=>$script,-method=>'post');

        if( $qq->param('id') eq 'relay'){
print	table ({-border=>0, -width=>'80%'},
	caption( h2( $q->param('events'))),
#	caption( $q->h2( $caption )),
	Tr( \@mix )),br,br;

#	table ({-border=>0, -width=>'80%'},
#	Tr( \@male));        
        }else{ 
print	table ({-border=>0, -width=>'80%'},
	caption( h2( $q->param('events'))),
	Tr( \@female )),br,br,

	table ({-border=>0, -width=>'80%'},
	Tr( \@male));
        }

print   hr,
        $q->end_form,
        a({-href=>$timeskeeper},h4('Timeskeeper')),
        h4("Results generated : $date at $time"),
	$q->end_html;
exit;

sub debug{
print
    $q->header(),
    $q->start_html(),
    $q->center,
    $q->dump,br,br,$qq->dump,
    $q->end_html;
}

