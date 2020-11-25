#!/usr/bin/perl
use strict;
use warnings;
use BeginPerlBioinfo;


#dna strings
my $dna1 = 'AAAATTTCCGGGGGCCTTATATACCGCG';

my $dna2 = 'GTGTGTGATGCTGACGTACGTACGTCAGTACGTCGGTCATACGCTAGCTGCGCGCGCGCATAT'; 

my $dna3 = newdna($dna1,$dna2);

print "$dna3\n\n";

sub newdna{
	my ($new) = ($dna1 . $dna2);
	return $new;
	

}