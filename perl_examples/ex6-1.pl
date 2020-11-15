#!/bin/perl

use strict;

my $DNA1 = "AAACCGGTTTACGT";

my $DNA2 = "TTTTGGGCCC";

my $long_DNA = condna($DNA1, $DNA2);

sub condna{
	my ($DNA1, $DNA2) = @_;
	my($dna) = $DNA1 . $DNA2;
	
	return $dna;
}

print "Youre new DNA string is: $long_DNA\n";