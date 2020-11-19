
#Module dedicated to subroutines created from perl bioinformatics book
#To use enter "use beginningperl.pm" near the start of your program then you can call subroutines from this file.

#List of subroutines and short fxn description
# 1.) sub A_to_T: changes  A nucleotides to T
# 2.) countA/C/G/T: count specific nucleotides
# 3.) condna: concatenates dna
# 4.) mutate: randomly mutates nucleotide in string. Contains additional subroutines
# 5.) randomelement: Chooses random element from assigned array passes choice to something like randomnucleotide
# 6.) randomnucleotide: chooses random nucleotide usually used with randomelement
# 7.) randomposition: chooses random position on string
# 8.) matching_percentage: used to calculate percentage of bases
# 9.) make_random_DNA: Generates a random dna string based on input.
#10.) make_random_DNA_set: Generates multiple lines of random dna 
#11.) randomlength: picks a random number between the min and max lengths given.

sub A_to_T {
	my($input) = @_;
	my$dna = $input;
	$dna =~ s/A/T/g;
	return $dna;
}
# The nexy 4 count specific nucleotides in a string
sub countA {
	my($dna) = @_;
	my ($length)= length($dna);
	my ($countA) = 0;
	$countA = ( $dna =~ tr/A//);
	return $countA/$length *100;
}
sub countC {
	my($dna) = @_;
	my ($length)= length($dna);
	my ($countC) = 0;
	$countC = ( $dna =~ tr/A//);
	return $countC/$length * 100;
}
sub countG {
	my($dna) = @_;
	my ($length)= length($dna);
	my ($countG) = 0;
	$countG= ( $dna =~ tr/G//);
	return $countG/$length * 100;
}
#counts T nucleotides
sub countT {
	my($dna) = @_;
	my ($length)= length($dna);
	my ($countT) = 0;
	$countT = ( $dna =~ tr/T//);
	return $countT/$length * 100;
}

#concatenated dna
sub condna{
	my ($dna) = ($dna1 . $dna2);
	return $dna;
}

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

#matching_percentage
# used to calculate the percentage of identical bases in two DNA sequences

sub matching_percentage { 
	my($string1, $string2) = @_;

	my($length) = length($string1);
	my ($position);
	my($count) = 0;

	for ($position=0; $position < $length ; ++$position) {
		if (substr($string1,$position,1) eq substr ($string2, $position,1)) {
			++$count;
		}
		return $count / $length;
	}


	#make_random_DNA_set 
#subroutine to make random DNA: Accept parameters setting the max and min length -
#of  each string of DNA, and the number of DNA strings to make

sub make_random_DNA_set { 
		my ($minimum_length, $maximimum_length, $size_of_set) = @_;
	
	#length of each fragment
		my $length;

	# DNA fragment
		my $dna;

	# set of DNA fragments
		my @set;

		#create set of random DNA 
		for (my $i=0; $i < $size_of_set; ++$i) {
			#find random length between max and min
			$length = randomlength($minimum_length, $maximimum_length);

			#make random DNA fragment
			$dna = make_random_DNA($length);

			#add $dna frag to @set 
			push (@set, $dna);
		}
		return @set;
}

#randomlength
#Subroutine to pick random length between the max and min lengths inclusive

sub randomlength { 

my ($minlength, $maxlength) = @_;

# calculate and return a random number, add 1 one to make endpoints inclusive
# subtract and then add back minlength to get random num in correct interval
return (int(rand($maxlength - $minlength + 1)) + $minlength);
}

#make_random_DNA
#make a string of DNA of specified length

sub make_random_DNA { 
my($length) = @_;

my $dna;

for (my $i=0 ; $i < $length ; ++$i) {
 
	$dna .= randomnucleotide( );
	}
return $dna;
}

#randomnucleotide
sub randomnucleotide{
	my(@nucleotides) = ('A', 'C', 'G', 'T');
	return randomelement(@nucleotides);
}

#randomelement

sub randomelement{
	my @array = @_;
	return $array[rand @array];
}
}

# codon2aa
#
# A subroutine to translate a DNA 3-character codon to an amino acid
#   Version 3, using hash lookup

sub codon2aa {
    my($codon) = @_;

    $codon = uc $codon;
 
    my(%genetic_code) = (
    
    'TCA' => 'S',    # Serine
    'TCC' => 'S',    # Serine
    'TCG' => 'S',    # Serine
    'TCT' => 'S',    # Serine
    'TTC' => 'F',    # Phenylalanine
    'TTT' => 'F',    # Phenylalanine
    'TTA' => 'L',    # Leucine
    'TTG' => 'L',    # Leucine
    'TAC' => 'Y',    # Tyrosine
    'TAT' => 'Y',    # Tyrosine
    'TAA' => '_',    # Stop
    'TAG' => '_',    # Stop
    'TGC' => 'C',    # Cysteine
    'TGT' => 'C',    # Cysteine
    'TGA' => '_',    # Stop
    'TGG' => 'W',    # Tryptophan
    'CTA' => 'L',    # Leucine
    'CTC' => 'L',    # Leucine
    'CTG' => 'L',    # Leucine
    'CTT' => 'L',    # 
    'CCA' => 'P',    # Proline
    'CCC' => 'P',    # Proline
    'CCG' => 'P',    # Proline
    'CCT' => 'P',    # Proline
    'CAC' => 'H',    # Histidine
    'CAT' => 'H',    # Histidine
    'CAA' => 'Q',    # Glutamine
    'CAG' => 'Q',    # Glutamine
    'CGA' => 'R',    # Arginine
    'CGC' => 'R',    # Arginine
    'CGG' => 'R',    # Arginine
    'CGT' => 'R',    # Arginine
    'ATA' => 'I',    # Isoleucine
    'ATC' => 'I',    # Isoleucine
    'ATT' => 'I',    # Isoleucine
    'ATG' => 'M',    # Methionine
    'ACA' => 'T',    # Threonine
    'ACC' => 'T',    # Threonine
    'ACG' => 'T',    # Threonine
    'ACT' => 'T',    # Threonine
    'AAC' => 'N',    # Asparagine
    'AAT' => 'N',    # Asparagine
    'AAA' => 'K',    # Lysine
    'AAG' => 'K',    # Lysine
    'AGC' => 'S',    # Serine
    'AGT' => 'S',    # Serine
    'AGA' => 'R',    # Arginine
    'AGG' => 'R',    # Arginine
    'GTA' => 'V',    # Valine
    'GTC' => 'V',    # Valine
    'GTG' => 'V',    # Valine
    'GTT' => 'V',    # Valine
    'GCA' => 'A',    # Alanine
    'GCC' => 'A',    # Alanine
    'GCG' => 'A',    # Alanine
    'GCT' => 'A',    # Alanine
    'GAC' => 'D',    # Aspartic Acid
    'GAT' => 'D',    # Aspartic Acid
    'GAA' => 'E',    # Glutamic Acid
    'GAG' => 'E',    # Glutamic Acid
    'GGA' => 'G',    # Glycine
    'GGC' => 'G',    # Glycine
    'GGG' => 'G',    # Glycine
    'GGT' => 'G',    # Glycine
    );

    if(exists $genetic_code{$codon}) {
        return $genetic_code{$codon};
    }else{

            print STDERR "Bad codon \"$codon\"!!\n";
            exit;
    }
}


1;