#!/usr/bin/perl
use strict;
use warnings;

print "Enter your radius:\n";
my $radius = <STDIN>;

my $circumference = (2 * 3.131592654) * $radius;

if ($circumference < 0) {
	$circumference = 0;
	print "$circumference\n\n";
	}else{
		print "$circumference\n\n";
	}