#!/usr/bin/perl

use warnings;
use lib "/Users/propst/Documents/GitHub/Kevin/Modules";
use BeginPerlBioinfo;

my $dna = "AAAAAAA\n\n";
print $dna;

my $newdna =  a_to_t($dna);

print "$newdna\n";