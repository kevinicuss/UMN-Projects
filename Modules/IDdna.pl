#!/usr/bin/perl

use strict;
use warnings;
use BeginPerlBioinfo;

my $dna = <STDIN>;
chomp $dna;


dnaID($dna); 
