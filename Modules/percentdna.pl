#!/usr/bin/perl
use strict;
use warnings;
use BeginPerlBioinfo;
#percent equals par/whole times 100 
my $dna = 'CGCTACACACAATTTACCGCATCTAGACCTAACTGAGATACTGCCATAGACGACTACCCATCCCTCTGGGCCTTAGATAGCCGGATACAGTGACTTTGAAAGGTTTGTGGGGTACAGCTATGACTTGCTTAGCTGCGTGTGGGGGAAGGAACTTTTGCGTGTTAGTATGTTGACCCGTGTATTACGCATGCGGGTAGATTATGTAGGTAGAGACATCCAGGTCAAGTTCTCGACCTTCTCGTGGGAGGTGAACCAGTTCACTATAGGACCATTCCGTTCGAGCATGGCACTAAGTACGCCCTCCCCATTCTGGTAATCTTCATCCCTATCAGGGCTTGGAGTGAATGGTGAGGGTTATTCCCCAGGAACAGACTTCCTACTCACAGTCGGTCACATTGGGCTACTCCTTGGGTCTTCGGCTTGACCCGGTCTGTTGGGCCGCGATTGCGTGAGTTTCGGCCCTGCGCTGCGCTGTATAGCCGATTCTCATCCGGGCCTCACATCTGGAAACCCCAACCTATTTAGACAGCATCATTGGCCGAAGTTGCTGGGCATGTCCACCGTGAAGTCCTCCCCGGGCGTCCCTCCTTCAAAAGACGATAAGCTCCGGCAAGCACCATTGATCAACGCAAGGATCGGTGATGTTAACAAAGATTCGGCACATTACTCTTGTTGGTGTGGTATCGCTTAACTGCGCGGCGGAGCCTTATGGCAAAACCGTTCGGGAATGATTCCGGTAGCGCTAAAGGTCCATAGCACGTACATCGCAACCTGGCGTGCGTTCAATTTGACGACCGCTTGGCGCTAAGGTGCTGGCCACGTGCTAAATTAAAGCGGCTGCACTGCTGTAAGGACGATTACGGAGTGGGCGGCCTGGGGGGAGCACTACCCCATCGACCTGTACAGGAACACTCTATATTGCTCTCAGACGAACAAATTACTAGAGTGCCGCTTTCAGCCCCCCTGTCGTCGCCGACGTCTGTAATATGGCGTTGTTGTG';
my $length = length($dna);

my @dna = split('', $dna);
#print "@dna\n\n";
percentdna(@dna);

	

sub percentdna{
#initialize variables
	my (@dna) = @_;

#needs to be a scalar to get length of dna
	my $length = length join('' , @dna);
	my $num_A = 0;
	my $num_C = 0;
	my $num_G = 0;
	my $num_T = 0;
	my $errors = 0;
	print "ERRORS $errors\n\n";

	
# setup loop that counts each individual base in the array
	foreach my $base (@dna) {
		if ($base eq 'A'){
			++$num_A;
		}if ($base eq 'C'){
			++$num_C;
		}if ($base eq 'G'){
			++$num_G;
		}if ($base eq 'T'){
			++$num_T;
		}else{
			++$errors;

		}
	}
#variables need to be after for loop to get results for $num variable
	my $percent_A = $num_A / $length * 100;
	my $percent_C = $num_C / $length * 100;
	my $percent_G = $num_G / $length * 100;
	my $percent_T = $num_T / $length * 100;

	
	print "Percent of A is nucleotides is $percent_A%\n\n";
	print "Percent of C is nucleotides is $percent_C%\n\n";
	print "Percent of G is nucleotides is $percent_G%\n\n";
	print "Percent of T is nucleotides is $percent_T%\n\n";
	
}	
