#!/usr/bin/perl
use strict;
use warnings;

# Names of possible inputs
print "Gene names are flu, abolone, acidianus, abaca\n\n";
print "Hello, please enter gene name:\n\n";
my $gene = <STDIN>;
chomp $gene;

if ($gene eq 'flu'){
	print "Here is the flu sequence\n\n";	
}elsif ($gene eq 'abolone'){
	print "Here is the abolone sequence\n\n";
}elsif ($gene eq 'acidianus'){
	print "Here is the acidianus sequence\n\n";
}elsif ($gene eq 'abaca'){
	print "Here is the abaca sequence\n\n";
	}else{
		print "No data availiable\n\n";
		exit;
	}


#assign values to Hash keys
my %classification = (
	'flu',  '>gi|58576|gb|X52226|Influenza A virus',
	'abolone', '>gi|409191184|ref|NC_018874.1| Abalone herpesvirus Victoria/AUS/2009',
	'acidianus',  '>gi|270281746|ref|NC_013585.1| Acidianus spindle-shaped virus 1',
	'abaca',  '>gi|167006427|ref|NC_010315.1| Abaca bunchy top virus segment 2',
	);

# new variable that stores value from called key
my $value = $classification{$gene};



#print results
print "$value\n\n";
