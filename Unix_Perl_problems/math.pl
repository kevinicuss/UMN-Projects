#!/usr/bin/perl
use strict; use warnings;

my $x = 3;
my $y = 2;

print "$x plus $y is", $x + $y, "\n";
print "$x minus $y is", $x - $y, "\n";
print "$x times $y is", $x * $y, "\n";
print "$x divided by $y is ", $x / $y, "\n";
print "$x modulo $y is ", $x % $y, "\n";
print"$x to the power of $y is", $x ** $y, "\n";

print "the absolute power of -$x is ", abs(-$x), "\n";
print "the natural log of $x is ", log($x), "\n";
print "the square root of $x is ", sqrt($x), "\n";
print "the sin of $x is ", sin($x), "\n";
print "a random numer up to $y is", int(rand($y)), "\n";
print "a random number integer up to $x x $y is", int(rand($x * $y)), "\n";
