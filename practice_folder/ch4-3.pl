#!/usr/bin/perl
use strict;
use warnings;

my $DNA = "agatggcggcgctgaggggtcttgggggctctaggccggccacctactgg";

$DNA =~ tr /acgt/ACGT/;

print "$DNA\n\n";

$DNA =~ tr /ACGT/acgt/;
print $DNA"\n\n";

print "\U$DNA\n\n";

print "\L$DNA\n\n";