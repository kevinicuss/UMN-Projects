#!/usr/bin/perl
use strict;
use warnings;


print "Enter your input: \n\n"
my @lines = <STDIN>;

@line = reverse(@lines);

print "@lines\n"