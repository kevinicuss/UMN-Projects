#!/usr/bin/perl
use strict;
use warnings;


print "Enter your input: \n";
my @lines = <STDIN> ;

@lines = reverse(@lines);

print "\n\n@lines\n";