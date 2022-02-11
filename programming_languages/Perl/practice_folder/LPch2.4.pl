#!/usr/bin/perl
use strict;
use warnings;

my $string1 = <STDIN>;
print "Here is the first value $string1\n\n";

my $string2 = <STDIN>;
print "and here is the second $string2\n";

my $string3 = $string1 * $string2;
print "Your total is $string3\n"; 