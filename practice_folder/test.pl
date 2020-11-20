#usr/bin/perl
use strict;
use warnings;

#Checking if 2 string are reverse complements
print "Enter first string of DNA: ";
my $dna1 = <STDIN>;
chomp $dna1;

my $length = length($dna1);

print "please enter your second string of DNA: ";
my $dna2 = <STDIN>;
chomp $dna2;

print "$dna1\n";
print "$dna2\n";

my $dna3 = "$dna1$dna2\n\n";
print "$dna3\n\n";