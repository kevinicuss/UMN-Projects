# Place a random nucleotide into a random position
#simulates nucleotide mutations

sub mutate {
	my ($dna) = @_;
	my (@nucleotides) = ( 'A', 'C','G', 'T' );

	#pick random position by calling randomposition subroutine 
	my($position) = randomposition($dna);

	#pick random nucleotide by calling randomnucleotide subroutine
	my $newbase = randomnucleotide(@nucleotides)

	substr ($dna, $position, 1, $newbase);

	return $dna
 }
