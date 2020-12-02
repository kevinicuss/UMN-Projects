#!/usr/bin/perl
use strict;
use warnings;
use BeginPerlBioinfo;

#setup array
my @array = (1,3,4,5,6,43,5,400,23,43,54,65,7,653,2211);
my @sorted = sort{$a <=> $b} @array;

my @newsorted = spliced(@sorted);
print "new; @newsorted\n\n";