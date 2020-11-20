#!/usr/bin/perl
use strict;
use warnings;

my $dna = "ACTG";

print substr($dna, -1, 4, ), "\n\n";

my @dna = split('', $dna);
print "@dna\n\n";

foreach (@dna){
	if (substr(@dna, -1, 4, ) eq "G") {
		substr(@dna, -1, 4, "C");
		print "$@dna\n\n";
		}elsif (substr(@base[0] ) eq "A") {
			substr(@base[0],"T");
			print "@dna[0]\n\n"
		}elsif (substr($base, 1, 4,) eq "C") {
			substr($base, 1, 4, "G");
		}elsif ( substr( $base, 3, 0, ) eq "T"){
			substr( 3, 0, "A");
		}
		print "@dna\n\n";
	}
