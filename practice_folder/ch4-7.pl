#!/usr/bin/perl
use strict;
use warnings;
 
my @array = ("DNA", "RNA", "Protein", "Protocols");

while (@array > 0){
	print pop(@array), "\n\n";
} 
exit;