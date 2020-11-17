#!/usr/bin/perl

my @nucleotide = ('A', 'C', 'G', 'T');

srand (time|$$);

for (my $i = 0; $i < 20; ++$i) {
	print randomnucleotide(@nucleotide)," ";
}
print "\n";

exit;

sub randomnucleotide { 
my (@nucs) = @_;

return $nucs[rand @nucs];}