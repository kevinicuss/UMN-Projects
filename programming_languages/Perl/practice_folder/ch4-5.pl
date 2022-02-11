#!/usr/bin/perl
use strict;
use warnings;

my $DNA = "\Uagatggcggcgctgaggggtcttgggggctctaggccggccacctactgg\n\n";

print $DNA;

my $RNA = reverse $DNA;

$RNA =~ tr /ACGT/UGCA/;
print "$RNA\n\n";

my $dna = $RNA;

$dna =~ tr /U/A/;

print "$dna\n\n"; 