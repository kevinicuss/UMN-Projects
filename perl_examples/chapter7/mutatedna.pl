#!/usr/bin/perl

#use rng to randomly select bases to mutuate
use strict;
use warnings;

#Declare variables
my $DNA = 'AAAAAAAAAAAAAAAAAAAAAAAAA';

# $i is a common name for counter variable, short for integer
my $i;

my $mutant;

#Seed the rng
srand(time|$$);

# test
$mutant = mutate($DNA);
print "\nMutate DNA \n\n";
print "$DNA\n";

print "$mutant\n";

#put in loop watch mutation accumulation
print "\nHere are 10 more successive mutations: \n\n";

for ($i=0 ; $i<10; ++$i) {
	$mutant = mutate($mutant);
	print "$mutant\n";
	}

	 exit;
# combines multiple subroutines
	 sub mutate { 
	 	my($dna)= @_;
	 	#print "here is $dna\n\n";
	 	my(@nucleotides)= ('A', 'C', 'G', 'T');
	 	my ($position) = randomposition($dna);
	 	my ($newbase) = randomnucleotide(@nucleotides);
	 	substr($dna, $position, 1, $newbase);

	 	return $dna;
	 }
#chooses random element from assigned array
	 sub randomelement { 
		my (@array) = @_;
	 	return $array[rand @array];
	 }

	 #chooses one of 4 nucleotides
	 sub randomnucleotide { 
	 	my (@nucleotides) = ( 'A', 'C', 'G', 'T');

	return randomelement(@nucleotides);
}

#chooses random position in a string
sub randomposition { 
my ($string) = @_;
	return int(rand(length($string)));
}