#!/bin/usr/perl
use BeginPerlBioinfo;
use lib "Modules";
use strict;
use warnings;

my $dna = "AAAATTT";

addACGT($dna);

print "$dna\n\n";
	