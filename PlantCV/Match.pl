#!/usr/bin/perl
# matching.pl
use strict; use warnings;

my $sequence = "AACTAGCGGAATTCCGACCGT";

if ($sequence =~ m/GAATTC/){
	print "EcoRI site found\n";
}
else{
	print "no EcoRI site found\n";
}
