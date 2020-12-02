#!/usr/bin/perl
use strict;
use warnings;

#assign variables
"Please enter gene name: \n";

my $name = <STDIN>;
my @dnarray = (2,3,4,5,6,7,8,98,6,12,2);
print "@dnarray\n\n";

@dnarray = sort {$a <=> $b} @dnarray;
print "@dnarray\n\n";

my $num = "$dnarray[0]" cmp "$name";
print $num, "\n\n";

foreach (@dnarray){
	if ($num == 0) {
		print "$dnarray[-1]\n\n";
	}	
		else{
			pop(@dnarray);
			print "try again";
	}
}