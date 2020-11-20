#usr/bin/perl
use strict;
use warnings;

#Checking if 2 string are reverse complements
print "Enter first string of DNA: ";
my $dna1 = <STDIN>;
chomp $dna1;

my $rdna = reverse $dna1;
print "$rdna\n\n";

$rdna =~ tr/ACGT/TGCA/;

print "$rdna\n\n";


# insert DNA strings
print "please enter your second string of DNA: ";
my $dna2 = <STDIN>;
chomp $dna2;

print "$dna2\n";


if ($rdna = $dna2) {
	print "match\n\n";
	}else{
		print "No match\n\n";
	}


#