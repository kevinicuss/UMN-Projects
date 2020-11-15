#!/usr/bin/perl -w

#How to call sub routines

#DNA sequence
$dna = 'CGACGTCTTCTCAGGCGA';

#Subroutine call
$longer_dna = addACGT($dna);

print "I added AGCT to $dna and $longer_dna\n\n";

exit;

#Defining subruoutine "addACGT"

sub addACGT {
	my($dna) = @_;

	$dna .= "ACGT";
	return $dna;
}
