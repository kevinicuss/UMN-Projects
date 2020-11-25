#!/usr/bin/perl 
use strict;
use warnings;


my @dna1 = ("ATGGGTTA", "AGCAATCACA");

my @dna2 = ("AGGGGGCGTTC", "ATTCGAGGGT");

joindna(\@dna1, \@dna2);

sub joindna {
	my($dna1, $dna2) = @_;

	@dna1 =~ tr/G/C/;
	@dna2 =~ tr/C/G/;

print "@dna1\n\n";
print "@dna2\n\n";
}