#!/usr/bin/perl -w

use strict;
use warnings;

my $dna = 'AGAGAGAAGCTCTCTGCGCG';

my $num_A = countA($dna);
print "$num_A%\n\n";
my $num_C = countC($dna);
print "$num_C%\n\n";
my $num_G= countG($dna);
print "$num_G%\n\n";
my $num_T= countT($dna);
print "$num_T%\n\n";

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
sub countT {
	my($dna) = @_;
	my ($length)= length($dna);
	my ($countT) = 0;
	$countT = ( $dna =~ tr/T//);
	return $countT/$length * 100;
}
	
	
	