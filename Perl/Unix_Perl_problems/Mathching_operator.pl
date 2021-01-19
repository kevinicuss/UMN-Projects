#!/usr/bin/perl
use strict;
use warnings;

my $sequence = "AACTAGCGGAATTCCGACCGT";
if ($sequence =~ m/GAATTC/) {print "ECoR1 site found \n";
}else{
	print("No ECoR1 site found.\n")
}