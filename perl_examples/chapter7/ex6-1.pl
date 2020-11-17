#!/usr/bin/perl
use strict;
use warnings;

my $dna1 = 'AAAAAAAAAAA';
my $dna2 = 'TTTTTTTTTTTT';

my $dna3 = condna($dna1,$dna2);
print "$dna3\n";

sub condna{
	my ($dna) = ('$dna1' . '$dna2');
	return $dna;
}