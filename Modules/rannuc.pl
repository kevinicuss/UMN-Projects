#!/usr/bin/perl
use strict;
use warnings;
use BeginPerlBioinfo;

my @nucleotides = ('A', 'C', 'G', 'T');

srand(time|$$);

for (my $i=0 ; $i < 20 ; ++$i ) {
    print randomnucleotide(@nucleotides), " ";
}
print "\n";

exit;

