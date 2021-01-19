#!/usr/bin/perl
use strict;
use BeginPerlBioinfo;

#
my ($USAGE) = "$0 DNA\n\n";

#if the test is empty, the test will fail and the print USAGE and exit 
unless(@ARGV) {
	print $USAGE;
	exit;
}

#Read in the DNA from the argument on the command line 
my($dna) = $ARGV[0];

#call subroutine that will collect results.
my ($num_of_Gs) = countG($dna);

#Report the results and exit.
print "\nThe DNA $dna has $num_of_Gs in it";

exit;