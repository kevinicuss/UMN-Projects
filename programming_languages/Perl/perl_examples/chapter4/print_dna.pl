#!/usr/bin/perl -w

#write a program that prints DNA

$DNA = "ACGGGAGGACGGGAAAATTACTACGGCATTAGC";
print "$DNA\n\n";

#make it lowercase using tr fxn
$dna = $DNA;
$dna =~ tr/ACGT/acgt/;
print $dna, "\n";
print "$dna\n";

#Make it upper now
$upperdna = $dna;
$upperdna =~ tr/acgt/ACGT/;
print $upperdna, "\n";