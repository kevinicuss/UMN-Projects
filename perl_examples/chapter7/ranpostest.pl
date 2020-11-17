#usr/bin/per

use strict;
use warnings;

my $dna = 'AATCGTGCACGTTGCAGAGTCTCAGACTAAAATATAATATATGCCGCGCGCGGCCGTGTGTTGTATA';

srand(time|$$);

for ( my $i=0 ; $ i<10; ++$i ) { 
	print randomposition($dna), " "
	}
	print "\n";
	exit;

	sub randomposition{ 
my ($string) = @_;
return int(rand(length($string)));
}