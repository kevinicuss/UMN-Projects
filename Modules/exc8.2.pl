#!/usr/bin/perl
use strict;
use warnings;

print "Please enter DNA name: \n\n";

my $dnaname = <STDIN>;
chomp $dnaname;
#print "$dnaname\n\n";
my $length = length($dnaname);

# assign variables
my $dna1 = "AACGCTCGACTGCTCAGCATGCTGACTACG";
my $dna2 = "TGCGCGCGTCGCTCGACTGACTATCATGACTCA";
my $dna3 = "CGCGCTAGCTACGATCGACTAGCATGACTGACT";

my @dnarray = ("$dna3", "$dna1", "$dna2");
#print "@dnarray\n\n";
#print "print $dnarray[-1]\n\n";

my $i = 0;

foreach (@dnarray){
	if (("$dnarray[-1]" cmp "$dnaname") == 0) {
		print "$dnarray[-1]\n\n";
		
		exit;
	}
		else{
			pop(@dnarray);
			print "$dnaname\n\n";
			print "$dnarray[-1]\n\n";
			print "Nope\n\n"; 
	}
}