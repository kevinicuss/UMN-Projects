#!/bin/perl -w

use strict;

#collect DNA from arguments on the command line
#if no arguments are given print USAGE statement and ext
#$0 is a special variable that has same name as the program

my($USAGE) = "$0 DNA\n\n";

# @ARGV is an array containing all command-line arguments.
# if empty test will fail and print USAGE

unless(@ARGV){
	print $USAGE;

exit;
}
# Read in the DNA from the command line
my($dna) = $ARGV[0];

#call the subroutine and collect the result
my $num_of_Gs = countG($dna);

#report the results and exit

print "\nThe DNA $dna has $num_of_Gs G\'s in it. \n\n";

exit;

sub countG{
	my ($dna) = @_;
	my ($count) = 0;

	while ($dna =~ /G/ig) {++$count;}
	

	$count = ($dna =~ tr/Gg//);
	return $count;
}


